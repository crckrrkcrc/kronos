"""Count remaining Kronos blocks using the saved dispatcher and the stock build."""
import argparse
from collections import Counter
import csv
import re

from aot_sources import OBJECTS, ROOT, SYS
from inventory import sources


def dispatch_cases():
    dispatcher = (ROOT/'runtime/static/exstatic.inc').read_text()
    # BCAD overrides individual procedure entries. Count the module by
    # its fallback handler.
    dispatcher = re.sub(
        r'^      (\d+): case PC of\n(?:        \d+: NativeCAD\(\w+\);\n)+'
        r'      else (Run\d+\(PC, Direct\)); end;$',
        r'      \1: \2;', dispatcher, flags=re.M)
    cases = re.findall(r'^      (\d+): (Module\d+\(PC, Ops\)|Run\d+\(PC, Direct\)|Native\w+(?:\(\w+\))?);$',
                       dispatcher, re.M)
    if [int(n) for n, _ in cases] != list(range(len(OBJECTS))):
        raise SystemExit('Incomplete or out-of-order static dispatcher')
    return cases


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--list-stock', action='store_true', help='List remaining stock sources')
    parser.add_argument('--list-direct', action='store_true', help='List translated stock procedures by source')
    parser.add_argument('--list-remaining', action='store_true',
                        help='List every source with a Kronos block handler and its index status')
    parser.add_argument('--list-external', action='store_true',
                        help='List source paths and unresolved imports recorded in the selected Pascal units')
    args = parser.parse_args()
    cases = dispatch_cases()
    with (ROOT/'src/INDEX.csv').open() as stream:
        rows = csv.reader(stream)
        next(rows)
        status, external = {}, {}
        for path, target, kind in rows:
            source = ROOT.parent/path
            if source in status or not (ROOT/target).is_file():
                raise SystemExit(f'Duplicate source or missing Pascal file: {path} -> {target}')
            status[source] = kind
            if kind == 'external':
                match = re.search(r"^    Missing := '([^']+)';$", (ROOT/target).read_text(), re.M)
                if not match:
                    raise SystemExit(f'Missing external dependency list: {target}')
                external[source] = match[1]
    originals = set(SYS.parent.rglob('*.m'))
    if originals != status.keys():
        raise SystemExit(f'Index differs from Modula sources: {sorted(originals ^ status.keys())}')
    stock = {p for p in sources() if p.suffix == '.m'}
    remaining, direct, bound = set(), set(), set()
    objects = tests = definitions = translated = 0
    for (index, handler), (_, path) in zip(cases, OBJECTS.values()):
        if handler.startswith('Native'):
            definitions += handler == 'NativeDefinition'
            bound.add(path)
            continue
        if handler.startswith('Run'):
            if handler != f'Run{index}(PC, Direct)':
                raise SystemExit(f'Unexpected direct dispatch for {index}')
            direct.add(path)
            translated += 1
            continue
        if handler != f'Module{index}(PC, Ops)':
            raise SystemExit(f'Unexpected dispatch for {index}')
        objects += 1
        if SYS.parent in path.parents:
            remaining.add(path)
        else:
            tests += 1
    pending = stock & remaining
    # Multiple object versions may share a source. Keep unresolved imports
    # and the preferred handwritten inCmd units visible in the source index.
    indexed = {p for p in direct if p in status and status[p]!='native'}
    if indexed != {p for p, kind in status.items() if kind in ('direct','external')}:
        raise SystemExit('Direct units do not match src/INDEX.csv')
    print(f'Процедуры Pascal из MX: {translated} объектов, из них штатных путей {len(stock & direct)}')
    print(f'Штатных путей с адаптерами: {len(stock & bound)}, вне диспетчера: {len(stock - direct - remaining - bound)}')
    print(f'Статические объекты с командами Kronos: {objects} из {len(cases)}')
    print(f'Исходных путей: {len(remaining)}, повторов: {objects-tests-len(remaining)}, тестов: {tests}')
    print(f'Пустых инициализаторов на Pascal: {definitions}')
    print(f'Штатная сборка: осталось {len(pending)} из {len(stock)}')
    print(f'Всё дерево: {len(status)} исходников .m с файлами Pascal, '
          f'из них {len(remaining)} с обработчиками команд Kronos')
    print(f'Уникальных исходников с процедурами MX: {len(direct & originals)}, '
          f'из них с внешними зависимостями: {len(external)}')
    for title, paths in [('Каталоги', (p.relative_to(SYS.parent).parts[0] for p in remaining)),
                         ('Статусы индекса', (status[p] for p in remaining))]:
        if remaining:
            print(title + ': ' + ', '.join(f'{key} {n}' for key, n in sorted(Counter(paths).items())))
    if args.list_external:
        for path, missing in sorted(external.items()):
            print(path.relative_to(ROOT.parent), missing, sep='\t')
    if args.list_remaining:
        for path in sorted(remaining):
            print(path.relative_to(ROOT.parent), status[path], sep='\t')
    if args.list_direct:
        for path in sorted(stock & direct):
            print(path.relative_to(ROOT.parent))
    if args.list_stock:
        for path in sorted(pending):
            print(path.relative_to(ROOT.parent))


if __name__ == '__main__':
    main()
