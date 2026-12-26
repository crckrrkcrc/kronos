"""Run the native shell through pipes and a real terminal line discipline."""
import os
from pathlib import Path
import pty
import re
import select
import subprocess
import sys
from tempfile import TemporaryDirectory
import termios
import time

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT.parents[1] / 'tools'))
import mkxd

BIN = Path(sys.argv[1]).resolve()
DISK = ROOT.parent / 'xd/xd1.dsk'
SHELL = BIN / 'exshell'


def run(commands, user='sys', image=DISK, errors=()):
    args = [SHELL, image]
    if user:
        args += ['--as', user]
    p = subprocess.run(args, input=commands.encode(), capture_output=True, timeout=15)
    assert p.returncode == int(bool(errors)), (p.returncode, p.stderr)
    assert len(p.stderr.splitlines()) == len(errors), p.stderr
    for message, line in zip(errors, p.stderr.splitlines()):
        assert message in line, line
    return p.stdout


def scripts():
    assert b'patch [options]' in run('patch -h\n')
    assert run('patch -mem\necho recovered\n', errors=[b'only XD files']) == b'recovered\n'
    measured = run('time\ntime echo "a;b"\ntime cd /sys\npwd\n')
    assert re.fullmatch(rb'time = [1-9][0-9]*\.[0-9]{3} secs\n', run('time delay 1\n'))
    stamp = rb'time = [0-9]+\.[0-9]{3} secs\n'
    assert re.fullmatch(b'a;b\n' + stamp * 2 + b'/\n', measured), measured
    assert run('cd /sys/os\ncd\ncd ../pure\ncd\ncd /\ncd\n') == (ROOT / 'tests/shell.ref').read_bytes()
    assert run('ls\ncd /sys/os\nls -1\n') == (ROOT / 'tests/ls.ref').read_bytes()
    commands = (ROOT / 'tests/ls-mx.cmd').read_text().splitlines()
    assert run(''.join('ls.mx ' + row + '\n' for row in commands)) == (
        ROOT / 'tests/ls-mx.ref').read_bytes()
    assert run('ls -f /sys/*/osFiles.m\n') == b'/sys/os/osFiles.m\n'
    assert run('ls.mx -1 /missing/*\npwd\n', errors=(b'no such entry',)) == b'/\n'
    assert run('whoami\r\npwd\r\ncd /sys\ncd os\npwd\nexit\npwd\n') == b'sys\n/\n/sys/os\n'
    assert run('whoami\ncd /sys\npwd\nls --as sys\nwhoami', 'guest',
               errors=(b'137', b'unknown ls option')) == b'guest\n/\nguest\n'
    assert run('pwd', 'missing', errors=(b'Unknown user',)) == b''
    assert run('set PROJECT="Kronos iV"\ncd /sys/os\nenv PROJECT\nenv CD\nenv USER\nenv NAME\n') == (
        b'Kronos iV\n/sys/os\nsys\nenv\n')
    assert run('set KEY=a=b\nenv KEY\nunset KEY\nenv KEY\nset USER=su\nwhoami',
               'guest', errors=(b'unknown variable', b'reserved variable')) == b'a=b\nguest\n'
    parent, first, second, again = run('env FATHER\nenv TASK\nenv TASK\nenv FATHER').splitlines()
    assert parent == again and len({parent,first,second}) == 3
    assert run('whoami', None) == b'su\n'
    assert run('cd /sys\ncd absent\ncat absent\nls -DF\nls -D os\nwhat\npwd',
               errors=(b'143', b'143', b'-D and -F', b'unknown command')) == b'os/\n/sys\n'
    assert run('cat "bad\ncat\ncd a b\nexit now\npwd',
               errors=(b'unclosed quote', b'usage: cat', b'usage: cd', b'unexpected')) == b'/\n'
    assert run(' ' * 4095 + 'pwd\n' + 'pwd\n' * 1200) == b'/\n' * 1201
    assert run('cd /sys/pure\ncat ASCII.d ../os/osFiles.m\n') == subprocess.check_output(
        [BIN / 'excat', DISK, '/sys/pure/ASCII.d', '/sys/os/osFiles.m'])
    assert run('ls -u /\nls -1 /\n') == subprocess.check_output(
        [BIN / 'exls', DISK, '-u', '/']) + subprocess.check_output([BIN / 'exls', DISK, '/'])
    with TemporaryDirectory(dir=BIN) as work:
        image = Path(work) / 'scratch.dsk'
        volume = mkxd.Volume.blank(4, 'test', 0)
        volume._extend_root([('Два слова', volume.store_file(b'\0\xff\x1e', 0, 0), mkxd.D_FILE)])
        volume.save(image)
        commands = """cat 'Два слова' "Два слова" Два\\ слова
whoami
"""
        assert run(commands, None, image) == b'\0\xff\x1e' * 3 + b'0\n'


