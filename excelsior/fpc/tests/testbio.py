"""Check native BIO and shell streams on temporary images."""
import os
import pty
import select
import subprocess
import sys
from pathlib import Path
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT.parents[1] / 'tools'))
import mkxd

BIN = Path(sys.argv[1]).resolve()


def shell(image, commands, dest=None, error=None):
    argv = [BIN / 'exshell', image]
    if dest:
        argv.extend(['--save-as', dest])
    p = subprocess.run(argv, input=commands.encode(), capture_output=True, timeout=20)
    assert p.returncode == int(error is not None), (commands, p.stderr)
    if error:
        assert error in p.stderr, p.stderr
        if dest:
            assert not dest.exists()
    else:
        assert not p.stderr, p.stderr
    return p.stdout


def terminal():
    master, slave = pty.openpty()
    os.set_blocking(slave, False)
    p = subprocess.Popen([BIN / 'testterminal'], stdin=slave, stdout=subprocess.PIPE,
                         stderr=subprocess.PIPE)
    try:
        # The peer must run while the reader is waiting for our first byte.
        assert select.select([p.stdout], [], [], 5)[0], 'blocked scheduler'
        assert p.stdout.readline() == b'ready\n'
        os.write(master, b'A\n\x04')
        out, err = p.communicate(timeout=5)
        assert p.returncode == 0 and not out, (out, err)
        assert not err or b'\n0 unfreed memory blocks :' in err, err
        assert not os.get_blocking(slave)
    finally:
        if p.poll() is None:
            p.kill()
            p.wait()
        os.close(master)
        os.close(slave)


def xd_driver(work, seed):
    original, saved, redirected = (work/n for n in ('xd.raw','xd.saved','xd.redirect'))
    data = b''.join(bytes([n])*512 for n in range(16))
    original.write_bytes(data)
    p = subprocess.run([BIN/'testxddriver',seed,original,saved], capture_output=True, timeout=10)
    assert p.returncode == 0 and (not p.stderr or b'\n0 unfreed memory blocks :' in p.stderr), p.stderr
    assert saved.read_bytes() == data[:511]+b'\xa5'*3+data[514:7168]+b'\xa5'*1024
    p = subprocess.run([BIN/'exshell', seed, '--media', f'xd7={original}', '--save-device', redirected],
                       input=b'echo hello >/dev/xd7\ncat /dev/xd7\n', capture_output=True, timeout=10)
    assert p.returncode == 0 and not p.stderr, p.stderr
    assert p.stdout == redirected.read_bytes() == b'hello\n'+data[6:]
    assert original.read_bytes() == data
    print('XD requests, sector boundaries, write protection and BIO redirection OK')


def exercise(work):
    seed, saved, output, failed = (work / name for name in ['seed','saved','output','failed'])
    volume = mkxd.Volume.blank(4, 'bio', 0)
    payload = bytes(range(256))*165
    volume._extend_root([('binary', volume.store_file(payload, 0, 0), mkxd.D_FILE)])
    volume.save(seed)
    xd_driver(work,seed)
    probe = subprocess.run([BIN / 'testbio', seed, saved], input=(ROOT / 'tests/bio.ref').read_bytes(),
                           stderr=subprocess.PIPE, timeout=15)
    if probe.returncode or (probe.stderr and b'\n0 unfreed memory blocks :' not in probe.stderr):
        raise AssertionError(probe.stderr.decode(errors='replace'))
    assert mkxd.Volume.load(saved).blocks_free() == volume.blocks_free()-2
    assert shell(saved, 'cat <bio.tmp\n') == b'ab'
    commands = """echo replace-me >log
echo "a > b">log
echo c>>log
cat <log
cat <binary >copy
cat copy >> copy
pwd >here
whoami >>here
mkdir d
ls -1 d >list
echo text >'a>b'
cat 'a>b'
"""
    assert shell(saved, commands, output) == b'a > b\nc\ntext\n'
    assert shell(output, 'cat log here list copy\n') == b'a > b\nc\n/\n0\nd/\n'+payload*2
    assert shell(output, 'cat log absent >log\ncat log\n', failed, b'143') == b'a > b\nc\n'
    shell(output, 'pwd >log\n', error=b'read-only')
    for command, message in [('pwd >x >y', b'duplicate'), ('pwd >', b'missing'),
                             ('cat < ', b'missing'), ('cat <binary log', b'usage'),
                             ('pwd <log', b'usage'), ('echo 1 >d', b'160')]:
        shell(output, command, failed, message)
    full = mkxd.Volume.blank(4, 'full', 0)
    full._extend_root([('big', full.store_file(b'x'*(600*4096), 0, 0), mkxd.D_FILE),
                       ('small', full.store_file(b'keep', 0, 0), mkxd.D_FILE)])
    full.save(work / 'full')
    assert shell(work / 'full', 'cat big >small\ncat small\n', failed, b'167') == b'keep'


terminal()
print('Terminal BIO: idle reader, peer scheduling, short read, EOF and detach OK')
with TemporaryDirectory(dir=BIN) as tmp:
    exercise(Path(tmp))
print('Redirection: binary input/output, append, quoting and error recovery OK')
