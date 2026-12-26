# Проверка Excelsior как процесса

Обновление из корня репозитория — `make -C excelsior/fpc audit-hosted`. [Реестр](PORT-HOSTED.csv) содержит по строке на исходный путь. Варианты с одинаковыми именами учитываются отдельно.

Из 1103 исходников исключено 87 аппаратных и загрузочных реализаций. В области проверки осталось 342 программ. Для 305 из них в базовом отчёте нет проверки запуска. Дополнительная сборка рассмотрена ниже. Среди них есть утилиты, примеры, тесты и альтернативные версии.

## Базовый профиль и отдельные приложения

- Для 23 программ проверены рабочие сценарии в процессе.
- Для 4 проверены отказы или ограничения.
- В отдельных сборках проверено 6 программ.
- Для 4 исходных программ предусмотрены адаптеры хоста без отдельной команды.
- Требуют проверки подключения 257, привязки служб 19, разбора архивных версий 29.

## Все исходники

| Результат | Путей |
|---|---:|
| библиотека | 622 |
| проверить подключение | 257 |
| исключён | 87 |
| проверить архив | 29 |
| в сборке процесса | 23 |
| нужны службы | 19 |
| сценарий | 16 |
| сборник | 14 |
| адаптер | 11 |
| неполный | 8 |
| сравнение | 7 |
| отдельный запуск | 6 |
| отказ | 4 |

В сравнении с оригинальными кодофайлами совпало 50 из 52 сценариев. Известные отличия справки учитываются отдельно. Обе версии используют общую среду исполнения.

Сценарий проверяет отдельные действия. Отказ означает проверку диагностики при ошибке. Отдельный запуск использует собственное приложение или статическую оболочку. Статус библиотеки не говорит о полноте её функций.

Поле `in_build` отмечает присутствие файла `adapter` или, если он не задан, `pascal` в журнале чистой сборки приложения. Частичные аналоги могут быть в других файлах. В строках с адаптером проверяется хостовая замена, а не весь оригинал.

Поле `missing` перечисляет имена из `H.Require`, которых нет в реестре служб задачи. Для архивов могут требоваться собственные поставщики. Пустой список не гарантирует совместимость. Для MX действуют отдельные привязки. `code_calls` считает различные внешние операции CODE. Поле `excluded` отмечает оборудование и автономную загрузку. Файлы из исходного дерева сохранены.

## Программы с проверками

| Исходник | Запуск | Уровень | Проверка |
|---|---|---|---|
| `src/sys/net/confignet.m` | `confignet` | отказ | `testnetcommands.py` |
| `src/sys/net/sethost.m` | `sethost` | сценарий | `testnetcommands.py` |
| `src/sys/util/major/ascii.m` | `ascii` | сценарий | `testhostedapps.py` |
| `src/sys/util/major/cat.m` | `cat` | сравнение | `testcompare.py` |
| `src/sys/util/major/chmode.m` | `chmode` | сценарий | `testhostedapps.py` |
| `src/sys/util/major/cp.m` | `cp.mx` | сценарий | `testhostedapps.py` |
| `src/sys/util/major/diff.m` | `diff` | сравнение | `testcompare.py` |
| `src/sys/util/major/dt.m` | `dt` | сценарий | `testhostedapps.py` |
| `src/sys/util/major/du.m` | `du` | сравнение | `testcompare.py` |
| `src/sys/util/major/echo.m` | `echo` | сравнение | `testcompare.py` |
| `src/sys/util/major/find.m` | `find` | сравнение | `testcompare.py` |
| `src/sys/util/major/ln.m` | `ln` | сценарий | `testhostedapps.py` |
| `src/sys/util/major/load.m` | `load` | сценарий | `testhostedapps.py` |
| `src/sys/util/major/login.m` | `--login` | сценарий | `testboot.py` |
| `src/sys/util/major/ls.m` | `ls.mx` | сравнение | `testcompare.py` |
| `src/sys/util/major/mkdir.m` | `mkdir` | сравнение | `testcompare.py` |
| `src/sys/util/major/mkfs.m` | `mkfs` | отказ | `testhostedapps.py` |
| `src/sys/util/major/mknode.m` | `mknode` | сценарий | `testhostedapps.py` |
| `src/sys/util/major/mou.m` | `mou` | сценарий | `testhostedapps.py` |
| `src/sys/util/major/mv.m` | `mv.mx` | сценарий | `testhostedapps.py` |
| `src/sys/util/major/patch.m` | `patch` | отказ | `testhostedapps.py` |
| `src/sys/util/major/rm.m` | `rm.mx` | сценарий | `testhostedapps.py` |
| `src/sys/util/major/shell.m` | `excelsior` | сценарий | `testboot.py` |
| `src/sys/util/major/time.m` | `time` | сценарий | `testhostedapps.py` |
| `src/sys/util/major/tmspo.m` | `tmspo` | отказ | `testhostedapps.py` |
| `src/sys/util/major/txc.m` | `txc` | сценарий | `testhostedapps.py` |
| `src/sys/util/major/unpkr.m` | `unpkr` | сценарий | `testhostedapps.py` |
| `src/sys/util/mx/mx.m` | `mx.pas` | отдельный запуск | `test-static-units` |
| `src/users/bCad/bcad.m` | `exbcad` | отдельный запуск | `test-bcad` |
| `src/users/eugene/myio/crc.m` | `crc.pas` | отдельный запуск | `test-legacy` |
| `src/users/eugene/soft/parity.m` | `parity.pas` | отдельный запуск | `test-legacy` |
| `src/users/leo/game/xonix.m` | `playxonix` | отдельный запуск | `test-xonix` |
| `src/users/math/xxx.m` | `xxx.pas` | отдельный запуск | `test-legacy` |

