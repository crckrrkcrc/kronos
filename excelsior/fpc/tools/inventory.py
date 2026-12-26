"""Static inventory for the stock VM build and a read-only XD1 reference."""
from collections import defaultdict
from hashlib import sha256
import json
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
SYS = ROOT.parent / 'src/sys'
BUILD = ROOT / 'build'
sys.path.insert(0, str(ROOT.parents[1] / 'tools'))
import mkxd


def sources():
    for stage in ('comp', 'def'):
        for line in (SYS / (stage + '.sh')).read_text().splitlines():
            folder = line.split('/' + stage)[0].strip()
            if not folder:
                continue
            folder = 'drvvm' if folder == 'drvVM' else folder
            script = SYS / folder / (stage + '.@')
            for cmd in script.read_text().splitlines():
                args = cmd.partition('}')[2].split()
                if not args:
                    continue
                if Path(args[0]).name != 'mx':
                    raise ValueError(cmd)
                for name in args[1:]:
                    if not name.startswith('$'):
                        yield script.parent / (name if name.endswith('.d') else name + '.m')


def strip_text(text):
    # Keep line numbers and handle nested Modula comments.
    token = re.compile(r'''\(\*|\*\)|--[^\n]*|'[^'\n]*'|"[^"\n]*"''')
    comment = re.compile(r'\(\*|\*\)')
    parts, pos, depth = [], 0, 0
    while match := (comment if depth else token).search(text, pos):
        chunk = text[pos:match.start()]
        parts.append('\n' * chunk.count('\n') if depth else chunk)
        parts.append(' ')
        depth += int(match[0] == '(*') - int(match[0] == '*)')
        pos = match.end()
    if depth:
        raise ValueError('unbalanced comment')
    return ''.join(parts) + text[pos:]


def inspect(path):
    raw = path.read_bytes()
    # Some files contain free-form documentation after END name.
    source = raw.decode('utf8').replace('\x1e', '\n')
    text = strip_text(re.split(r'(?m)^END\s+' + re.escape(path.stem) + r'\.', source, maxsplit=1)[0])
    header = re.search(r'\bMODULE\s+(\w+)[^;]*;', text)
    if not header:
        raise ValueError(path)
    pos = header.end()
    imports = set()
    # Only the module header imports external modules. Nested modules import locals.
    while m := re.compile(r'\s*(?:FROM\s+(\w+)\s+)?IMPORT\s+([^;]+);').match(text, pos):
        if m[1]:
            imports.add(m[1])
        else:
            imports.update(item.split(':')[-1].strip() for item in m[2].split(','))
        pos = m.end()
    code = [{'line': text.count('\n', 0, m.start()) + 1, 'procedure': m[2],
             'body': ' '.join(m[1].split())}
            for m in re.finditer(r'\bCODE\b(.*?)\bEND\s+(\w+)', text, re.S)]
    return dict(module=header[1], imports=sorted(imports), code=code,
                sha256=sha256(raw).hexdigest())


def closure(graph, roots):
    todo, seen = list(roots), set()
    while todo:
        name = todo.pop()
        if name not in seen:
            seen.add(name)
            todo.extend(graph.get(name, ()))
    return seen


def inventory():
    requests = list(sources())
    paths = set(requests)
    missing = sorted(str(p.relative_to(SYS)) for p in paths if not p.exists())
    # These interface scripts are separate from the top-level def.sh.
    paths.update(SYS.glob('util/*/*.d'))
    files = {str(p.relative_to(SYS)): inspect(p) for p in sorted(paths) if p.exists()}
    graph = defaultdict(set)
    for file in files.values():
        graph[file['module']].update(file['imports'])
    spellings = defaultdict(list)
    for module in graph:
        spellings[module.casefold()].append(module)
    collisions = sorted(sorted(v) for v in spellings.values() if len(v) > 1)
    for deps in graph.values():
        deps.discard('SYSTEM')
    reach = {n: closure(graph, [n]) for n in graph}
    cycles = {tuple(sorted(m for m in reach[n] if n in reach.get(m, ()))) for n in graph}
    roots = ['system', 'TT2ANSI', 'XD', 'shell', 'login', 'ls', 'cat']
    selected = sorted(closure(graph, roots))
    lines = ['digraph Excelsior {']
    for name, deps in sorted(graph.items()):
        lines.append(f'  "{name}";')
        lines.extend(f'  "{name}" -> "{dep}";' for dep in sorted(deps))
    (BUILD / 'imports.dot').write_text('\n'.join(lines + ['}']) + '\n')
    return dict(files=files, missing=missing, roots=roots, selected=selected,
                case_collisions=collisions,
                repeated=sorted(str(p.relative_to(SYS)) for p in paths if requests.count(p) > 1),
                cycles=sorted(c for c in cycles if len(c) > 1),
                unresolved=sorted(set.union(*graph.values()) - graph.keys()))


def snapshot():
    disks = ROOT.parent / 'xd'
    hashes = {p.name: sha256(p.read_bytes()).hexdigest() for p in sorted(disks.glob('*.dsk'))}
    volume = mkxd.Volume.load(disks / 'xd1.dsk')
    entries = {}

    def walk(number, prefix):
        for name, index, kind in volume.read_dir(volume.inode(number)):
            if name == '..':
                continue
            path = prefix + '/' + name
            if kind & mkxd.D_DIR:
                entries[path] = dict(type='directory')
                walk(index, path)
            elif kind & mkxd.D_FILE:
                ino = volume.inode(index)
                data = volume.read_file(ino)
                if len(data) != ino.eof:
                    raise ValueError(path)
                entries[path] = dict(type='file', size=len(data), sha256=sha256(data).hexdigest())
            else:
                entries[path] = dict(type='escape', inode=index)
    walk(0, '')
    return dict(disks=hashes, entries=entries)


if __name__ == '__main__':
    BUILD.mkdir(exist_ok=True)
    report, xd = inventory(), snapshot()
    for name, obj in [('inventory', report), ('xd1', xd)]:
        (BUILD / (name + '.json')).write_text(json.dumps(obj, indent=2, sort_keys=True) + '\n')
    modules = [f for p, f in report['files'].items() if p.endswith('.m')]
    print(len(modules), 'implementations,', len(report['selected']), 'in static closure')
    print(sum(bool(f['code']) for f in modules), 'modules with CODE,',
          sum(len(f['code']) for f in modules), 'blocks')
    print(sum(len(f['code']) for f in modules if f['module'] in report['selected']),
          'CODE blocks in static closure')
    for key in ('missing', 'unresolved', 'cycles', 'case_collisions'):
        print(key, report[key])
    print('XD1:', len(xd['entries']), 'entries')
