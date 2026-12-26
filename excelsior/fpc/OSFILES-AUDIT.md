# Аудит osFiles и osFileSystem

При вызове через TFiles и при запуске переведённой программы с оригиналом совпадают **28 из 29** результатов. Семь проб проверяют изменение EOF, время записи и общий флаг изменённых атрибутов при открытии файла по двум ссылкам. Единственное наблюдаемое расхождение в этой выборке связано с прямым вызовом `open_dev`.

## Сравнение с оригинальной Excelsior

[Программа Modula-2](tests/fsedge.m) выполняется в Kronos3vm. Тот же исходник без правок переводится через mxprogram и запускается в дочерней задаче с импортами osFiles. [Программа Pascal](tests/fsedge.inc) повторяет вызовы через TFiles на отдельном временном томе. Все три запуска используют /usr1 и /dev/xd3. [Эталон VM](tests/fsedge.ref) хранит результаты в порядке вызовов.

| Проба | Результат VM и Pascal |
|---|---|
| Прямое открытие точки в /usr1 | 143 no_entry |
| EOF после создания с резервом 4096 | 0 |
| du обычного файла | 162 not_dir |
| cut до 33 554 433 байт | 0 ok |
| extend до 33 554 433 байт | 165 too_large |
| extend с размером −1 | 0 ok |
| Повторное открытие после link | тот же FILE |
| Записать ctime через один дескриптор и прочитать через другой | 12345 |
| Размер после установки EOF через вторую ссылку | 1234 |
| Время записи после установки EOF | сохраняется 23456 |
| dirty после изменения атрибутов | 1 |
| dirty после flush через другую ссылку | 0 |
| Попытка изменить mode | значение сохраняется |
| Попытка изменить links | остаётся 1 |
| dirty после попыток изменить mode и links | 0 |
| dirty после закрытия одной ссылки | 0 |
| ctime через оставшуюся ссылку | 34567 |
| Открытие по второму имени | тот же FILE |
| hidden через второе имя | общий флаг |
| nocash через второе имя | общий флаг |
| hidden после добавления видимого имени | сохраняется |
| make_node с пустой ссылкой | 0 ok |
| flush устройства | 0 ok |
| du устройства | 162 not_dir |
| cut устройства | 142 unsuitable |
| extend устройства | 142 unsuitable |
| Изменение ctime устройства | 54321 |
| Код прямого open_dev для xd3 | 0 ok |
| Полученный дескриптор open_dev | VM возвращает null, FPC возвращает рабочий дескриптор |

