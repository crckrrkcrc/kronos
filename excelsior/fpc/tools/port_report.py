"""Refresh PORT-FILES from a complete port-all run and known partial ports."""
import csv
import re
import sys
import subprocess
from pathlib import Path
from collections import Counter

from inventory import ROOT, SYS, sources
from port_batch import LINKED, NATIVE
from mxprogram import Program
from archive_pas import Archive


base = SYS.parent
stock = {p for p in sources() if p.suffix == '.m'}
with open(sys.argv[1], encoding='utf-8-sig') as f:
    results = {base / row['source']: (row['status'], row['output or first diagnostic'])
               for row in csv.DictReader(f)}
allm = sorted(base.rglob('*.m'))
if set(allm) != results.keys() or not stock.issubset(results):
    sys.exit('Incomplete report, run make port-all')

with (Path(sys.argv[1]).parent/'routines/routines.csv').open(encoding='utf-8-sig') as f:
    routine_rows = list(csv.reader(f))[1:]
routine_counts = Counter(SYS / row[0] for row in routine_rows)
unbound = sum(bool(row[-1]) for row in routine_rows)


def generator(output):
    return 'tools/mxprogram.py' if '/exprogram' in output else 'tools/m2pas.py'


full = {}
for p in stock:
    status, output = results[p]
    if status == 'native':
        full[p] = str(NATIVE[p].relative_to(ROOT))
    elif status == 'static':
        if not (Path(sys.argv[1]).parent/output).is_file():
            sys.exit(f'Missing static Pascal: {output}')
        full[p] = 'tools/aot.py'
    elif status == 'compiled':
        full[p] = generator(output)

partial = {}
for location, paths in {
    'src/sys/util/major/exkrest7.pas': 'util/major/krest7',
    'tools/sessionpas.py': 'util/major/shell util/major/login',
    'src/sys/os/exkernel.pas': 'os/osKernel',
    'src/sys/os/exloader.pas': 'os/osLoader',
    'src/sys/os/osFileSystem.pas': 'os/osFileSystem',
    'src/sys/lib/exshelllib.pas': 'lib/Shell lib/Execute',
    'platform/exterminal.pas': 'lib/Terminal lib/Keyboard drvvm/TT2ANSI',
    'runtime/exservices.inc': 'cool/coolIO',
}.items():
    for name in paths.split():
        path = SYS / (name + '.m')
        if results[path][0] != 'static':
            partial[path] = location
assert partial.keys() <= stock
assert all((ROOT / loc).is_file() for loc in partial.values())
assert not full.keys() & partial.keys()


def status(p):
    if p not in stock:
        return 'Вне сборки'
    if results[p][0]=='static':
        return 'Статический перевод MX → Pascal'
    if p in full:
        return 'Есть Pascal'
    if results[p][0] == 'imports':
        return 'Pascal требует привязки импортов'
    if p in partial:
        return 'Частично или аналог'
    if routine_counts[p]:
        return 'Отдельные процедуры'
    return 'Без найденного порта'


locations = {p: 'tools/port_routines.py' for p in routine_counts}
locations.update({**partial, **full})
required = {}
stock_services = Counter()
from aot import read
unresolved = {'aot/static_'+m.file+'.inc': sorted(m.missing)
              for m in read(Path(sys.argv[1]).parent/'aot').values() if m.missing}
for p, (kind, output) in results.items():
    if kind in ('static', 'external'):
        if kind=='external':
            required[p] = ', '.join(unresolved[output])
        elif output in unresolved:
            sys.exit(f'Unresolved static module: {p}')
        if not (Path(sys.argv[1]).parent/output).is_file():
            sys.exit(f'Missing static Pascal: {output}')
        locations[p] = 'tools/aot.py'
    elif kind in ('archive', 'suite', 'fragment', 'incomplete'):
        program = Archive(p)
        name, body = program.generate()
        target = Path(sys.argv[1]).parent / output
        if (target.read_text()!=body or program.status()!=kind or target.stem!=name or
                any((target.parent/f).read_text()!=s for f,s in program.fixtures.items())):
            sys.exit(f'Stale archive translation for {p}')
        required[p] = ', '.join(sorted(program.required))
        if program.assembly:
            instructions = ''.join(f'{key}\t{ops}\n' for key,ops in program.assembly.items())
            if (target.parent/'assembly.txt').read_text() != instructions:
                sys.exit(f'Stale CODE listing for {p}')
        locations[p] = 'tools/archive_pas.py'
    elif kind == 'native':
        locations[p] = str(NATIVE[p].relative_to(ROOT))
    elif kind in ('compiled', 'imports'):
        locations[p] = generator(output)
        if locations[p] == 'tools/mxprogram.py':
            program = Program(p)
            _, body = program.generate()
            if (Path(sys.argv[1]).parent / output).read_text() != body:
                sys.exit(f'Stale generated source for {p}, run make port-all')
            required[p] = ', '.join(sorted(program.required))
            if p in stock and kind == 'imports':
                stock_services.update(sorted({key.split('.')[0] for key in program.required}))

