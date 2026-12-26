"""Verify the osLoader audit against the nested procedures, API and Pascal source."""
from pathlib import Path
import re

root = Path(__file__).resolve().parents[1]
original = root.parent / 'src/sys/os'
unit = (root / 'src/sys/os/osLoader.pas').read_text()
report = (root / 'OSLOADER-AUDIT.md').read_text()
exports = re.findall(r'^PROCEDURE (\w+)', (original / 'osLoader.d').read_text(), re.M)
public = unit.split('  TLoader = class', 1)[1].split('  public', 1)[1].split('  end;', 1)[0]
for name in exports:
    if not re.search(rf'(?:procedure|function) {name}\(', public, re.I):
        raise SystemExit(f'Missing TLoader public method {name}')
    if not re.search(rf'^(?:procedure|function) TLoader\.{name}\(', unit, re.M | re.I):
        raise SystemExit(f'Missing TLoader implementation {name}')

procedures = []
scope = []
for line, text in enumerate((original / 'osLoader.m').read_text().splitlines(), 1):
    match = re.match(r'^( *)PROCEDURE (\w+)', text)
    if match:
        indent, name = match.groups()
        scope[len(indent)//2:] = [name]
        procedures.append(('.'.join(scope), str(line), 'API' if name in exports else '—'))

links = re.findall(r'^\| \[`([\w.]+)`\]\(\.\./src/sys/os/osLoader.m#L(\d+)\) '
                   r'\| (API|—) \| \[`([^`]+)`\]\(src/sys/os/osLoader.pas#L(\d+)\) \| .+ \|$', report, re.M)
if (not exports or not procedures or [row[:3] for row in links] != procedures or
        set(exports) != {name for name, _, api in procedures if api == 'API'}):
    raise SystemExit('Check osLoader audit names, source lines, scopes and API markers')
lines = unit.splitlines()
for name, _, _, target, line in links:
    if not 1 <= int(line) <= len(lines) or target not in lines[int(line)-1]:
        raise SystemExit(f'{name}: stale Pascal link to {target} on line {line}')
print(f'osLoader: {len(procedures)} procedures, {len(exports)} public methods, source links OK')
