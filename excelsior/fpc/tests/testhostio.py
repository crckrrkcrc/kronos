"""Hold a pipe or PTY full until both a timer and an input task run."""
import os
from pathlib import Path
import subprocess
import sys
import time

if os.name == 'nt':
    from winconsole import console, isolated_console, pipe_ready
    isolated_console()
else:
    import pty
    import select
    import tty

    def pipe_ready(fd, timeout):
        return bool(select.select([fd], [], [], timeout)[0])

BIN = Path(sys.argv[1]).resolve()
ROOT = Path(__file__).resolve().parents[1]
SIZE = 1024 * 1024
PAYLOAD = (bytes(range(251)) * (SIZE // 251 + 1))[:SIZE]


def receive(fd, size):
    data = bytearray()
    deadline = time.monotonic() + 10
    while len(data) < size:
        assert pipe_ready(fd, max(0, deadline - time.monotonic())), len(data)
        chunk = os.read(fd, min(size - len(data), 65536))
        assert chunk, len(data)
        data.extend(chunk)
    return data


def exercise(mode):
    if mode == 'tty':
        source, sink = pty.openpty()
        tty.setraw(sink)
    elif os.name == 'nt':
        sink = subprocess.PIPE
    else:
        source, sink = os.pipe()
    if mode == 'stderr' and os.name != 'nt':
        os.set_blocking(sink, False)
    blocking = os.get_blocking(sink) if os.name != 'nt' else None
    outputs = (subprocess.PIPE, sink) if mode == 'stderr' else (sink, subprocess.PIPE)
    p = subprocess.Popen([BIN / 'testhostio', mode], stdin=subprocess.PIPE,
                         stdout=outputs[0], stderr=outputs[1])
    control = (p.stdout if mode == 'stderr' else p.stderr).fileno()
    try:
        assert receive(control, 6) == b'timer\n'
        if blocking is not None:
            assert os.get_blocking(sink) == blocking
        p.stdin.write(b'A')
        p.stdin.close()
        assert receive(control, 5) == b'read\n'
        if os.name == 'nt':
            # A pending large WriteFile may need an active reader even when
            # PeekNamedPipe reports no available bytes. Drain through EOF.
            p.stdin = None
            out, err = p.communicate(timeout=10)
            assert p.returncode == 0 and not (out if mode == 'stderr' else err)
            assert (err if mode == 'stderr' else out) == PAYLOAD
            return
        assert receive(source, SIZE) == PAYLOAD
        assert p.wait(timeout=5) == 0
        if blocking is not None:
            assert os.get_blocking(sink) == blocking
        assert not pipe_ready(source, 0), 'duplicate output'
    finally:
        if p.poll() is None:
            p.kill()
            p.wait()
        if os.name != 'nt':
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


def interrupt_writer():
    # Windows anonymous pipes default to 4 KiB. Hold the read end open so
    # echo must wait for room while the shell cancels its background task.
    source, sink = os.pipe()
    try:
        assert os.write(sink, b'x'*4096) == 4096
        result = subprocess.run([BIN/'exshell', ROOT.parent/'xd/xd1.dsk'],
                                input=b'echo blocked & delay 1 ; kill $SON\n',
                                stdout=sink, stderr=subprocess.PIPE, timeout=5)
        assert not result.returncode and not result.stderr, result
        assert receive(source, 4096) == b'x'*4096
    finally:
        os.close(sink)
        os.close(source)


for mode in ('stdout', 'stderr'):
    exercise(mode)
if os.name == 'nt':
    interrupt_writer()
    with console([BIN/'testhostio', 'line']) as tty:
        tty.send('A')
        # The reader is waiting for Enter. The timer must still be dispatched.
        tty.wait('timer')
        tty.send('\r')
else:
    exercise('tty')
broken()
print('Host I/O: timer, concurrent input, 1 MiB exact output and broken pipe OK')
