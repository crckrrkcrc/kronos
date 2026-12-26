"""Verify inventory, API coverage and source links of the filesystem audit."""
from collections import Counter
from pathlib import Path
import re

root = Path(__file__).resolve().parents[1]
src = root / 'src/sys/os'
report = (root / 'OSFILES-AUDIT.md').read_text()


def inventory(path):
    # Both modules indent nested procedures by at least two spaces.
    # Preserve newlines and ignore obsolete implementations in nested comments.
    depth = 0
    for number, line in enumerate(path.read_text().splitlines(), 1):
        code = ''
        i = 0
        while i < len(line):
            token = line[i:i+2]
            if token == '(*':
                depth += 1
                i += 2
            elif depth and token == '*)':
                depth -= 1
                i += 2
            elif depth:
                i += 1
            elif token == '--':
                break
            elif line[i] in ('"', "'"):
                i = line.index(line[i], i+1) + 1
            else:
                code += line[i]
                i += 1
        decl = re.match(r'^(\s*)PROCEDURE\s+(\w+)', code)
        if decl and 'FORWARD' not in code:
            indent, name = decl.groups()
            if not indent:
                parent = name
            yield number, parent+'.'+name if indent else name
    if depth:
        raise SystemExit(f'{path}: unterminated comment')


def public_methods(module, cls):
    unit = (src / (module+'.pas')).read_text()
    body = unit.rsplit('  '+cls+' = class', 1)[1].split('  end;', 1)[0]
    return set(re.findall(r'(?:procedure|function) (\w+)', body.split('  public', 1)[1]))


base = public_methods('osFileSystem', 'TFileSystem')
files = public_methods('osFiles', 'TFiles') | base
if re.search(r'^function copy_fname\b', (src/'osFiles.pas').read_text().split('implementation')[0], re.M):
    files.add('copy_fname')

for module, methods in [('osFiles', files), ('osFileSystem', base)]:
    path = root.parent / 'src/sys/os' / module
    original = list(inventory(path.with_suffix('.m')))
    exports = {name for _, name in inventory(path.with_suffix('.d'))}
    missing = {name for name in exports if ('create_file' if name == 'create' else name) not in methods}
    if missing:
        raise SystemExit(f'{module}: missing public methods {missing}')
    rows = re.findall(r'^\| \[`([\w.]+)`\]\(\.\./src/sys/os/'+module+
                      r'\.m#L(\d+)\) \| (да|—) \| ([САРВН]) \| ([^|]+) \| .+ \|$', report, re.M)
    if not original or [(int(n), name) for name, n, *_ in rows] != original:
        raise SystemExit(f'{module}: check audit names, order and Modula-2 links')
    if {name for name, _, api, *_ in rows if api == 'да'} != exports:
        raise SystemExit(f'{module}: incorrect API markers')
    for name, _, _, status, target in rows:
        if target == '—' and status == 'Н':
            continue
        link = re.fullmatch(r'\[`([\w.]+)`\]\(src/sys/os/([\w.]+)#L(\d+)\)', target)
        if not link:
            raise SystemExit(f'{module}.{name}: missing Pascal link')
        method, filename, n = link.groups()
        lines = (src/filename).read_text().splitlines()
        if not 1 <= int(n) <= len(lines) or not re.match(
                r'^\s*(?:function|procedure|constructor|destructor) '+re.escape(method)+r'\b',
                lines[int(n)-1], re.I):
            raise SystemExit(f'{module}.{name}: stale link to {target}')
    counts = Counter(row[3] for row in rows)
    totals = [module, len(rows), len(exports), *(counts[key] for key in 'САВРН')]
    if '| '+' | '.join(map(str, totals))+' |' not in report:
        raise SystemExit(f'{module}: update totals {totals}')
    print(f'{module}: {len(rows)} procedures, {len(exports)} public names, source links OK')