## Где нужны привязки служб

Число программ с отсутствующими именами по модулям. Одна программа может зависеть от нескольких служб.

- `coolDefs` — 4
- `coolIO` — 4
- `mcPars` — 4
- `pcSystem` — 4
- `BIO` — 3
- `StdIO` — 3
- `FsPublic` — 2
- `Media` — 2
- `Strings` — 2
- `Terminal` — 2
- `dicFile` — 2
- `intRAM` — 2

## Дополнительная сборка hosted-apps

Кандидатов в базовом профиле — 257. Зарегистрировано команд — 250. [Проверка по исходникам](PORT-APPS.csv) отделяет результат вызова с `-h` от рабочего сценария. Каждая команда запускается в новом процессе с XD1 только для чтения. У части команд отдельный ключ `-h` обрабатывает оболочка до запуска программы. Некоторые другие программы игнорируют ключ справки или ждут ввода. Для рабочих сценариев PED дополнительно монтируется `ped.dsk`. Поэтому в одной строке возможны `probe_h=resource` и `scenario=ok`.

- Справка с маркером usage — 152, другой вывод — 54, без вывода — 13.
- Закрытый ввод (input) — 0, отсутствующий шрифт (resource) — 11.
- Нет оборудования UTK6, i8086 или Multibus (device) — 16. Только автономная загрузка (bootstrap) — 3.
- Ошибки — 1, превышение трёх секунд — 0, аварии процесса — 0.
- Проверены отдельные рабочие сценарии (206) — `abc.836.pas`, `abc.837.pas`, `abc.838.pas`, `abc.839.pas`, `abc_test.818.pas`, `abc_test.819.pas`, `abcfilter.820.pas`, `abcfilter.823.pas`, `abcsem.821.pas`, `abcsem.824.pas`, `bad.pas`, `bad10.pas`, `bcad.473.pas`, `bmp.756.pas`, `bmp.766.pas`, `bmp.774.pas`, `bmp.778.pas`, `brd.754.pas`, `brd.764.pas`, `brd.775.pas`, `brd.779.pas`, `cave.804.pas`, `cave.806.pas`, `cave.808.pas`, `cds.790.pas`, `chain.660.pas`, `chain.767.pas`, `chain.769.pas`, `chain.771.pas`, `chess.268.pas`, `chess.479.pas`, `chess.505.pas`, `chn.793.pas`, `chp.pas`, `chp10.pas`, `cnv.833.pas`, `config.292.pas`, `config.pas`, `cpm.250.pas`, `cremdl.pas`, `cremdl10.pas`, `csh.817.pas`, `d31g.828.pas`, `d31g.829.pas`, `dmp.pas`, `dpm.830.pas`, `dry.291.pas`, `dry.451.pas`, `dry.485.pas`, `dry.577.pas`, `dry.pas`, `dsu.293.pas`, `dsu.pas`, `dwnd.831.pas`, `ex.pas`, `f.194.pas`, `f.474.pas`, `fed.536.pas`, `fed.795.pas`, `fed.796.pas`, `find.177.pas`, `fnt.pas`, `fschk.pas`, `fsdb.294.pas`, `fsdb.pas`, `gc11.259.pas`, `gc11.458.pas`, `genlib.768.pas`, `genlib.770.pas`, `genlib.772.pas`, `genlib.791.pas`, `genlib.pas`, `genlib10.pas`, `genlib6.pas`, `genlib_cds.pas`, `genlib_iv.pas`, `gph.755.pas`, `gph.765.pas`, `gph.776.pas`, `gph.780.pas`, `grep.pas`, `heap_tst.pas`, `hel.pas`, `hello.pas`, `hi.pas`, `human.pas`, `int.841.pas`, `ipecho.140.pas`, `kar.pas`, `kc.279.pas`, `krest.154.pas`, `krest.487.pas`, `krest7.488.pas`, `krest7.pas`, `ld.81.pas`, `lexicon.82.pas`, `link.pas`, `logic.826.pas`, `lr.810.pas`, `lr.812.pas`, `lr.814.pas`, `m2_t9p5d7.pas`, `msdos.137.pas`, `msex.336.pas`, `msex.pas`, `msflx.pas`, `mshell.295.pas`, `mshell.pas`, `nettest.pas`, `new.613.pas`, `new.661.pas`, `newcond.834.pas`, `newcond.835.pas`, `oldls.pas`, `oldmv.pas`, `orbit.827.pas`, `pc.144.pas`, `pc_t9p5d7.pas`, `pcn.145.pas`, `ped.726.pas`, `ped.727.pas`, `ped.728.pas`, `ped.731.pas`, `ped.734.pas`, `ped.738.pas`, `ped.742.pas`, `ped.746.pas`, `pedgd.832.pas`, `perc.798.pas`, `perc.800.pas`, `perc.802.pas`, `pf.195.pas`, `pf.475.pas`, `pfe.196.pas`, `pfe.476.pas`, `piano.799.pas`, `piano.801.pas`, `piano.803.pas`, `pkc.pas`, `pkr.pas`, `plotter.pas`, `plotter_leo.pas`, `prg48.pas`, `prom.447.pas`, `prom.450.pas`, `ptp.pas`, `pwb.271.pas`, `r2.699.pas`, `r2.701.pas`, `r2.711.pas`, `remind.281.pas`, `robot.700.pas`, `robot.702.pas`, `robot.712.pas`, `rtflx.253.pas`, `rus.pas`, `senv.pas`, `setkb.282.pas`, `shift.614.pas`, `shift.662.pas`, `sig.601.pas`, `sig.615.pas`, `sig.663.pas`, `sig.pas`, `sig10.pas`, `sk86.578.pas`, `sort.283.pas`, `speed.747.pas`, `speed.757.pas`, `strtest.pas`, `t.197.pas`, `t.477.pas`, `t.482.pas`, `t.794.pas`, `t.797.pas`, `te.816.pas`, `testgraphics0.840.pas`, `tetris.811.pas`, `tetris.813.pas`, `tetris.815.pas`, `tl.386.pas`, `tl.616.pas`, `tl.664.pas`, `tl.748.pas`, `tl.758.pas`, `tm.753.pas`, `tm.763.pas`, `tn.571.pas`, `tn.602.pas`, `tn.617.pas`, `tn.648.pas`, `tn.665.pas`, `turbo2x.181.pas`, `turbohi.pas`, `udav.805.pas`, `udav.807.pas`, `udav.809.pas`, `ve.749.pas`, `ve.759.pas`, `voc.822.pas`, `voc.825.pas`, `vs.751.pas`, `vs.761.pas`, `vx.pas`, `wm.789.pas`, `zero.pas`.

