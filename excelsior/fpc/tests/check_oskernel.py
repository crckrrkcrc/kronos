"""Check public name coverage only. Runtime probes test behaviour separately."""
from pathlib import Path
import re

root = Path(__file__).resolve().parents[1]
source = root/'src/sys/os'
interface = (root.parent/'src/sys/os/osKernel.d').read_text()
exports = re.findall(r'^PROCEDURE\s+(\w+)', interface, re.M)
aliases = {'create': 'create_task', 'self': 'self_task'}
memory = {'new', 'delete', 'ALLOCATE', 'DEALLOCATE', 'info'}
parts = [source/'osKernel.pas', *source.glob('oskernel_*.inc')]
units = '\n'.join(path.read_text() for path in parts)
missing = []
for name in exports:
    cls = 'TKernelMemory' if name in memory else 'TKernel'
    method = aliases.get(name, name)
    body = rf'^(procedure|function) {cls}\.{method}\b'
    api = units.split(f'  {cls} = class\n' if cls == 'TKernel' else
                      '  TKernelMemory = class(TWordArena)\n', 1)[1]
    public = api.split('  end;', 1)[0].split('  public', 1)[1]
    if not (re.search(body, units, re.I | re.M) and
            re.search(rf'(procedure|function) {method}\b', public, re.I)):
        missing.append(name)
if not exports or missing:
    raise SystemExit(f'osKernel.d: {len(exports)} procedures, missing {missing}')
print(f'osKernel.d: all {len(exports)} procedure names mapped to public Pascal methods')

# osKernel.m has one level of nested procedures and one FORWARD header.
# Check the hand-written audit separately from public method coverage.
original = (root.parent/'src/sys/os/osKernel.m').read_text()
procedures = []
for line in original.splitlines():
    decl = re.match(r'^( *)PROCEDURE\s+(\w+)', line)
    if not decl or 'FORWARD' in line:
        continue
    indent, name = decl.groups()
    if indent:
        name = parent + '.' + name
    else:
        parent = name
    procedures.append(name)

report = (root/'OSKERNEL-AUDIT.md').read_text()
rows = re.findall(r'^\| \[`([\w.]+)`\]\(\.\./src/sys/os/osKernel.m#L\d+\) '
                  r'\| (API|—) \| ([САРН]) \| ([^|]+) \| .+ \|$', report, re.M)
if not procedures or [row[0] for row in rows] != procedures:
    raise SystemExit('OSKERNEL-AUDIT.md: check procedure names, order and nested scopes')
if {name for name, api, *_ in rows if api == 'API'} != set(exports):
    raise SystemExit('OSKERNEL-AUDIT.md: API markers do not match osKernel.d')

for name, _, status, target in rows:
    if status == 'Н' and target == '—':
        continue
    link = re.fullmatch(r'\[`([\w.]+)`\]\(((?:src|platform)/[\w./]+)#L\d+\)', target)
    if not link:
        raise SystemExit(f'{name}: missing Pascal link')
    method, path = link.groups()
    if not re.search(r'^ *(?:procedure|function) ' + re.escape(method) + r'\b',
                     (root/path).read_text(), re.I | re.M):
        raise SystemExit(f'{name}: missing {method} in {path}')

for status in 'САРН':
    group = [row for row in rows if row[2] == status]
    public_count = sum(row[1] == 'API' for row in group)
    if f'| {status} | {len(group)} | {public_count} |' not in report:
        raise SystemExit(f'OSKERNEL-AUDIT.md: update totals for {status}')
print(f'osKernel.m: {len(rows)} procedures in audit, including '
      f'{sum("." in name for name in procedures)} nested')