# Ask the same provider as the running shell. A complete list of names
# still needs a command binding and execution tests before promotion.
checker = Path(sys.argv[1]).resolve().parent/'check/checkimports'

def procedure_coverage(path):
    module = path.stem
    source = path.read_text(encoding='latin1')
    # Some definitions repeat the signatures in the reference comments.
    source = re.sub(r'\(\*.*?\*\)', '', source, flags=re.DOTALL)
    exports = re.findall(r'^PROCEDURE\s+(\w+)', source, re.MULTILINE)
    if not exports:
        sys.exit(f'No {module} procedure declarations found')
    names = ''.join(f'{module}.{name}\n' for name in exports)
    absent = subprocess.run([checker, 'task'], input=names, text=True,
                            capture_output=True, check=True).stdout.splitlines()
    print(f'{module}: {len(exports)-len(absent)}/{len(exports)} procedure imports resolved')
    return len(exports), absent


_, bio_unbound = procedure_coverage(SYS/'lib/BIO.d')
if bio_unbound:
    sys.exit(f'Unresolved BIO imports: {bio_unbound}')
fs_total, fs_missing = procedure_coverage(SYS/'os/osFiles.d')
if fs_missing:
    sys.exit(f'Unresolved osFiles imports: {fs_missing}')
for module in ('Threads', 'Signals', 'Tasks'):
    _, absent = procedure_coverage(SYS/f'lib/{module}.d')
    if absent:
        sys.exit(f'Unresolved {module} imports: {absent}')
missing = {}
for p in sorted(stock & required.keys()):
    symbols = required[p].split(', ')
    cmd = [checker, 'load' if p == SYS/'util/major/load.m' else 'task']
    proc = subprocess.run(cmd, input=''.join(x+'\n' for x in symbols if x),
                          text=True, capture_output=True, check=True)
    absent = proc.stdout.splitlines()
    if p in LINKED and absent:
        sys.exit(f'Unresolved linked imports for {p}: {absent}')
    if results[p][0]=='imports':
        missing[p] = absent

# Match the case-sensitive XD filename even on a case-insensitive host.
definitions = {p for p in base.rglob('*.d')}
with open(ROOT.parent / 'PORT-FILES.csv', 'w', encoding='utf-8-sig', newline='') as f:
    w = csv.writer(f)
    w.writerow(['Путь от excelsior', 'Статус', 'Связанный файл от excelsior/fpc',
                'Парный .d рядом', 'Пакетная проверка',
                'Результат в build/port или первая ошибка', 'Внешние символы, операции CODE или отсутствующие модули MX', 'Отдельно собранные тела процедур'])
    for p in allm:
        w.writerow([p.relative_to(base.parent), status(p), locations.get(p, ''),
                    'да' if p.with_suffix('.d') in definitions else 'нет', *results[p], required.get(p, ''), routine_counts[p]])

