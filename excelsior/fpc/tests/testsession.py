"""Exercise the translated session routines on a disposable XD and a PTY."""
import os
from pathlib import Path
import pty
import select
import subprocess
import sys
import termios
from tempfile import TemporaryDirectory
import time

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT.parents[1] / 'tools'))
import mkxd

SHELL = Path(sys.argv[1]).resolve() / 'exshell'


def make_image(path):
    vol = mkxd.Volume.blank(4, 'session', 0)

    def file(name, text, protection=0):
        n = vol.store_file(text.encode('koi8-r').replace(b'\n', b'\x1e'), 0, 0)
        vol._wr(vol._inode_off(n)+52, protection)
        return name, n, mkxd.D_FILE

    def directory(name, entries, protection=0):
        n = vol.alloc_inode()
        vol.write_dir(n, entries, 0, 0)
        vol._wr(vol._inode_off(n)+52, protection)
        return name, n, mkxd.D_DIR

    table = ('G 000 root\nG 002 users\n'
             'U 000 root 0 "testSU" shell\n'
             'U 001 one 2 "aBc7" [8]shell home=\'/one\'\n'
             'U 002 two 2 "" shell home=\'/two\'\n'
             'U 003 other 2 "" unknown\n')
    vol._extend_root([
        directory('etc', [file('PASS.WD', table, 0x770),
                          file('parent.@', 'script $2 $1\n')], 0x220),
        directory('one', [file('profile.@', "PROJECT=Кронос\nPROMPT='%? %/ ! '\n"),
                          file('note','first only\n',0x01020770)], 0x01020770),
        directory('two', [], 0x02020770),
        directory('usr1', []),
        file('script.@','echo $1\necho $2\nwhoami\n'),
        file('messages.@','%comment\n^echo hidden\necho visible\n'),
        file('ask.@','?echo no\n?echo yes\n'),
        file('loop.@','loop\n'),
        file('denied.@','echo invalid\n',0x110),
        file('start.@','echo startup\n'),
        file('cycle.@','home /\n')
    ])
    vol.save(path)


def cli(image, *args, data=b'', fail=False, prompts=False):
    p = subprocess.run([SHELL, image, *args], input=data, capture_output=True, timeout=10)
    assert p.returncode == int(fail), p
    if not fail and not prompts:
        assert not p.stderr, p
    return p


def interrupt_writer(seed):
    # Force a child to park in WaitIO before the parent runs kill.
    source, sink = os.pipe()
    try:
        os.set_blocking(sink, False)
        try:
            while True:
                os.write(sink, b'x' * 4096)
        except BlockingIOError:
            pass
        os.set_blocking(sink, True)
        p = subprocess.run([SHELL, seed], input=b'echo blocked & delay 0 ; kill $SON\n',
                           stdout=sink, stderr=subprocess.PIPE, timeout=5)
        assert p.returncode == 0 and not p.stderr, p
        assert os.get_blocking(sink)
    finally:
        os.close(source)
        os.close(sink)


def library(seed):
    def run(commands, fail=False):
        return cli(seed, '--as', 'two', data=commands.encode(), fail=fail)

    probe = 'SHX=one ; SHXY=two ; echo $SHX-$SHXY-$$\nset SHX*\nversion\n'
    assert run(probe).stdout == (ROOT / 'tests/shell-lib.ref').read_bytes()
    assert run(r"""X=abc ; echo $X $XYZ $$X $UNDEF
echo a;b x&y \; \& "a ; b"
X=global ; {X="local value"} env X ; env X
env X
.X=private ; echo $X
""").stdout == (b'abc abcYZ $X $UNDEF\na;b x&y ; & a ; b\n'
                b'local value\nlocal value\nglobal\nprivate\n')
    bad = run('.VAR=hidden ; env VAR\n{USER=one} whoami\n{A=a\nwhoami\n', True)
    assert bad.stdout == b'two\n' and b'unknown variable' in bad.stderr
    assert b'reserved variable' in bad.stderr and b'bracket' in bad.stderr
    assert run('ETC="/absent /etc ." ; parent A B ; echo done\n').stdout == b'B\nA\ntwo\ndone\n'
    assert run('ECHO=@ ; messages\n').stdout == b'%comment\nhidden\necho visible\nvisible\n'
    query = cli(seed, '--as', 'two', data=b'ask\nn\ny\necho after\n', prompts=True)
    assert query.stdout == b'yes\nafter\n' and query.stderr.count(b' ? ') == 2
    assert b'requires a terminal' in run('su\n', True).stderr
    assert b'137' in run('denied\n', True).stderr
    assert b'nesting' in run('loop\n', True).stderr
    echoes = run('ECHO=i\necho first & wait\nECHO=10\necho second & wait\n')
    assert echoes.stdout.splitlines() == [b'#AWAKE 2', b'first', b'second'], echoes
    diag = run('ECHO=th\ncat /absent-file\n', True)
    assert b'TRAP(' in diag.stdout and b'cause=' in diag.stdout, diag
    jobs = run('echo first & ps ; wait $SON ; ps\n').stdout.splitlines()
    assert jobs[0] == jobs[-1] == b'1 shell running' and jobs[1].endswith(b'echo running')
    assert jobs[2] == b'first'
    assert run('{X=child} env X & wait\ndelay 0\necho end &\n').stdout == b'child\nend\n'
    bad = run('cat missing & wait\nhis\nwait 99\necho recovered\n', True)
    assert b'143' in bad.stderr and b'unknown task' in bad.stderr
    assert b'143' in bad.stdout and bad.stdout.endswith(b'recovered\n')
    stopped = run('echo no & stop $SON ; ps ; wait\necho no & kill $SON ; ps\n').stdout
    assert b'echo stopped' in stopped and b'no' not in stopped
    assert b'unknown task' in run('kill $TASK\n', True).stderr
    assert run('echo ok & wait\n'*100).stdout == b'ok\n'*100
    print('Shell library: VM expansion, set, version, prefixes, ETC, nested files, queries and jobs OK')