Для `msdos.137.pas`, `pc.144.pas`, `pcn.145.pas` и `ipecho.140.pas` проверены создание, запуск, ожидание и завершение фонового процесса. На XD1 без дополнительных устройств три сетевые команды возвращают код 143. С подключённым образом arc0 проверены эхо-ответ и чтение и запись через `dk5` и `dos0`. Каждый запуск обрабатывает один локальный запрос.

[Проверка дополнительных команд](fpc/tests/testextra.py) включает терминальный ввод в logic и ABC, построение orbit, демонстрации dpm и dwnd, цветовые полосы testgraphics0 и вывод pedGD. Для cnv используется плата mbus, для newcond тестовая цепь версии 21. Обе версии d31g создают объекты, которые затем открывает gc11. Для всех четырёх вариантов ABC проверены вызов echo в Shell, сохранение очереди и продолжение записи после перезапуска.

[Архивные программы](fpc/tests/testarchiveapps.py) проверяются на временных образах. Для Cave и Udav проверены рекорды, для lr и tetris изменение экрана, для te копирование, удаление и вставка области, запись подписи, повторная загрузка проекта и сохранение семи окон. Проверены словарные операции ABC, статистика csh и обмен файлом между XD и несмежными кластерами FAT12, создание и удаление файлов и каталогов на FAT12 и FAT16. Для FAT12 и FAT16 проверено монтирование в оболочке, для PROM два варианта виртуального программатора, для INT выполнение тестового кода и дисковый ввод-вывод. В voc проверено слияние, в abcFilter и abcsem доступен терминальный режим.

