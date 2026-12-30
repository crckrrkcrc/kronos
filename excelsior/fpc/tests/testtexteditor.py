"""Drive the translated editor through a terminal and check the next line."""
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


def probe(binary, disk):
    if os.name == 'nt':
        with console([binary, disk, 'textedge']) as tty:
            tty.wait('TXREF done', raw=True)
            tty.send('abc\x1b[D\x7fZ\r')
            tty.line_probe()
        print('Translated strEditor keyboard input and console restoration OK')
        return

    master, slave = pty.openpty()
    try:
        before = termios.tcgetattr(slave)
        with subprocess.Popen([binary, disk, 'textedge'], stdin=slave, stdout=slave,
                              stderr=subprocess.PIPE) as process:
            try:
                output = bytearray()
                deadline = time.monotonic() + 10
                sent = False
                while process.poll() is None:
                    if time.monotonic() > deadline:
                        raise AssertionError(output[-300:])
                    if select.select([master], [], [], 0.05)[0]:
                        output.extend(os.read(master, 8192))
                    if not sent and b'TXREF done' in output and not (termios.tcgetattr(slave)[3] & termios.ICANON):
                        os.write(master, b'abc\x1b[D\x7fZ\r')
                        sent = True
                if process.returncode or not sent:
                    raise AssertionError((output[-300:], process.stderr.read()))
            finally:
                if process.poll() is None:
                    process.kill()
        # On Darwin the kernel sets PENDIN when ICANON is restored. Reading
        # the next line clears it and verifies that line input still works.
        os.write(master, b'line\n')
        assert select.select([slave], [], [], 2)[0]
        assert os.read(slave, 5) == b'line\n'
        assert termios.tcgetattr(slave) == before
    finally:
        os.close(master)
        os.close(slave)
    print('Translated strEditor keyboard input and terminal restoration OK')


if __name__ == '__main__':
    if os.name == 'nt':
        isolated_console()
    probe(*sys.argv[1:])
