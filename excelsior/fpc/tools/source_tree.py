"""Compare the saved Pascal tree with an independent migration build.

Writing is explicit. Native units are never generated or overwritten.
"""
import argparse
import csv
from io import StringIO
from pathlib import Path
from aot_sources import OBJECTS, ROOT, SYS, RECOVERED
from port_batch import NATIVE
from static_units import split_modules


def snapshot(build):
    static = {}
    used = set()
    for stem, source in OBJECTS.values():
        if SYS.parent in source.parents:
            target = source.relative_to(ROOT.parent)
        else:
            target = Path('tests') / source.name
        if target in used:
            target = target.with_suffix('.'+stem.split('_')[0]+source.suffix)
        used.add(target)
        key = 'static_'+stem+'.inc'
        static[key] = target
    files = split_modules(build, static)
    recovered = {OBJECTS[group,name][1]:static['static_'+OBJECTS[group,name][0]+'.inc']
                 for group,names in RECOVERED.items() for name in names}

    manual = {p.relative_to(ROOT) for p in NATIVE.values()}
    manual.update([Path('src/sys/pure/exascii.pas'), Path('src/sys/api/exsorts.pas')])
    # These archive copies have identical sources. Keep a single handwritten
    # unit, and let FPC compile it from each historical directory.
    game = Path('src/users/leo/game/xonix.pas')
    manual.add(game)
    copies = {Path('src/users')/d/'xonix.m' for d in ('leo/game','leo/games','misc/games')}
    sources = set()
    index = StringIO()
    table = csv.writer(index, lineterminator='\n')
    table.writerow(['Modula-2 (excelsior)', 'Pascal (excelsior/fpc)', 'status'])
    with (build/'report.csv').open(encoding='utf-8-sig') as stream:
        for row in csv.DictReader(stream):
            src = Path('src')/row['source']
            original = ROOT.parent/src
            if original in sources:
                raise ValueError(f'Duplicate input {src}')
            sources.add(original)
            status = row['status']
            artifact = build/row['output or first diagnostic']
            if original in recovered:
                target = recovered[original]
                status = 'external' if '    Missing := ' in files[target] else 'direct'
            elif src in copies:
                if original.read_bytes() != (ROOT.parent/game.with_suffix('.m')).read_bytes():
                    raise ValueError(f'{src}: review divergent Xonix variant')
                status = 'native'
                target = src.with_suffix('.pas')
                if target != game:
                    files[target] = '{$I ../../leo/game/xonix.pas}\n'
            elif status == 'native':
                target = NATIVE[original].relative_to(ROOT)
            elif status in ('static','external'):
                target = static[artifact.name]
                if '    Missing := ' not in files[target] and 'const D: TDirectContext' in files[target]:
                    status = 'direct'
            elif status in ('compiled','imports','archive','fragment','incomplete','suite'):
                code = artifact.read_text()
                target = src.parent/artifact.name
                if status in ('archive','fragment','incomplete','suite'):
                    # In isolated directories variants can use their source names.
                    name = src.stem if src.stem.lower() != 'for' else 'ExFor'
                    target = src.with_name(name+'.pas')
                    code = code.replace('unit '+artifact.stem+';', 'unit '+name+';', 1)
                    extra = artifact.with_name('assembly.txt')
                    if extra.exists():
                        files[src.with_suffix('.code.txt')] = extra.read_text()
                if target in files:
                    raise ValueError(f'Duplicate Pascal path {target}')
                if src.as_posix() not in ('src/sys/pure/ASCII.m', 'src/sys/api/Sorts.m'):
                    files[target] = code
            else:
                raise ValueError(f'{src}: {status}')
            if target not in files and not (ROOT/target).is_file():
                raise FileNotFoundError(target)
            if target.suffix != '.pas':
                raise ValueError(f'{src}: expected a Pascal unit, got {target}')
            table.writerow([src, target, status])
    if sources != set(SYS.parent.rglob('*.m')):
        raise ValueError('Incomplete or stale migration report, run make port-all')
    files[Path('src/INDEX.csv')] = index.getvalue()
    for directory, names in {
        'sys/lib':'expartsterminal.pas expartstskargs.pas expartskeyboard.pas',
        'sys/pure':'expartsstrings.pas',
        'sys/util/major':'session_api.inc session_impl.inc',
        'users/eugene/m86':'incmd_api.inc',
    }.items():
        for name in names.split():
            files[Path('src')/directory/name] = (build/'support'/name).read_text()
    protected = {str(path).casefold() for path in manual}
    for path in files:
        key = str(path).casefold()
        if key in protected:
            raise ValueError(f'Conflicting Pascal path {path}')
        protected.add(key)
    return files


if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('build', type=Path)
    parser.add_argument('--write', action='store_true', help='replace translated sources after reviewing differences')
    args = parser.parse_args()
    changed = []
    files = snapshot(args.build)
    saved = {path.relative_to(ROOT) for directory in ('src', 'tests')
             for path in (ROOT/directory).rglob('exaot*.pas')}
    obsolete = saved - files.keys()
    if obsolete:
        raise SystemExit('Review obsolete static units before updating:\n' +
                         '\n'.join(map(str, sorted(obsolete))))
    for path, text in files.items():
        dest = ROOT/path
        if not dest.is_file() or dest.read_text()!=text:
            changed.append(path)
            if args.write:
                dest.parent.mkdir(parents=True,exist_ok=True)
                dest.write_text(text)
    if changed and not args.write:
        raise SystemExit('Pascal sources differ:\n'+'\n'.join(map(str,changed)))
    print(f'{len(changed)} source differences'+(' written' if args.write else ''))