def terminal():
    master, slave = pty.openpty()
    attrs = termios.tcgetattr(slave)
    attrs[3] &= ~termios.ECHO
    termios.tcsetattr(slave, termios.TCSANOW, attrs)
    blocking = os.get_blocking(slave)
    p = subprocess.Popen([SHELL, DISK, '--as', 'sys'], stdin=slave, stdout=slave, stderr=slave)

    def until(prompt):
        data = bytearray()
        deadline = time.monotonic() + 5
        while not data.endswith(prompt):
            if not select.select([master], [], [], max(0, deadline - time.monotonic()))[0]:
                raise AssertionError(data)
            chunk = os.read(master, 4096)
            assert chunk, data
            data.extend(chunk)
        return data

    try:
        until(b'sys / ! ')
        os.write(master, b'dt -e\n')
        until(b'\x1b[24;27H')
        os.write(master, b'\x1b[C')
        until(b'\x1b[24;31H')
        os.write(master, b'\x1b')
        until(b'sys / ! ')
        assert termios.tcgetattr(slave) == attrs
        os.write(master, b'cd /sys/os\n')
        until(b'sys /sys/os ! ')
        os.write(master, b'cd missing\n')
        assert b'143' in until(b'sys /sys/os ! ')
        os.write(master, b'pwd\n')
        assert until(b'sys /sys/os ! ') == b'/sys/os\r\nsys /sys/os ! '
        os.write(master, b'cat\n')
        assert not select.select([master], [], [], 0.15)[0], 'idle cat returned early'
        for line in (b'pwd', 'Кронос'.encode(), b'\0\xff'):
            os.write(master, line + b'\n')
            assert until(b'\r\n') == line + b'\r\n'
        os.write(master, b'\x04')
        assert until(b'sys /sys/os ! ') == b'sys /sys/os ! '
        os.write(master, b'pwd\n')
        assert until(b'sys /sys/os ! ') == b'/sys/os\r\nsys /sys/os ! '
        os.write(master, b'\x04')
        assert p.wait(timeout=5) == 0
        assert termios.tcgetattr(slave) == attrs
        assert os.get_blocking(slave) == blocking
    finally:
        if p.poll() is None:
            p.kill()
            p.wait()
        os.close(slave)
        os.close(master)


