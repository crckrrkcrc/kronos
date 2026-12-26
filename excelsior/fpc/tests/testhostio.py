"""Hold a pipe or PTY full until both a timer and an input task run."""
import os
from pathlib import Path
import pty
import select
import subprocess
import sys
import time
import tty

BIN = Path(sys.argv[1]).resolve()
ROOT = Path(__file__).resolve().parents[1]
SIZE = 1024 * 1024
PAYLOAD = (bytes(range(251)) * (SIZE // 251 + 1))[:SIZE]


def receive(fd, size):
    data = bytearray()
    deadline = time.monotonic() + 10
    while len(data) < size:
        assert select.select([fd], [], [], max(0, deadline - time.monotonic()))[0], len(data)
        chunk = os.read(fd, min(size - len(data), 65536))
        assert chunk, len(data)
        data.extend(chunk)
    return data


def exercise(mode):
    if mode == 'tty':
        source, sink = pty.openpty()
        tty.setraw(sink)
    else:
        source, sink = os.pipe()
    if mode == 'stderr':
        os.set_blocking(sink, False)
    blocking = os.get_blocking(sink)
    outputs = (subprocess.PIPE, sink) if mode == 'stderr' else (sink, subprocess.PIPE)
    p = subprocess.Popen([BIN / 'testhostio', mode], stdin=subprocess.PIPE,
                         stdout=outputs[0], stderr=outputs[1])
    control = (p.stdout if mode == 'stderr' else p.stderr).fileno()
    try:
        assert receive(control, 6) == b'timer\n'
        assert os.get_blocking(sink) == blocking
        p.stdin.write(b'A')
        p.stdin.close()
        assert receive(control, 5) == b'read\n'
        assert receive(source, SIZE) == PAYLOAD
        assert p.wait(timeout=5) == 0
        assert os.get_blocking(sink) == blocking
        assert not select.select([source], [], [], 0)[0], 'duplicate output'
    finally:
        if p.poll() is None:
            p.kill()
            p.wait()
        os.close(source)
        os.close(sink)


def broken():
    source, sink = os.pipe()
    os.close(source)
    try:
        p = subprocess.run([BIN / 'exshell', ROOT.parent / 'xd/xd1.dsk'],
                           input=b'pwd\nunknown\n', stdout=sink,
                           stderr=subprocess.PIPE, timeout=5)
        assert p.returncode == 1, p
        assert b'stdout (defErrors 2147483649)' in p.stderr, p.stderr
        assert b'unknown command: unknown' in p.stderr, p.stderr
    finally:
        os.close(sink)


for mode in ('stdout', 'stderr', 'tty'):
    exercise(mode)
broken()
print('Host I/O: full pipes and PTY, timer, concurrent input, 1 MiB exact output and broken pipe OK')