[Прикладные утилиты](fpc/tests/testutilities.py) проверяют сохранение в EX, создание каталога в KC, извлечение файла CP/M, обмен текстовыми и двоичными файлами RT-11 и выгрузку глифов bCAD. При включённом PED_GRAPH проверяются обе версии GC11 на модели SR-71, меню Picture архивной bCAD и графические тесты.

Обе версии `msex` и `msflx` открывают каталог FAT12 на временном образе `fd0`. Для `msflx` также проверено удаление файла в копии. На стандартном XD1 дискету нужно подключить отдельно. [Примеры запуска](fpc/README.md#дискеты-fat12).

[Генераторы PED](fpc/README.md#корпуса-компонентов-ped-и-вывод-plotter) проверены по 18 архивным образцам для каждой из трёх версий. Проверки также охватывают два генератора CDS, обе версии `cremdl`, повторное чтение моделей через `tn.602.pas` и SVG двух примеров Plotter.

[Ранний блочный BIO](fpc/README.md#ранние-программы-с-блочным-bio) проверен на `rus`, `fnt`, `dmp` и `prg48`. Проверены переход через границу блока, сохранение исходного файла при нехватке места, граница буфера, адресация слов и контрольные суммы ABS. Обе версии `T9P5D7` проверяют вывод через `InOut`.

[Словари LEXICON](fpc/README.md#словари-сообщений-lexicon) проверены через `hi` в другой задаче с двумя словарями и повторной регистрацией после остановки службы. Проверены создание и чтение `PASS.WD`, обе версии `mshell` с параметром, вывод `ptp` на терминал, отбор событий `remind` и просмотр таблицы процедур в `vx`.

[Архивы и упакованные программы](fpc/README.md#архивы-и-упакованные-программы) проверены после перезапуска. `kar` и `pkr` восстанавливают пустой, короткий и двоичный файлы. Для `pkc` проверен запуск `ascii.cod` и `hi.cod` без поиска в `/bin`.

[Системные утилиты](fpc/README.md#проверка-и-восстановление-xd) проверены на временных образах. `fschk` и обе версии `fsdb` восстанавливают карту блоков до побайтного совпадения с исходной. Обе версии `dsu` видят защищённый диск. Для обеих версий `config` проверено создание и повторное чтение `.boot`, для `link` — сборка и запуск `hi`, `ascii` и `echo` после перезапуска с проверкой вывода, для `oldmv` — перенос двух файлов.

[Логический диск LD](fpc/README.md#логический-диск-ld) доступен другим задачам сеанса. Проверены создание, форматирование, монтирование, запись и чтение после перезапуска, а также остановка владельца занятого тома. У `setkb.282.pas` проверены перенос таблицы между задачами и её сброс.

При запуске без параметров на XD1 только для чтения `zero.pas` и `nettest.pas` возвращают код защиты от записи. В отдельных тестах `zero` работает на временном томе, а `nettest` записывает 6 МиБ в копию XD1. После перезапуска проверяется содержимое файла. Для `fed.536.pas` проверяется запуск с шрифтами в графической сборке.

Без отдельной команды остались следующие группы.

- расширение редактора — 1
- пустая программа — 2
- тест без наблюдаемого результата — 2
- повтор реализации Xonix — 2

Для `zero` нужен отдельный образ, поскольку утилита заполняет свободное пространство.

## Очередь основных утилит

- `config.m` — проверить подключение
- `dry.m` — проверить подключение
- `dsu.m` — проверить подключение
- `fschk.m` — проверить подключение
- `fsdb.m` — проверить подключение
- `grep.m` — проверить подключение
- `hi.m` — проверить подключение
- `human.m` — проверить подключение
- `kar.m` — проверить подключение
- `krest7.m` — проверить подключение
- `link.m` — проверить подключение
- `mas.m` — проверить подключение
- `msex.m` — проверить подключение
- `msflx.m` — проверить подключение
- `mshell.m` — проверить подключение
- `pkc.m` — проверить подключение
- `pkr.m` — проверить подключение
- `ptp.m` — проверить подключение
- `turbohi.m` — проверить подключение
- `vx.m` — проверить подключение
- `zero.m` — проверить подключение

## Неполные исходники и фрагменты

- `src/users/cds/cds/menu_fmt.m` — `fragment`
- `src/users/eugene/cds/pedDigitizer.m` — `incomplete`
- `src/users/eugene/cds/vector.m` — `fragment`
- `src/users/eugene/ped.1/igd.m` — `fragment`
- `src/users/eugene/ped.10/pedDigitizer.m` — `incomplete`
- `src/users/eugene/ped.10/vector.m` — `fragment`
- `src/users/eugene/vmcpu/intVM.m` — `incomplete`
- `src/users/eugene/vmcpu.2/intVM.m` — `incomplete`
