"""Rebuild the full static closure with the generated Pascal compiler."""
from pathlib import Path
from teststaticprobe import probe
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'tools'))
from aot_sources import build, OBJECTS, BATCHES, ARCHIVE
from aot import read
from inventory import strip_text

folder=Path(sys.argv[1]).resolve()
binary=Path(sys.argv[2]).resolve() if len(sys.argv)>2 else folder/'bin/exshell'
modules=read(folder)
# Check the external list independently, walking edges from each archive
# entry. Missing legacy definitions must not silently use XD namesakes.
for key,m in modules.items():
    if key[0] not in ARCHIVE:
        if m.missing:
            sys.exit(f'External imports in core module {key}')
        continue
    seen, pending, missing = set(), [key], set()
    while pending:
        current = pending.pop()
        if current in seen:
            continue
        seen.add(current)
        if current not in modules:
            missing.add(current[1])
            continue
        for group,dep in modules[current].imports:
            scope = current[0]
            if scope in ARCHIVE and dep+'.d' in BATCHES[scope] and scope != group:
                sys.exit(f'Local interface escaped {scope}: {dep}')
            pending.append((group,dep))
    if m.missing != missing:
        sys.exit(f'Wrong external dependencies for {key}')
    generated = (folder/f'static_{m.file}.inc').read_text()
    if missing and f"Missing := '{', '.join(sorted(missing))}';" not in generated:
        sys.exit(f'No startup guard for {key}')

probe(binary)
rebuilt=folder/'rebuilt'
build(rebuilt,binary,'mx.pas')
second=read(rebuilt)
for name,m in modules.items():
    filename=m.file+'.cod'
    a=(folder/filename).read_bytes()
    b=(rebuilt/filename).read_bytes()
    # Only locally generated interfaces carry fresh dates. Keep all XD
    # stamps intact and check both graphs before normalizing local stamps.
    def stable(data):
        data=bytearray(data)
        data[8:12]=bytes(4)
        scope,unit=name
        path=OBJECTS[name][1]
        # Programs have a fresh stamp even when the host resolves chain.d
        # to an unrelated Chain.d on a case-insensitive filesystem.
        if unit+'.d' in BATCHES[scope] or strip_text(path.read_text()).lstrip().startswith('MODULE '):
            data[4:8]=bytes(4)
        pos=64+len(m.pool)+len(m.code)+8*len(m.multi)
        for group,dependency in reversed(m.imports):
            if dependency+'.d' in BATCHES[group]:
                data[pos:pos+4]=bytes(4)
            pos=(data.index(0,pos+4)+4)&~3
        return data
    if m.imports!=second[name].imports or stable(a)!=stable(b):
        sys.exit(f'Compilation differs for {name}')
print(f'Static editor and bitmap probe OK, {len(modules)} objects match the bootstrap compiler')
