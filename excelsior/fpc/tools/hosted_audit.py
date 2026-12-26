"""Generate the hosted execution inventory after make audit-hosted's probes."""
from collections import Counter
import csv
import json
from pathlib import Path
import re
import subprocess

from inventory import ROOT, SYS, strip_text

BASE = ROOT.parent
MAJOR = 'src/sys/util/major/'
CHECKER = ROOT/'build/hosted-audit/checkimports'
# Bindings are scoped by source path: the archive includes unrelated programs
# named ls, mv, bcad, xonix, etc. Never promote those based on a basename.
APPS = {
    'src/users/leo/game/xonix.m': ('playxonix','test-xonix'),
    'src/users/bCad/bcad.m': ('exbcad','test-bcad'),
    'src/sys/util/mx/mx.m': ('mx.pas','test-static-units'),
    'src/users/math/xxx.m': ('xxx.pas','test-legacy'),
    'src/users/eugene/myio/crc.m': ('crc.pas','test-legacy'),
    'src/users/eugene/soft/parity.m': ('parity.pas','test-legacy'),
}
ADAPTERS = {
    'src/sys/drvvm/TT2ANSI.m': 'platform/exterminal.pas',
    'src/sys/drvvm/SIOqqBUS.m': 'src/sys/drvvm/exsioqqbus.pas',
    'src/sys/drvvm/XD.m': 'src/sys/drvvm/exxddriver.pas',
    'src/sys/drvvm/MOUSEqq.m': 'src/sys/drvvm/exmouseqq.pas',
    'src/sys/os/osKernel.m': 'src/sys/os/osKernel.pas',
    'src/sys/os/osLoader.m': 'src/sys/os/osLoader.pas',
    'src/sys/os/osFileSystem.m': 'src/sys/os/osFileSystem.pas',
    'src/sys/os/system.m': 'src/sys/os/osBoot.pas',
    'src/sys/lib/Keyboard.m': 'src/sys/lib/expartskeyboard.pas',
    'src/sys/lib/Terminal.m': 'src/sys/lib/expartsterminal.pas',
    'src/sys/lib/Shell.m': 'src/sys/lib/exshelllib.pas',
    MAJOR+'shell.m': 'src/sys/lib/exshelllib.pas',
    MAJOR+'login.m': MAJOR+'exsession.pas',
}
# LD is file-backed, LEXICON is a software service. Keep both in scope.
HARDWARE = {
    'src/sys/test/mainWStest.m','src/sys/test/arcWStest.m','src/sys/test/SPOws.m',
    'src/sys/test/memTest.m','src/sys/net/NETwsARC.m','src/sys/os/deBugQbus.m','src/sys/os/deBugWSS.m',
    'src/sys/os/debugwssio.m','src/sys/os/deBug2_5.m',
    'src/users/int/VD.m','src/users/int/tt2ansi.m',
    'src/users/eugene/ped-exciv/MOUSEwsi.m','src/users/eugene/ped.6/MOUSEwsi.m',
    'src/users/filippov/adds/LPlx800.m','src/users/filippov/adds/LPp1351.m',
    'src/users/eugene/i41/DK6I41.m','src/users/eugene/i41/KB_GD.m',
    'src/users/eugene/i41/SCR_GD.m','src/users/eugene/i41/fd.m',
    'src/users/eugene/i41/wd.m','src/users/eugene/i41/kb_ww.m',
}
STARTUP = {'src/users/int/booter.m',MAJOR+'boo.m'} | {
    'src/users/eugene/i41/'+n+'.m' for n in ('boot_fd','boot_wd','bodk6i41','coldI41','cold_fd')
}


def exclusion(path):
    if path in ADAPTERS or path in ('src/sys/drv/LD.m','src/sys/drv/LEXICON.m'):
        return ''
    if path in STARTUP:
        return 'загрузка'
    if path in HARDWARE:
        return 'оборудование'
    if path.startswith('src/sys/drv'):
        return 'загрузка' if re.match(r'boo|rom|spo25boo|sys25boo',Path(path).stem,re.I) else 'оборудование'
    return ''