В [архивной реализации](../src/sys/os/osFileSystem.m#L2415) `opendev` очищает выходной параметр, получает локальную ссылку `fl` и в конце присваивает выходному параметру его же значение. Порт возвращает открытую ссылку. Тест проверяет оба результата отдельно. Открытие через файл `/dev/xd3` использует другой путь.

## Проверки порта

Для закрытого дескриптора четыре операции над устройством дают bad_desc. Тестовый драйвер проверяет короткую запись потока, отказ групповых дисковых запросов и повтор по секторам. После временного отказа записи проверяются отложенный сброс и чтение через границу секторов после повторного монтирования. В [testosfiles.py](tests/testosfiles.py) сохранённый образ независимо читается через mkxd.

Нативные проверки отдельно покрывают последовательность READY и READ, удаление открытого порта, повторное использование имени, рассылку SYSLOG, отложенное снятие файловой системы и завершение задачи-владельца. Также проверяются выбор ROOT, размер кеша, пересечение сегментов CASH, синхронная запись, отказ диска и повторный вход при сбросе. В 29 гостевых проб эти проверки не входят.

Нативные тесты проверяют режимы размонтирования после ошибки последнего закрытия, отказ записи при снятии драйвера, повторную регистрацию имени до отключения старого тома, сохранение счётчиков и завершение службы с подключённым диском. Перед ручным отключением драйвера порт сбрасывает кеш EXC. При отказе записи обработчик остаётся доступен для повтора. Код ответа на уведомление UNMOUNT игнорируется. Регистрация файловой системы с отложенным удалением остаётся доступна до последнего закрытия.

## Процессорные операции и кеш

В [кеше](src/sys/os/osfscash.inc) `di` и `ei` сохраняют и восстанавливают регистр M процесса Kronos. Прерывания хоста остаются включёнными. Кооперативный планировщик позволяет выбрать и закрепить слот без переключения процесса между этими действиями. Это заменяет передачу блокировки через `jump`. Если слот занят другим процессом, задача ждёт сигнала и повторяет поиск.

Операция `TR` забирает маску изменённых секторов и обнуляет её до обращения к драйверу. При сбое незаписанные секторы возвращаются в маску. Тест с двумя процессами проверяет ожидание во время записи, значение M на паузе и восстановление M после пробуждения. Отдельно проверяется рекурсивный сброс из драйвера.

Вызов `check_p_stack` проверяет запас слов между S и H. Тест проверяет точную границу и ловушку 40h при нехватке одного слова. У диспетчера нет стека Kronos, поэтому проверка для него пропускается. При сбое установки EXC вместо аппаратной команды `quit` конструктор службы выдаёт исключение с кодом ошибки.

При последнем закрытии файла [ядро](src/sys/os/oskernel_scheduler.inc) удаляет мьютекс из цепочки владельца, сохраняя другие блокировки. Ожидающий процесс получает `bad_desc`. Нативный тест включает вложенную блокировку другого файла и ожидание с таймером. Пока выполняется операция над дескриптором либо его очередь относится к нескольким портовым дескрипторам, закрытие может вернуть `busy`.

`sync_process` просыпается по сигналу или через 200 тактов. После двух отказов записи тест восстанавливает диск и проверяет следующий автоматический сброс и чтение после повторного подключения. Таймер синхронизации самостоятельно не продвигает виртуальное время при простое диспетчера.

Все 172 процедуры имеют соответствия в Pascal. Четыре строки со статусом Р относятся к `setattr` и `open_dev` в двух модулях. У `setattr` сохранены возвращаемый код ошибки, проверка прав и ограничения размера файла. Изменения атрибутов сразу попадают в кеш inode. Флаг dirty отслеживает их до успешного flush или закрытия ссылки.

## Повторная проверка

В каталоге `excelsior/fpc` выполните

```sh
make audit-osfiles
make test-tasks
make reference-fsedge
```

Первая команда запускает тесты файловой системы и проверяет карту процедур. Сравнение с сохранённым эталоном входит в `make test-osfiles`. Изменение любого из 28 совпадающих результатов или любой стороны проверки `direct_handle` приводит к отказу теста. Вторая команда [сравнивает вывод переведённой программы](tests/check_translated_fsedge.py) с тем же эталоном, включая порядок строк и признак завершения. Третья команда повторяет гостевые пробы на временных копиях дисков и сравнивает результаты с эталоном через cmp.

## Карта процедур

[Проверка](tests/check_osfiles.py) исключает комментарии и объявления FORWARD, учитывает вложенные процедуры и сверяет публичные имена и ссылки. В osFiles имя create заменено на create_file, часть методов унаследована от TFileSystem. В osFileSystem отдельные функции встроены в общие методы. Ссылка указывает на основной участок реализации.

| Модуль | Реализаций | Экспортов | С | А | В | Р | Н |
|---|---:|---:|---:|---:|---:|---:|---:|
| osFiles | 35 | 34 | 4 | 22 | 7 | 2 | 0 |
| osFileSystem | 137 | 13 | 10 | 115 | 10 | 2 | 0 |

**С** означает совпадение основного алгоритма при чтении исходника. **А** обозначает адаптацию к хосту или объединение процедур. **В** отмечает участок пути вызова, для которого исправление подтверждено сравнением с VM. **Р** указывает на различие по исходному коду или поведению, включая намеренные отличия. **Н** означает отсутствие прямого аналога в этих модулях. Один результат VM может затрагивать несколько процедур обоих модулей. Число строк со статусом В не равно числу независимых ошибок.

## osFiles

| Modula-2 | API | Статус | Участок Pascal | Сверка |
|---|---|---|---|---|
| [`getattr`](../src/sys/os/osFiles.m#L12) | да | А | [`TFiles.getattr`](src/sys/os/osFiles.pas#L69) | Для inode читаются общие поля. Порт имеет отдельные атрибуты, размер диска запрашивается через GET_SPEC. |
| [`setattr`](../src/sys/os/osFiles.m#L18) | да | Р | [`TFiles.setattr`](src/sys/os/osFiles.pas#L89) | Запись mode и links игнорируется, атрибуты порта меняются локально. Для обычных файлов сохранены код возврата и проверка прав. |
| [`isdir`](../src/sys/os/osFiles.m#L24) | да | С | [`TFiles.isdir`](src/sys/os/osFiles.pas#L106) | Проверяется бит каталога, неверный дескриптор даёт False. |
| [`state`](../src/sys/os/osFiles.m#L30) | да | В | [`TFiles.state`](src/sys/os/osFiles.pas#L113) | Общий признак dirty для изменённых атрибутов inode. У порта локальные flags. |
| [`usrlock`](../src/sys/os/osFiles.m#L36) | да | А | [`TFiles.usrlock`](src/sys/os/osFiles.pas#L122) | Ожидание общего мьютекса. После пробуждения проверяется, остался ли дескриптор открытым. |
| [`usrunlock`](../src/sys/os/osFiles.m#L42) | да | С | [`TFiles.usrunlock`](src/sys/os/osFiles.pas#L138) | Проверку владельца выполняет release ядра. |
| [`root`](../src/sys/os/osFiles.m#L48) | да | А | [`TFiles.root`](src/sys/os/osFiles.pas#L145) | Получение через getroot с ленивым созданием дескриптора. |
| [`mount`](../src/sys/os/osFiles.m#L53) | да | А | [`TFiles.mount`](src/sys/os/osFiles.pas#L148) | Имя переводится в путь, затем вызывается mount_path. |
| [`unmount`](../src/sys/os/osFiles.m#L62) | да | А | [`TFiles.unmount`](src/sys/os/osFiles.pas#L156) | Передаёт режим очистки ошибочных дескрипторов в реализацию EXC. |
| [`hash_name`](../src/sys/os/osFiles.m#L90) | — | С | [`hash_name`](src/sys/os/osFileSystem.pas#L491) | Формула хеша, предел 31 байт и особый случай двух точек. |
| [`copy_fname`](../src/sys/os/osFiles.m#L110) | да | С | [`copy_fname`](src/sys/os/osFiles.pas#L61) | Приёмник от 32 байт, проверка имени и нулевой терминатор. |
| [`open`](../src/sys/os/osFiles.m#L117) | да | В | [`TFiles.open`](src/sys/os/osFiles.pas#L163) | Точка ищется через find. Повторное открытие обычного файла сохраняет идентичность FILE. |
| [`create`](../src/sys/os/osFiles.m#L123) | да | А | [`TFiles.create_file`](src/sys/os/osFiles.pas#L179) | Создание без имени через CreateAnonymous. Предвыделение не увеличивает EOF. |
| [`open_dev`](../src/sys/os/osFiles.m#L130) | да | Р | [`TFiles.open_dev`](src/sys/os/osFiles.pas#L166) | VM возвращает ok и нулевую ссылку. Порт возвращает действующий дескриптор. |
| [`close`](../src/sys/os/osFiles.m#L136) | да | А | [`TFileSystem.close`](src/sys/os/osFileSystem.pas#L765) | При закрытии последней ссылки мьютекс исключается из цепочки владельца. Ожидающие получают bad_desc. Активные операции защищены от удаления дескриптора. |
| [`reopen`](../src/sys/os/osFiles.m#L142) | да | А | [`TFileSystem.reopen`](src/sys/os/osFileSystem.pas#L755) | Отдельный учёт открытий порта и файла. |
| [`flush`](../src/sys/os/osFiles.m#L148) | да | В | [`TFiles.flush`](src/sys/os/osFiles.pas#L188) | Для устройства возвращает ok. При успешном сбросе файла снимает dirty для записанной версии. |
| [`make_dir`](../src/sys/os/osFiles.m#L157) | да | А | [`TFiles.make_dir`](src/sys/os/osFiles.pas#L182) | Создание каталога без публикации имени. |
| [`move_dir`](../src/sys/os/osFiles.m#L163) | да | А | [`TFileSystem.move_dir`](src/sys/os/osfilesystem_dirs.inc#L170) | Перенос через общий метод TFileSystem. |
| [`read_dir`](../src/sys/os/osFiles.m#L172) | да | А | [`TFiles.read_dir`](src/sys/os/osFiles.pas#L201) | Буфер в области задачи, проверка кратности длины записи. |
| [`read`](../src/sys/os/osFiles.m#L183) | да | А | [`TFiles.read`](src/sys/os/osFiles.pas#L267) | Отдельные пути чтения устройства и файла. Проверены границы EOF. |
| [`write`](../src/sys/os/osFiles.m#L190) | да | А | [`TFiles.write`](src/sys/os/osFiles.pas#L279) | Проверяются адреса в арене, запись разбита по границам блоков. |
| [`doio`](../src/sys/os/osFiles.m#L197) | да | А | [`TFileSystem.doio`](src/sys/os/osfilesystem_devices.inc#L223) | TXDRequest и массив данных вместо одного REQUEST. |
| [`link`](../src/sys/os/osFiles.m#L203) | да | А | [`TFiles.link`](src/sys/os/osFiles.pas#L291) | Обработка через link_entry и проверку томов. |
| [`unlink`](../src/sys/os/osFiles.m#L211) | да | А | [`TFiles.unlink`](src/sys/os/osFiles.pas#L294) | Делегирование unlink_entry с сохранением открытого inode. |
| [`du`](../src/sys/os/osFiles.m#L217) | да | В | [`TFiles.du`](src/sys/os/osFiles.pas#L297) | Для устройства возвращает not_dir. |
| [`cut`](../src/sys/os/osFiles.m#L223) | да | В | [`TFiles.cut`](src/sys/os/osFiles.pas#L307) | Ограничивает размер 32 МиБ. Для устройства возвращает unsuitable. |
| [`extend`](../src/sys/os/osFiles.m#L229) | да | В | [`TFiles.extend`](src/sys/os/osFiles.pas#L317) | Для устройства возвращает unsuitable, для размера выше MAXFILE возвращает too_large. |
| [`make_fs`](../src/sys/os/osFiles.m#L235) | да | А | [`TFiles.make_fs`](src/sys/os/osFiles.pas#L327) | EXC принимает список bads и не помечает перечисленные блоки. |
| [`make_node`](../src/sys/os/osFiles.m#L243) | да | В | [`TFiles.make_node`](src/sys/os/osFiles.pas#L185) | Принимает пустую ссылку. |
| [`getfhandle`](../src/sys/os/osFiles.m#L249) | да | А | [`TFiles.getfhandle`](src/sys/os/osFiles.pas#L330) | Для обычного файла сохраняются EXC и ключ поколения. |
| [`openfh`](../src/sys/os/osFiles.m#L255) | да | А | [`TFiles.openfh`](src/sys/os/osFiles.pas#L337) | Поиск зарегистрированной системы и открытие по ключу. |
| [`statistic`](../src/sys/os/osFiles.m#L260) | да | А | [`TFileSystem.service_stats`](src/sys/os/osFileSystem.pas#L680) | Счётчики вызовов службы в физических секторах сохраняются после размонтирования. Размер кеша в словах для одного пула. |
| [`define_driver`](../src/sys/os/osFiles.m#L271) | да | А | [`TFileSystem.define_driver`](src/sys/os/osfilesystem_devices.inc#L74) | Метод родителя принимает обработчик Pascal. |
| [`remove_driver`](../src/sys/os/osFiles.m#L277) | да | А | [`TFileSystem.remove_driver`](src/sys/os/osfilesystem_devices.inc#L151) | Скрывает имя даже при наличии ссылок. Перед отключением EXC сбрасывает кеш, при отказе записи сохраняет обработчик. |

## osFileSystem

| Modula-2 | API | Статус | Участок Pascal | Сверка |
|---|---|---|---|---|
| [`define_filesys`](../src/sys/os/osFileSystem.m#L63) | да | А | [`TFileSystem.define_filesys`](src/sys/os/osfilesystem_devices.inc#L9) | Для внешних регистраций задаётся финализатор владельца. Требуются четыре обработчика. |
| [`open_filesys`](../src/sys/os/osFileSystem.m#L96) | — | А | [`TFileSystem.find_system`](src/sys/os/osfilesystem_devices.inc#L1) | Поиск в списке, opens меняется у вызывающих методов. |
| [`close_filesys`](../src/sys/os/osFileSystem.m#L108) | — | С | [`TFileSystem.close_filesys`](src/sys/os/osfilesystem_devices.inc#L25) | После последнего закрытия удаляет отозванную регистрацию и сигнализирует halt. |
| [`close_filesysi`](../src/sys/os/osFileSystem.m#L124) | — | А | [`TFileSystem.detach_path`](src/sys/os/osfilesystem_devices.inc#L425) | Учёт ссылки через имя регистрации, без поиска по fsid. |
| [`remove_filesys`](../src/sys/os/osFileSystem.m#L137) | да | С | [`TFileSystem.remove_filesys`](src/sys/os/osfilesystem_devices.inc#L35) | Регистрация остаётся доступна до последнего закрытия, затем освобождается с сигналом halt. |
| [`final_filesys`](../src/sys/os/osFileSystem.m#L153) | — | А | [`TFileSystem.final_filesys`](src/sys/os/osfilesystem_devices.inc#L47) | Задача ждёт освобождения регистрации на отдельном сигнале, сохраняя внешний halt. |
| [`openfhandle`](../src/sys/os/osFileSystem.m#L169) | да | А | [`TFileSystem.openfhandle`](src/sys/os/osfilesystem_devices.inc#L370) | Выбор регистрации по полю fsys, далее callback. |
| [`makefs`](../src/sys/os/osFileSystem.m#L182) | да | А | [`TFileSystem.makefs`](src/sys/os/osfilesystem_devices.inc#L386) | Проверка порта и регистрационных ссылок до вызова makefs. |
| [`mount0`](../src/sys/os/osFileSystem.m#L199) | да | А | [`TFileSystem.mount0`](src/sys/os/osfilesystem_devices.inc#L449) | Возвращает открытый корень через путь, собранный из host и info. |
| [`unmount0`](../src/sys/os/osFileSystem.m#L217) | да | А | [`TFileSystem.unmount0`](src/sys/os/osfilesystem_devices.inc#L466) | Снятие с проверкой числа открытий корня. |
| [`getroot`](../src/sys/os/osFileSystem.m#L371) | да | А | [`TFileSystem.getroot`](src/sys/os/osFileSystem.pas#L697) | При необходимости создаёт дескриптор корня. |

### Драйверы и журнал

| Modula-2 | API | Статус | Участок Pascal | Сверка |
|---|---|---|---|---|
| [`dpw2`](../src/sys/os/osFileSystem.m#L379) | — | А | [`TPortDisk.spec`](src/sys/os/osfilesystem_driver.inc#L31) | Пересчёт размеров встроен в код геометрии, нет отдельной инструкции сдвига. |
| [`mpw2`](../src/sys/os/osFileSystem.m#L380) | — | А | [`TPortDisk.spec`](src/sys/os/osfilesystem_driver.inc#L31) | Размер сектора вычисляется сдвигом единицы. |
| [`ei`](../src/sys/os/osFileSystem.m#L382) | — | А | [`TExcDisk.ei`](src/sys/os/osfscash.inc#L30) | Восстанавливает маску M текущего процесса после критического участка. |
| [`di`](../src/sys/os/osFileSystem.m#L383) | — | А | [`TExcDisk.di`](src/sys/os/osfscash.inc#L23) | Сохраняет M и сбрасывает младшие два бита в дескрипторе процесса. Планировщик кооперативный. |
| [`TR`](../src/sys/os/osFileSystem.m#L386) | — | А | [`TExcDisk.update_dirty_block`](src/sys/os/osfscash.inc#L54) | Снимок маски с обнулением до вызова драйвера. При отказе восстанавливаются незаписанные секторы. |
| [`quit`](../src/sys/os/osFileSystem.m#L388) | — | А | [`TFileSystem.Create`](src/sys/os/osFileSystem.pas#L565) | Ошибка регистрации EXC прерывает создание службы исключением с кодом ошибки. Физический процессор хоста продолжает работу. |
| [`dummy_io`](../src/sys/os/osFileSystem.m#L396) | — | А | [`TFileSystem.port_io`](src/sys/os/osfilesystem_devices.inc#L235) | Для снятого драйвера запрос возвращает undef. |
| [`_get_spec`](../src/sys/os/osFileSystem.m#L399) | — | А | [`TPortDisk.spec`](src/sys/os/osfilesystem_driver.inc#L31) | GET_SPEC и проверка геометрии для дискового драйвера. |
| [`define_driver`](../src/sys/os/osFileSystem.m#L420) | да | А | [`TFileSystem.register_port`](src/sys/os/osfilesystem_devices.inc#L86) | Регистрирует обработчик задачи и связывает порт с мьютексом host. |
| [`define_driver.undo`](../src/sys/os/osFileSystem.m#L424) | — | А | [`TFileSystem.register_port`](src/sys/os/osfilesystem_devices.inc#L86) | Проверки режима и host предшествуют созданию порта. |
| [`open_driver`](../src/sys/os/osFileSystem.m#L480) | — | А | [`TFileSystem.find_port`](src/sys/os/osfilesystem_devices.inc#L66) | Поиск по имени, счётчик увеличивается при публикации. |
| [`close_driver`](../src/sys/os/osFileSystem.m#L497) | — | А | [`TFileSystem.collect_port`](src/sys/os/osfilesystem_devices.inc#L117) | Освобождение снятого порта после закрытия ссылок и освобождения общего мьютекса. |
| [`remove_driver`](../src/sys/os/osFileSystem.m#L516) | да | А | [`TFileSystem.remove_driver`](src/sys/os/osfilesystem_devices.inc#L151) | Скрывает имя даже при наличии ссылок. Перед отключением EXC сбрасывает кеш, при отказе записи сохраняет обработчик. |
| [`final_driver`](../src/sys/os/osFileSystem.m#L533) | — | А | [`TFileSystem.final_driver`](src/sys/os/osfilesystem_devices.inc#L139) | При завершении задачи отключаются её драйверы. Встроенные XD принадлежат службе. |
| [`syslog_write`](../src/sys/os/osFileSystem.m#L579) | — | А | [`TFileSystem.syslog_write`](src/sys/os/osfilesystem_devices.inc#L177) | Рассылка WRITE всем tty с префиксом SYSLOG через блокировку host. Занятый текущим процессом host пропускается. |
| [`syslogprint`](../src/sys/os/osFileSystem.m#L600) | — | А | [`TFileSystem.register_port`](src/sys/os/osfilesystem_devices.inc#L86) | Подключает вывод ядра при регистрации SYSLOG. Через print_proc поступает готовая строка. |
| [`fix_write_error`](../src/sys/os/osFileSystem.m#L605) | — | А | [`TPortDisk.transfer`](src/sys/os/osfilesystem_driver.inc#L103) | После неудачного повтора WRITE передаются имя, номер устройства, блок, физический сектор и код ошибки в SYSLOG. Код локален для запроса. |

### Кеш и сброс

| Modula-2 | API | Статус | Участок Pascal | Сверка |
|---|---|---|---|---|
| [`jump`](../src/sys/os/osFileSystem.m#L615) | — | А | [`TExcDisk.pin_slot`](src/sys/os/osfscash.inc#L47) | Выбор и закрепление слота происходят без переключения процесса. При конфликте после пробуждения поиск повторяется. |
| [`cash_update`](../src/sys/os/osFileSystem.m#L623) | — | А | [`TExcDisk.update_dirty_block`](src/sys/os/osfscash.inc#L54) | Сброс изменённого блока вызывается напрямую. |
| [`cash_lock`](../src/sys/os/osFileSystem.m#L629) | — | А | [`TExcDisk.cash_lock`](src/sys/os/osfscash.inc#L87) | Задачи ждут освобождения слота. Повторный вход владельца и обращение вне диспетчеризации возвращают busy при конфликте. |
| [`cash_unlock`](../src/sys/os/osFileSystem.m#L698) | — | А | [`TExcDisk.cash_unlock`](src/sys/os/osfscash.inc#L125) | Снимает закрепление и будит ожидающие процессы. |
| [`erase_cash`](../src/sys/os/osFileSystem.m#L706) | — | А | [`TExcDisk.EraseCache`](src/sys/os/osfsdisk.inc#L65) | Сброс состояния кеша конкретного экземпляра диска. |
| [`add_to_cash`](../src/sys/os/osFileSystem.m#L726) | — | А | [`TExcDisk.configure_cache`](src/sys/os/osfsdisk.inc#L57) | Динамический массив блоков на том. Адрес гостя не используется как указатель хоста. |
| [`sync_process`](../src/sys/os/osFileSystem.m#L771) | — | А | [`TFileSystem.sync_process`](src/sys/os/osFileSystem.pas#L554) | Ожидание сигнала с тайм-аутом 200 тактов. Фоновый таймер сам по себе не удерживает диспетчер. |
| [`send_dirty`](../src/sys/os/osFileSystem.m#L794) | — | А | [`TFileSystem.send_dirty`](src/sys/os/osFileSystem.pas#L536) | Повторы объединяются на уровне тома вместо кольца блоков. |
| [`update_dirty_block`](../src/sys/os/osFileSystem.m#L830) | — | А | [`TPortDisk.transfer`](src/sys/os/osfilesystem_driver.inc#L103) | Драйвер смонтированного тома повторяет запись по секторам после ошибки ввода-вывода. |
| [`update_dirty_block.exit`](../src/sys/os/osFileSystem.m#L832) | — | А | [`TExcDisk.update_dirty_block`](src/sys/os/osfscash.inc#L54) | Биты снимаются после успешной записи, ошибки передаются исключением. |
| [`cash_read`](../src/sys/os/osFileSystem.m#L962) | — | А | [`TPortDisk.transfer`](src/sys/os/osfilesystem_driver.inc#L103) | При ошибке группового чтения порт повторяет запросы по секторам. |
| [`cash_write`](../src/sys/os/osFileSystem.m#L1002) | — | А | [`TExcDisk.cash_write`](src/sys/os/osfscash.inc#L167) | Отмечаются модифицированные секторы кеша. |
| [`cash_write_sec`](../src/sys/os/osFileSystem.m#L1020) | — | А | [`TPortDisk.WriteSectors`](src/sys/os/osfilesystem_driver.inc#L162) | Запись диапазона через интерфейс блочного устройства. |
| [`cash_read_sec`](../src/sys/os/osFileSystem.m#L1052) | — | А | [`TPortDisk.ReadAt`](src/sys/os/osfilesystem_driver.inc#L146) | Чтение с выравниванием по физическому сектору. |
| [`cash_def`](../src/sys/os/osFileSystem.m#L1073) | — | А | [`TFileSystem.system_cash`](src/sys/os/osfilesystem_boot.inc#L3) | Поддерживаются MEM, SYNC, размеры в словах и Кбайтах, проверка пересечения числовых сегментов. |
| [`root_def`](../src/sys/os/osFileSystem.m#L1126) | — | А | [`TFileSystem.system_cash`](src/sys/os/osfilesystem_boot.inc#L3) | Последнее непустое имя из параметров ROOT. |
| [`system_cash`](../src/sys/os/osFileSystem.m#L1142) | — | А | [`TFileSystem.system_cash`](src/sys/os/osfilesystem_boot.inc#L3) | Размеры сегментов суммируются в полных блоках. К менее чем трём блокам добавляются четыре. |
| [`init_cash`](../src/sys/os/osFileSystem.m#L1168) | — | А | [`TFileSystem.Create`](src/sys/os/osFileSystem.pas#L565) | Служба создаёт процесс синхронизации, кеши принадлежат дискам. |

### Том и суперблок

| Modula-2 | API | Статус | Участок Pascal | Сверка |
|---|---|---|---|---|
| [`_mount`](../src/sys/os/osFileSystem.m#L1188) | — | А | [`TPortDisk.start`](src/sys/os/osfilesystem_driver.inc#L46) | Запрос MOUNT с буфером параметров и повторным GET_SPEC. |
| [`_unmount`](../src/sys/os/osFileSystem.m#L1202) | — | С | [`TPortDisk.stop`](src/sys/os/osfilesystem_driver.inc#L68) | UNMOUNT отправляется как уведомление после сброса изменений, код ответа игнорируется. |
| [`lock_super`](../src/sys/os/osFileSystem.m#L1218) | — | А | [`TExcEdit.page`](src/sys/os/osfsedit.inc#L3) | Изменения подготавливаются в частных копиях страниц без slock. |
| [`unlock_super`](../src/sys/os/osFileSystem.m#L1223) | — | А | [`TExcEdit.commit`](src/sys/os/osfsedit.inc#L39) | Публикация подготовленных страниц, отдельного сигнала нет. |
| [`mount_super`](../src/sys/os/osFileSystem.m#L1228) | — | А | [`TExcDisk.mount_super`](src/sys/os/osfssuper.inc#L3) | Загрузка разметки и проверка карт распределения. |
| [`mount_super.undo`](../src/sys/os/osFileSystem.m#L1237) | — | А | [`TExcVolume.Attach`](src/sys/os/osfilesystem_volumes.inc#L200) | Откат подключения и восстановление устройства при ошибке. |
| [`update_super`](../src/sys/os/osFileSystem.m#L1330) | — | А | [`TExcDisk.update_super`](src/sys/os/osfssuper.inc#L68) | Запись изменённых страниц суперблока. |
| [`unmount_super`](../src/sys/os/osFileSystem.m#L1397) | — | А | [`TExcVolume.unmount_super`](src/sys/os/osfilesystem_volumes.inc#L194) | Проверка открытых inode и ссылок каталогов, затем FlushVolume. |
| [`new_super`](../src/sys/os/osFileSystem.m#L1410) | — | А | [`TPortDisk.make_volume`](src/sys/os/osfilesystem_boot.inc#L153) | Запись разметки через драйвер, для образов также TExcDisk.MakeFS. |

### Блоки и inode

| Modula-2 | API | Статус | Участок Pascal | Сверка |
|---|---|---|---|---|
| [`b_deall0`](../src/sys/os/osFileSystem.m#L1461) | — | А | [`TExcEdit.b_deall0`](src/sys/os/osfsblocks.inc#L59) | Возврат бита блока с проверкой номера. |
| [`b_alloc0`](../src/sys/os/osFileSystem.m#L1479) | — | А | [`TExcEdit.b_alloc0`](src/sys/os/osfsblocks.inc#L51) | Поиск бита через take_bit и обновление счётчика. |
| [`clear_ref`](../src/sys/os/osFileSystem.m#L1510) | — | А | [`TExcEdit.resize_file`](src/sys/os/osfsblocks.inc#L69) | Инициализация ссылок включена в изменение размера. |
| [`extend_short`](../src/sys/os/osFileSystem.m#L1515) | — | А | [`extend_file0`](src/sys/os/osfsblocks.inc#L121) | Заполнение прямых ссылок. |
| [`extend_long`](../src/sys/os/osFileSystem.m#L1528) | — | А | [`extend_file0`](src/sys/os/osfsblocks.inc#L121) | Расширение через страницы индекса. |
| [`short2long`](../src/sys/os/osFileSystem.m#L1588) | — | С | [`short2long`](src/sys/os/osfsblocks.inc#L99) | Перенос прямых ссылок в первую страницу индекса. |
| [`extend_file0`](../src/sys/os/osFileSystem.m#L1611) | — | А | [`extend_file0`](src/sys/os/osfsblocks.inc#L121) | Общий путь расширения с преобразованием формата. |
| [`extend_file`](../src/sys/os/osFileSystem.m#L1633) | — | А | [`TFileTable.ResizeFile`](src/sys/os/exanonymous.inc#L59) | Размер ограничен 32 МиБ, реализация опирается на изменения тома. |
| [`cut_short`](../src/sys/os/osFileSystem.m#L1649) | — | А | [`cut_file0`](src/sys/os/osfsblocks.inc#L141) | Освобождение хвоста прямых ссылок. |
| [`cut_long`](../src/sys/os/osFileSystem.m#L1661) | — | А | [`cut_file0`](src/sys/os/osfsblocks.inc#L141) | Освобождение страниц индекса и блоков данных. |
| [`long2short`](../src/sys/os/osFileSystem.m#L1714) | — | С | [`long2short`](src/sys/os/osfsblocks.inc#L109) | Перенос оставшихся ссылок из индекса в inode. |
| [`cut_file0`](../src/sys/os/osFileSystem.m#L1744) | — | А | [`cut_file0`](src/sys/os/osfsblocks.inc#L141) | Выбор представления и обрезка хвоста. |
| [`cut_file`](../src/sys/os/osFileSystem.m#L1764) | — | В | [`TFileTable.ResizeFile`](src/sys/os/exanonymous.inc#L59) | Ограничивает размер сверху значением MAXFILE. |
| [`i_alloc0`](../src/sys/os/osFileSystem.m#L1780) | — | А | [`TExcEdit.i_alloc0`](src/sys/os/osfsblocks.inc#L37) | Поиск свободного inode по битовой карте. |
| [`i_deall0`](../src/sys/os/osFileSystem.m#L1798) | — | А | [`TExcEdit.i_deall0`](src/sys/os/osfsblocks.inc#L44) | Восстановление бита освобождённого inode. |
| [`alloc_file`](../src/sys/os/osFileSystem.m#L1828) | — | А | [`TExcEdit.Change`](src/sys/os/osfswrite.inc#L67) | Создание с изменениями inode и карт в одной операции. |
| [`alloc_file.undo`](../src/sys/os/osFileSystem.m#L1830) | — | А | [`TExcEdit.Destroy`](src/sys/os/osfsedit.inc#L68) | Изменения отбрасываются до commit. |
| [`dealloc_file`](../src/sys/os/osFileSystem.m#L1877) | — | А | [`TExcEdit.Release`](src/sys/os/osfsblocks.inc#L252) | Возврат блоков, освобождение inode при последнем закрытии. |
| [`make_volume`](../src/sys/os/osFileSystem.m#L1900) | — | А | [`TPortDisk.make_volume`](src/sys/os/osfilesystem_boot.inc#L153) | Форматирование EXC. Как в оригинале, bads не участвует в разметке. |
| [`make_volume.unlock`](../src/sys/os/osFileSystem.m#L1912) | — | А | [`TFileSystem.excmakefs`](src/sys/os/osfilesystem_devices.inc#L332) | Выход через освобождение временного драйвера и буферов. |
| [`read_generation`](../src/sys/os/osFileSystem.m#L1998) | — | А | [`TExcEdit.Change`](src/sys/os/osfswrite.inc#L67) | Поколение читается из записи повторно выделяемого inode. |
| [`read_inode`](../src/sys/os/osFileSystem.m#L2016) | — | А | [`TExcDisk.ReadNode`](src/sys/os/osfsdisk.inc#L116) | Чтение 64-байтной записи через кеш. |
| [`write_inode`](../src/sys/os/osFileSystem.m#L2034) | — | А | [`TExcEdit.commit`](src/sys/os/osfsedit.inc#L39) | Изменённые страницы публикуются вместе с обновлением открытых inode. |
| [`index`](../src/sys/os/osFileSystem.m#L2052) | — | А | [`TExcEdit.index`](src/sys/os/osfsblocks.inc#L207) | Выбор физического блока по логическому номеру с выделением при записи. |
| [`index.alloc_blocks`](../src/sys/os/osFileSystem.m#L2056) | — | А | [`TExcEdit.index`](src/sys/os/osfsblocks.inc#L207) | Резервирование страницы индекса и данных. |
| [`index.deall_blocks`](../src/sys/os/osFileSystem.m#L2073) | — | А | [`TExcEdit.Destroy`](src/sys/os/osfsedit.inc#L68) | Отмена незавершённого редактирования. |

### Каталоги и открытые файлы

| Modula-2 | API | Статус | Участок Pascal | Сверка |
|---|---|---|---|---|
| [`hash_name`](../src/sys/os/osFileSystem.m#L2155) | — | С | [`hash_name`](src/sys/os/osFileSystem.pas#L491) | Одна реализация на оба модуля. |
| [`copy_fname`](../src/sys/os/osFileSystem.m#L2175) | — | С | [`copy_fname`](src/sys/os/osFiles.pas#L61) | Общая проверка размеров и имени. |
| [`cash_lock_and_read`](../src/sys/os/osFileSystem.m#L2182) | — | А | [`TExcDisk.cached_read`](src/sys/os/osfscash.inc#L148) | Блокировка на период чтения со снятием в finally. |
| [`find`](../src/sys/os/osFileSystem.m#L2193) | — | А | [`TFileSystem.find`](src/sys/os/osfilesystem_dirs.inc#L16) | Обход от позиции хеша с переходом через конец группы из 64 записей. |
| [`check_p_stack`](../src/sys/os/osFileSystem.m#L2241) | — | А | [`TFileSystem.check_p_stack`](src/sys/os/osFileSystem.pas#L688) | Сравнение S с H с учётом требуемого числа слов. При переполнении вызывается ловушка 40h. |
| [`tie_file`](../src/sys/os/osFileSystem.m#L2262) | — | С | [`TOpenInodes.tie_file`](src/sys/os/osinodes.pas#L98) | Вставка в кольцевой список открытых inode. |
| [`_openfh`](../src/sys/os/osFileSystem.m#L2285) | — | А | [`TExcVolume._openfh`](src/sys/os/osfilesystem_devices.inc#L486) | Ключ проверяется по поколению, для каталога восстанавливаются предки. |
| [`_open`](../src/sys/os/osFileSystem.m#L2326) | — | В | [`TFileTable.PinChild`](src/sys/os/osfilesystem_table.inc#L236) | Повторное открытие обычного файла через другое имя сохраняет дескриптор и объединяет флаги. |
| [`destroy`](../src/sys/os/osFileSystem.m#L2365) | — | А | [`TOpenInodes.close`](src/sys/os/osinodes.pas#L166) | Закрытие inode при последней ссылке и удаление из кольца. |
| [`_open_dev`](../src/sys/os/osFileSystem.m#L2383) | — | А | [`TFileSystem.publish`](src/sys/os/osFileSystem.pas#L651) | Создаёт атрибуты порта с номером inode −1, links=999 и общим пользовательским мьютексом. |
| [`open_dev`](../src/sys/os/osFileSystem.m#L2401) | — | А | [`TFileSystem.opendev`](src/sys/os/osfilesystem_devices.inc#L207) | Поиск порта и создание дескриптора объединены. |
| [`opendev`](../src/sys/os/osFileSystem.m#L2415) | да | Р | [`TFileSystem.opendev`](src/sys/os/osfilesystem_devices.inc#L207) | VM подтверждает ошибочное присваивание пустой ссылки самой себе. В порте передаётся дескриптор устройства. |
| [`_root`](../src/sys/os/osFileSystem.m#L2427) | — | А | [`TFileSystem.bind_root`](src/sys/os/osfilesystem_boot.inc#L83) | Проверяются устройство, суперблок и корневой inode. |
| [`_open_root`](../src/sys/os/osFileSystem.m#L2447) | — | А | [`TFileSystem.configured_root`](src/sys/os/osfilesystem_boot.inc#L64) | При обращении к корню выполняется попытка подключения драйвера из ROOT. |
| [`openfh`](../src/sys/os/osFileSystem.m#L2456) | — | А | [`TFileSystem.excopenfh`](src/sys/os/osfilesystem_devices.inc#L367) | Открытие по ключу и публикация дескриптора. |
| [`open`](../src/sys/os/osFileSystem.m#L2471) | — | В | [`TFileSystem.openfile`](src/sys/os/osFileSystem.pas#L717) | Точка ищется через find. Повторное открытие обычного файла сохраняет идентичность FILE. |
| [`open.esc`](../src/sys/os/osFileSystem.m#L2477) | — | А | [`TFileSystem.openfile`](src/sys/os/osFileSystem.pas#L717) | Права, обе временные метки и число ссылок копируются в атрибуты устройства. |
| [`openfile`](../src/sys/os/osFileSystem.m#L2549) | да | В | [`TFileSystem.openfile`](src/sys/os/osFileSystem.pas#L717) | Точка проходит через find. Для родительского каталога используется OpenAt. |
| [`create`](../src/sys/os/osFileSystem.m#L2565) | — | А | [`TFileTable.CreateAnonymous`](src/sys/os/exanonymous.inc#L2) | Запись inode без имени и предварительное выделение без изменения EOF. |
| [`make_node`](../src/sys/os/osFileSystem.m#L2598) | — | В | [`TFileTable.CreateAnonymous`](src/sys/os/exanonymous.inc#L2) | Принимает пустую ссылку. |
| [`make_dir`](../src/sys/os/osFileSystem.m#L2628) | — | А | [`TFileTable.CreateAnonymous`](src/sys/os/exanonymous.inc#L2) | Каталог создаётся отдельно от привязки имени. |
| [`move_dir`](../src/sys/os/osFileSystem.m#L2669) | — | А | [`TFileSystem.move_dir`](src/sys/os/osfilesystem_dirs.inc#L170) | Меняется запись каталога и родитель, проверяется цикл. |
| [`close`](../src/sys/os/osFileSystem.m#L2731) | — | А | [`TFileSystem.close`](src/sys/os/osFileSystem.pas#L765) | При закрытии последней ссылки мьютекс исключается из цепочки владельца. Ожидающие получают bad_desc. Активные операции защищены от удаления дескриптора. |

### Монтирование и изменение каталогов

| Modula-2 | API | Статус | Участок Pascal | Сверка |
|---|---|---|---|---|
| [`mountdev`](../src/sys/os/osFileSystem.m#L2762) | да | А | [`TFileSystem.mountdev`](src/sys/os/osfilesystem_devices.inc#L253) | Резервирование порта рассматривается отдельно от MOUNT. |
| [`umountdev`](../src/sys/os/osFileSystem.m#L2785) | да | А | [`TFileSystem.umountdev`](src/sys/os/osfilesystem_devices.inc#L264) | Снимает резерв при отсутствии подключений. |
| [`excmount0`](../src/sys/os/osFileSystem.m#L2807) | — | А | [`TExcVolume.Attach`](src/sys/os/osfilesystem_volumes.inc#L200) | Подключение к цепочке каталогов с откатом при ошибке. |
| [`excmount`](../src/sys/os/osFileSystem.m#L2852) | — | А | [`TFileSystem.excmount`](src/sys/os/osfilesystem_devices.inc#L275) | Выбор порта, проверка прав и вызов Attach. |
| [`excunmount0`](../src/sys/os/osFileSystem.m#L2904) | — | А | [`TFileSystem.unmount0`](src/sys/os/osfilesystem_devices.inc#L466) | Ненулевой flush разрешает освободить ошибочные дескрипторы. Исправные открытые файлы препятствуют размонтированию. |
| [`excunmount`](../src/sys/os/osFileSystem.m#L2939) | — | А | [`TFileSystem.release_bad_files`](src/sys/os/osfilesystem_devices.inc#L298) | Очистка по номеру тома. Режим 1 сообщает busy при очистке, повторное снятие завершает операцию. |
| [`flush`](../src/sys/os/osFileSystem.m#L3004) | — | В | [`TFiles.flush`](src/sys/os/osFiles.pas#L188) | Для устройства возвращает ok. При успешном сбросе файла снимает dirty для записанной версии. |
| [`reopen`](../src/sys/os/osFileSystem.m#L3018) | — | А | [`TFileSystem.reopen`](src/sys/os/osFileSystem.pas#L755) | Раздельные счётчики обычных файлов и устройств. |
| [`unlink`](../src/sys/os/osFileSystem.m#L3029) | — | А | [`TFileSystem.unlink_entry`](src/sys/os/osfilesystem_dirs.inc#L153) | Удаление имени с сохранением открытого inode. |
| [`unlink.delete`](../src/sys/os/osFileSystem.m#L3033) | — | А | [`delete_entry`](src/sys/os/osfilesystem_dirs.inc#L87) | Метка удаления и обработка хвоста каталога. |
| [`link`](../src/sys/os/osFileSystem.m#L3131) | — | А | [`TFileSystem.link_entry`](src/sys/os/osfilesystem_dirs.inc#L130) | Вставка или замена имени с пересчётом ссылок. |
| [`link.delete_inserted`](../src/sys/os/osFileSystem.m#L3139) | — | А | [`TExcEdit.Destroy`](src/sys/os/osfsedit.inc#L68) | Вместо обратной операции отбрасываются неподтверждённые правки. |
| [`link.insert`](../src/sys/os/osFileSystem.m#L3155) | — | А | [`insert_entry`](src/sys/os/osfilesystem_dirs.inc#L100) | Повторное использование свободной записи или расширение. |

### Ввод-вывод и атрибуты

| Modula-2 | API | Статус | Участок Pascal | Сверка |
|---|---|---|---|---|
| [`doio`](../src/sys/os/osFileSystem.m#L3313) | — | А | [`TFileSystem.doio`](src/sys/os/osfilesystem_devices.inc#L223) | Проверка порта и передача запроса с отдельным буфером. |
| [`s_ready`](../src/sys/os/osFileSystem.m#L3338) | — | А | [`TFiles.device_io`](src/sys/os/osFiles.pas#L215) | READY перед чтением потока с nodelay. |
| [`s_read`](../src/sys/os/osFileSystem.m#L3355) | — | А | [`TFiles.device_io`](src/sys/os/osFiles.pas#L215) | Для ненулевой длины READ получает исходный размер даже при нулевом ответе READY. |
| [`getindex`](../src/sys/os/osFileSystem.m#L3435) | — | А | [`TExcDisk.getindex`](src/sys/os/osfssuper.inc#L77) | Поиск последовательности физических блоков с учётом дыр. |
| [`read`](../src/sys/os/osFileSystem.m#L3481) | — | А | [`TFileSystem.read_blocks`](src/sys/os/osfilesystem_io.inc#L3) | Окно до 16 КиБ, проверка адреса и длины в арене ядра. |
| [`read_dir`](../src/sys/os/osFileSystem.m#L3531) | — | А | [`TFiles.read_dir`](src/sys/os/osFiles.pas#L201) | Возврат массива в области задачи, на носителе записи по 64 байта. |
| [`s_write`](../src/sys/os/osFileSystem.m#L3554) | — | А | [`TFiles.device_io`](src/sys/os/osFiles.pas#L215) | Возвращает фактическую длину записи потока из r.Len. |
| [`write`](../src/sys/os/osFileSystem.m#L3572) | — | А | [`TFileSystem.write_blocks`](src/sys/os/osfilesystem_io.inc#L36) | Запись порциями до конца текущего блока с учётом частичного результата. |
| [`du`](../src/sys/os/osFileSystem.m#L3656) | — | В | [`TFiles.du`](src/sys/os/osFiles.pas#L297) | Для устройства возвращает not_dir. |
| [`cut`](../src/sys/os/osFileSystem.m#L3667) | — | В | [`TFiles.cut`](src/sys/os/osFiles.pas#L307) | Ограничивает размер 32 МиБ. Для устройства возвращает unsuitable. |
| [`extend`](../src/sys/os/osFileSystem.m#L3681) | — | В | [`TFiles.extend`](src/sys/os/osFiles.pas#L317) | Для устройства возвращает unsuitable, для размера выше MAXFILE возвращает too_large. |
| [`make_fs`](../src/sys/os/osFileSystem.m#L3696) | — | А | [`TFileSystem.excmakefs`](src/sys/os/osfilesystem_devices.inc#L332) | EXC принимает список bads и не помечает перечисленные блоки. |
| [`getattr`](../src/sys/os/osFileSystem.m#L3713) | — | А | [`TFiles.getattr`](src/sys/os/osFiles.pas#L69) | Для inode читаются общие поля. Порт имеет отдельные атрибуты, размер диска запрашивается через GET_SPEC. |
| [`setattr`](../src/sys/os/osFileSystem.m#L3726) | — | Р | [`TFileTable.SetAttr`](src/sys/os/exanonymous.inc#L98) | Изменение EOF сохраняет wtime. Для обычных файлов действуют ограничения ResizeFile и проверки прав. |
| [`getfh`](../src/sys/os/osFileSystem.m#L3739) | — | А | [`TFileTable.GetFileKey`](src/sys/os/osfilesystem_handles.inc#L224) | Ключ содержит поколение тома и inode. |
| [`isdir`](../src/sys/os/osFileSystem.m#L3751) | — | С | [`TFiles.isdir`](src/sys/os/osFiles.pas#L106) | Проверка бита каталога. |
| [`state`](../src/sys/os/osFileSystem.m#L3754) | — | В | [`TFiles.state`](src/sys/os/osFiles.pas#L113) | Общий признак dirty для изменённых атрибутов inode. У порта локальные flags. |
| [`usrlock`](../src/sys/os/osFileSystem.m#L3757) | — | А | [`TFiles.usrlock`](src/sys/os/osFiles.pas#L122) | Ожидание общего мьютекса. После пробуждения проверяется, остался ли дескриптор открытым. |
| [`usrunlock`](../src/sys/os/osFileSystem.m#L3764) | — | С | [`TFiles.usrunlock`](src/sys/os/osFiles.pas#L138) | Проверку владельца выполняет release ядра. |
| [`install_excfs`](../src/sys/os/osFileSystem.m#L3772) | — | А | [`TFileSystem.Create`](src/sys/os/osFileSystem.pas#L565) | Регистрация EXC и создание процесса сброса в конструкторе. |
