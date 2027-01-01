"""Boot Excelsior on QEMU Pi 1 with PL011 and a read-only RAM image."""
import argparse
from contextlib import contextmanager
import os
from pathlib import Path
import re
import select
import subprocess
import tempfile
import time

from test_rpi1 import BOOT_FAILURE, ROOT_PROMPT, interactive


LENGTH_ADDR = 0x08000000
IMAGE_ADDR = LENGTH_ADDR + 512
MAX_IMAGE = 64 * 1024 * 1024


def command(kernel, image, interactive_mode=False):
    size = image.stat().st_size
    if not 0 < size <= MAX_IMAGE or size % 512:
        raise ValueError(f'Invalid XD1 size {size} bytes')
    serial_port = 'mon:stdio' if interactive_mode else 'stdio'
    # Keep the guest from exhausting 200 PL011 polls during Python's sleep.
    timing = [] if interactive_mode else ['-icount', 'shift=2,sleep=on']
    return ['qemu-system-arm', '-M', 'raspi1ap', '-kernel', str(kernel),
            '-display', 'none', '-serial', serial_port, '-monitor', 'none',
            *timing,
            '-device', f'loader,addr={LENGTH_ADDR:#x},data={size:#x},data-len=4',
            '-device', f'loader,addr={IMAGE_ADDR:#x},file={str(image).replace(",", ",,")},force-raw=on']


@contextmanager
def serial(cmd):
    with subprocess.Popen(cmd, stdin=subprocess.PIPE, stdout=subprocess.PIPE, bufsize=0) as vm:
        try:
            yield vm
        finally:
            if vm.poll() is None:
                vm.terminate()
                try:
                    vm.wait(timeout=3)
                except subprocess.TimeoutExpired:
                    vm.kill()
                    vm.wait()


def receive(vm, suffix, timeout=15, expect_failure=False):
    deadline = time.monotonic() + timeout
    output = bytearray()
    while not output.endswith(suffix):
        wait = deadline - time.monotonic()
        if wait <= 0 or not select.select([vm.stdout], [], [], wait)[0]:
            raise TimeoutError(f'Waiting for {suffix!r}, UART: {output[-1024:]!r}')
        data = os.read(vm.stdout.fileno(), 4096)
        if not data or len(output) > 65536:
            raise RuntimeError(f'Unexpected UART output: {output[-1024:]!r}')
        output.extend(data)
        if BOOT_FAILURE in output and not expect_failure:
            raise RuntimeError(f'Boot failed: {output[-1024:]!r}')
    return output


def check_rtl(vm):
    boot = bytearray()
    for slot in (b'kernel', b'child'):
        boot.extend(receive(vm, b'RTL ' + slot + b' input requested\r\n', 90))
        vm.stdin.write(slot + b'\r')
    return boot


def check_memory(lines):
    labels = (b'Physical RAM', b'ARM memory', b'VideoCore', b'Heap total', b'Heap used', b'Heap free')
    if len(lines) != 8 or lines[-2] != b'Free Pascal heap (bytes)':
        raise AssertionError(f'Unexpected mem output: {lines!r}')
    sizes = []
    for label, line in zip(labels, lines):
        size = re.fullmatch(label + rb' +(\d+\.\d\d) MiB', line)
        if not size:
            raise AssertionError(f'Invalid memory size: {line!r}')
        sizes.append(float(size[1]))
    physical, arm, video, total, busy, free = sizes
    if physical != 512 or physical != arm+video or not 128 < total < arm or not video:
        raise AssertionError(f'Unexpected raspi1ap memory layout: {sizes!r}')
    status = re.fullmatch(rb'total (\d+)  free (\d+)  busy (\d+)', lines[-1])
    if not status:
        raise AssertionError(f'Invalid heap counters: {lines[-1]!r}')
    counters = tuple(map(int, status.groups()))
    if not all(counters) or counters[0] != counters[1] + counters[2]:
        raise AssertionError(f'Inconsistent heap counters: {lines[-1]!r}')
    if any(abs(size - count / 2**20) > 0.005001 for size, count in zip((total, free, busy), counters)):
        raise AssertionError(f'Unexpected MiB conversion: {lines!r}')
    return counters[2]


