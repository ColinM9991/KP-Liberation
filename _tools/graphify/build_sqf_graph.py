"""Build a graphify graph of the KP Liberation mission.

graphify has no SQF extractor, so this script reads the SQF and config files
itself and hands the result to graphify's own build, clustering and export
code. The output works with `graphify query`, `path`, `explain` and
`affected`. No API key or network access is used.

Usage: python _tools/graphify/build_sqf_graph.py [--out DIR]
"""

import argparse
import re
import subprocess
from pathlib import Path

from graphify.analyze import god_nodes, suggest_questions, surprising_connections
from graphify.build import build_from_json
from graphify.cluster import cluster, label_communities_by_hub, score_all
from graphify.export import to_html, to_json
from graphify.report import generate

REPO = Path(__file__).resolve().parents[2]
MISSION = REPO / "Missionframework"
SUFFIXES = {".sqf", ".hpp", ".ext"}

TOKEN = re.compile(r"""//[^\n]*|/\*.*?\*/|"(?:[^"]|"")*"|'(?:[^']|'')*'""", re.S)
FUNCTION = re.compile(r"\bKPLIB_fnc_\w+", re.I)
EVENT = re.compile(r"""(["'])(KPLIB_[a-z]+_event_\w+)\1""", re.I)
INVOKED = re.compile(r"\b(?:call|spawn)\s+$", re.I)
CBA_CALL = re.compile(r"\s*call\s+CBA_fnc_(\w+)", re.I)
INCLUDE = re.compile(r'^\s*#include\s+"([^"]+)"', re.M)

RAISES = {"localevent", "serverevent", "globalevent", "globaleventjip", "targetevent"}
LISTENS = {"addeventhandler", "addeventhandlerargs"}


def blank(text):
    return re.sub(r"[^\n]", " ", text)


def strip_comments(source):
    return TOKEN.sub(lambda m: blank(m[0]) if m[0][0] == "/" else m[0], source)


def strip_strings(code):
    return TOKEN.sub(lambda m: blank(m[0]), code)


def event_relation(bare, position):
    """Classify an event name by the CBA call its enclosing array goes to."""
    depth = 0
    start = position
    while start >= 0:
        char = bare[start]
        if char in "]})":
            depth += 1
        elif char in "[{(":
            if depth == 0:
                break
            depth -= 1
        start -= 1
    if start < 0 or bare[start] != "[":
        return "references"
    depth = 0
    for end in range(start, len(bare)):
        if bare[end] in "[{(":
            depth += 1
        elif bare[end] in "]})":
            depth -= 1
            if depth == 0:
                match = CBA_CALL.match(bare, end + 1)
                name = match[1].lower() if match else ""
                if name in RAISES:
                    return "raises"
                return "listens" if name in LISTENS else "references"
    return "references"


def extract():
    files = sorted(p for p in MISSION.rglob("*") if p.suffix.lower() in SUFFIXES)
    nodes, edges, unresolved = {}, {}, set()
    owners, functions = {}, {}
    for path in files:
        relative = path.relative_to(REPO).as_posix()
        if path.name.lower().startswith("fn_") and path.suffix.lower() == ".sqf":
            label = f"KPLIB_fnc_{path.stem[3:]}"
            functions[label.lower()] = label.lower()
        else:
            label = path.relative_to(MISSION).as_posix()
        owners[path] = label.lower()
        nodes[label.lower()] = dict(id=label.lower(), label=label, file_type="code",
                                    source_file=relative, source_location="L1")

    def link(source, target, relation, relative, line):
        edges.setdefault((source, target, relation), dict(
            source=source, target=target, relation=relation, confidence="EXTRACTED",
            source_file=relative, source_location=f"L{line}"))

    for path in files:
        owner = owners[path]
        relative = path.relative_to(REPO).as_posix()
        code = strip_comments(path.read_text(encoding="utf-8-sig"))
        bare = strip_strings(code)

        for match in FUNCTION.finditer(code):
            target = match[0].lower()
            line = code.count("\n", 0, match.start()) + 1
            if target not in functions:
                unresolved.add(f"{relative}:{line} {match[0]}")
            elif target != owner:
                relation = "calls" if INVOKED.search(code[:match.start()][-40:]) else "references"
                link(owner, target, relation, relative, line)

        for match in EVENT.finditer(code):
            event = match[2].lower()
            line = code.count("\n", 0, match.start()) + 1
            nodes.setdefault(event, dict(id=event, label=match[2], file_type="code",
                                         source_file=relative, source_location=f"L{line}"))
            relation = event_relation(bare, match.start())
            if relation == "listens":
                link(event, owner, "handled_by", relative, line)
            else:
                link(owner, event, relation, relative, line)

        for match in INCLUDE.finditer(code):
            included = (path.parent / match[1].replace("\\", "/")).resolve()
            line = code.count("\n", 0, match.start(1)) + 1
            if included in owners:
                link(owner, owners[included], "includes", relative, line)

    order = {"references": 0, "includes": 1, "calls": 2, "raises": 2, "handled_by": 2}
    ranked = sorted(edges.values(), key=lambda edge: order[edge["relation"]])
    return files, dict(nodes=list(nodes.values()), edges=ranked), sorted(unresolved)


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--out", type=Path, default=REPO / "graphify-out")
    out = parser.parse_args().out
    out.mkdir(parents=True, exist_ok=True)

    files, extraction, unresolved = extract()
    graph = build_from_json(extraction, directed=True, root=REPO, dedup=False)
    communities = cluster(graph)
    labels = label_communities_by_hub(graph, communities)
    commit = subprocess.run(["git", "rev-parse", "HEAD"], cwd=REPO, text=True,
                            capture_output=True, check=True).stdout.strip()
    to_json(graph, communities, str(out / "graph.json"), force=True,
            built_at_commit=commit, community_labels=labels)
    to_html(graph, communities, str(out / "graph.html"), community_labels=labels)
    words = sum(len(p.read_text(encoding="utf-8-sig").split()) for p in files)
    report = generate(graph, communities, score_all(graph, communities), labels,
                      god_nodes(graph), surprising_connections(graph, communities),
                      dict(total_files=len(files), total_words=words), dict(input=0, output=0),
                      str(REPO), suggest_questions(graph, communities, labels),
                      built_at_commit=commit)
    (out / "GRAPH_REPORT.md").write_text(report, encoding="utf-8")

    print(f"{len(files)} files, {graph.number_of_nodes()} nodes, "
          f"{graph.number_of_edges()} edges, {len(communities)} communities -> {out}")
    for entry in unresolved:
        print(f"unknown function: {entry}")


if __name__ == "__main__":
    main()
