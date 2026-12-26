# Последние 239 путей из реестра Excelsior

В партии 239 файлов .m вне штатной сборки. При побайтовом сравнении это 163 разных текста. [Список исходников](fpc/tools/archive-set.txt) фиксирует состав партии. [Таблица](PORT-FILES.csv) содержит пути к сгенерированным файлам и внешние символы.

| Статус | Путей | Что собрано |
|---|---:|---|
| `archive` | 217 | Процедуры и блоки инициализации Pascal с внешними зависимостями |
| `fragment` | 4 | Два варианта Vector, фрагмент меню и составной файл igd |
| `incomplete` | 4 | По две версии intVM и pedDigitizer с неполными телами в оригинале |
| `suite` | 14 | Семь сборников тестов компилятора из двух каталогов |

## Как устроен перевод

[Генератор](fpc/tools/archive_pas.py) создаёт для каждого пути отдельный unit Pascal. Процедуры, ветви, циклы, обращения к полям и вызовы переводятся при сборке. [Библиотека](fpc/runtime/exarchive.pas) дополняет ExValues операциями над записями, массивами, вещественными числами и битовыми полями. Вызов `Run(H, Entry, Args)` заново инициализирует модуль и вызывает выбранную процедуру верхнего уровня. Пустое имя запускает инициализацию. Время жизни локальных процедур ограничено одним вызовом.

В 233 путях есть обращения к внешним службам. Реализацию предоставляет TImports через Require, Lookup, NewValue и Call. К внешним символам относятся также типы и переменные из неразобранных определений, пользовательские распределители памяти и имена, которые генератор не смог разрешить локально. Обращения к полям WITH проверяются динамически. Совместимость представления данных, директивы компилятора, область видимости вложенных модулей и связывание с .d требуют дополнительной проверки. В оболочку автоматически эти программы не регистрируются.

Распознанные последовательности CODE для MOVE, возведения в квадрат, BIT, BBU и BBP выполняются на Pascal с проверками границ. Для остальных 263 блоков в 72 файлах требуются внешние обработчики. Их ключи включают имя процедуры и контрольную сумму инструкций. В каталоге соответствующего unit файл `assembly.txt` содержит ключи и последовательности лексем. Сборка Pascal не подтверждает работу оборудования или кода 8086.

## Что сохранено из повреждённых и составных файлов

- В обоих bmu6.m повреждены участки в testcsh, testinhib и testROM. Генератор использует два интервала из соседнего bmu6.m# по совпадающим текстовым границам. Остальной код берётся из .m.
- В intCPU исправлены разделитель операторов, скобка вызова CoreWR и окончание модуля. В teTop исправлен порядок разыменования. В testgraphics0 пропущена посторонняя строка sadasd.
- В abcTT и Poly перевод заканчивается на завершающей точке модуля. За ней в оригиналах находятся обрывок текста и отдельный пример соответственно.
- Vector и menu_fmt получили оболочки модулей. В igd процедуры перед заголовком включены в pedGD, лишняя закрывающая скобка комментария устранена.
- В intVM процедура Swap пуста и отличается от интерфейса intVM.d. В pedDigitizer процедура BusyRead сразу возвращает FALSE, а SetBoard пуста. Это поведение сохранено.

## Тестовые сборники

Секции разделены строками с символом $. В обеих копиях суммарно 314 секций $cx и 20 реализаций $c переведены в Pascal. Две секции определений T14D1_D сохранены с парными реализациями. Ещё 250 входов без признака компиляции, в том числе заведомо ошибочные программы, сохранены как отдельные файлы `inputN.m`. Они не выдаются за пройденные тесты. Классификация доступна в `cases.txt` рядом с unit. Вызов `RunCase(H, Index)` выбирает перевод по номеру секции начиная с единицы.

