"""Boot Excelsior on a virtual Pi 1 with separate FAT and XD1 partitions."""
import argparse
import errno
import hashlib
import os
from pathlib import Path
import select
import shutil
import signal
import struct
import subprocess
import sys
import tempfile
import time

if os.name == 'posix':
    import pty
    import termios
    import tty


ROOT_PROMPT = b'su / ! '
BOOT_FAILURE = b'Excelsior failed:'
BOOT_TIMEOUT = 60
SECTOR = 512
SD_SIZE = 128 * 1024 * 1024
FAT_LBA = 2048
FAT_SECTORS = 131072
XD_LBA = FAT_LBA + FAT_SECTORS
PARTITION_TABLE = 446


def terminate(signum, frame):
    raise SystemExit(128 + signum)


def interactive(command):
    # QEMU can deliver typeahead while Ultibo is still resetting the UART.
    # Keep queued keystrokes and output processing. Ultibo handles CR and LF.
    original = termios.tcgetattr(0) if os.isatty(0) else None
    previous = signal.signal(signal.SIGTERM, terminate)
    try:
        if original is not None:
            mode = termios.tcgetattr(0)
            mode[0] &= ~(termios.IXON | termios.IXOFF | termios.ICRNL)
            mode[3] &= ~(termios.ECHO | termios.ECHONL | termios.ICANON | termios.ISIG | termios.IEXTEN)
            mode[6][termios.VMIN] = 1
            mode[6][termios.VTIME] = 0
            termios.tcsetattr(0, termios.TCSANOW, mode)
        with subprocess.Popen(command, stdin=subprocess.PIPE, stdout=subprocess.PIPE,
                              bufsize=0) as vm:
            try:
                relay(vm)
            finally:
                if vm.poll() is None:
                    vm.terminate()
                    try:
                        vm.wait(timeout=1)
                    except subprocess.TimeoutExpired:
                        vm.kill()
                        vm.wait()
    finally:
        try:
            if original is not None:
                termios.tcsetattr(0, termios.TCSANOW, original)
        finally:
            signal.signal(signal.SIGTERM, previous)


def relay(vm):
    deadline = time.monotonic() + BOOT_TIMEOUT
    tail = b''
    pending = bytearray()
    next_write = 0.0
    ready = False
    input_open = True
    while True:
        readers = [vm.stdout]
        if input_open and len(pending) < 4096:
            readers.append(0)
        timeout = None if ready else deadline - time.monotonic()
        if timeout is not None and timeout <= 0:
            last = tail.decode(errors='replace').strip() or 'no UART output'
            raise TimeoutError(f'No {ROOT_PROMPT!r} in {BOOT_TIMEOUT}s. Last UART output: {last!r}')
        # Pace pasted text so that the emulated UART can drain its FIFO.
        writers = []
        if ready and pending:
            delay = next_write - time.monotonic()
            if delay > 0:
                timeout = delay
            else:
                writers.append(vm.stdin)
        readable, writable, _ = select.select(readers, writers, [], timeout)
        if vm.stdout in readable:
            data = os.read(vm.stdout.fileno(), 4096)
            if not data:
                if vm.wait(timeout=1) != 0:
                    raise subprocess.CalledProcessError(vm.returncode, vm.args)
                return
            sys.stdout.buffer.write(data)
            sys.stdout.buffer.flush()
            if not ready:
                boot = tail + data
                if BOOT_FAILURE in boot:
                    raise RuntimeError('Boot failure')
                ready = ROOT_PROMPT in boot
                tail = boot[-256:]
        if 0 in readable:
            data = os.read(0, 4096 - len(pending))
            if not data:
                input_open = False
            pending.extend(data)
            if not ready and b'\x01x' in pending:
                return
        if writable:
            sent = os.write(vm.stdin.fileno(), pending[:8])
            del pending[:sent]
            next_write = time.monotonic() + 0.003


