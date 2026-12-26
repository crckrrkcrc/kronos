"""Start the native system with a pipe, a terminal and a broken XD1 copy."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from tempfile import TemporaryDirectory
import hashlib
import os
import pty
import select
import subprocess
import sys
import termios
import time

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT.parents[1]/'tools'))
import mkxd

APP = ROOT/'build/boot/excelsior'
XD = ROOT.parent/'xd/xd1.dsk'


def run(image, commands, *options, status=0):
    result = subprocess.run([APP, image, *options], input=commands,
                            capture_output=True, timeout=15)
    assert result.returncode == status, (result.returncode, result.stderr)
    return result


def terminal(login=False):
    master, slave = pty.openpty()
    attrs = termios.tcgetattr(slave)
    child = subprocess.Popen([APP, XD]+(['--login'] if login else []), stdin=slave, stdout=slave, stderr=slave)

    def prompt(suffix):
        data = bytearray()
        deadline = time.monotonic()+8
        while not data.endswith(suffix):
            assert select.select([master], [], [], max(0, deadline-time.monotonic()))[0], data
            chunk = os.read(master, 4096)
            assert chunk, data
            data.extend(chunk)
        return data

    try:
        if login:
            prompt(b'username: ')
            os.write(master,b'guest\n')
            prompt(b'guest / ! ')
            os.write(master,b'whoami\n')
            assert b'guest\r\n' in prompt(b'guest / ! ')
            os.write(master,b'bye\n')
            prompt(b'username: ')
            os.write(master,b'\x04')
            assert child.wait(timeout=8)==0
            assert termios.tcgetattr(slave)==attrs
            return
        prompt(b'su / ! ')
        os.write(master,b'cd /bin\n')
        prompt(b'su /bin ! ')
        for command in (b'ascii.cod\n',b'ascii.cod -r\n'):
            os.write(master,command)
            def send_key(key):
                # The terminal is restored while the guest prints each character.
                deadline = time.monotonic()+8
                while termios.tcgetattr(slave)[3] & (termios.ISIG | termios.ICANON):
                    assert time.monotonic()<deadline, 'ASCII did not enable single-key input'
                    time.sleep(0.01)
                os.write(master,key)
            send_key(b'A')
            output = prompt(b'101c [41h,065]\r\n')
            assert b'"A"' in output, output
            send_key(b'\x03')
            keys = prompt(b'su /bin ! ')
            if b'-r' in command:
                assert b'003c [03h,003]' in keys, keys
        os.write(master, b'cd /sys/os\n')
        prompt(b'su /sys/os ! ')
        os.write(master, b'pwd\n')
        assert b'/sys/os\r\n' in prompt(b'su /sys/os ! ')
        os.write(master, b'\x04')
        assert child.wait(timeout=8) == 0
        assert termios.tcgetattr(slave) == attrs
    finally:
        if child.poll() is None:
            child.kill()
            child.wait()
        os.close(slave)
        os.close(master)


def corrupt_shell(target):
    volume = mkxd.Volume.load(XD)
    number = 0
    for part in ('bin', 'shell.cod'):
        number = next(i for name,i,_ in volume.read_dir(volume.inode(number)) if name == part)
    start = volume.file_blocks(volume.inode(number))[0]*mkxd.BLOCK
    volume.data[start:start+64] = bytes(64)
    volume.save(target)


# Exercise the XD1 objects through the same /bin lookup as the interactive prompt.
assert run(XD,b'cd /bin\nhi\n').stdout==b'No history'
assert b'No history' in run(XD,b'cd /bin\nhi 1\n').stdout
assert b'no such task 9999' in run(XD,b'cd /bin\nhi 9999\n').stdout
assert b'hi [task_no]' in run(XD,b'cd /bin\nhi -h\n').stdout
assert b'ascii [-tre]' in run(XD,b'cd /bin\nascii.cod -h\n').stdout
assert b'000c:' in run(XD,b'cd /bin\nascii.cod -t\n').stdout
assert b'keyboard input closed' in run(XD,b'cd /bin\nascii.cod\n',status=1).stderr
diagnostic = run(XD,b'cd /bin\nkrest7\n')
assert not diagnostic.stderr and diagnostic.stdout.rstrip().endswith(b'KREST FINISHED')
for marker in (b'TEST 205',b'TEST 301',b'TEST 302',b'TEST 402',b'TEST 904'):
    assert marker in diagnostic.stdout, marker

# A background command must run while Shell waits for more input.
with subprocess.Popen([APP, XD], stdin=subprocess.PIPE, stdout=subprocess.PIPE) as child:
    try:
        child.stdin.write(b'echo awake &\n')
        child.stdin.flush()
        output = bytearray()
        while len(output) < len(b'awake\n'):
            assert select.select([child.stdout], [], [], 8)[0], output
            chunk = os.read(child.stdout.fileno(), 64)
            assert chunk, output
            output.extend(chunk)
        assert output == b'awake\n', output
        child.communicate(b'wait\n', timeout=8)
        assert child.returncode == 0
    finally:
        if child.poll() is None:
            child.kill()

start = time.monotonic()
assert run(XD, b'delay 1\necho resumed\n').stdout == b'resumed\n'
assert time.monotonic()-start >= 0.9

original = hashlib.sha256(XD.read_bytes()).digest()
r = run(XD, b'pwd\nwhoami\ncd /sys\npwd\nexit\n', '--trace')
assert r.stdout == b'/\nsu\n/sys\n', r.stdout
trace = r.stderr.splitlines()
assert len(trace) == 7 and b'osKernel ready' in trace[0], trace
assert b'osFileSystem mounted' in trace[1]
assert b'osLoader linked 33 modules, starting native shell in task 1' in trace[2]
assert trace[3:6] == [
    b'[boot] osLoader native pwd task 2 parent 1',
    b'[boot] osLoader native whoami task 3 parent 1',
    b'[boot] osLoader native pwd task 4 parent 1',
]
assert b'root flushed' in trace[-1]
r = run(XD, b'set MARK=example\nenv MARK\ncd /sys\nenv CD\nenv ARGS\nenv\n')
assert r.stdout.splitlines()[:3] == [b'example', b'/sys', b'ARGS']
assert b'MARK=example' in r.stdout.splitlines() and b'\0' not in r.stdout
r = run(XD, b'env TASK\nenv FATHER\necho first & ps ; wait $SON ; ps\n')
assert r.stdout.splitlines() == [b'2', b'1', b'1 shell running', b'4 echo running',
                                 b'first', b'1 shell running'], r.stdout
r = run(XD, b'echo no & stop $SON ; ps ; wait\necho no & kill $SON ; ps\n')
assert b'echo stopped' in r.stdout and b'no' not in r.stdout
r = run(XD, b'echo ok & wait ; his $SON\necho no & kill $SON ; his $SON\n'
        b'cat missing & wait\nhis $SON\n', status=1)
history = r.stdout.splitlines()
assert len(history) == 4 and history[0] == b'ok', history
for line, cause in zip(history[1:], [b'47', b'50', b'4D']):
    assert b'cause=' + cause in line.split(), line
for line, state, result in zip(history[1:], [b'done', b'stopped', b'failed'], [0, -1, -1]):
    assert state in line and b'parent=1' in line and b'res=%d' % result in line.split(), line
assert run(XD, b'echo ok & wait\n'*300).stdout == b'ok\n'*300
r = run(XD, b'cat missing & wait\necho recovered\n', status=1)
assert b'143' in r.stderr and r.stdout == b'recovered\n'
# Cancel a worker parked in the host poll queue and restore the output fd.
source, sink = os.pipe()
try:
    os.set_blocking(sink, False)
    try:
        while True:
            os.write(sink, b'x'*4096)
    except BlockingIOError:
        pass
    os.set_blocking(sink, True)
    r = subprocess.run([APP, XD], input=b'echo blocked & delay 0 ; kill $SON\n',
                       stdout=sink, stderr=subprocess.PIPE, timeout=8)
    assert r.returncode == 0 and not r.stderr and os.get_blocking(sink), r.stderr
finally:
    os.close(source)
    os.close(sink)
# Explicit code files and aliases take precedence over registered bindings.
assert run(XD, b'echo.cod first\n/bin/echo.cod second\n').stdout == b'first\nsecond\n'
r = run(XD, b'set BIN=/missing\necho local\necho.cod missing\n', status=1)
assert r.stdout == b'local\n' and b'unknown command: echo' in r.stderr
r = run(XD, b'set ALIAS="=echo /missing"\necho hidden\n', status=1)
assert not r.stdout and b'unknown command: echo' in r.stderr
assert run(XD, b'set ALIAS="=echo /bin/echo.cod"\necho alias\n').stdout == b'alias\n'

with TemporaryDirectory(dir=APP.parent) as tmp:
    saved = Path(tmp)/'saved.dsk'
    broken = Path(tmp)/'broken.dsk'
    r = run(XD, b'echo old-content > /bootcheck\necho persisted > /bootcheck\n'
            b'echo appended >> /bootcheck\ncat < /bootcheck\n', '--save-as', saved)
    assert r.stdout == b'persisted\nappended\n'
    failed = run(XD, b'echo intact > /target\ncat /missing > /target\ncat /target\n',
                 '--save-as', Path(tmp)/'failed.dsk', status=1)
    assert failed.stdout == b'intact\n' and b'143' in failed.stderr
    assert not r.stderr, r.stderr
    assert run(saved, b'cat /bootcheck\n').stdout == b'persisted\nappended\n'
    assert b'Destination exists' in run(XD, b'', '--save-as', saved, status=1).stderr
    # Two host processes share a read-only base but own their task
    # environments and write the same guest path to independent copies.
    def instance(label):
        copy = Path(tmp)/(label+'.dsk')
        script = f'set INSTANCE={label}\nenv INSTANCE\necho {label} > /bootcheck\ncat /bootcheck\n'
        result = run(XD, script.encode(), '--save-as', copy)
        assert result.stdout == (label+'\n').encode()*2 and not result.stderr, result
        assert run(copy, b'cat /bootcheck\n').stdout == (label+'\n').encode()

    with ThreadPoolExecutor(max_workers=2) as pool:
        list(pool.map(instance, ('first', 'second')))
    device, changed = Path(tmp)/'device', Path(tmp)/'changed'
    vol = mkxd.Volume.blank(4,'data',0)
    probe = (ROOT/'tests/guest/hostusers.m').read_bytes()
    vol._extend_root([('hostusers.m',vol.store_file(probe,0,0),mkxd.D_FILE)])
    vol.save(device)
    # Run the same MX program before and after dropping privileges.
    script = (b'mount -rw /mnt xd2\ncd /mnt\nmx.cod hostusers SYM=/sym\n'
              b'/mnt/hostusers.cod\ncp.mx /mnt/hostusers.cod /hostusers.cod\n')
    users = Path(tmp)/'users.dsk'
    result = run(XD,script,'--device',f'xd2={device}','--save-device',Path(tmp)/'compiled',
                 '--save-as',users)
    assert result.stdout.endswith(b'tty\r\nstdout\naccount guest\ngroup 1\nuser 1\ncommand shell\n'), result
    result = run(users,b'us\n/hostusers.cod\n','--as','sys')
    assert result.stdout==b'tty\r\nstdout\naccount guest\ngroup 0\nuser 0\n', result
    assert b'Unknown user' in run(users,b'','--as','sample',status=1).stderr
    script = (b'mount -rw /mnt xd2\nfind /sys/os/osF* > /mnt/list\n'
              b'cat.cod < /mnt/list\nunmount /mnt\n')
    result = run(XD,script,'--device',f'xd2={device}','--save-device',changed)
    listing = run(XD,b'find /sys/os/osF*\n').stdout
    assert listing and result.stdout.endswith(listing), result
    assert run(XD,b'mount /mnt xd2\ncat /mnt/list\n','--device',f'xd2={changed}').stdout.endswith(listing)
    assert b'Duplicate destination' in run(XD,b'','--save-as',Path(tmp)/'same',
        '--device',f'xd2={device}','--save-device',Path(tmp)/'same',status=1).stderr
    assert run(XD,b'whoami\n','--as','guest').stdout==b'guest\n'
    assert b'137' in run(XD,b'cd /sys\n','--as','guest',status=1).stderr
    assert b'Unknown user' in run(XD,b'','--as','missing',status=1).stderr
    assert b'shell  v' in run(XD,b'','--as','sys','--mx','-#').stdout
    assert b'requires a terminal' in run(XD,b'','--login',status=1).stderr
    raw, copy = Path(tmp)/'raw', Path(tmp)/'raw-copy'
    payload = bytes(range(256))*32
    raw.write_bytes(payload)
    result = run(XD,b'echo hello >/dev/xd7\ncat /dev/xd7\n',
                 '--media',f'xd7={raw}','--save-device',copy)
    assert result.stdout==copy.read_bytes()==b'hello\n'+payload[6:]
    assert raw.read_bytes()==payload
    corrupt_shell(broken)
    r = run(broken, b'echo unexpected\n', '--trace', status=1)
    assert not r.stdout and b'load shell.cod' in r.stderr, r.stderr
    assert b'starting native shell' not in r.stderr
terminal()
terminal(login=True)
assert hashlib.sha256(XD.read_bytes()).digest() == original
print('Native boot: 33 modules, kernel child tasks, wait/kill, PTY, process isolation, save/restart and rejected shell.cod OK')