[Проверка выполнения](fpc/tests/testarchive.pas) охватывает границы циклов, девять уровней вложенных вызовов, различение длинных имён, построение горизонтального отрезка, вызовы pedDigitizer, отсутствие провайдера, записи, REAL, REM и операции с памятью. Ещё 69 программ из test0, test1 и test2 проверяются по выводу PASS и отсутствию FAIL. В эту группу включены тесты с маркером PASS, которым достаточно WriteString и WriteLn. В тестах стандартной Modula-2 операции AND и OR имеют приоритет умножения и сложения соответственно. Для системных программ сохранён порядок операций MX. Полный набор тестов исторического компилятора не запускался.

## Реестр партии

| Каталог в src | Путей | Файлы | С внешними символами | С внешними CODE |
|---|---:|---|---:|---:|
| `sys/drv6` | 4 | [DK6dq615.m](src/sys/drv6/DK6dq615.m), [DK6fd4110.m](src/sys/drv6/DK6fd4110.m), [boot6fd4110.m](src/sys/drv6/boot6fd4110.m), [boot6rx02.m](src/sys/drv6/boot6rx02.m) | 4 | 4 |
| `sys/drv_leo` | 1 | [VD.m](src/sys/drv_leo/VD.m) | 1 | 1 |
| `sys/drv_sem` | 1 | [VD.m](src/sys/drv_sem/VD.m) | 1 | 1 |
| `sys/drvws` | 1 | [TTwsCMlrm.m](src/sys/drvws/TTwsCMlrm.m) | 1 | 1 |
| `sys/os` | 2 | [deBugWSS.m](src/sys/os/deBugWSS.m), [debugwssio.m](src/sys/os/debugwssio.m) | 2 | 0 |
| `sys/test` | 1 | [wdWStest.m](src/sys/test/wdWStest.m) | 1 | 1 |
| `sys/util/major/#` | 1 | [dsuui.m](src/sys/util/major/%23/dsuui.m) | 1 | 1 |
| `users/cds/cds` | 2 | [cdsIcon.m](src/users/cds/cds/cdsIcon.m), [menu_fmt.m](src/users/cds/cds/menu_fmt.m) | 2 | 0 |
| `users/cds/lib` | 3 | [libheapexc.m](src/users/cds/lib/libheapexc.m), [libwindows6.m](src/users/cds/lib/libwindows6.m), [mousedrv5.m](src/users/cds/lib/mousedrv5.m) | 3 | 3 |
| `users/eugene/abc` | 6 | [abc.m](src/users/eugene/abc/abc.m), [abcTerm.m](src/users/eugene/abc/abcTerm.m), [abcVoc.m](src/users/eugene/abc/abcVoc.m), [voc.m](src/users/eugene/abc/voc.m), [vocVoc.m](src/users/eugene/abc/vocVoc.m), [vocterm.m](src/users/eugene/abc/vocterm.m) | 6 | 0 |
| `users/eugene/abc_new` | 6 | [abc.m](src/users/eugene/abc_new/abc.m), [abcFilter.m](src/users/eugene/abc_new/abcFilter.m), [abcSLE.m](src/users/eugene/abc_new/abcSLE.m), [abcTT.m](src/users/eugene/abc_new/abcTT.m), [abcVoc.m](src/users/eugene/abc_new/abcVoc.m), [abcsem.m](src/users/eugene/abc_new/abcsem.m) | 6 | 0 |
| `users/eugene/ada` | 3 | [ada.m](src/users/eugene/ada/ada.m), [adaLex.m](src/users/eugene/ada/adaLex.m), [lrk.m](src/users/eugene/ada/lrk.m) | 3 | 1 |
| `users/eugene/cds` | 16 | [ImageMisc.m](src/users/eugene/cds/ImageMisc.m), [ModelPbl.m](src/users/eugene/cds/ModelPbl.m), [THG.m](src/users/eugene/cds/THG.m), [Toshiba.m](src/users/eugene/cds/Toshiba.m), [VIDEO.m](src/users/eugene/cds/VIDEO.m), [VisModel.m](src/users/eugene/cds/VisModel.m), [cdsEmul.m](src/users/eugene/cds/cdsEmul.m), [cdsEmulLib.m](src/users/eugene/cds/cdsEmulLib.m), [cdsHeap.m](src/users/eugene/cds/cdsHeap.m), [cdsLoader.m](src/users/eugene/cds/cdsLoader.m), [osCodeInfo.m](src/users/eugene/cds/osCodeInfo.m), [pedDigitizer.m](src/users/eugene/cds/pedDigitizer.m), [pedEditor.m](src/users/eugene/cds/pedEditor.m), [pedScreen.m](src/users/eugene/cds/pedScreen.m), [vector.m](src/users/eugene/cds/vector.m), [videoigd.m](src/users/eugene/cds/videoigd.m) | 15 | 4 |
| `users/eugene/i41` | 16 | [DK6I41.m](src/users/eugene/i41/DK6I41.m), [KB_GD.m](src/users/eugene/i41/KB_GD.m), [bodk6i41.m](src/users/eugene/i41/bodk6i41.m), [boot_fd.m](src/users/eugene/i41/boot_fd.m), [boot_wd.m](src/users/eugene/i41/boot_wd.m), [dtype.m](src/users/eugene/i41/dtype.m), [fd.m](src/users/eugene/i41/fd.m), [gd.m](src/users/eugene/i41/gd.m), [gd_e7004.m](src/users/eugene/i41/gd_e7004.m), [kb_ww.m](src/users/eugene/i41/kb_ww.m), [mem.m](src/users/eugene/i41/mem.m), [memGD.m](src/users/eugene/i41/memGD.m), [sr.m](src/users/eugene/i41/sr.m), [wd.m](src/users/eugene/i41/wd.m), [ww_fr.m](src/users/eugene/i41/ww_fr.m), [ww_lp.m](src/users/eugene/i41/ww_lp.m) | 16 | 14 |
| `users/eugene/keyboard_7004` | 2 | [E7004.m](src/users/eugene/keyboard_7004/E7004.m), [LB7004.m](src/users/eugene/keyboard_7004/LB7004.m) | 2 | 2 |
| `users/eugene/lib286p` | 8 | [BIO.m](src/users/eugene/lib286p/BIO.m), [Formats.m](src/users/eugene/lib286p/Formats.m), [Terminal.m](src/users/eugene/lib286p/Terminal.m), [Time.m](src/users/eugene/lib286p/Time.m), [lowLevel.m](src/users/eugene/lib286p/lowLevel.m), [pcSystem.m](src/users/eugene/lib286p/pcSystem.m), [tskEnv.m](src/users/eugene/lib286p/tskEnv.m), [vme.m](src/users/eugene/lib286p/vme.m) | 8 | 6 |
| `users/eugene/m86o` | 1 | [re.m](src/users/eugene/m86o/re.m) | 1 | 0 |
| `users/eugene/ns` | 4 | [hello.m](src/users/eugene/ns/hello.m), [nsGen.m](src/users/eugene/ns/nsGen.m), [ns_bcb.m](src/users/eugene/ns/ns_bcb.m), [t.m](src/users/eugene/ns/t.m) | 4 | 3 |
| `users/eugene/pc_test` | 7 | [test0.m](src/users/eugene/pc_test/test0.m), [test1.m](src/users/eugene/pc_test/test1.m), [test2.m](src/users/eugene/pc_test/test2.m), [test3.m](src/users/eugene/pc_test/test3.m), [test4.m](src/users/eugene/pc_test/test4.m), [test5.m](src/users/eugene/pc_test/test5.m), [test6.m](src/users/eugene/pc_test/test6.m) | 6 | 0 |
| `users/eugene/ped` | 1 | [pedMouse.m](src/users/eugene/ped/pedMouse.m) | 1 | 1 |
| `users/eugene/ped-exciv` | 6 | [MOUSEwsi.m](src/users/eugene/ped-exciv/MOUSEwsi.m), [bmpGrafic.m](src/users/eugene/ped-exciv/bmpGrafic.m), [mousedrv5.m](src/users/eugene/ped-exciv/mousedrv5.m), [newcond.m](src/users/eugene/ped-exciv/newcond.m), [p1351.m](src/users/eugene/ped-exciv/p1351.m), [peddigitizer.m](src/users/eugene/ped-exciv/peddigitizer.m) | 6 | 5 |
| `users/eugene/ped.1` | 8 | [cdsHeap.m](src/users/eugene/ped.1/cdsHeap.m), [cdsImp.m](src/users/eugene/ped.1/cdsImp.m), [cdsSeq.m](src/users/eugene/ped.1/cdsSeq.m), [cnv.m](src/users/eugene/ped.1/cnv.m), [igd.m](src/users/eugene/ped.1/igd.m), [pedEditor.m](src/users/eugene/ped.1/pedEditor.m), [pedGD.m](src/users/eugene/ped.1/pedGD.m), [pedScreen.m](src/users/eugene/ped.1/pedScreen.m) | 8 | 2 |
| `users/eugene/ped.10` | 16 | [ImageMisc.m](src/users/eugene/ped.10/ImageMisc.m), [ModelPbl.m](src/users/eugene/ped.10/ModelPbl.m), [THG.m](src/users/eugene/ped.10/THG.m), [Toshiba.m](src/users/eugene/ped.10/Toshiba.m), [VIDEO.m](src/users/eugene/ped.10/VIDEO.m), [VisModel.m](src/users/eugene/ped.10/VisModel.m), [cdsEmul.m](src/users/eugene/ped.10/cdsEmul.m), [cdsEmulLib.m](src/users/eugene/ped.10/cdsEmulLib.m), [cdsHeap.m](src/users/eugene/ped.10/cdsHeap.m), [cdsLoader.m](src/users/eugene/ped.10/cdsLoader.m), [osCodeInfo.m](src/users/eugene/ped.10/osCodeInfo.m), [pedDigitizer.m](src/users/eugene/ped.10/pedDigitizer.m), [pedEditor.m](src/users/eugene/ped.10/pedEditor.m), [pedScreen.m](src/users/eugene/ped.10/pedScreen.m), [vector.m](src/users/eugene/ped.10/vector.m), [videoigd.m](src/users/eugene/ped.10/videoigd.m) | 15 | 4 |
| `users/eugene/ped.6` | 7 | [MOUSEwsi.m](src/users/eugene/ped.6/MOUSEwsi.m), [bmpGrafic.m](src/users/eugene/ped.6/bmpGrafic.m), [mousedrv5.m](src/users/eugene/ped.6/mousedrv5.m), [newcond.m](src/users/eugene/ped.6/newcond.m), [p1351.m](src/users/eugene/ped.6/p1351.m), [pedMouse.m](src/users/eugene/ped.6/pedMouse.m), [peddigitizer.m](src/users/eugene/ped.6/peddigitizer.m) | 7 | 6 |
| `users/eugene/ped.9` | 6 | [cdsHeap.m](src/users/eugene/ped.9/cdsHeap.m), [cdsImp.m](src/users/eugene/ped.9/cdsImp.m), [cdsSeq.m](src/users/eugene/ped.9/cdsSeq.m), [pedCU.m](src/users/eugene/ped.9/pedCU.m), [pedEditor.m](src/users/eugene/ped.9/pedEditor.m), [pedScreen.m](src/users/eugene/ped.9/pedScreen.m) | 6 | 1 |
| `users/eugene/ped1` | 6 | [cdsHeap.m](src/users/eugene/ped1/cdsHeap.m), [cdsImp.m](src/users/eugene/ped1/cdsImp.m), [cdsSeq.m](src/users/eugene/ped1/cdsSeq.m), [pedCU.m](src/users/eugene/ped1/pedCU.m), [pedEditor.m](src/users/eugene/ped1/pedEditor.m), [pedScreen.m](src/users/eugene/ped1/pedScreen.m) | 6 | 1 |
| `users/eugene/soft` | 2 | [Gtek.m](src/users/eugene/soft/Gtek.m), [ld.m](src/users/eugene/soft/ld.m) | 2 | 0 |
| `users/eugene/ted` | 2 | [VIDEO.m](src/users/eugene/ted/VIDEO.m), [teTop.m](src/users/eugene/ted/teTop.m) | 2 | 0 |
| `users/eugene/utk6` | 1 | [bmu6.m](src/users/eugene/utk6/bmu6.m) | 1 | 0 |
| `users/eugene/utk6.1` | 1 | [bmu6.m](src/users/eugene/utk6.1/bmu6.m) | 1 | 0 |
| `users/eugene/vmcpu` | 3 | [intCPU.m](src/users/eugene/vmcpu/intCPU.m), [intVM.m](src/users/eugene/vmcpu/intVM.m), [stat.m](src/users/eugene/vmcpu/stat.m) | 2 | 1 |
| `users/eugene/vmcpu.2` | 3 | [intCPU.m](src/users/eugene/vmcpu.2/intCPU.m), [intVM.m](src/users/eugene/vmcpu.2/intVM.m), [stat.m](src/users/eugene/vmcpu.2/stat.m) | 2 | 1 |
| `users/filippov/adds` | 2 | [gtekws.m](src/users/filippov/adds/gtekws.m), [gtekwsq.m](src/users/filippov/adds/gtekwsq.m) | 2 | 1 |
| `users/int` | 6 | [VD.m](src/users/int/VD.m), [int.m](src/users/int/int.m), [intConsol.m](src/users/int/intConsol.m), [intExcp.m](src/users/int/intExcp.m), [intMemory.m](src/users/int/intMemory.m), [intramfile.m](src/users/int/intramfile.m) | 6 | 3 |
| `users/leo/3d3` | 1 | [d31g.m](src/users/leo/3d3/d31g.m) | 1 | 0 |
| `users/leo/3d3.1` | 1 | [d31g.m](src/users/leo/3d3.1/d31g.m) | 1 | 0 |
| `users/leo/game` | 7 | [GameBoard.m](src/users/leo/game/GameBoard.m), [Music.m](src/users/leo/game/Music.m), [cave.m](src/users/leo/game/cave.m), [lr.m](src/users/leo/game/lr.m), [tetris.m](src/users/leo/game/tetris.m), [udav.m](src/users/leo/game/udav.m), [xonix.m](src/users/leo/game/xonix.m) | 7 | 0 |
| `users/leo/games` | 7 | [GameBoard.m](src/users/leo/games/GameBoard.m), [Music.m](src/users/leo/games/Music.m), [cave.m](src/users/leo/games/cave.m), [lr.m](src/users/leo/games/lr.m), [tetris.m](src/users/leo/games/tetris.m), [udav.m](src/users/leo/games/udav.m), [xonix.m](src/users/leo/games/xonix.m) | 7 | 0 |
| `users/leo/graph` | 1 | [testgraphics0.m](src/users/leo/graph/testgraphics0.m) | 1 | 0 |
| `users/leo/pwb` | 1 | [Chain.m](src/users/leo/pwb/Chain.m) | 1 | 0 |
| `users/leo/test` | 1 | [wdWStest.m](src/users/leo/test/wdWStest.m) | 1 | 1 |
| `users/math` | 4 | [Poly.m](src/users/math/Poly.m), [cal.m](src/users/math/cal.m), [logic.m](src/users/math/logic.m), [orbit.m](src/users/math/orbit.m) | 4 | 0 |
| `users/misc/abc` | 6 | [abc.m](src/users/misc/abc/abc.m), [abcFilter.m](src/users/misc/abc/abcFilter.m), [abcSLE.m](src/users/misc/abc/abcSLE.m), [abcTT.m](src/users/misc/abc/abcTT.m), [abcVoc.m](src/users/misc/abc/abcVoc.m), [abcsem.m](src/users/misc/abc/abcsem.m) | 6 | 0 |
| `users/misc/abc/old` | 6 | [abc.m](src/users/misc/abc/old/abc.m), [abcTerm.m](src/users/misc/abc/old/abcTerm.m), [abcVoc.m](src/users/misc/abc/old/abcVoc.m), [voc.m](src/users/misc/abc/old/voc.m), [vocVoc.m](src/users/misc/abc/old/vocVoc.m), [vocterm.m](src/users/misc/abc/old/vocterm.m) | 6 | 0 |
| `users/misc/f77` | 7 | [fDcl.m](src/users/misc/f77/fDcl.m), [fExpr.m](src/users/misc/f77/fExpr.m), [fExt.m](src/users/misc/f77/fExt.m), [fGen.m](src/users/misc/f77/fGen.m), [fHeap.m](src/users/misc/f77/fHeap.m), [fScan.m](src/users/misc/f77/fScan.m), [fn.m](src/users/misc/f77/fn.m) | 7 | 0 |
| `users/misc/f77.2` | 8 | [CodeFiles.m](src/users/misc/f77.2/CodeFiles.m), [ForIO.m](src/users/misc/f77.2/ForIO.m), [fcGen.m](src/users/misc/f77.2/fcGen.m), [fcScan.m](src/users/misc/f77.2/fcScan.m), [fcTproc.m](src/users/misc/f77.2/fcTproc.m), [for.m](src/users/misc/f77.2/for.m), [lkPass.m](src/users/misc/f77.2/lkPass.m), [objFile.m](src/users/misc/f77.2/objFile.m) | 8 | 0 |
| `users/misc/games` | 7 | [GameBoard.m](src/users/misc/games/GameBoard.m), [Music.m](src/users/misc/games/Music.m), [cave.m](src/users/misc/games/cave.m), [lr.m](src/users/misc/games/lr.m), [tetris.m](src/users/misc/games/tetris.m), [udav.m](src/users/misc/games/udav.m), [xonix.m](src/users/misc/games/xonix.m) | 7 | 0 |
| `users/misc/mc/kr` | 2 | [pcGen.m](src/users/misc/mc/kr/pcGen.m), [sk.m](src/users/misc/mc/kr/sk.m) | 2 | 1 |
| `users/misc/mc/mx` | 4 | [mxGen.m](src/users/misc/mc/mx/mxGen.m), [mxObj.m](src/users/misc/mc/mx/mxObj.m), [mxPars.m](src/users/misc/mc/mx/mxPars.m), [mxSym.m](src/users/misc/mc/mx/mxSym.m) | 4 | 0 |
| `users/misc/mc/pc` | 1 | [tester.m](src/users/misc/mc/pc/tester.m) | 1 | 0 |
| `users/misc/modula2tests` | 7 | [test0.m](src/users/misc/modula2tests/test0.m), [test1.m](src/users/misc/modula2tests/test1.m), [test2.m](src/users/misc/modula2tests/test2.m), [test3.m](src/users/misc/modula2tests/test3.m), [test4.m](src/users/misc/modula2tests/test4.m), [test5.m](src/users/misc/modula2tests/test5.m), [test6.m](src/users/misc/modula2tests/test6.m) | 6 | 0 |
| `users/misc/pcc/m2` | 2 | [c_run.m](src/users/misc/pcc/m2/c_run.m), [k_run.m](src/users/misc/pcc/m2/k_run.m) | 2 | 1 |
| `users/misc/wnd` | 2 | [dpm.m](src/users/misc/wnd/dpm.m), [dwnd.m](src/users/misc/wnd/dwnd.m) | 2 | 1 |
| `users/misc/wordmaker` | 9 | [WMBlMenu.m](src/users/misc/wordmaker/WMBlMenu.m), [WMBuffer.m](src/users/misc/wordmaker/WMBuffer.m), [WMEdBuf.m](src/users/misc/wordmaker/WMEdBuf.m), [WMFiles.m](src/users/misc/wordmaker/WMFiles.m), [WMQuick.m](src/users/misc/wordmaker/WMQuick.m), [WMReform.m](src/users/misc/wordmaker/WMReform.m), [WMScreen.m](src/users/misc/wordmaker/WMScreen.m), [WMUtil.m](src/users/misc/wordmaker/WMUtil.m), [wm.m](src/users/misc/wordmaker/wm.m) | 9 | 0 |
