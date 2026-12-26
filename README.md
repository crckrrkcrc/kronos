# Excelsior на Free Pascal

Это попытка переписать операционную систему Excelsior iV для компьютера «Кронос» на Free Pascal (FPC). Оригинальные исходники на Модуле-2 и образы дисков сохранены для изучения и проверки поведения порта.

Сейчас ядро, файловая система и командная оболочка работают внутри процесса на хосте. Часть программ перенесена на Pascal, а для запуска оригинальных файлов `.cod` предусмотрено исполнение кода Kronos. Перенос продолжается. В [сборке для Raspberry Pi 1](excelsior/fpc/README.md#rpi1) ядро загружается с Ultibo, оболочка работает на экране с USB-клавиатурой и мышью. Загрузка и работа оболочки проверяются в QEMU. Сборка ОС с помощью FPC внутри Excelsior пока вне задач проекта.

## Быстрый запуск

Для основной сборки нужны Free Pascal и Make. Команды выполняются из корня репозитория.

```sh
make -C excelsior/fpc hosted
excelsior/fpc/build/boot/excelsior excelsior/xd/xd1.dsk
```

В оболочке введите `ls`, чтобы посмотреть текущий каталог, или `ls /bin`, чтобы увидеть доступные программы.

Для расширенной сборки с приложениями нужен также Python 3. Графические программы используют SDL2.

```sh
make -C excelsior/fpc run-hosted-apps
```

[Подробное руководство по сборке и запуску](excelsior/fpc/README.md) · [Состояние переноса программ](excelsior/PORT-HOSTED.md)

## Что где лежит

| Каталог | Содержание |
|---|---|
| [excelsior/src](excelsior/src) | Оригинальные исходники ОС и программ, [документация](excelsior/src/doc) |
| [excelsior/xd](excelsior/xd) | Загрузочный образ XD0 и системный том XD1 |
| [excelsior/fpc](excelsior/fpc) | Порт на Free Pascal, [индекс модулей](excelsior/fpc/src/INDEX.csv) и среда выполнения |
| [excelsior/fpc/tools](excelsior/fpc/tools) | Перевод исходников, сборка приложений и отчёты |
| [excelsior/fpc/tests](excelsior/fpc/tests) | Тесты и эталонные результаты |
| [tools](tools) | Работа с томами XD и запуск оригинальной системы для сравнительных тестов |

## Проверка

Базовые тесты проверяют работу с символами, памятью и сортировкой. Для тестов загрузки и файловой системы нужен Python 3.

```sh
make -C excelsior/fpc test
make -C excelsior/fpc test-boot test-xd
```

Для сверки с оригинальной Excelsior установите CMake, компилятор C++17 и SDL2. Тест использует [Kronos3vm](tools/kronos-vm) и временные копии образов.

```sh
make -C excelsior/fpc reference
```

Исходный архив взят из [репозитория Kronos](https://github.com/crckrrkcrc/kronos/tree/237f74620e9d948dc9d757893e06516caa7f412e). В нём также доступны проекты FPGA и аппаратная документация.