def declaration(source,kind):
    if kind in ('suite','fragment'):
        return kind
    raw = source.read_text(encoding='latin1')
    try:
        text = strip_text(raw)
    except ValueError:
        # Some archived bodies have an unterminated comment after the header.
        text = raw
    header = re.match(r'\s*(IMPLEMENTATION\s+)?MODULE\s+\w+',text)
    if not header:
        raise ValueError(f'Unclassified module declaration: {source}')
    return 'library' if header[1] else 'program'


def unsupported(required, mode):
    if not required:
        return set()
    result = subprocess.run([CHECKER,mode],text=True,check=True,capture_output=True,
                            input=''.join(name+'\n' for name in sorted(required)))
    return set(result.stdout.splitlines())


def read_index():
    log = (ROOT/'build/hosted-audit/units.log').read_text()
    compiled = {Path(p).as_posix() for p in re.findall(r'^Compiling (.+?\.pas)$',log,re.M)}
    if 'apps/excelsior.pas' not in compiled or 'Linking build/hosted-audit/units/excelsior' not in log:
        raise ValueError('Incomplete process build log')
    rows = {}
    requirements = {}
    with (ROOT/'src/INDEX.csv').open() as stream:
        reader = csv.reader(stream)
        next(reader)
        for path,pascal,kind in reader:
            if path in rows or not (ROOT/pascal).is_file():
                raise ValueError(f'Invalid index entry: {path}')
            body = (ROOT/pascal).read_text()
            required = {item for group in re.findall(r'H\.Require\(\[(.*?)\]\);',body,re.S)
                        for item in re.findall(r"'([^']+)'",group)}
            if kind=='imports' and not required:
                raise ValueError(f'Missing task requirements: {path}')
            requirements[path] = required
            rows[path] = dict(source=path,kind=declaration(BASE/path,kind),translation=kind,
                              pascal=pascal,adapter=ADAPTERS.get(path,''),excluded=exclusion(path),
                              in_build=ADAPTERS.get(path,pascal) in compiled,
                              code_calls=sum('.CODE.' in key for key in required))
    originals = {p.relative_to(BASE).as_posix() for p in SYS.parent.rglob('*.m')}
    if originals!=rows.keys():
        raise ValueError(f'Index mismatch: {originals ^ rows.keys()}')
    for path in HARDWARE|STARTUP|ADAPTERS.keys()|APPS.keys():
        if path not in rows:
            raise ValueError(f'Stale mapping: {path}')
    for target in ADAPTERS.values():
        if not (ROOT/target).is_file():
            raise ValueError(f'No adapter: {target}')
    missing = unsupported(set().union(*requirements.values()),'task')
    for path,row in rows.items():
        absent = requirements[path] & missing
        if path==MAJOR+'load.m':
            absent = unsupported(requirements[path],'load')
        row['required'] = len(requirements[path])
        row['missing'] = ', '.join(sorted(absent))
    return rows


def probes():
    bindings = {}
    tests = json.loads((ROOT/'build/hosted-compare.json').read_text())
    for test in tests:
        if test['status'] not in ('match','help_difference'):
            raise ValueError(test)
        name,_,args = test['command'].partition(' ')
        path = MAJOR+name.removesuffix('.mx')+'.m'
        if args!='-h':
            bindings[path] = (name,'сравнение','testcompare.py')
        else:
            bindings.setdefault(path,(name,'справка','testcompare.py'))
    for name in 'ascii chmode cp.mx dt ln load mknode mou mv.mx rm.mx time txc unpkr'.split():
        path = MAJOR+name.removesuffix('.mx')+'.m'
        bindings[path] = (name,'сценарий','testhostedapps.py')
    for name in ('tmspo','mkfs','patch'):
        bindings[MAJOR+name+'.m'] = (name,'отказ','testhostedapps.py')
    for name in ('sethost','confignet'):
        bindings['src/sys/net/'+name+'.m'] = (name,'отказ' if name=='confignet' else 'сценарий',
                                              'testnetcommands.py')
    for name,entry in [('shell','excelsior'),('login','--login')]:
        bindings[MAJOR+name+'.m'] = (entry,'сценарий','testboot.py')
    registered = set()
    for source in (MAJOR+'exprograms.pas','runtime/exprogramimports.pas'):
        registered.update(re.findall(r"Loader\.RegisterModule\('([^']+)'",(ROOT/source).read_text()))
    for path,(entry,level,test) in bindings.items():
        if entry not in registered|{'load','excelsior','--login'} or not (ROOT/'tests'/test).is_file():
            raise ValueError(f'Stale probe: {path}')
    return bindings,Counter(t['status'] for t in tests)