md = ['# Что осталось перенести с Modula-2 на Free Pascal','',
'[Исходники Pascal по путям Modula-2](fpc/src/INDEX.csv) · [Структура каталогов](fpc/src/README.md)', '',
'Срез по [comp.sh](src/sys/comp.sh) и вложенным сценариям. Единица учёта — путь к .m. Парные .d отдельно не суммируются. [Таблица CSV](PORT-FILES.csv) содержит все файлы .m из src, включая пользовательские программы и альтернативные драйверы. Для частичных реализаций указан связанный файл порта. Статус «Вне сборки» относится к comp.sh. Результат проверки такого файла указан в отдельном столбце. Статус static означает совместную сборку сгенерированных блоков Pascal. Статус external означает, что FPC собрал блоки Pascal с непривязанными зависимостями MX. Недостающие модули перечислены в CSV с учётом косвенных импортов. Статус compiled означает, что FPC собрал модуль, native обозначает ручной порт, imports означает, что FPC собрал код с внешним интерфейсом TImports, blocked содержит причину остановки генератора. Частичные аналоги не устраняют ошибки перевода полного файла.','',
'Генерация Pascal при сборке учитывается. Исполнение .cod через [интерпретатор](fpc/runtime/excpu.inc) и сборка в MX сами по себе не означают перевода в Pascal. Оценка сделана по [Makefile](fpc/Makefile), [генератору модулей](fpc/tools/m2pas.py), [генератору сеанса](fpc/tools/sessionpas.py) и ручным реализациям. Совпадение всех режимов работы с оригиналом не проверялось.','']
counts = Counter(kind for kind, _ in results.values())
native = {p for p, (kind, _) in results.items() if kind == 'native'}
goal = len(stock)
static_count = sum(results[p][0]=='static' for p in stock)
additional = sorted(p for p in allm if p not in stock and results[p][0]=='static')
md.extend([f'**Штатная сборка**. Из {len(stock)} модулей FPC собирает {len(full)} с привязанными импортами. '
           f'Прямых и ручных портов {len(full)-static_count}, статически переведено через MX ещё {static_count}. '
           f'Цель в {goal} модулей ' + ('достигнута.' if len(full)>=goal else f'требует ещё {goal-len(full)}.'), ''])
archive = sum(counts[k] for k in ('archive', 'suite', 'fragment', 'incomplete'))
archive_imports = sum(bool(required.get(p)) for p in allm if locations.get(p)=='tools/archive_pas.py')
md.extend([f"FPC собрал код для {len(native) + counts['compiled'] + counts['imports'] + counts['static'] + counts['external'] + archive} из {len(allm)} путей .m. "
           f"Сгенерировано {counts['compiled'] + counts['imports'] + counts['static'] + counts['external'] + archive} единиц Pascal. Внешние зависимости есть у {counts['imports']} программ через TImports, у {counts['external']} через MX и у {archive_imports} архивных путей. Число путей с ручным портом — {len(native)}. Число отдельных реализаций — "
           f"{len({locations[p] for p in native})}. "
           "При подсчёте путей учитываются копии и варианты исходников.", ''])
md.extend([f"В [архивной партии](PORT-239.md) статус `archive` обозначает перевод тел процедур с внешними службами ({counts['archive']}). "
           f"Отдельно учтены фрагменты `fragment` ({counts['fragment']}), сборники тестов `suite` ({counts['suite']}) "
           f"и исходники с неполной реализацией `incomplete` ({counts['incomplete']}). "
           "Для сборников компилируются секции с признаками $c и $cx. Входы без этих признаков сохранены отдельно. "
           "Оставшиеся без перевода операции CODE перечислены как внешние зависимости. Число заблокированных путей — "+str(counts['blocked'])+".", ''])
md.extend([f'В [osFiles](src/sys/os/osFiles.d) для TImports подключено {fs_total-len(fs_missing)} из {fs_total} процедур. '
           'Проверка учитывает доступность имён. Исполнение проверяет [FilesProbe](fpc/tests/FilesProbe.m).', ''])
if stock_services:
    md.append('Чаще всего нужны ' + ', '.join(f'`{k}` ({n})' for k,n in stock_services.most_common(6)))
    md.append('')
md.extend([f'В [реестре процедур](PORT-ROUTINES.csv) учтены разные тела процедур ({len(routine_rows)}) из прямого перевода отдельных процедур. Для статически переведённых модулей сохранены и эти независимые проверки. '
           f'Число таких модулей в реестре составляет {len(routine_counts)}. '
           f'У {unbound} процедур есть зависимости через TImports. Ещё {len(routine_rows)-unbound} собираются без внешних символов TImports. '
           'В таблице указаны строки исходников, имена в Pascal и зависимости. '
           'Копии одинаковых тел учитываются один раз. Эти результаты не увеличивают число собранных модулей.', ''])
if missing:
    md.extend(['## Привязки для штатных команд', '',
               'Проверка использует тот же список имён, что и exshell. Даже при совпадении всех имён требуется проверить сигнатуры, зарегистрировать команду и испытать её на XD.', '',
               '| Программа | Не хватает | Символы |', '|---|---:|---|'])
    for p, names in sorted(missing.items(), key=lambda pair: (len(pair[1]), pair[0])):
        md.append(f"| {p.name} | {len(names)} | " + ', '.join(f'`{x}`' for x in names) + ' |')
    md.append('')

