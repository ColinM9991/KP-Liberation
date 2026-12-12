# graphify for SQF

[graphify](https://github.com/Graphify-Labs/graphify) builds a graph of a codebase that people and AI agents can query. It has no SQF support, so `build_sqf_graph.py` reads the mission files itself and passes the result to graphify. It runs locally and needs no API key.

## Setup

Python 3.10 or newer, then:

```
pip install graphifyy==0.9.105
```

The script uses graphify's Python functions, so check that it still runs after upgrading graphify.

## Build the graph

```
python _tools/graphify/build_sqf_graph.py
```

This writes `graph.json`, `graph.html` and `GRAPH_REPORT.md` to `graphify-out/` in the repository root. The folder is ignored by git and is outside the mission folder. Run the script again after changing code. It also lists calls to `KPLIB_fnc_*` functions that have no file.

Do not run `graphify update`, `graphify extract`, `graphify watch` or a full `/graphify` build here. They skip `.sqf` files and can replace the graph with one that has no SQF in it.

## Query it

```
graphify explain KPLIB_campaign_event_sectorCaptured
graphify affected KPLIB_fnc_resources_getFobResources
graphify path KPLIB_fnc_build_handleKeys KPLIB_resources_event_storageChanged
graphify query "what happens when a sector is captured"
```

## Claude Code hooks

`graphify install --project --platform claude` created the graphify files in `.claude/` and the graphify section that is now in `AGENTS.md`. The hooks remind Claude to query the graph before it searches. They call `graphify` by name, so it has to be on the `PATH`.

Running that command again adds graphify's own section to `CLAUDE.md`, which says to run `graphify update .`. Remove that section afterwards. `CLAUDE.md` should only import `AGENTS.md`.

The hooks do not react when a `.sqf` file is opened directly, because graphify does not count it as source code. They do react to searches.

## What is in it

Nodes are functions, other `.sqf`, `.hpp` and `.ext` files, and `KPLIB_<module>_event_<name>` events.

| Edge | Meaning |
| --- | --- |
| `calls` | The function is used with `call` or `spawn` |
| `references` | The function or event is named in any other way, for example passed as a value |
| `raises` | The event is sent with a CBA event function |
| `handled_by` | The event has a CBA handler registered in that function |
| `includes` | `#include` |

Limits:

- An event name that is passed through a variable or a list appears as `references`, not `raises` or `handled_by`.
- Function names built at runtime are not found.
- Object variables, module state, CBA settings and stringtable keys are not in the graph.