def check_shell(master, test_context=False, no_fat=False):
    deadline = time.monotonic() + 90
    log = bytearray()

    def receive(start, suffix, count=1):
        while not log.endswith(suffix, start) or log.count(suffix, start) < count:
            timeout = deadline - time.monotonic()
            if timeout <= 0 or not select.select([master], [], [], timeout)[0]:
                raise TimeoutError(f'No UART response ending in {suffix!r}')
            data = os.read(master, 4096)
            if not data:
                if no_fat:
                    raise RuntimeError('QEMU closed UART before completing the XD1-only test')
                raise RuntimeError(f'QEMU stopped waiting for {suffix!r}')
            if len(log) + len(data) > 64 * 1024:
                raise RuntimeError('UART output exceeded 64 KiB')
            overlap = max(0, len(log) - len(BOOT_FAILURE) + 1)
            log.extend(data)
            if log.find(BOOT_FAILURE, overlap) >= 0:
                raise RuntimeError('Boot failure')

    def key(data, echo):
        start = len(log)
        os.write(master, data)
        receive(start, echo)
        if log[start:] != echo:
            raise AssertionError(f'Unexpected echo for {data!r}: {log[start:]!r}')

    def prompt(directory, command=None, expected=None, count=1):
        start = len(log)
        if command is not None:
            os.write(master, command + b'\r')
        suffix = b'su ' + directory + b' ! '
        receive(start, suffix, count)
        output = log[start:-len(suffix)]
        if expected is not None and expected not in output.splitlines():
            raise AssertionError(f'Expected {expected!r} after {command!r}')
        return output

    try:
        if no_fat:
            prompt(b'/')
            prompt(b'/', b'ls', b'bin/')
            prompt(b'/', b'pwd', b'/')
            prompt(b'/', b'ls /bin', b'shell.cod')
            return
        # The first command is already queued while make is still compiling.
        prompt(b'/', expected=b'bin/', count=2)
        if test_context:
            if b'ARM native preemption OK' not in log.split(ROOT_PROMPT, 1)[0].splitlines():
                raise AssertionError('Missing ARM native preemption OK before shell prompt')
            if b'ARM application preemption OK' not in log.split(ROOT_PROMPT, 1)[0].splitlines():
                raise AssertionError('Missing ARM application preemption OK before shell prompt')
            if b'ARM LRK preemption OK' not in log.split(ROOT_PROMPT, 1)[0].splitlines():
                raise AssertionError('Missing ARM LRK preemption OK before shell prompt')
            if b'ARM contexts OK' not in log.split(ROOT_PROMPT, 1)[0].splitlines():
                raise AssertionError('Missing ARM contexts OK before shell prompt')
            if b'ARM preemption OK' not in log.split(ROOT_PROMPT, 1)[0].splitlines():
                raise AssertionError('Missing ARM preemption OK before shell prompt')
            command = b'echo background & ps ; wait $SON'
            lines = prompt(b'/', command).splitlines()
            if (len(lines) != 4 or lines[:2] != [command, b'1 shell running'] or
                    not lines[2].partition(b' ')[0].isdigit() or
                    lines[2].partition(b' ')[2] != b'echo running' or lines[3] != b'background'):
                raise AssertionError(f'Unexpected background task output: {lines!r}')
            lines = prompt(b'/', b'ps').splitlines()
            if lines != [b'ps', b'1 shell running']:
                raise AssertionError(f'Unexpected tasks after wait: {lines!r}')
        # Verify each echo before Enter, including deletion of one UTF-8 letter.
        key(b'p', b'p')
        key('д'.encode(), 'д'.encode())
        key(b'\x7f', b'\b \b')
        key(b'w', b'w')
        key(b'x', b'x')
        key(b'\b', b'\b \b')
        key(b'd', b'd')
        prompt(b'/', b'', b'/')
        key(b'cd', b'cd')
        key(b'\t', b' ')
        # CRLF finishes cd once. The next prompt belongs to pwd.
        start = len(log)
        os.write(master, b'/\r\npwd\r')
        receive(start, ROOT_PROMPT, count=2)
        if log.count(ROOT_PROMPT, start) != 2 or ROOT_PROMPT + b'pwd' not in log[start:]:
            raise AssertionError('CRLF created an extra prompt')
        if b'/' not in log[start:-len(ROOT_PROMPT)].splitlines():
            raise AssertionError('Expected pwd to print / after CRLF')
        pasted = b'echo ' + b'x' * 995
        key(pasted, pasted)
        prompt(b'/', b'', pasted[5:])
        for device, name in ((b'xd2', b'xd.txt'), (b'fd0', b'fd.txt')):
            prompt(b'/', b'mount /mnt ' + device)
            prompt(b'/', b'ls /mnt', name)
            prompt(b'/', b'unmount /mnt')
            if b'read-only' not in prompt(b'/', b'mount -rw /mnt ' + device):
                raise AssertionError(f'Expected write protection on {device!r}')
        prompt(b'/sys/os', b'cd /sys/os')
        prompt(b'/sys/os', b'pwd', b'/sys/os')
        prompt(b'/sys/os', b'ls /bin', b'shell.cod')
        prompt(b'/bin', b'cd /bin')
        prompt(b'/bin', b'hi', b'No history')
        prompt(b'/bin', b'pwd', b'/bin')
    except Exception:
        print(log[-4096:].decode(errors='replace'))
        raise


