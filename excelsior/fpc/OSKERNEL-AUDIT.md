# Аудит переноса osKernel.m

Все 54 имени из [osKernel.d](../src/sys/os/osKernel.d) имеют публичный метод Pascal. Из 21 ранее отмеченного расхождения в 17 процедурах исправлена основная логика. Оставлены четыре различия, перечисленные ниже. Пять проверок поведения на VM и FPC совпадают. Для длины строки со встроенным NUL сохранён вариант Pascal.

В [osKernel.m](../src/sys/os/osKernel.m) найдено 95 реализаций верхнего уровня и 22 вложенные. Предварительное объявление `header` в строке 1909 не учитывается повторно. Вложенные процедуры обозначены через точку. Статус относится к конкретной процедуре, без переноса оценки на всё дерево её вызовов.

| Статус | Все | Из них API | Критерий |
|---|---:|---:|---|
| С | 22 | 14 | При чтении основного алгоритма различий не найдено. Полная эквивалентность не доказана. |
| А | 81 | 38 | Реализация адаптирована к среде хоста, изменены представление данных, интерфейс или механизм исполнения. |
| Р | 4 | 2 | Выделено конкретное расхождение в результатах, ветвлении или освобождении ресурсов. Есть и намеренные защитные проверки. |
| Н | 10 | 0 | Прямого аналога нет. Девять аппаратных примитивов и обработка дополнительных сегментов MEM. |

Приоритет классификации идёт от отсутствующего аналога к конкретному расхождению, затем к адаптации. Числа отражают ручную классификацию процедур. Делить их на объём исходника для получения процента готовности ОС нельзя.

## Оставленные отличия

