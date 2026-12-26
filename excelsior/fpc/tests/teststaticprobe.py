"""Exercise the statically linked editor, graphics and packing routines."""
from pathlib import Path
import os
import pty
import select
import subprocess
import termios
import time
import sys

ROOT = Path(__file__).resolve().parents[1]


def probe(binary, services=False):
    command = b'editor.probe -s' if services else b'editor.probe'
    expected = (b'serial\r\nstatic services OK\n' if services else b'') + b'static editor and bitmap OK\n'
    test = subprocess.run([binary, ROOT.parent/'xd/xd1.dsk'], input=command+b'\n',
                          capture_output=True, timeout=20)
    if test.returncode or test.stderr or test.stdout != expected:
        sys.exit(f'Editor probe failed: {test}')
    print(test.stdout.decode().strip())


def console_probe(binary):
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
    probe(Path(sys.argv[1]).resolve(), '--services' in sys.argv[2:])
    if '--services' in sys.argv[2:]:
        console_probe(Path(sys.argv[1]).resolve())
