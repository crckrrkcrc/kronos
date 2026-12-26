# Аудит osLoader

Проверены 26 процедур [реализации](../src/sys/os/osLoader.m), включая вложенные, и пять точек входа [интерфейса](../src/sys/os/osLoader.d). Создание загрузчика task0 перенесено в [конструктор TLoader](src/sys/os/osLoader.pas#L170).

## Воспроизведение

Из каталога `excelsior/fpc` выполните `make audit-osloader`. Цель проверяет карту процедур, связывание 24 модулей MX, три события инициализации и 32 результата [отдельной пробы](tests/loadedge.inc) по [эталону](tests/loadedge.ref). Команда `make reference-osloader` заново компилирует [программу Modula-2](tests/loadedge.m) и запускает её в Kronos3vm на временных копиях дисков. Сравнение учитывает порядок всех строк.

Проба создаёт два минимальных образа без исполнения команд. Она проверяет число обращений к поиску, диагностику, поля unpack, приоритет кеша над глобальной областью и сохранение старых кодов при неудачной повторной загрузке. Дополнительно тест Pascal проверяет откат при исключении поиска и объём свободной памяти.

## Границы переноса

Вызов LOOKUP возвращает байты или готовую глобальную область. Её владелец отвечает за срок жизни. Неизменяемый код из кеша предка можно использовать без обращения к поиску на диске. При load_codes каждый новый вызов учитывает new_code, внутри одного обхода загрузчик объединяет одинаковые образы. Декодер дополнительно проверяет границы кодофайла, глубина импорта ограничена 256.

Загрузчик связывает код Kronos. Восстановленное ядро вызывает предоставленные реализации Pascal. Тест 24 модулей исполняет тела четырёх тестовых модулей, для системных библиотек регистрирует порядок. Исполнение произвольного байткода, машинные операции стека и запись через массивы unpack этой проверкой не покрываются.

## Карта процедур

| Modula-2 | API | Участок Pascal | Сверка |
|---|---|---|---|
| [`module_name`](../src/sys/os/osLoader.m#L47) | — | [`code_name(Code(rd(e)))`](src/sys/os/osLoader.pas#L212) | Имя берётся из пула через второе слово глобальной области. |
| [`code_name`](../src/sys/os/osLoader.m#L48) | — | [`TLoader.code_name`](src/sys/os/osLoader.pas#L184) | Смещение заголовка равно 16 словам. |
| [`Code`](../src/sys/os/osLoader.m#L51) | — | [`TLoader.Code`](src/sys/os/osLoader.pas#L178) | Начало заголовка вычисляется по адресу пула. |
| [`Entry`](../src/sys/os/osLoader.m#L55) | — | [`TLoader.Entry`](src/sys/os/osLoader.pas#L181) | Адрес записи находится за слово до глобальной области. |
| [`lookupSystem`](../src/sys/os/osLoader.m#L59) | — | [`_lookup(k.task0`](src/sys/os/osLoader.pas#L229) | Системные записи берутся у task0. Физические списки по адресам 84h и 87h не воспроизводятся. |
| [`_lookup`](../src/sys/os/osLoader.m#L80) | — | [`TLoader._lookup`](src/sys/os/osLoader.pas#L199) | Сначала просматриваются коды, затем глобальные области. При совпадении имён приоритет у кода. |
| [`lookupModule`](../src/sys/os/osLoader.m#L105) | API | [`TLoader.lookupModule`](src/sys/os/osLoader.pas#L220) | Поиск от задачи к предкам, затем в системном наборе. Для неверной задачи оба адреса нулевые. |
| [`first_ext`](../src/sys/os/osLoader.m#L120) | — | [`pos := c+K_info_size`](src/sys/os/osLoader.pas#L378) | После кода пропускаются пары смещение и размер для мультиглобалов. |
| [`next_ext`](../src/sys/os/osLoader.m#L127) | — | [`Inc(pos,2+Length`](src/sys/os/osLoader.pas#L393) | Учитываются отметка времени, завершающий нуль и выравнивание имени. |
| [`check_code`](../src/sys/os/osLoader.m#L137) | — | [`function check_code`](src/sys/os/osLoader.pas#L257) | Версию и CPU проверяет check_version, имя проверяют Decode и check_existing. Направление конфликта дат зависит от imp_time. |
| [`load`](../src/sys/os/osLoader.m#L168) | API | [`TLoader.load(`](src/sys/os/osLoader.pas#L468) | Общий link_graph переводит новую задачу в loaderr до связывания и в loaded при успехе. |
| [`load.link`](../src/sys/os/osLoader.m#L178) | — | [`function link(`](src/sys/os/osLoader.pas#L291) | Код и глобальная область разделены. Общая запись публикуется перед рекурсией. Учитываются unic и tag. |
| [`load.link.load_exts`](../src/sys/os/osLoader.m#L182) | — | [`for i:=0 to ext-2`](src/sys/os/osLoader.pas#L388) | Адреса записей импортов сохраняются в порядке кодофайла. |
| [`load.link.alloc_multi_glo`](../src/sys/os/osLoader.m#L199) | — | [`extra := reserve`](src/sys/os/osLoader.pas#L382) | Каждый дополнительный блок выделяется в области задачи, его адрес записывается в G по смещению. |
| [`load.make_init`](../src/sys/os/osLoader.m#L260) | — | [`list := reserve`](src/sys/os/osLoader.pas#L457) | Выделяется список локальных записей, usercode корня копируется в mucode. |
| [`load.make_init.initmodule`](../src/sys/os/osLoader.m#L266) | — | [`procedure initmodule`](src/sys/os/osLoader.pas#L398) | Обратный обход таблицы импортов. Метка до рекурсии исключает повторный запуск и циклы. |
| [`load._load`](../src/sys/os/osLoader.m#L301) | — | [`function probe_root`](src/sys/os/osLoader.pas#L281) | Пробный поиск отклоняет занятый уникальный корень до основного поиска. Код из кеша предка используется напрямую. |
| [`load_codes`](../src/sys/os/osLoader.m#L340) | API | [`TLoader.load_codes`](src/sys/os/osLoader.pas#L471) | Допустимы loaded, ready и running. Ошибка восстанавливает границу списка. |
| [`load_codes.link`](../src/sys/os/osLoader.m#L348) | — | [`tags and new_code`](src/sys/os/osLoader.pas#L339) | Образ без new_code проверяется без публикации. Одинаковые образы в одном обходе хранятся однократно. |
| [`load_codes.link.load_exts`](../src/sys/os/osLoader.m#L350) | — | [`link(name,imported`](src/sys/os/osLoader.pas#L390) | Рекурсивная проверка зависимостей без создания глобальных областей. |
| [`load_codes.dispose`](../src/sys/os/osLoader.m#L382) | — | [`procedure rollback`](src/sys/os/osLoader.pas#L412) | Удаляются только новые узлы и принадлежащие им копии. Откат выполняется также при исключении Pascal. |
| [`task_starter`](../src/sys/os/osLoader.m#L415) | — | [`TLoader.task_starter`](src/sys/os/osLoader.pas#L494) | Инициализаторы вызываются через OnInit в порядке списка. Нативная команда имеет отдельную точку входа. |
| [`task_starter.alloc`](../src/sys/os/osLoader.m#L417) | — | [`OnInit(t,code_name`](src/sys/os/osLoader.pas#L508) | У Pascal нет отдельной операции ALLOC на стеке Kronos после возврата инициализатора. |
| [`task_starter.drop`](../src/sys/os/osLoader.m#L418) | — | [`OnInit(t,code_name`](src/sys/os/osLoader.pas#L508) | Аналогично DROP. Стеком вызовов управляет FPC. |
| [`run`](../src/sys/os/osLoader.m#L433) | API | [`TLoader.run(`](src/sys/os/osLoader.pas#L512) | Под блокировкой читается добавка к стеку. Запуск передаётся ядру после снятия блокировки. |
| [`unpack`](../src/sys/os/osLoader.m#L447) | API | [`TLoader.unpack`](src/sys/os/osLoader.pas#L527) | Длины и порядок совпадают. Массивы в Pascal содержат копии, изменения не записываются обратно в память задачи. |