for label, note in [
('Отдельные процедуры','Генератор собрал часть процедур в отдельные Pascal units. Для модулей с ручными аналогами число таких процедур также указано в CSV.'),
('Без найденного порта','Остановку перевода каждого файла объясняет диагностика в CSV.'),
('Pascal требует привязки импортов','Модули скомпилированы FPC. Для запуска нужно подключить службы через TImports.'),
('Частично или аналог','Есть отдельные процедуры или функциональный аналог.'),
('Статический перевод MX → Pascal','[Генератор](fpc/tools/aot.py) превращает результат компиляции локальных .m в блоки Pascal. FPC собирает их вместе с зависимостями. Статус static учитывается отдельно. Проверки исполнения охватывают [компилятор и часть редактора](fpc/README.md#статический-перевод-через-mx). Загрузка ОС и интерактивная работа ex в этом режиме пока не проверены.'),
('Есть Pascal','В эту группу входят 15 модулей с пустым телом .m, их определения берутся из .d. Для Strings и Sorts часть процедур реализована вручную. Users, Formats, Lexicon, CPD, MOUSEqq, exMacro, exMem, excal, Heap, BIO, osFiles, StdIO, tskArgs, tskEnv, realMath, exTex, Random, Time, Signals, Threads, Tasks, lowLevel, regExpr, fsWalk, XD и команды cp и time перенесены вручную. myEditor задаёт интерфейс редактора. Штатные rm, mv и cp доступны как rm.mx, mv.mx и cp.mx. В patch доступна работа с файлами XD.')]:
    group = sorted(x for x in stock if status(x) == label)
    if not group:
        continue
    md.extend([f'## {label} — {len(group)}', '', note, '',
               '| Каталог в src/sys | Файлы |', '|---|---|'])
    for d in sorted({x.parent for x in group}):
        links = [f'[{x.name}]({x.relative_to(base.parent)})' for x in group if x.parent == d]
        md.append(f"| {d.relative_to(SYS)} | {', '.join(links)} |")
    md.append('')

md.extend([f'## Статический перевод вне штатной сборки — {len(additional)}', '',
           'В [основном списке](fpc/tools/aot-set.txt) и [архиве](fpc/tools/aot-archive.txt) указаны отдельные каталоги для сборки совместимых версий. '
           'Статус отражает сборку и связывание. Работоспособность каждой программы требует отдельных испытаний.', '',
           '| Каталог в src | Файлы |', '|---|---|'])
for d in sorted({x.parent for x in additional}):
    entries = [f'[{p.name}]({str(p.relative_to(base.parent)).replace("#","%23")})'
               for p in additional if p.parent==d]
    md.append(f"| {d.relative_to(base)} | {', '.join(entries)} |")
md.append('')

md.extend(['## Ручные порты вне штатной сборки', '',
           'Программы САПР вызывают внешние службы через интерфейсы Pascal. '
           'Для их самостоятельного запуска нужны реализации этих служб. '
           'Покрытие описано в [README](fpc/README.md#пользовательские-модули).', '',
           '| Файл в fpc | Пути в src/users |', '|---|---|'])
for unit in sorted({locations[p] for p in native - stock}):
    paths = sorted(p for p in native - stock if locations[p] == unit)
    links = [f'[{p.relative_to(base / "users")}]({p.relative_to(base.parent)})' for p in paths]
    md.append(f"| [{unit}](fpc/{unit}) | {', '.join(links)} |")
md.append('')

outside = set(SYS.rglob('*.m')) - stock
md.extend(['## Вне штатной сборки в src/sys', '',
           f'Здесь находятся ещё {len(outside)} файлов .m. Одинаковые имена в разных каталогах могут обозначать разные реализации.', ''])
for d in sorted({x.parent for x in outside}):
    names = [f'`{x.name}`' for x in sorted(outside) if x.parent == d]
    md.append(f"- `{d.relative_to(SYS)}` — {', '.join(names)}")
(ROOT.parent / 'PORT-FILES.md').write_text('\n'.join(md) + '\n', encoding='utf-8')
print(Counter(status(p) for p in allm))
