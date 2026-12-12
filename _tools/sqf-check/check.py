import argparse
import glob
import os
import re
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..', 'Missionframework'))
DEFINE = re.compile(r'^[ \t]*#define[ \t]+(\w+)(\(([^)]*)\))?', re.M)
INCLUDE = re.compile(r'^[ \t]*#include[ \t]+"([^"]+)"', re.M)
PREFIXES = ('CBA_', 'BIS_', 'KPLIB_', 'STR_', 'ACE_', 'TFAR_', 'IDC_', 'IDD_', 'UI_', 'DIK_', 'GRAD_', 'KP_', 'LAMBS_', 'ACRE_')
PAIRS = {')': '(', ']': '[', '}': '{'}


def strip_comments(text):
    text = re.sub(r'/\*.*?\*/', lambda m: '\n' * m.group(0).count('\n'), text, flags=re.S)
    return re.sub(r'//[^\n]*', '', text)


def blank_strings(text):
    return re.sub(r'"(?:[^"]|"")*"|\'(?:[^\']|\'\')*\'', lambda m: '"' + ' ' * (len(m.group(0)) - 2) + '"', text)


def read(path):
    with open(path, encoding='utf-8', errors='replace') as handle:
        return handle.read()


def collect_macros(path, seen=None):
    seen = seen if seen is not None else set()
    path = os.path.normpath(path)
    if path in seen or not os.path.isfile(path):
        return {}
    seen.add(path)
    text = strip_comments(read(path))
    macros = {}
    for include in INCLUDE.findall(text):
        target = os.path.join(os.path.dirname(path), include.replace('\\', os.sep))
        macros.update(collect_macros(target, seen))
    for name, has_args, args in DEFINE.findall(text):
        macros[name] = len([a for a in args.split(',') if a.strip()]) if has_args else None
    return macros


def split_arguments(text, start):
    depth = 0
    square = 0
    args = ['']
    hidden = False
    i = start
    while i < len(text):
        c = text[i]
        if c == '(':
            depth += 1
            if depth == 1:
                i += 1
                continue
        elif c == ')':
            depth -= 1
            if depth == 0:
                return args, hidden, i
        elif c in '[{':
            square += 1
        elif c in ']}':
            square -= 1
        elif c == ',' and depth >= 1:
            if square > 0 or depth > 1:
                hidden = True
            args.append('')
            i += 1
            continue
        args[-1] += c
        i += 1
    return args, hidden, i


def line_of(text, index):
    return text.count('\n', 0, index) + 1


def check_macro_calls(path, body, macros, report):
    for name, arity in macros.items():
        if arity is None:
            continue
        for match in re.finditer(r'(?<![\w#])' + name + r'[ \t]*(?=\()', body):
            args, hidden, _ = split_arguments(body, match.end())
            if len(args) != arity or hidden:
                report(path, line_of(body, match.start()), 'MACRO_COMMA',
                       f'{name} takes {arity} argument(s) but the preprocessor sees {len(args)}: '
                       'the preprocessor splits on every comma, even inside (), [] or {}, so assign the value to a local variable first')


def check_brackets(path, body, report):
    stack = []
    for i, c in enumerate(body):
        if c in '([{':
            stack.append((c, i))
        elif c in ')]}':
            if not stack or stack.pop()[0] != PAIRS[c]:
                report(path, line_of(body, i), 'BRACKET', f'unmatched {c}')
                return
    if stack:
        report(path, line_of(body, stack[-1][1]), 'BRACKET', f'unclosed {stack[-1][0]}')


def registered_functions():
    names = set()
    for cfg in glob.glob(os.path.join(ROOT, '**', 'CfgFunctions.hpp'), recursive=True):
        names.update('KPLIB_fnc_' + m for m in re.findall(r'class (\w+)\s*\{', read(cfg)))
    return names


def main():
    parser = argparse.ArgumentParser(description='Static checks for Liberation SQF files.')
    parser.add_argument('files', nargs='*', help='SQF files to check, defaults to every module function')
    parser.add_argument('--whitespace', action='store_true', help='also report trailing whitespace')
    options = parser.parse_args()
    files = options.files or glob.glob(os.path.join(ROOT, 'modules', '*', 'fnc', '*.sqf'))
    functions = registered_functions()
    problems = []

    def report(path, line, kind, message):
        problems.append(f'{os.path.relpath(path, os.path.dirname(ROOT))}:{line}: {kind} {message}')

    for path in files:
        raw = read(path)
        body = blank_strings(strip_comments(raw))
        macros = {}
        for include in INCLUDE.findall(strip_comments(raw)):
            macros.update(collect_macros(os.path.join(os.path.dirname(path), include.replace('\\', os.sep))))
        for name, has_args, args in DEFINE.findall(body):
            macros[name] = len([a for a in args.split(',') if a.strip()]) if has_args else None
        check_brackets(path, body, report)
        check_macro_calls(path, body, macros, report)
        for match in re.finditer(r'KPLIB_fnc_\w+', body):
            if match.group(0) not in functions:
                report(path, line_of(body, match.start()), 'UNDEFINED_FUNCTION', match.group(0))
        name = 'KPLIB_fnc_' + os.path.basename(path)[3:-4]
        if os.sep + 'fnc' + os.sep in path and name not in functions:
            report(path, 1, 'UNREGISTERED', name)
        for match in re.finditer(r'\b[A-Z][A-Z0-9]*_[A-Z0-9_]+\b', body):
            if match.group(0) not in macros and not match.group(0).startswith(PREFIXES):
                report(path, line_of(body, match.start()), 'UNDEFINED_MACRO', match.group(0))
        for number, line in enumerate(raw.split('\n') if options.whitespace else [], 1):
            if line.rstrip('\r') != line.rstrip('\r').rstrip(' \t'):
                report(path, number, 'TRAILING_WHITESPACE', '')

    for problem in problems:
        print(problem)
    print(f'{len(files)} file(s) checked, {len(problems)} problem(s)')
    return 1 if problems else 0


if __name__ == '__main__':
    sys.exit(main())