def classify(rows,bindings):
    for path,row in rows.items():
        entry = evidence = ''
        if row['excluded']:
            status = 'исключён'
        elif row['translation'] in ('fragment','incomplete'):
            status = 'неполный'
        elif path in bindings:
            entry,status,evidence = bindings[path]
        elif path in APPS:
            entry,evidence = APPS[path]
            status = 'отдельный запуск'
        elif path in ADAPTERS:
            status = 'адаптер'
        elif row['kind']=='suite':
            status = 'сборник'
        elif row['kind']=='library':
            status = 'в сборке процесса' if row['in_build'] else 'библиотека'
        elif row['translation']=='archive':
            status = 'проверить архив'
        elif row['missing']:
            status = 'нужны службы'
        else:
            status = 'проверить подключение'
        row.update(status=status,entry=entry,evidence=evidence)
    for path in bindings:
        if not rows[path]['in_build'] or rows[path]['missing']:
            raise ValueError(f'Check runtime binding: {path} {rows[path]}')
    for path in bindings.keys()|APPS.keys():
        if rows[path]['kind']!='program' or not rows[path]['entry']:
            raise ValueError(f'Invalid program mapping: {path}')


def optional_report(pending):
    candidates = {r['source'] for r in pending if r['status']=='проверить подключение'}
    folder = ROOT/'build/hosted-apps'
    with (folder/'apps.csv').open() as stream:
        expected = [(r['source'],r['command']) for r in csv.DictReader(stream)]
    with (folder/'probes.csv').open() as stream:
        probes = list(csv.DictReader(stream))
    if expected != [(r['source'],r['command']) for r in probes]:
        raise ValueError('Re-run test-hosted-apps')
    entries = {r['source']:r for r in probes}
    if not entries.keys() <= candidates or len(entries)!=len(probes):
        raise ValueError('Review optional application bindings')
    counts = Counter(r['status'] for r in probes)
    checked = sorted(r['command'] for r in probes if r['scenario']=='ok')
    reasons = Counter()
    with (BASE/'PORT-APPS.csv').open('w',encoding='utf-8-sig',newline='') as stream:
        writer = csv.writer(stream,lineterminator='\n')
        writer.writerow(['source','command','probe_h','scenario','diagnostic_or_reason'])
        for path in sorted(candidates):
            if path in entries:
                r = entries[path]
                diagnostic = r['preview'] if r['status'] in ('error','resource','input','device','bootstrap') else ''
                diagnostic = ''.join(c for c in diagnostic if c.isprintable())
                writer.writerow([path,r['command'],r['status'],r['scenario'],diagnostic])
                continue
            name = Path(path).name
            if name=='bcplot.m':
                reason = 'пустая программа'
            elif name=='xonix.m':
                reason = 'повтор реализации Xonix'
            elif path.startswith('src/users/eugene/ns/'):
                reason = 'тест без наблюдаемого результата'
            elif name=='excal.m':
                reason = 'расширение редактора'
            elif name in ('genlib.m','bmp.m','brd.m','gph.m','tm.m','vs.m'):
                reason = 'нужен адаптер ввода-вывода или модели'
            else:
                reason = 'требуется разбор'
            reasons[reason]+=1
            writer.writerow([path,'','','',reason])
    lines = ['## Дополнительная сборка hosted-apps','',
             f'Кандидатов в базовом профиле — {len(candidates)}. Зарегистрировано команд — {len(entries)}. '
             '[Проверка по исходникам](PORT-APPS.csv) отделяет результат вызова с `-h` от рабочего сценария. '
             'Каждая команда запускается в новом процессе с XD1 только для чтения. '
             'У части команд отдельный ключ `-h` обрабатывает оболочка до запуска программы. Некоторые другие программы игнорируют ключ справки или ждут ввода. Для рабочих сценариев PED дополнительно монтируется `ped.dsk`. Поэтому в одной строке возможны `probe_h=resource` и `scenario=ok`.','',
             f'- Справка с маркером usage — {counts["usage"]}, другой вывод — {counts["output"]}, '
             f'без вывода — {counts["silent"]}.',
             f'- Закрытый ввод (input) — {counts["input"]}, отсутствующий шрифт (resource) — {counts["resource"]}.',
             f'- Нет оборудования UTK6, i8086 или Multibus (device) — {counts["device"]}. Только автономная загрузка (bootstrap) — {counts["bootstrap"]}.',
             f'- Ошибки — {counts["error"]}, превышение трёх секунд — {counts["timeout"]}, '
             f'аварии процесса — {counts["crash"]}.',
             f'- Проверены отдельные рабочие сценарии ({len(checked)}) — '
             + ', '.join(f'`{name}`' for name in checked)+'.','',
             'Для `msdos.137.pas`, `pc.144.pas`, `pcn.145.pas` и `ipecho.140.pas` проверены создание, запуск, ожидание и завершение фонового процесса. '
             'На XD1 без дополнительных устройств три сетевые команды возвращают код 143. '
             'С подключённым образом arc0 проверены эхо-ответ и чтение и запись через `dk5` и `dos0`. Каждый запуск обрабатывает один локальный запрос.','',
             '[Проверка дополнительных команд](fpc/tests/testextra.py) включает терминальный ввод в logic и ABC, '
             'построение orbit, демонстрации dpm и dwnd, цветовые полосы testgraphics0 и вывод pedGD. '
             'Для cnv используется плата mbus, для newcond тестовая цепь версии 21. '
             'Обе версии d31g создают объекты, которые затем открывает gc11. '
             'Для всех четырёх вариантов ABC проверены вызов echo в Shell, сохранение очереди и продолжение записи после перезапуска.','',
             '[Архивные программы](fpc/tests/testarchiveapps.py) проверяются на временных образах. '
             'Для Cave и Udav проверены рекорды, для lr и tetris изменение экрана, для te копирование, удаление и вставка области, запись подписи, повторная загрузка проекта и сохранение семи окон. '
             'Проверены словарные операции ABC, статистика csh и обмен файлом между XD и несмежными кластерами FAT12, создание и удаление файлов и каталогов на FAT12 и FAT16. '
             'Для FAT12 и FAT16 проверено монтирование в оболочке, для PROM два варианта виртуального программатора, для INT выполнение тестового кода и дисковый ввод-вывод. '
             'В voc проверено слияние, в abcFilter и abcsem доступен терминальный режим.','',
             '[Прикладные утилиты](fpc/tests/testutilities.py) проверяют сохранение в EX, создание каталога в KC, извлечение файла CP/M, '
             'обмен текстовыми и двоичными файлами RT-11 и выгрузку глифов bCAD. '
             'При включённом PED_GRAPH проверяются обе версии GC11 на модели SR-71, меню Picture архивной bCAD и графические тесты.','',
             'Обе версии `msex` и `msflx` открывают каталог FAT12 на временном образе `fd0`. Для `msflx` также проверено удаление файла в копии. '
             'На стандартном XD1 дискету нужно подключить отдельно. [Примеры запуска](fpc/README.md#дискеты-fat12).','',
             '[Генераторы PED](fpc/README.md#корпуса-компонентов-ped-и-вывод-plotter) проверены по 18 архивным образцам для каждой из трёх версий. '
             'Проверки также охватывают два генератора CDS, обе версии `cremdl`, повторное чтение моделей через `tn.602.pas` и SVG двух примеров Plotter.','',
             '[Ранний блочный BIO](fpc/README.md#ранние-программы-с-блочным-bio) проверен на `rus`, `fnt`, `dmp` и `prg48`. '
             'Проверены переход через границу блока, сохранение исходного файла при нехватке места, граница буфера, адресация слов и контрольные суммы ABS. '
             'Обе версии `T9P5D7` проверяют вывод через `InOut`.','',
             '[Словари LEXICON](fpc/README.md#словари-сообщений-lexicon) проверены через `hi` в другой задаче с двумя словарями и повторной регистрацией после остановки службы. '
             'Проверены создание и чтение `PASS.WD`, обе версии `mshell` с параметром, вывод `ptp` на терминал, отбор событий `remind` и просмотр таблицы процедур в `vx`.','',
             '[Архивы и упакованные программы](fpc/README.md#архивы-и-упакованные-программы) проверены после перезапуска. '
             '`kar` и `pkr` восстанавливают пустой, короткий и двоичный файлы. Для `pkc` проверен запуск `ascii.cod` и `hi.cod` без поиска в `/bin`.','',
             '[Системные утилиты](fpc/README.md#проверка-и-восстановление-xd) проверены на временных образах. '
             '`fschk` и обе версии `fsdb` восстанавливают карту блоков до побайтного совпадения с исходной. Обе версии `dsu` видят защищённый диск. '
             'Для обеих версий `config` проверено создание и повторное чтение `.boot`, для `link` — сборка и запуск `hi`, `ascii` и `echo` после перезапуска с проверкой вывода, для `oldmv` — перенос двух файлов.','',
             '[Логический диск LD](fpc/README.md#логический-диск-ld) доступен другим задачам сеанса. Проверены создание, форматирование, монтирование, запись и чтение после перезапуска, а также остановка владельца занятого тома. У `setkb.282.pas` проверены перенос таблицы между задачами и её сброс.','',
             'При запуске без параметров на XD1 только для чтения `zero.pas` и `nettest.pas` возвращают код защиты от записи. '
             'В отдельных тестах `zero` работает на временном томе, а `nettest` записывает 6 МиБ в копию XD1. После перезапуска проверяется содержимое файла. '
             'Для `fed.536.pas` проверяется запуск с шрифтами в графической сборке.','',
             'Без отдельной команды остались следующие группы.','']
    return lines+[f'- {reason} — {count}' for reason,count in reasons.items()]+['']


