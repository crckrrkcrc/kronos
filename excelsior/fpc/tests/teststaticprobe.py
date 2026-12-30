"""Exercise the statically linked editor, graphics and packing routines."""
from pathlib import Path
import os
import subprocess
import sys
import time

if os.name == 'nt':
    from winconsole import console, isolated_console
else:
    import pty
    import select
    import termios

ROOT = Path(__file__).resolve().parents[1]


def probe(binary, services=False):
    command = b'editor.probe -s' if services else b'editor.probe'
    expected = (b'serial\r\nstatic services OK\n' if services else b'') + b'static editor and bitmap OK\n'
    test = subprocess.run([binary, ROOT.parent/'xd/xd1.dsk'], input=command+b'\n',
                          capture_output=True, timeout=20)
    if test.returncode or test.stderr or test.stdout != expected:
        sys.exit(f'Editor probe failed: {test}')
    print(test.stdout.decode().strip())


def windows_probe(binary):
    prompt = 'sys / !'
    with console([binary, ROOT.parent/'xd/xd1.dsk', '--as', 'sys']) as tty:
        tty.wait(prompt)
        tty.send('editor.probe -k\r')
        rows = tty.wait('waiting')
        assert rows[1].startswith('  console 42'), rows[:6]
        assert tty.visible()
        # VK_UP and VK_F3 with zero UnicodeChar exercise real virtual keys.
        tty.send([*'abc', 0x26, *'\x1b?p\x9bR', 0x72, *'AZ\r'])
        rows = tty.wait('static editor and bitmap OK')
        tty.wait(prompt)
        y = next(i for i, line in enumerate(rows) if 'keyboard OK' in line)
        # Reverse video in the probe, followed by a reset at the shell.
        assert tty.attributes(rows[y].index('keyboard OK'), y) != tty.attributes(2, 1)
        assert tty.visible()
        for width in (254, 255, 256, 257, 300):
            tty.send(('echo len'+str(width)).ljust(width)+'\r')
            tty.wait('len'+str(width), exact=True)
        tty.send('exit'.ljust(255)+'\r')
    print('Static console and keyboard OK')


def console_probe(binary):
    if os.name == 'nt':
        return windows_probe(binary)

    # In batch mode the shell buffers future commands. Exercise the actual
    # interactive path so the child owns the next line of terminal input.
    master, slave = pty.openpty()
    prompt = b'sys / ! '

    def read_until(marker):
        data = bytearray()
        deadline = time.monotonic() + 10
        while not data.endswith(marker):
            left = deadline - time.monotonic()
            if left <= 0 or not select.select([master], [], [], left)[0]:
                raise AssertionError(data)
            data.extend(os.read(master, 4096))
        return bytes(data)

    process = None
    try:
        attrs = termios.tcgetattr(slave)
        attrs[3] &= ~termios.ECHO
        termios.tcsetattr(slave, termios.TCSANOW, attrs)
        process = subprocess.Popen([binary, ROOT.parent/'xd/xd1.dsk', '--as', 'sys'],
                                   stdin=slave, stdout=slave, stderr=slave)
        read_until(prompt)
        os.write(master, b'editor.probe -k\n')
        output = read_until(b'waiting\r\n')
        os.write(master, b'abc\x1b[A\x1b?p\x9bR\x00GAZ\n')
        output += read_until(prompt)
        for marker in (b'\x1b[34m', b'\x1b[42m', b'\x1b[2;3H', b'console 42\r\n',
                       b'keyboard OK\r\n', b'static editor and bitmap OK'):
            if marker not in output:
                raise AssertionError(output)
        if not output.endswith(b'\x1b[0m\x1b[?25h' + prompt):
            raise AssertionError(output)
        if termios.tcgetattr(slave) != attrs:
            raise AssertionError('terminal settings leaked into shell')
        os.write(master, b'exit\n')
        if process.wait(timeout=5):
            raise AssertionError(output)
    finally:
        if process and process.poll() is None:
            process.kill()
            process.wait()
        os.close(master)
        os.close(slave)
    print('Static terminal and keyboard OK')


if __name__ == '__main__':
    if os.name == 'nt':
        isolated_console()
    probe(Path(sys.argv[1]).resolve(), '--services' in sys.argv[2:])
    if '--services' in sys.argv[2:]:
        console_probe(Path(sys.argv[1]).resolve())