- `put_str` сохраняет байты после нуля. [Strings.len](../src/sys/pure/Strings.m#L78) в Modula-2 останавливается на первом нуле.
- `finish` освобождает все захваченные мьютексы. В исходнике изменение поля next при передаче владения может оборвать обход.
- `_dealloc` выявляет перекрывающиеся участки перед объединением.
- `DEALLOCATE` отклоняет возврат занятого блока из чужой области.

Отдельно учитываются адаптации среды исполнения. Например, после kill хранятся номера родителя и соседней задачи, поскольку сами объекты могут быть освобождены. Пустой обработчик часов занимает слот и пропускается при вызове. Пустой финализатор вызывает программную ловушку. Вместо аппаратных векторов и вытесняющего таймера используется кооперативный планировщик.

## Воспроизведение

Из каталога `excelsior/fpc` выполните

```sh
make audit-oskernel
make reference-oskernel
make reference
```

[Проверка имён](tests/check_oskernel.py) сверяет таблицу с объявлениями и точками входа. [Тесты ядра](tests/testoskernel.pas) и [тесты памяти](tests/testareas.pas) используют эталоны VM и локальные утверждения. Для ядра важны 13 состояний [областей](tests/area.ref), 12 результатов [примитивов](tests/kernel.ref) и 14 результатов [планировщика](tests/scheduler.ref). Эти эталоны охватывают только конкретные сценарии.

[Гостевая программа](tests/auditref.m) скомпилирована и выполнена на оригинальной Excelsior в Kronos3vm. Команда `make reference-oskernel` проверяет [шесть сохранённых значений](tests/audit.ref) на отдельной временной копии дисков. Порядок загрузки модулей влияет на распределение памяти, поэтому для arearef используется другая копия.

[Пробы Pascal](tests/auditoskernel.pas) входят в `test-oskernel`. Пять сравнений с VM обязательны. Для `put_str` тест печатает оба размера и проверяет сохранность данных после внутреннего нуля. Прогон выполнен на Darwin ARM64 с FPC 3.2.2.

| Сценарий | Оригинал на VM | Free Pascal |
|---|---|---|
| stop нового процесса | T = 00h | T = 00h |
| suspend нового процесса на 0 тиков при положительном timer | _suspended (2) | _suspended (2) |
| put_str для байтов A, NUL, B, C | 4 байта с выравниванием | 8 байт |
| show_env при занятом mutex и delay=0 | _wait (3) | _wait (3) |
| copy_env пустой задачи в NIL | ok (0) | ok (0) |
| papa после kill при живом родителе | идентификатор совпал (1) | идентификатор совпал (1) |

Локальные тесты дополнительно проверяют начальную защиту task0, соседние дубли обработчика, завершение с аргументом ABORT и без него, повторный запуск финализаторов, удаление заголовка и чтение номеров уже освобождённых задач.

Уровень модуля также различается. В [начальном блоке](../src/sys/os/osKernel.m#L2216) включается bug.print и создаётся сигнал not_empty. В [конструкторе порта](src/sys/os/oskernel_env.inc) отладочный обработчик изначально пуст, сбор закрытых задач выполняет диспетчер. Маска вычисляется для CPU 6 в режиме WS. Стартовое имя Excelsior iV 1.31 записывается через put_str.

## Контекст и аппаратные процессы

| Modula-2 | Интерфейс | Статус | Участок Pascal | Результат сверки |
|---|---|---|---|---|
| [`_activ`](../src/sys/os/osKernel.m#L28) | — | А | [`TKernel.active`](src/sys/os/oskernel_scheduler.inc#L81) | Текущий объект вместо регистра процессора. |
| [`getm`](../src/sys/os/osKernel.m#L30) | — | Н | — | Чтения аппаратной маски нет. |
| [`setm`](../src/sys/os/osKernel.m#L31) | — | Н | — | Записи маски CPU нет. set_mask вычисляет значение для дескриптора. |
| [`di`](../src/sys/os/osKernel.m#L33) | — | Н | — | Запрет аппаратных прерываний не переносился. |
| [`ei`](../src/sys/os/osKernel.m#L34) | — | Н | — | Восстановления аппаратной маски нет. |
| [`tr`](../src/sys/os/osKernel.m#L36) | — | Н | — | Проверки флага IDLE инструкцией TR нет. |
| [`trap`](../src/sys/os/osKernel.m#L38) | — | А | [`TKernel.trap`](src/sys/os/oskernel_scheduler.inc#L550) | Программный вектор 3Fh и поле T. |
| [`transfer`](../src/sys/os/osKernel.m#L40) | — | А | [`TKernel.transfer`](src/sys/os/oskernel_scheduler.inc#L87) | Передача стека через ExContext и диспетчер хоста. |
| [`quit`](../src/sys/os/osKernel.m#L42) | — | Н | — | Нет останова процессора с кодом Kronos. |
| [`check_p_stack`](../src/sys/os/osKernel.m#L44) | — | Н | — | Проверки запаса стека перед каждой операцией нет. |
| [`assert`](../src/sys/os/osKernel.m#L47) | — | А | [`check_signal`](src/sys/os/oskernel_scheduler.inc#L274) | Вместо общей проверки слова используются отдельные проверки и исключения Pascal. |
| [`ws`](../src/sys/os/osKernel.m#L55) | — | Н | — | Режим WS передаётся явно, инструкция определения отсутствует. |
| [`Halt0`](../src/sys/os/osKernel.m#L58) | — | А | [`process.Execute`](src/sys/os/oskernel_scheduler.inc#L64) | Возврат устанавливает 47h без изменения аппаратной маски. |
| [`new_process`](../src/sys/os/osKernel.m#L64) | API | А | [`NewKronosProcess`](platform/exkronosprocess.pas#L22) | Гостевой дескриптор получает halt0, владельца и маску извне. Нативный вариант создаёт объект. |
| [`new_process.procEntry`](../src/sys/os/osKernel.m#L79) | — | С | [`decode`](platform/exkronosprocess.pas#L26) | Младшие 24 бита задают адрес. |
| [`new_process.procNo`](../src/sys/os/osKernel.m#L82) | — | С | [`decode`](platform/exkronosprocess.pas#L26) | Старший байт выбирает процедуру. |
| [`extract`](../src/sys/os/osKernel.m#L114) | API | А | [`ExtractKronos`](platform/exkronosprocess.pas#L55) | Гостевой стек ограничен 256 кадрами. Нативная перегрузка выводит поля дескриптора. |
| [`extract.find_proc`](../src/sys/os/osKernel.m#L116) | — | А | [`find_proc`](platform/exkronosprocess.pas#L59) | Выбирается ближайшая процедура, повреждённые таблицы проверяются раньше. |
| [`extract.inv`](../src/sys/os/osKernel.m#L152) | — | А | [`TWordArena.ValidBytes`](platform/exwordarena.pas#L56) | Проверка диапазона в арене с учётом размера чтения. |
| [`extract.inv_g`](../src/sys/os/osKernel.m#L157) | — | А | [`readModule`](platform/exkronosprocess.pas#L74) | Проверяются таблица и строка имени в гостевой памяти. |
| [`extract.get`](../src/sys/os/osKernel.m#L165) | — | А | [`ExtractKronos`](platform/exkronosprocess.pas#L55) | Контроль циклов и отдельная диагностика недоступных кадров. |

## Очереди и переключение процессов

| Modula-2 | Интерфейс | Статус | Участок Pascal | Результат сверки |
|---|---|---|---|---|
| [`prs`](../src/sys/os/osKernel.m#L234) | — | А | [`TKernel.active`](src/sys/os/oskernel_scheduler.inc#L81) | Хранится ссылка current. |
| [`queue`](../src/sys/os/osKernel.m#L236) | — | А | [`TKernel.q_wait`](src/sys/os/oskernel_scheduler.inc#L129) | Узел встроен в объект процесса. |
| [`IdleProc`](../src/sys/os/osKernel.m#L241) | — | А | [`TKernel.step`](src/sys/os/oskernel_scheduler.inc#L562) | При пустой очереди выполняется OnIdle или программный тик. |
| [`IdleProc.idle`](../src/sys/os/osKernel.m#L242) | — | Н | — | Аппаратной команды ожидания нет. |
| [`active`](../src/sys/os/osKernel.m#L255) | API | А | [`TKernel.active`](src/sys/os/oskernel_scheduler.inc#L81) | На стеке диспетчера возвращается процесс task0. |
| [`start`](../src/sys/os/osKernel.m#L259) | API | С | [`TKernel.start`](src/sys/os/oskernel_scheduler.inc#L170) | Только новый процесс передаётся в resume. |
| [`q_wait`](../src/sys/os/osKernel.m#L271) | — | А | [`TKernel.q_wait`](src/sys/os/oskernel_scheduler.inc#L129) | Снятие с ready и постановка в очередь. Диспетчер блокировать нельзя. |
| [`q_send`](../src/sys/os/osKernel.m#L297) | — | А | [`TKernel.q_send`](src/sys/os/oskernel_scheduler.inc#L140) | Очищаются все очереди ожидания, дополнительно вызывается onWake. |
| [`finish`](../src/sys/os/osKernel.m#L338) | — | Р | [`TKernel.finish`](src/sys/os/oskernel_scheduler.inc#L408) | Цикл освобождает все мьютексы. В оригинале ссылка next меняется до перехода к следующему узлу. |
| [`wait_halt`](../src/sys/os/osKernel.m#L373) | — | А | [`TKernel.stop`](src/sys/os/oskernel_scheduler.inc#L421) | Встроено в stop. Для диспетчера выполняются шаги, для рабочего процесса подменяется сигнал. |
| [`stop`](../src/sys/os/osKernel.m#L385) | API | С | [`TKernel.stop`](src/sys/os/oskernel_scheduler.inc#L421) | Для нового и приостановленного процесса finish сохраняет T. У готового без защиты устанавливается 50h. |
| [`tie_to_timeq`](../src/sys/os/osKernel.m#L416) | — | С | [`TKernel.tie_to_timeq`](src/sys/os/oskernel_scheduler.inc#L154) | Сортировка по сроку, равные сроки обслуживаются по очереди. |
| [`delay`](../src/sys/os/osKernel.m#L439) | API | А | [`TKernel.delay`](src/sys/os/oskernel_scheduler.inc#L211) | Одиночный процесс может уступить управление для таймера или OnIdle. |
| [`_suspend`](../src/sys/os/osKernel.m#L472) | — | С | [`TKernel._suspend`](src/sys/os/oskernel_scheduler.inc#L185) | При истёкшем сроке возвращается до сброса suspend_tag. Диспетчер позволяет процессу продолжить работу. |
| [`suspend`](../src/sys/os/osKernel.m#L491) | API | А | [`TKernel.suspend`](src/sys/os/oskernel_scheduler.inc#L194) | Для нового процесса даже нулевая задержка ставит узел в timeq. Хост поддерживает уведомление при пробуждении. |
| [`resume`](../src/sys/os/osKernel.m#L518) | API | А | [`TKernel.resume`](src/sys/os/oskernel_scheduler.inc#L173) | Возврат в ready также сбрасывает callback ожидания. |
| [`lock`](../src/sys/os/osKernel.m#L555) | API | С | [`TKernel.lock`](src/sys/os/oskernel_scheduler.inc#L235) | Увеличение вложенности guard. |
| [`unlock`](../src/sys/os/osKernel.m#L561) | API | С | [`TKernel.unlock`](src/sys/os/oskernel_scheduler.inc#L238) | При нулевой глубине приоритет у trap(50h), затем приостановка. |
| [`set_prio`](../src/sys/os/osKernel.m#L582) | API | А | [`TKernel.set_prio`](src/sys/os/oskernel_scheduler.inc#L227) | При переходе через ноль уступает только текущий процесс с конкурентом. |

## Сигналы и мьютексы

| Modula-2 | Интерфейс | Статус | Участок Pascal | Результат сверки |
|---|---|---|---|---|
| [`wait`](../src/sys/os/osKernel.m#L601) | API | С | [`TKernel.wait`](src/sys/os/oskernel_scheduler.inc#L279) | Обычное ожидание и захват guard после успеха. |
| [`wait_del`](../src/sys/os/osKernel.m#L617) | API | С | [`TKernel.wait_del`](src/sys/os/oskernel_scheduler.inc#L286) | Учитываются break, таймер и guard при результате 0. |
| [`alt_wait`](../src/sys/os/osKernel.m#L652) | API | А | [`TKernel.alt_wait`](src/sys/os/oskernel_scheduler.inc#L308) | Узлы дополнительных очередей находятся в динамическом массиве. |
| [`alt_wait.alloc`](../src/sys/os/osKernel.m#L654) | — | А | [`TKernel.alt_wait`](src/sys/os/oskernel_scheduler.inc#L308) | SetLength вместо выделения на стеке Kronos. |
| [`send`](../src/sys/os/osKernel.m#L726) | API | С | [`TKernel.send`](src/sys/os/oskernel_scheduler.inc#L352) | Передача единицы сигнала и снятие guard. |
| [`signal`](../src/sys/os/osKernel.m#L741) | API | С | [`TKernel.signal`](src/sys/os/oskernel_scheduler.inc#L341) | Сначала пробуждает ожидающих, остаток добавляет к счётчику. |
| [`broadcast`](../src/sys/os/osKernel.m#L754) | API | С | [`TKernel.broadcast`](src/sys/os/oskernel_scheduler.inc#L358) | Пробуждает всех без накопления сигнала. |
| [`ini_signal`](../src/sys/os/osKernel.m#L762) | API | С | [`TKernel.ini_signal`](src/sys/os/oskernel_scheduler.inc#L267) | Отрицательный счётчик заменяется нулём. |
| [`acquire`](../src/sys/os/osKernel.m#L774) | API | А | [`TKernel.acquire`](src/sys/os/oskernel_scheduler.inc#L384) | Общий путь через acquire_del с бесконечным ожиданием. |
| [`acquire_del`](../src/sys/os/osKernel.m#L795) | API | А | [`TKernel.acquire_del`](src/sys/os/oskernel_scheduler.inc#L369) | Поддерживает рекурсию и таймер. На стеке диспетчера блокировка возвращает False. |
| [`release`](../src/sys/os/osKernel.m#L826) | API | С | [`TKernel.release`](src/sys/os/oskernel_scheduler.inc#L398) | При счётчике ≤0 восстанавливается 1. Последний release передаёт владение ожидающему. |
| [`ini_mutex`](../src/sys/os/osKernel.m#L849) | API | С | [`TKernel.ini_mutex`](src/sys/os/oskernel_scheduler.inc#L364) | Обнуление владельца, связей и счётчика, установка magic. |

## Часы и исключения

| Modula-2 | Интерфейс | Статус | Участок Pascal | Результат сверки |
|---|---|---|---|---|
| [`Clock`](../src/sys/os/osKernel.m#L871) | — | А | [`TKernel.Clock`](src/sys/os/oskernel_scheduler.inc#L515) | Тик через tick_clock и выбор процесса через step. Нет аппаратного вытеснения и WS flush. |
| [`insert_action`](../src/sys/os/osKernel.m#L923) | API | А | [`TKernel.insert_action`](src/sys/os/oskernel_scheduler.inc#L476) | Регистрация занимает слот даже для nil. При тике пустой слот безопасно пропускается. |
| [`remove_action`](../src/sys/os/osKernel.m#L933) | API | С | [`TKernel.remove_action`](src/sys/os/oskernel_scheduler.inc#L482) | После сдвига индекс увеличивается, соседний дубль сохраняется. |
| [`next_ready`](../src/sys/os/osKernel.m#L956) | — | А | [`TKernel.next_ready`](src/sys/os/oskernel_scheduler.inc#L531) | Нет сверки traps с ipted. Ошибка под защитой завершает процесс вместо quit всей машины. |
| [`interrupt`](../src/sys/os/osKernel.m#L994) | — | А | [`TKernel.interrupt`](src/sys/os/oskernel_scheduler.inc#L557) | Программная передача номера вместо цикла чтения векторов. |

## Память и запуск

| Modula-2 | Интерфейс | Статус | Участок Pascal | Результат сверки |
|---|---|---|---|---|
| [`_alloc`](../src/sys/os/osKernel.m#L1039) | — | С | [`TKernelMemory._alloc`](src/sys/os/osKernel.pas#L85) | Первый подходящий участок, поглощение слишком малого остатка. |
| [`_dealloc`](../src/sys/os/osKernel.m#L1060) | — | Р | [`TKernelMemory._dealloc`](src/sys/os/osKernel.pas#L107) | Перед объединением смежных участков отклоняется перекрытие. |
| [`ini_area`](../src/sys/os/osKernel.m#L1078) | — | А | [`TKernelMemory.ini_area`](src/sys/os/osKernel.pas#L127) | Заполняется совместимая запись. Блокировка реализована на хосте. |
| [`info`](../src/sys/os/osKernel.m#L1086) | API | А | [`TKernelMemory.info`](src/sys/os/osKernel.pas#L134) | Суммирование свободных слов work под общей блокировкой. |
| [`vis`](../src/sys/os/osKernel.m#L1099) | — | А | [`TKernel.vis`](src/sys/os/oskernel_env.inc#L141) | Десятичное представление срезов, формат вывода изменён. |
| [`vis_common`](../src/sys/os/osKernel.m#L1107) | API | А | [`TKernel.vis_common`](src/sys/os/oskernel_env.inc#L149) | Обход общего списка без исходного mem_lock. |
| [`vis_block`](../src/sys/os/osKernel.m#L1114) | — | А | [`vis_block`](src/sys/os/oskernel_env.inc#L154) | Для каждого блока выводятся также срезы из его списка head. |
| [`vis_area`](../src/sys/os/osKernel.m#L1124) | API | А | [`TKernel.vis_area`](src/sys/os/oskernel_env.inc#L152) | Показывает блоки busy и work со срезами, дополнительно выводит итог области. |
| [`ALLOCATE`](../src/sys/os/osKernel.m#L1135) | API | А | [`TKernelMemory.ALLOCATE`](src/sys/os/osKernel.pas#L150) | Поиск в work и общем пуле, добавлена проверка переполнения размера. |
| [`ALLOCATE.common_alloc`](../src/sys/os/osKernel.m#L1137) | — | С | [`common_alloc`](src/sys/os/osKernel.pas#L153) | Крупные блоки идут в busy, остатки в work. |
| [`DEALLOCATE`](../src/sys/os/osKernel.m#L1200) | API | Р | [`TKernelMemory.DEALLOCATE`](src/sys/os/osKernel.pas#L209) | Чужой busy-блок отклоняется, в оригинале возможен возврат в общий пул. |
| [`new`](../src/sys/os/osKernel.m#L1245) | API | А | [`TKernelMemory.new`](src/sys/os/osKernel.pas#L255) | Резерв записи области из system под общей блокировкой. |
| [`delete`](../src/sys/os/osKernel.m#L1253) | API | А | [`TKernelMemory.delete`](src/sys/os/osKernel.pas#L266) | Возврат списков и записи области под блокировкой хоста. |
| [`delete._release`](../src/sys/os/osKernel.m#L1255) | — | С | [`_release`](src/sys/os/osKernel.pas#L268) | Обход списка с возвратом блоков и увеличением free. |
| [`ini_memory`](../src/sys/os/osKernel.m#L1279) | — | А | [`TKernelMemory.ini_memory`](src/sys/os/osKernel.pas#L289) | Один непрерывный сегмент заданного размера без загрузочных адресов 85h и 88h. |
| [`ini_memory.memory`](../src/sys/os/osKernel.m#L1283) | — | Н | — | Нет разбора параметров MEM, проверки перекрытий и физической пробы памяти. |
| [`ini_memory.append`](../src/sys/os/osKernel.m#L1320) | — | А | [`TKernelMemory.ini_memory`](src/sys/os/osKernel.pas#L289) | Формирование начального участка, дополнительные сегменты не поддерживаются. |
| [`ini_scheduler`](../src/sys/os/osKernel.m#L1357) | — | А | [`TKernel.ini_scheduler`](src/sys/os/oskernel_env.inc#L199) | guard корневого процесса равен 1. Нет аппаратных векторов и стеков драйверов, task0 вне ready. |
| [`ini_scheduler.malloc`](../src/sys/os/osKernel.m#L1359) | — | А | [`TKernel.ini_scheduler`](src/sys/os/oskernel_env.inc#L199) | Системные структуры размещаются в памяти хоста, нет quit при нехватке общего пула. |

## Окружение

| Modula-2 | Интерфейс | Статус | Участок Pascal | Результат сверки |
|---|---|---|---|---|
| [`new_env`](../src/sys/os/osKernel.m#L1474) | — | А | [`TKernel.new_env`](src/sys/os/oskernel_env.inc#L11) | Имя живёт в строке хоста, данные в словах арены. Обновление сохраняет старые данные при нехватке места. |
| [`put_env`](../src/sys/os/osKernel.m#L1512) | API | А | [`TKernel.put_env`](src/sys/os/oskernel_env.inc#L47) | Массив слов копируется через промежуточную строку. |
| [`put_str`](../src/sys/os/osKernel.m#L1539) | API | Р | [`TKernel.put_str`](src/sys/os/oskernel_env.inc#L56) | Длина учитывает байты после первого NUL, в оригинале используется Strings.len. |
| [`get_env`](../src/sys/os/osKernel.m#L1565) | API | А | [`TKernel.get_env`](src/sys/os/oskernel_env.inc#L61) | Возвращает копию вместо ссылки на данные задачи. |
| [`del_env`](../src/sys/os/osKernel.m#L1589) | API | А | [`TKernel.del_env`](src/sys/os/oskernel_env.inc#L76) | Удаление из списка, имя освобождает менеджер строк Pascal. |
| [`copy_env`](../src/sys/os/osKernel.m#L1609) | API | С | [`TKernel.copy_env`](src/sys/os/oskernel_env.inc#L93) | Проверяет получателя при записи первого публичного значения. Пустое окружение не требует получателя. |
| [`show_env`](../src/sys/os/osKernel.m#L1629) | API | А | [`TKernel.show_env`](src/sys/os/oskernel_env.inc#L112) | В процессе ждёт mutex независимо от delay. Диспетчер не может блокироваться и возвращает busy. |
| [`final`](../src/sys/os/osKernel.m#L1657) | API | А | [`TKernel.final`](src/sys/os/oskernel_tasks.inc#L208) | Список меняется под mutex задачи. Пустой обработчик при выполнении вызывает программную ловушку. |

## Деревья процессов и задач

| Modula-2 | Интерфейс | Статус | Участок Pascal | Результат сверки |
|---|---|---|---|---|
| [`trav`](../src/sys/os/osKernel.m#L1682) | — | А | [`TKernel.abort`](src/sys/os/oskernel_scheduler.inc#L449) | Для процессов используется список потомков, для поиска задач рекурсивный обход в open. |
| [`open`](../src/sys/os/osKernel.m#L1701) | API | А | [`TKernel.open`](src/sys/os/oskernel_tasks.inc#L148) | Поиск в глубину с увеличением opens без общего task_lock. |
| [`reopen`](../src/sys/os/osKernel.m#L1719) | API | А | [`TKernel.reopen`](src/sys/os/oskernel_tasks.inc#L169) | Увеличение opens в кооперативном диспетчере. |
| [`close`](../src/sys/os/osKernel.m#L1727) | API | А | [`TKernel.close`](src/sys/os/oskernel_tasks.inc#L179) | Удаление отложено, очередь защищена от повторной постановки. |
| [`self`](../src/sys/os/osKernel.m#L1739) | API | А | [`TKernel.self_task`](src/sys/os/oskernel_scheduler.inc#L84) | Владелец текущего нативного процесса. |
| [`papa`](../src/sys/os/osKernel.m#L1745) | API | А | [`TKernel.papa`](src/sys/os/oskernel_tasks.inc#L186) | После kill возвращается сохранённый номер родителя без обращения к освобождённому объекту. |
| [`son`](../src/sys/os/osKernel.m#L1753) | API | А | [`TKernel.son`](src/sys/os/oskernel_tasks.inc#L194) | Первый потомок либо −1, без общего task_lock. |
| [`brother`](../src/sys/os/osKernel.m#L1763) | API | А | [`TKernel.brother`](src/sys/os/oskernel_tasks.inc#L200) | После kill сохраняется номер следующей задачи, при отсутствии соседа возвращается −1. |
| [`make_process0`](../src/sys/os/osKernel.m#L1782) | — | А | [`TKernel.new_process`](src/sys/os/oskernel_tasks.inc#L27) | Объект и встроенный узел вместо записи в начале рабочей области. |
| [`make_process1`](../src/sys/os/osKernel.m#L1799) | — | А | [`TKernel.make_process1`](src/sys/os/oskernel_tasks.inc#L49) | Сам выделяет рабочую область и резерв узла, возвращает код ошибки. |
| [`tie`](../src/sys/os/osKernel.m#L1816) | — | А | [`tie_process`](src/sys/os/oskernel_tasks.inc#L42) | Связь с родителем включает наследование server. |
| [`make_process`](../src/sys/os/osKernel.m#L1822) | API | А | [`TKernel.make_process`](src/sys/os/oskernel_tasks.inc#L72) | Общий путь создания с текущей задачей, без захвата её mutex. |
| [`rem_process`](../src/sys/os/osKernel.m#L1844) | API | А | [`TKernel.rem_process`](src/sys/os/oskernel_tasks.inc#L82) | Удаляет и завершённый заголовок задачи, обнуляет ссылки main и prs. Стек активного процесса защищён. |
| [`abort`](../src/sys/os/osKernel.m#L1886) | API | А | [`TKernel.abort`](src/sys/os/oskernel_scheduler.inc#L449) | Пометка потомков перед остановкой, проверка регистрации после переключений. |
| [`create`](../src/sys/os/osKernel.m#L1911) | API | А | [`TKernel.create_task`](src/sys/os/oskernel_tasks.inc#L113) | Дочерняя задача с резервом wspX, часть памяти выделяется на хосте. |
| [`create._self_user`](../src/sys/os/osKernel.m#L1913) | — | А | [`TKernel.create_task`](src/sys/os/oskernel_tasks.inc#L113) | Используется current.task.user без резервного нуля при отсутствии задачи. |
| [`create.new_signal`](../src/sys/os/osKernel.m#L1920) | — | А | [`TKernel.create_task`](src/sys/os/oskernel_tasks.inc#L113) | Фиксированные массивы сигналов вместо отдельных выделений из области. |
| [`create.ini`](../src/sys/os/osKernel.m#L1928) | — | А | [`TKernel.create_task`](src/sys/os/oskernel_tasks.inc#L113) | Сборка дескриптора, заголовка и связей за один вызов. |
| [`run`](../src/sys/os/osKernel.m#L1988) | API | А | [`TKernel.run`](src/sys/os/oskernel_tasks.inc#L140) | Проверяет loaded и создаёт главный процесс без явного захвата t.lock. |
| [`run._run`](../src/sys/os/osKernel.m#L1990) | — | А | [`TKernel.run`](src/sys/os/oskernel_tasks.inc#L140) | Выделение делегировано make_process1, затем устанавливается task_ready. |
| [`closure`](../src/sys/os/osKernel.m#L2020) | — | А | [`TKernel.closure`](src/sys/os/oskernel_tasks.inc#L224) | Запись снимается и освобождается до вызова, в оригинале перемещается указатель parm. |
| [`header`](../src/sys/os/osKernel.m#L2033) | — | А | [`TKernel.header`](src/sys/os/oskernel_tasks.inc#L254) | Цикл управляющих сигналов без исходной пары lock и acquire. При старте ссылка на сигнал обнуляется. |
| [`header.reaction`](../src/sys/os/osKernel.m#L2035) | — | А | [`reaction`](src/sys/os/oskernel_tasks.inc#L256) | В main остаётся последний процесс очистки. Перед повтором освобождаются его потомки и старый дескриптор. |
| [`header.ipr_sons`](../src/sys/os/osKernel.m#L2056) | — | А | [`TKernel.header`](src/sys/os/oskernel_tasks.inc#L254) | Цикл передачи ipr встроен в ветку сигнала. |
| [`header.kill_sons`](../src/sys/os/osKernel.m#L2068) | — | А | [`TKernel.header`](src/sys/os/oskernel_tasks.inc#L254) | Рассылка kill и ожидание завершения через reopen и close. |
| [`header.kill`](../src/sys/os/osKernel.m#L2085) | — | А | [`TKernel.kill`](src/sys/os/oskernel_tasks.inc#L236) | До отключения сохраняются номера parent и bro для запросов по открытой ссылке. |
| [`header.stop`](../src/sys/os/osKernel.m#L2107) | — | С | [`TKernel.header`](src/sys/os/oskernel_tasks.inc#L254) | Без аргумента ABORT сохраняет нулевой результат, перед чтением аргумента проверяются границы стека. |
| [`task_manager`](../src/sys/os/osKernel.m#L2166) | API | А | [`TKernel.task_manager`](src/sys/os/oskernel_tasks.inc#L350) | Очередь разбирается при завершении dispatch или явно. Повторно проверяется opens. |

## Диагностика и параметры

| Modula-2 | Интерфейс | Статус | Участок Pascal | Результат сверки |
|---|---|---|---|---|
| [`_print`](../src/sys/os/osKernel.m#L2184) | — | А | [`TKernel.print`](src/sys/os/oskernel_env.inc#L138) | Отсутствие обработчика эквивалентно пустому выводу. |
| [`set_debug`](../src/sys/os/osKernel.m#L2186) | API | А | [`TKernel.set_debug`](src/sys/os/oskernel_env.inc#L132) | Обработчик принимает готовую строку вместо формата и последовательности слов. |
| [`debug_off`](../src/sys/os/osKernel.m#L2188) | API | А | [`TKernel.debug_off`](src/sys/os/oskernel_env.inc#L135) | Сбрасывает обработчик в nil. |
| [`get_sys_parm`](../src/sys/os/osKernel.m#L2190) | API | А | [`TKernel.get_sys_parm`](src/sys/os/oskernel_env.inc#L180) | Строки со знаком $ выбираются из списка parameters вместо цепочки по адресу 83h. |
| [`set_mask`](../src/sys/os/osKernel.m#L2209) | — | А | [`TKernel.set_mask`](src/sys/os/oskernel_env.inc#L192) | Те же биты для CPU 5 и 6, тип CPU и режим WS передаются явно. |