def report(rows,results):
    counts = Counter(row['status'] for row in rows.values())
    programs = [r for r in rows.values() if r['kind']=='program' and not r['excluded']]
    pending = [r for r in programs if r['status'] in
               ('проверить архив','нужны службы','проверить подключение')]
    with (BASE/'PORT-HOSTED.csv').open('w',encoding='utf-8-sig',newline='') as stream:
        writer = csv.DictWriter(stream,fieldnames=list(next(iter(rows.values()))),lineterminator='\n')
        writer.writeheader()
        writer.writerows(rows.values())
    services = Counter(name for r in programs if r['status']=='нужны службы'
                       for name in {key.split('.')[0] for key in r['missing'].split(', ')})
    program_counts = Counter(r['status'] for r in programs)
    lines = ['# Проверка Excelsior как процесса','',
             'Обновление из корня репозитория — `make -C excelsior/fpc audit-hosted`. '
             '[Реестр](PORT-HOSTED.csv) содержит по строке на исходный путь. '
             'Варианты с одинаковыми именами учитываются отдельно.','',
             f'Из {len(rows)} исходников исключено {counts["исключён"]} аппаратных и загрузочных реализаций. '
             f'В области проверки осталось {len(programs)} программ. '
             f'Для {len(pending)} из них в базовом отчёте нет проверки запуска. Дополнительная сборка рассмотрена ниже. '
             'Среди них есть утилиты, примеры, тесты и альтернативные версии.','',
             '## Базовый профиль и отдельные приложения','',
             f'- Для {program_counts["сценарий"]+program_counts["сравнение"]} программ проверены рабочие сценарии в процессе.',
             f'- Для {program_counts["отказ"]} проверены отказы или ограничения.',
             f'- В отдельных сборках проверено {program_counts["отдельный запуск"]} программ.',
             f'- Для {program_counts["адаптер"]} исходных программ предусмотрены адаптеры хоста без отдельной команды.',
             f'- Требуют проверки подключения {program_counts["проверить подключение"]}, '
             f'привязки служб {program_counts["нужны службы"]}, разбора архивных версий {program_counts["проверить архив"]}.','',
             '## Все исходники','',
             '| Результат | Путей |','|---|---:|']
    lines.extend(f'| {name} | {counts[name]} |' for name in sorted(counts,key=lambda n:(-counts[n],n)))
    lines.extend(['',f'В сравнении с оригинальными кодофайлами совпало {results["match"]} из {sum(results.values())} сценариев. '
                  'Известные отличия справки учитываются отдельно. Обе версии используют общую среду исполнения.','',
                  'Сценарий проверяет отдельные действия. Отказ означает проверку диагностики при ошибке. '
                  'Отдельный запуск использует собственное приложение или статическую оболочку. '
                  'Статус библиотеки не говорит о полноте её функций.','',
                  'Поле `in_build` отмечает присутствие файла `adapter` или, если он не задан, '
                  '`pascal` в журнале чистой сборки приложения. Частичные аналоги могут быть в других файлах. '
                  'В строках с адаптером проверяется хостовая замена, а не весь оригинал.','',
                  'Поле `missing` перечисляет имена из `H.Require`, которых нет в реестре служб задачи. '
                  'Для архивов могут требоваться собственные поставщики. Пустой список не гарантирует совместимость. '
                  'Для MX действуют отдельные привязки. `code_calls` считает различные внешние операции CODE. '
                  'Поле `excluded` отмечает оборудование и автономную загрузку. '
                  'Файлы из исходного дерева сохранены.','',
                  '## Программы с проверками','',
                  '| Исходник | Запуск | Уровень | Проверка |','|---|---|---|---|'])
    for r in programs:
        if r['entry']:
            lines.append(f"| `{r['source']}` | `{r['entry']}` | {r['status']} | `{r['evidence']}` |")
    lines.extend(['','## Где нужны привязки служб','',
                  'Число программ с отсутствующими именами по модулям. Одна программа может зависеть от нескольких служб.',''])
    lines.extend(f'- `{name}` — {services[name]}' for name in sorted(services,key=lambda n:(-services[n],n))[:12])
    lines.append('')
    lines.extend(optional_report(pending))
    lines.extend(['Для `zero` нужен отдельный образ, поскольку утилита заполняет свободное пространство.','',
                  '## Очередь основных утилит',''])
    for r in pending:
        if Path(r['source']).parent.as_posix()==MAJOR.rstrip('/'):
            lines.append(f"- `{Path(r['source']).name}` — {r['status']}")
    lines.extend(['','## Неполные исходники и фрагменты',''])
    lines.extend(f"- `{r['source']}` — `{r['translation']}`" for r in rows.values() if r['status']=='неполный')
    (BASE/'PORT-HOSTED.md').write_text('\n'.join(lines)+'\n')
    print(len(rows),'sources,',len(programs),'in-scope programs,',len(pending),'unverified in baseline')
    print(dict(counts))


if __name__=='__main__':
    inventory = read_index()
    bindings,results = probes()
    classify(inventory,bindings)
    report(inventory,results)