def check_terminal(kernel, disk, test_context=False):
    master, slave = pty.openpty()
    try:
        original = termios.tcgetattr(slave)
        os.write(master, b'ls\r')
        with subprocess.Popen([sys.executable, __file__, kernel, disk, '--interactive'],
                              env=dict(os.environ, EXCELSIOR_TEST_RPI1='context' if test_context else '1'),
                              stdin=slave, stdout=slave, stderr=slave, start_new_session=True) as child:
            try:
                check_shell(master, test_context)
                os.write(master, b'\x01x')
                if child.wait(timeout=5) != 0:
                    raise RuntimeError('Interactive QEMU failed')
                if termios.tcgetattr(slave) != original:
                    raise AssertionError('Terminal settings were not restored')
            finally:
                if child.poll() is None:
                    os.killpg(child.pid, signal.SIGTERM)
                    try:
                        child.wait(timeout=3)
                    except subprocess.TimeoutExpired:
                        os.killpg(child.pid, signal.SIGKILL)
                        child.wait()
    finally:
        os.close(slave)
        os.close(master)


def check_timers(trace, test_context=False):
    # A missed 32-bit compare delays the next tick by almost 2**32 microseconds.
    seen = False
    compares = 0
    with trace.open('rb') as lines:
        for line in lines:
            if line.startswith(b'bcm2835_systmr_run '):
                seen = True
                if line.split()[2] == b'#2':
                    compares += 1
                if int(line.split()[-2]) >= 0xffff0000:
                    raise AssertionError(f'Missed timer interrupt: {line!r}')
    if test_context and compares < 2:
        raise AssertionError('Missing repeated C2 timer events')
    if not seen:
        raise AssertionError('No BCM2835 timer events in QEMU trace')


def fat_volume(sd):
    return f'{sd}@@{FAT_LBA * SECTOR}'


def empty_fat16(image):
    """Format the 64 MiB drawing partition on a newly zeroed image."""
    # Four sectors per cluster give 32695 clusters after the reserved
    # sectors, two FATs and 512 root entries. Each FAT holds 32768 words.
    start = FAT_LBA * SECTOR
    reserved, fat_size = 4, 128
    boot = bytearray(SECTOR)
    boot[:11] = b'\xeb\x3c\x90EXCELSIO'
    struct.pack_into('<HBHBHHBHHHII', boot, 11, SECTOR, 4, reserved, 2, 512, 0,
                     0xf8, fat_size, 32, 8, FAT_LBA, FAT_SECTORS)
    struct.pack_into('<BBBI11s8s', boot, 36, 0x80, 0, 0x29, 1, b'NO NAME    ', b'FAT16   ')
    boot[62:64] = b'\xeb\xfe'  # The FAT VBR is not a loader.
    boot[510:] = b'\x55\xaa'
    image.seek(start)
    image.write(boot)
    for sector in (reserved, reserved+fat_size):
        image.seek(start + sector * SECTOR)
        image.write(b'\xf8\xff\xff\xff')


