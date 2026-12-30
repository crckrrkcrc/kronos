"""Drive a dedicated, hidden Win32 console without changing the caller's terminal."""
from contextlib import contextmanager
import ctypes as ct
from ctypes import wintypes as wt
import msvcrt
import os
import subprocess
import sys
import time


api = ct.WinDLL('kernel32', use_last_error=True)
LINE_INPUT = 0x02
VT_OUTPUT = 0x04
KEY_EVENT = 1


def check(ok):
    if not ok:
        raise ct.WinError(ct.get_last_error())


def isolated_console():
    # Keep a private console even when CI has piped all three standard handles.
    if sys.argv[1:2] == ['--private-console']:
        del sys.argv[1]
        return
    info = subprocess.STARTUPINFO()
    info.dwFlags |= subprocess.STARTF_USESHOWWINDOW
    result = subprocess.run([sys.executable, '-X', 'utf8', sys.argv[0], '--private-console',
                             *sys.argv[1:]], creationflags=subprocess.CREATE_NEW_CONSOLE,
                            startupinfo=info, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                            timeout=120)
    sys.stdout.buffer.write(result.stdout)
    raise SystemExit(result.returncode)


def pipe_ready(pipe, timeout):
    # select() on Windows accepts sockets only. Don't consume bytes belonging
    # to the next prompt or the subsequent Popen.communicate().
    handle = wt.HANDLE(msvcrt.get_osfhandle(pipe if isinstance(pipe, int) else pipe.fileno()))
    deadline = time.monotonic()+timeout
    count = wt.DWORD()
    while True:
        if not api.PeekNamedPipe(handle, None, 0, None, ct.byref(count), None):
            if ct.get_last_error() == 109:  # ERROR_BROKEN_PIPE, reader sees EOF
                return True
            raise ct.WinError(ct.get_last_error())
        if count.value:
            return True
        if time.monotonic() >= deadline:
            return False
        time.sleep(0.01)


class Key(ct.Structure):
    _fields_ = [('down', wt.BOOL), ('repeat', wt.WORD), ('code', wt.WORD),
                ('scan', wt.WORD), ('char', wt.WCHAR), ('state', wt.DWORD)]


class InputRecord(ct.Structure):
    _fields_ = [('type', wt.WORD), ('key', Key)]


class Screen(ct.Structure):
    _fields_ = [('size', wt._COORD), ('cursor', wt._COORD), ('attr', wt.WORD),
                ('window', wt.SMALL_RECT), ('maximum', wt._COORD)]


class Cursor(ct.Structure):
    _fields_ = [('size', wt.DWORD), ('visible', wt.BOOL)]


def mode(handle):
    value = wt.DWORD()
    check(api.GetConsoleMode(handle, ct.byref(value)))
    return value.value


class Console:
    def __init__(self, source, target, process):
        self.input = wt.HANDLE(msvcrt.get_osfhandle(source))
        self.output = wt.HANDLE(msvcrt.get_osfhandle(target))
        self.child = process

    def raw(self):
        return not mode(self.input) & LINE_INPUT

    def send(self, keys):
        events = (InputRecord * (2*len(keys)))()
        for i, char in enumerate(keys):
            if isinstance(char, int):
                code, char = char, '\0'
            else:
                code = {'.': 0xBE, '-': 0xBD}.get(char, ord(char.upper()) if char.isascii() else 0)
            for j in (0, 1):
                events[2*i+j] = InputRecord(KEY_EVENT, Key(j == 0, 1, code, 0, char, 0))
        written = wt.DWORD()
        check(api.WriteConsoleInputW(self.input, events, len(events), ct.byref(written)))
        assert written.value == len(events)

    def lines(self):
        screen = Screen()
        check(api.GetConsoleScreenBufferInfo(self.output, ct.byref(screen)))
        width = screen.size.X
        count = width * min(screen.size.Y, screen.cursor.Y+25)
        buf = ct.create_unicode_buffer(count)
        size = wt.DWORD()
        check(api.ReadConsoleOutputCharacterW(self.output, buf, count, 0, ct.byref(size)))
        return [buf[i:i+width].rstrip() for i in range(0, size.value, width)]

    def wait(self, marker, *, raw=False, exact=False):
        deadline = time.monotonic()+10
        while True:
            rows = self.lines()
            found = marker in rows if exact else any(marker in line for line in rows)
            if found and (not raw or self.raw()):
                return rows
            if self.child.poll() is not None or time.monotonic() >= deadline:
                raise AssertionError((marker, self.child.returncode, [s for s in rows if s]))
            time.sleep(0.02)

    def visible(self):
        cursor = Cursor()
        check(api.GetConsoleCursorInfo(self.output, ct.byref(cursor)))
        return bool(cursor.visible)

    def attributes(self, x, y):
        value = wt.WORD()
        read = wt.DWORD()
        check(api.ReadConsoleOutputAttribute(self.output, ct.byref(value), 1, (y << 16) | x,
                                             ct.byref(read)))
        return value.value

    def line_probe(self):
        assert self.child.wait(timeout=10) == 0
        self.send('line\r')
        buf = ct.create_unicode_buffer(16)
        n = wt.DWORD()
        check(api.ReadConsoleW(self.input, buf, len(buf), ct.byref(n), None))
        assert buf[:n.value] == 'line\r\n', repr(buf[:n.value])


@contextmanager
def device(name):
    fd = os.open(name, os.O_RDWR | os.O_BINARY)
    try:
        yield fd
    finally:
        os.close(fd)


@contextmanager
def console(command, *, pipe=False):
    with device('CONIN$') as source, device('CONOUT$') as target:
        keyboard = wt.HANDLE(msvcrt.get_osfhandle(source))
        screen = wt.HANDLE(msvcrt.get_osfhandle(target))
        check(api.SetConsoleMode(screen, mode(screen) & ~VT_OUTPUT))
        screen_mode = mode(screen)
        # Make restoration observable on UTF-8 systems too.
        check(api.SetConsoleOutputCP(437))
        codepage = api.GetConsoleOutputCP()
        before = mode(keyboard)
        output = subprocess.PIPE if pipe else target
        with subprocess.Popen(command, stdin=source, stdout=output, stderr=subprocess.PIPE if pipe else target) as process:
            try:
                tty = Console(source, target, process)
                yield tty
                assert process.wait(timeout=10) == 0, process.stderr.read() if pipe else [row for row in tty.lines() if row]
                assert mode(keyboard) == before, 'leaked console input mode'
                assert mode(screen) == screen_mode, 'leaked console output mode'
                assert api.GetConsoleOutputCP() == codepage, 'leaked console code page'
            finally:
                if process.poll() is None:
                    process.kill()
                    process.wait()
