"""Build the bCad subset of the existing static dispatcher and embed its fonts."""
import re
import sys
from pathlib import Path


def cad_modules(output):
    # Keep module IDs: generated Run procedures refer to the original slot numbers.
    static = Path('runtime/static')
    names = (static / 'exstaticuses.inc').read_text().split(',')
    units = {int(re.match(r'ExAot(\d+)_', name.strip())[1]): name.strip()
             for name in names if name.strip()}
    sources = {path.stem: path for path in Path('src').rglob('exaot*_*.pas')}
    # Prepare in excpu.inc also pulls these console drivers in implicitly.
    roots = ('bcad', 'SIOqqBUS', 'TT2ANSI', 'Keyboard', 'Terminal')
    pending = [next(i for i, unit in units.items() if unit == f'ExAot{i}_{root}')
               for root in roots]
    used = set()
    while pending:
        index = pending.pop()
        if index in used:
            continue
        used.add(index)
        source = sources[units[index].lower()].read_text()
        pending.extend(map(int, re.findall(r'Imports\[\d+\]\.Target := (\d+);', source)))

    (output / 'exstaticuses.inc').write_text(''.join(f'  {units[n]},\n' for n in sorted(used)))
    dispatcher = (static / 'exstatic.inc').read_text()
    # Drop unused initializers and complete case arms including nested CAD handlers.
    lines = []
    keep = True
    for line in dispatcher.splitlines(keepends=True):
        match = re.match(r'^    Init(\d+)\(', line)
        if match and int(match[1]) not in used:
            continue
        arm = re.match(r'^      (\d+): ', line)
        if arm:
            keep = int(arm[1]) in used
        elif line.startswith('    else Trap('):
            keep = True
        if keep:
            lines.append(line)
    (output / 'exstatic.inc').write_text(''.join(lines))


def fonts(output):
    cad = Path('../src/users/bCad')
    with (output / 'rpicadfonts.inc').open('w') as stream:
        for name in ('PM.fnt', 'bcPM.fnt', 'bcDesk1.fnt', 'bcDesk2.fnt', 'bcSpec.fnt', 'bcMain.plf'):
            folder = Path('../src/sys/graph') if name == 'PM.fnt' else cad
            data = (folder / name.lower()).read_bytes()
            stream.write(f"  InstallFont('{name}',[\n")
            for offset in range(0, len(data), 32):
                if offset:
                    stream.write(',\n')
                stream.write('    ' + ','.join(map(str, data[offset:offset+32])))
            stream.write(']);\n')


if __name__ == '__main__':
    directory = Path(sys.argv[1])
    directory.mkdir(parents=True, exist_ok=True)
    cad_modules(directory)
    fonts(directory)
