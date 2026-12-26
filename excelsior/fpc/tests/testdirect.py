"""Check saved procedure units against the bootstrap MX objects."""
from pathlib import Path
import re
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1]/'tools'))
from unittest.mock import patch
from legacy_links import link, SLOTS
from aot_sources import OBJECTS, ROOT
from native_status import dispatch_cases
from inventory import sources


def check(directory):
    stock = set(sources())
    units = {}
    for folder in ('src','tests'):
        for path in (ROOT/folder).rglob('exaot*.pas'):
            index = int(re.match(r'exaot(\d+)_',path.name)[1])
            if index in units:
                raise AssertionError(f'Duplicate unit {index}')
            units[index] = path
    cases = dispatch_cases()
    if set(units) != set(range(len(cases))):
        raise AssertionError('Missing or unexpected static units')
    owners = {}
    aliases = blocks = instructions = routines = 0
    modules,ids,services = link(directory)
    assert not any(m.missing for m in modules.values()), 'unresolved static imports'
    dispatcher = (ROOT/'runtime/static/exstatic.inc').read_text()
    assert f'LegacyBase := {len(modules)};' in dispatcher
    assert f'SetLength(Modules,{len(ids)});' in dispatcher
    for name,index in services.items():
        assert f"Modules[{index}].Name := '@{name}';" in dispatcher
    # Simulate a runtime without the archival terminal procedures.
    with patch.dict(SLOTS, Terminal=set()):
        unavailable,_,_ = link(directory)
    blocked = [m for m in unavailable.values() if 'Terminal' in m.missing]
    assert blocked and any(all(n!='Terminal' for _,n in m.imports) for m in blocked), \
        'unsupported terminal calls must block indirect clients too'
    for i, (key, (_, src)) in enumerate(OBJECTS.items()):
        handler = cases[i][1]
        unit = units[i].read_text()
        module = modules[key]
        targets = [int(t) for t in re.findall(r'Imports\[\d+\].Target := (-?\d+);',unit)]
        if targets != [ids.get(ref,-1) for ref in reversed(module.imports)]:
            raise AssertionError(f'{src}: incorrect import targets')
        missing = re.findall(r"^    Missing := '([^']+)';$", unit, re.M)
        expected = [', '.join(sorted(module.missing))] if module.missing else []
        if missing != expected:
            raise AssertionError(f'{src}: incorrect startup guard for external imports')
        if handler.startswith('Native'):
            continue
        if handler != f'Run{i}(PC, Direct)':
            raise AssertionError(f'{src}: missing direct dispatch')
        if re.search(r'\b(K_\w+|TStaticOps|Module\d+)\b', unit, re.I):
            raise AssertionError(f'{src}: opcode adapter in procedure unit')
        alias = re.search(r'^  Run(\d+)\(PC, D\);$', unit, re.M)
        if alias:
            owner = owners[int(alias[1])]
            if src in stock or module.code != owner.code or module.labels != owner.labels:
                raise AssertionError(f'{src}: incompatible shared body')
            aliases += 1
            continue
        owners[i] = module
        labels = re.findall(r'^  B(\d+):$', unit, re.M)
        routes = re.findall(r'^      (\d+): goto B\1;$', unit, re.M)
        if list(map(int, labels)) != sorted(module.labels) or labels != routes:
            raise AssertionError(f'{src}: missing or duplicated continuation')
        entries = {pc: n for n, pc in enumerate(module.entries)}
        names = re.findall(r'^  procedure Routine(\d+);$', unit, re.M)
        if sorted(map(int, names)) != sorted(entries.values()):
            raise AssertionError(f'{src}: procedure table mismatch')
        blocks += len(labels)
        routines += len(names)
        instructions += len(module.ops)
    if len(owners)+aliases != 658:
        raise AssertionError('Unexpected set of translated modules')
    print(f'{len(owners)} MX modules, {aliases} shared bodies, {routines} procedures, '
          f'{blocks} continuations, {instructions} instructions OK')


if __name__ == '__main__':
    check(Path(sys.argv[1]))