def terminal_patch(work):
    image, saved = work / 'editor', work / 'edited'
    volume = mkxd.Volume.blank(4, 'test', 0)
    volume._extend_root([('note', volume.store_file(b'abcde', 0, 0), mkxd.D_FILE)])
    volume.save(image)
    original = image.read_bytes()
    extra, formatted = work/'extra', work/'formatted'
    volume.save(extra)
    master, slave = pty.openpty()
    attrs = termios.tcgetattr(slave)
    p = subprocess.Popen([SHELL, image, '--save-as', saved,
                          '--device', f'xd2={extra}', '--save-device', formatted],
                         stdin=slave, stdout=slave, stderr=slave)

    def expect(suffix):
        data = bytearray()
        deadline = time.monotonic() + 5
        while not data.endswith(suffix):
            if not select.select([master], [], [], max(0, deadline - time.monotonic()))[0]:
                raise AssertionError(data)
            data.extend(os.read(master, 4096))

    try:
        expect(b'0 / ! ')
        os.write(master, b'mkfs xd2 test2\n')
        expect(b'are you sure? ')
        os.write(master, b'n')
        expect(b'0 / ! ')
        os.write(master, b'mkdir mnt\n')
        expect(b'0 / ! ')
        os.write(master, b'mount /mnt xd2\n')
        expect(b'0 / ! ')
        os.write(master, b'cat /mnt/note\n')
        expect(b'abcde0 / ! ')
        os.write(master, b'unmount /mnt\n')
        expect(b'0 / ! ')
        os.write(master, b'mkfs /dev/xd2 clean\n')
        expect(b'are you sure? ')
        os.write(master, b'y')
        expect(b'0 / ! ')
        assert termios.tcgetattr(slave) == attrs
        for dest,answer in [(b'cancelled', b'n'), (b'confirmed', b'y')]:
            os.write(master, b'cp.mx note '+dest+b'\n')
            expect(b'?')
            os.write(master, answer)
            expect(b'0 / ! ')
            assert termios.tcgetattr(slave) == attrs
        os.write(master, b'rm.mx note\n')
        expect(b'?')
        os.write(master, b'n')
        expect(b'0 / ! ')
        assert termios.tcgetattr(slave) == attrs
        os.write(master, b'patch note\n')
        expect(b'00000000=64636261 ')
        os.write(master, b'07\nQ')
        expect(b'0 / ! ')
        assert termios.tcgetattr(slave) == attrs
        os.write(master, b'patch note -w\n')
        expect(b'00000000=64636261 ')
        os.write(master, b'FF00007F\x1b[B')
        expect(b'00000001=00000065 ')
        os.write(master, b'41\x7f3\n')
        expect(b'00000001=00000043 ')
        os.write(master, b'W')
        expect(b'0 / ! ')
        assert termios.tcgetattr(slave) == attrs
        os.write(master, b'exit\n')
        assert p.wait(timeout=5) == 0
        assert image.read_bytes() == original
        assert extra.read_bytes() == original
        disk = mkxd.Volume.load(formatted)
        assert disk.data[4096:4104] == b'clean\0\0\0', disk.data[4096:4104]
        stamp = int.from_bytes(disk.data[4124:4128], 'little')
        assert disk.data == mkxd.Volume.blank(4, 'clean', stamp).data
        assert run('ls -1 /\n', None, formatted) == b'/\n'
        assert b'cancelled' not in run('ls -1 /\n', None, saved)
        assert run('cat confirmed\n', None, saved) == b'abcde'
        assert run('cat note\n', None, saved) == b'\x7f\x00\x00\xffC'
    finally:
        if p.poll() is None:
            p.kill()
            p.wait()
        os.close(master)
        os.close(slave)


def terminal_copy(work):
    image, saved = work / 'seed', work / 'saved'
    mkxd.Volume.blank(4, 'test', 0).save(image)
    master, slave = pty.openpty()
    try:
        # Canonical input preserves separate command lines even with typeahead.
        os.write(master, b'cat >note\npwd\n\x00\xff\n\x04cat <note\nexit\n')
        result = subprocess.run([SHELL, image, '--save-as', saved], stdin=slave,
                                capture_output=True, timeout=5)
        assert result.returncode == 0 and result.stdout == b'pwd\n\0\xff\n', result
        assert run('cat note\n', None, saved) == result.stdout
        os.write(master, b'standalone\n\x04')
        assert subprocess.check_output([BIN / 'excat', saved], stdin=slave,
                                       timeout=5) == b'standalone\n'
    finally:
        os.close(master)
        os.close(slave)


scripts()
terminal()
with TemporaryDirectory(dir=BIN) as tmp:
    terminal_copy(Path(tmp))
    terminal_patch(Path(tmp))
print('Shell: VM cd and ls, task state, binary output, error recovery, PTY and EOF OK')