def prepare_sd(sd, disk):
    size = disk.stat().st_size
    if not size or size % SECTOR or size > SD_SIZE - XD_LBA * SECTOR:
        raise ValueError(f'Invalid XD1 size for SD card: {size}')
    mbr = bytearray(SECTOR)
    # LBA addressing, saturated CHS fields. Only the FAT partition is active.
    struct.pack_into('<B3sB3sII', mbr, PARTITION_TABLE, 0x80, b'\xfe\xff\xff',
                     0x06, b'\xfe\xff\xff', FAT_LBA, FAT_SECTORS)
    struct.pack_into('<B3sB3sII', mbr, PARTITION_TABLE + 16, 0, b'\xfe\xff\xff',
                     0xda, b'\xfe\xff\xff', XD_LBA, size // SECTOR)
    mbr[510:] = b'\x55\xaa'
    with sd.open('xb') as image, disk.open('rb') as source:
        image.truncate(SD_SIZE)
        image.write(mbr)
        if os.name == 'nt':
            empty_fat16(image)
        else:
            with tempfile.TemporaryDirectory(dir=sd.parent) as tmp:
                fat = Path(tmp) / 'fat.img'
                subprocess.run(['mkfs.fat', '-C', '-F', '16', '-h', str(FAT_LBA), str(fat),
                                str(FAT_SECTORS * SECTOR // 1024)], check=True)
                image.seek(FAT_LBA * SECTOR)
                with fat.open('rb') as boot:
                    shutil.copyfileobj(boot, image)
        image.seek(XD_LBA * SECTOR)
        shutil.copyfileobj(source, image)
        if image.tell() != XD_LBA * SECTOR + size:
            raise ValueError('XD1 size changed while preparing SD card')


def uart_command(kernel, sd, serial):
    return ['qemu-system-arm', '-M', 'raspi1ap', '-kernel', str(kernel),
            '-icount', 'shift=2,sleep=off',
            '-display', 'none', '-serial', serial, '-monitor', 'none',
            '-drive', f'if=sd,format=raw,file={sd},snapshot=on']


def check_no_fat(kernel, disk):
    """Boot with just slot two present, even if the FAT driver never mounts."""
    with tempfile.TemporaryDirectory() as tmp:
        sd = Path(tmp) / 'sd.img'
        invalid = Path(tmp) / 'invalid.dsk'
        for size in (0, 513, SD_SIZE - XD_LBA * SECTOR + SECTOR):
            with invalid.open('wb') as image:
                image.truncate(size)
            try:
                prepare_sd(sd, invalid)
            except ValueError:
                continue
            raise AssertionError(f'Accepted XD1 size {size}')
        digest = hashlib.sha256(disk.read_bytes()).digest()
        prepare_sd(sd, disk)
        listing = subprocess.check_output(['mdir', '-b', '-i', fat_volume(sd), '::'])
        if b'xd1.dsk' in listing.lower():
            raise AssertionError('XD1 file on FAT')
        with sd.open('r+b') as image:
            mbr = image.read(SECTOR)
            count = disk.stat().st_size // SECTOR
            if (sd.stat().st_size != SD_SIZE or mbr[510:] != b'\x55\xaa' or
                    struct.unpack_from('<B3xII', mbr, 450) != (0x06, FAT_LBA, FAT_SECTORS) or
                    struct.unpack_from('<B3xII', mbr, 466) != (0xda, XD_LBA, count)):
                raise AssertionError('Incorrect SD partition table')
            image.seek(XD_LBA * SECTOR)
            if (hashlib.sha256(image.read(count * SECTOR)).digest() != digest or
                    hashlib.sha256(disk.read_bytes()).digest() != digest):
                raise AssertionError('XD1 partition or source changed')
            image.seek(PARTITION_TABLE)
            image.write(bytes(16))
        master, slave = pty.openpty()
        try:
            tty.setraw(slave)
            with subprocess.Popen(uart_command(kernel, sd, 'stdio'), stdin=slave, stdout=slave) as vm:
                os.close(slave)
                slave = None
                try:
                    check_shell(master, no_fat=True)
                except OSError as error:
                    if error.errno != errno.EIO:
                        raise
                    raise RuntimeError('QEMU closed UART before completing the XD1-only test') from error
                finally:
                    if vm.poll() is None:
                        vm.terminate()
                        try:
                            vm.wait(timeout=3)
                        except subprocess.TimeoutExpired:
                            vm.kill()
                            vm.wait()
        finally:
            if slave is not None:
                os.close(slave)
            os.close(master)


def add_test_media(sd):
    """Keep disposable media out of production SD templates and user cards."""
    sys.path.insert(0, str(Path(__file__).resolve().parents[3] / 'tools'))
    import mkxd

    xd = sd.with_name('xd2.dsk')
    volume = mkxd.Volume.blank(4, 'test', 0)
    volume._extend_root([('xd.txt', volume.store_file(b'XD', 0, 0), mkxd.D_FILE)])
    volume.save(xd)
    fd = sd.with_name('fd0.img')
    subprocess.run(['mkfs.fat', '-C', '-F', '12', str(fd), '360'], check=True)
    subprocess.run(['mcopy', '-i', str(fd), '-', '::FD.TXT'], input=b'FD', check=True)
    subprocess.run(['mcopy', '-i', fat_volume(sd), str(xd), str(fd), '::'], check=True)


def check_arc(kernel, disk):
    """Run the full GUI kernel against a disposable card without snapshot mode."""
    from test_rpi1_gui import run

    def frame(src, dst):
        return bytes([src, dst, 5, 0]) + b'hello'.ljust(508, b'\0')

    with tempfile.TemporaryDirectory() as tmp:
        sd = Path(tmp) / 'sd.img'
        prepare_sd(sd, disk)
        seeded = {'arc0.img': frame(1, 200), 'dk5.img': b'A'*512, 'dos0.img': b'B'*512,
                  'dk5.out': b'previous output', 'dos0.out.part': b'unfinished copy'}
        for name, data in seeded.items():
            subprocess.run(['mcopy', '-i', fat_volume(sd), '-', '::'+name], input=data, check=True)
        run(['qemu-system-arm', '-M', 'raspi1ap', '-kernel', str(kernel.resolve()),
             '-icount', 'shift=4,sleep=off', '-display', 'none', '-serial', 'none',
             '-device', 'usb-kbd', '-device', 'usb-mouse', '-monitor', 'none',
             '-drive', f'if=sd,format=raw,file={sd}', '-qmp', 'stdio'], 'arc', False)
        for name, expected in {**seeded, 'arc0.out': frame(200, 1)}.items():
            actual = subprocess.check_output(['mcopy', '-i', fat_volume(sd), '::'+name, '-'])
            if actual != expected:
                raise AssertionError(f'Unexpected sector in {name}')
        listing = subprocess.check_output(['mdir', '-b', '-i', fat_volume(sd), '::']).decode().lower()
        if '::/dos0.out' in listing.splitlines():
            raise AssertionError('Published an existing partial image')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('kernel', type=Path)
    parser.add_argument('disk', type=Path)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--interactive', action='store_true')
    mode.add_argument('--test-context', action='store_true')
    mode.add_argument('--test-arc', action='store_true')
    mode.add_argument('--prepare-sd', type=Path)
    parser.add_argument('--seed-resources', type=Path, help='host installer for a fresh XD1 copy')
    args = parser.parse_args()
    if args.seed_resources and not args.prepare_sd:
        parser.error('--seed-resources requires --prepare-sd')
    if args.prepare_sd:
        for source in (args.disk, args.kernel, args.seed_resources):
            if source is None:
                continue
            if (args.prepare_sd.resolve() == source.resolve() or
                    (args.prepare_sd.exists() and source.exists() and args.prepare_sd.samefile(source))):
                parser.error('--prepare-sd must differ from the disk and kernel' +
                             (', and from the resource installer' if args.seed_resources else ''))
        with tempfile.TemporaryDirectory(dir=args.prepare_sd.parent) as tmp:
            sd = Path(tmp) / 'sd.img'
            disk = args.disk
            if args.seed_resources:
                disk = Path(tmp) / 'seeded.dsk'
                subprocess.run([args.seed_resources.resolve(), args.disk, disk], check=True)
            prepare_sd(sd, disk)
            sd.replace(args.prepare_sd)
        return
    if os.name != 'posix':
        parser.error('UART tests require POSIX PTYs. Use tools/run-rpi1.ps1 for GUI tests on Windows.')
    if not args.interactive:
        if args.test_arc:
            check_arc(args.kernel, args.disk)
            print('RPi 1 offline echo reply OK')
            return
        check_terminal(args.kernel, args.disk, args.test_context)
        print('RPi 1: early ls, pwd, read-only XD2 and FD0, cd, ls /bin and hi.cod OK')
        if not args.test_context:
            check_no_fat(args.kernel, args.disk)
            print('RPi 1: raw XD1 without FAT, ls and pwd OK')
        return
    with tempfile.TemporaryDirectory() as tmp:
        sd = Path(tmp) / 'sd.img'
        prepare_sd(sd, args.disk)
        command = uart_command(args.kernel, sd, 'mon:stdio')
        trace = Path(tmp) / 'timer.trace'
        tracing = os.environ.get('EXCELSIOR_TEST_RPI1')
        if tracing:
            add_test_media(sd)
            command.extend(['-trace', f'enable=bcm2835_systmr_run,file={trace}'])
        interactive(command)
        if tracing:
            check_timers(trace, tracing == 'context')


if __name__ == '__main__':
    main()