def check_shell(kernel, image):
    with serial(command(kernel, image)) as vm:
        boot = check_rtl(vm)
        boot.extend(receive(vm, b'PL011 input requested\r\n', 90))
        # Deliver input while the guest is idle, after the initial readiness poll.
        time.sleep(0.013)
        vm.stdin.write(b'z')
        boot.extend(receive(vm, ROOT_PROMPT))
        boot = boot.splitlines()
        for marker in (b'ARM heap OK', b'ARM upper heap OK', b'ARM application preemption OK', b'ARM contexts OK',
                       b'ARM native preemption OK', b'ARM LRK preemption OK',
                       b'ARM preemption OK', b'XD1 RAM bounds OK', b'PL011 deadline OK'):
            if marker not in boot:
                raise AssertionError(f'Missing {marker!r} in {boot!r}')
        # Leave the shell in its I/O wait with the timer running.
        time.sleep(0.25)
        vm.stdin.write(b'mem\r')
        lines = receive(vm, ROOT_PROMPT).splitlines()
        if lines[0] != b'mem':
            raise AssertionError(f'Unexpected mem output: {lines!r}')
        check_memory(lines[1:-1])
        for line, expected in ((b'ls', b'bin/'), (b'pwd', b'/'),
                               (b'ls /bin', b'shell.cod'), (b'pwd', b'/'),
                               (b'echo background & ps ; wait $SON', b'background')):
            vm.stdin.write(line + b'\r')
            lines = receive(vm, ROOT_PROMPT).splitlines()
            if lines[0] != line or expected not in lines[1:]:
                raise AssertionError(f'Unexpected response to {line!r}: {lines!r}')
        pasted = b'echo ' + b'x' * 995
        vm.stdin.write(pasted)
        if receive(vm, pasted) != pasted:
            raise AssertionError('PL011 paste echo mismatch')
        time.sleep(0.5)
        vm.stdin.write(b'\r')
        if pasted[5:] not in receive(vm, ROOT_PROMPT).splitlines():
            raise AssertionError('PL011 paste truncated')
        # Backspace removes one UTF-8 character. Ctrl-U clears the entire line.
        for keys, echo in (('pд'.encode()+b'\x7fwd', 'pд'.encode()+b'\b \bwd'),
                           (b'bad\x15pwd', b'bad'+b'\b \b'*3+b'pwd')):
            vm.stdin.write(keys+b'\r')
            assert receive(vm, ROOT_PROMPT) == echo+b'\n/\n'+ROOT_PROMPT
        # Verify the shell's byte limit without imposing it on the child or
        # overflowing the PL011 FIFO during a long paste.
        line = b'pwd'.ljust(4096)
        for ending, answer in ((b'\r', b'/'), (b'x\r', b'exshell: command exceeds 4096 bytes')):
            for offset in range(0, len(line), 512):
                part = line[offset:offset+512]
                vm.stdin.write(part)
                if receive(vm, part) != part:
                    raise AssertionError('PL011 paste echo mismatch')
            vm.stdin.write(ending)
            assert receive(vm, ROOT_PROMPT) == b'\n'+answer+b'\n'+ROOT_PROMPT
        vm.stdin.write(b'pwd\r')
        assert receive(vm, ROOT_PROMPT) == b'pwd\n/\n'+ROOT_PROMPT
        vm.stdin.write(b'echo hello > /tmp/test\r')
        if b'read-only' not in receive(vm, ROOT_PROMPT):
            raise AssertionError('Expected write protection')
        vm.stdin.write(b'exit\r')
        lines = receive(vm, b'Excelsior stopped\r\n').splitlines()
        if b'tty0 doio OK' not in lines[:-1]:
            raise AssertionError(f'No registered tty0 read/write pair: {lines!r}')


def check_invalid(kernel):
    with tempfile.TemporaryDirectory() as tmp:
        bad = Path(tmp) / 'invalid.dsk'
        for size in (0, 513, MAX_IMAGE + 512):
            with bad.open('wb') as image:
                image.truncate(size)
            try:
                command(kernel, bad)
            except ValueError:
                continue
            raise AssertionError(f'Accepted XD1 size {size}')
        bad.write_bytes(bytes(512))
        with serial(command(kernel, bad)) as vm:
            check_rtl(vm)
            output = receive(vm, b'Truncated XD image\r\n', 90, expect_failure=True)
            if BOOT_FAILURE not in output or ROOT_PROMPT in output:
                raise AssertionError(f'Unexpected failure reading XD1: {output!r}')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('kernel', type=Path)
    parser.add_argument('image', type=Path)
    parser.add_argument('--interactive', action='store_true')
    args = parser.parse_args()
    if args.interactive:
        interactive(command(args.kernel, args.image, interactive_mode=True))
    else:
        check_shell(args.kernel, args.image)
        check_invalid(args.kernel)
        print('Bare Pi 1: heap, ARM preemption, read-only XD1, UART shell, exit and invalid disk OK')


if __name__ == '__main__':
    main()