def interactive(image, saved):
    master, slave = pty.openpty()
    attrs = termios.tcgetattr(slave)
    p = subprocess.Popen([SHELL, image, '--login', '--save-as', saved],
                         stdin=slave, stdout=slave, stderr=slave)
    transcript = bytearray()

    def expect(prompt):
        deadline = time.monotonic()+6
        data = bytearray()
        while not data.endswith(prompt):
            assert select.select([master], [], [], max(0, deadline-time.monotonic()))[0], data
            chunk = os.read(master, 8192)
            assert chunk, data
            data.extend(chunk)
        transcript.extend(data)
        return data.replace(b'\r', b'')

    def send(command, prompt):
        os.write(master, command + b'\n')
        return expect(prompt)

    try:
        expect(b'username: ')
        send(b'one', b'password: ')
        assert not termios.tcgetattr(slave)[3] & termios.ECHO
        send(b'wrong', b'password: ')
        first = b'one one ! '
        second = b'two /two ! '
        send(b'aBc7', first)
        assert termios.tcgetattr(slave) == attrs, (termios.tcgetattr(slave),attrs)
        assert b'\none\n' in send(b'whoami', first)
        assert 'Кронос'.encode() in send(b'env PROJECT', first)
        assert b'#home is "/one"' in send(b'home', first)
        send(b'echo committed >saved', first)
        assert b'first only' in send(b'cat note', first)
        send(b'bye', b'username: ')
        send(b'two', second)
        assert b'\ntwo\n' in send(b'whoami', second)
        assert b'unknown variable' in send(b'env PROJECT', second)
        assert b'137' in send(b'cat /one/note', second)
        assert b'137' in send(b'cat /etc/PASS.WD', second)
        send(b'su', b'password: ')
        assert b'illegal password' in send(b'badSU', second)
        assert b'137' in send(b'cat /one/note', second)
        send(b'su', b'password: ')
        assert not termios.tcgetattr(slave)[3] & termios.ECHO
        send(b'testSU', second)
        assert termios.tcgetattr(slave) == attrs
        assert b'first only' in send(b'cat /one/note', second)
        send(b'us', second)
        assert b'137' in send(b'cat /one/note', second)
        assert b'badSU' not in transcript and b'testSU' not in transcript
        send(b'bye', b'username: ')
        assert b'unsupported login shell' in send(b'other', b'username: ')
        os.write(master, b'\x04')
        assert p.wait(timeout=5) == 0
        assert termios.tcgetattr(slave) == attrs, (termios.tcgetattr(slave),attrs)
        assert b'wrong' not in transcript and b'aBc7' not in transcript
    finally:
        if p.poll() is None:
            p.kill()
            p.wait()
        os.close(master)
        os.close(slave)


with TemporaryDirectory(dir=SHELL.parent) as tmp:
    seed, saved = Path(tmp)/'seed', Path(tmp)/'saved'
    make_image(seed)
    initial = seed.read_bytes()
    rows = cli(seed, '--mx', '-#').stdout + cli(seed, data=b'home /usr1\nhome\nbye\n').stdout
    assert rows == (ROOT / 'tests/session.ref').read_bytes(), rows
    assert b'requires a terminal' in cli(seed, '--login', fail=True).stderr
    assert cli(seed, '--as', 'one', '--mx', 'home=/one',
               data=b'env PROJECT\nhome\nbye\ninvalid\n').stdout == 'Кронос\n#home is "/one"\n'.encode()
    assert cli(seed, '--as', 'two', '--mx', '<script.@', 'A', 'B').stdout == b'A\nB\ntwo\n'
    assert cli(seed, '--mx', 'root=/', 'profile=start.@').stdout == b'startup\n'
    assert b'137' in cli(seed, '--as', 'two', '--mx', '<denied.@', fail=True).stderr
    assert b'nesting' in cli(seed, '--mx', 'root=/', 'profile=cycle.@', fail=True).stderr
    library(seed)
    interrupt_writer(seed)
    interactive(seed, saved)
    assert cli(saved, '--as', 'one', data=b'cat /one/saved\n').stdout == b'committed\n'
    assert seed.read_bytes() == initial
print('Session: login, terminal restoration, isolated users, profiles, scripts and redirected output OK')
