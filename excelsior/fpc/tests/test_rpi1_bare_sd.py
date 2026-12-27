"""Boot the standalone kernel on a private SD image and verify writes across resets."""
import argparse
import hashlib
from pathlib import Path
import struct
import tempfile

from test_rpi1 import (BOOT_FAILURE, PARTITION_TABLE, ROOT_PROMPT, SD_SIZE, SECTOR,
                       XD_LBA, prepare_sd)
from test_rpi1_bare import receive, serial


def command(kernel, card):
    args = ['qemu-system-arm', '-M', 'raspi1ap', '-kernel', str(kernel),
            '-display', 'none', '-serial', 'stdio', '-monitor', 'none',
            '-icount', 'shift=2,sleep=off']
    if card is not None:
        args.extend(['-drive', f'if=sd,format=raw,file={str(card).replace(",", ",,")}'])
    return args


def outside_xd(card, size):
    # Keep the original bounds even when the guest damages a partition entry.
    with card.open('rb') as image:
        digest = hashlib.sha256(image.read(XD_LBA * SECTOR))
        image.seek(size, 1)
        digest.update(image.read())
    return digest.digest()


def check_writes(kernel, card, size):
    baseline = outside_xd(card, size)
    for expected, line in ((None, b'echo original > /sdtest'),
                           (b'original', b'echo new > /sdtest'),
                           (b'new', b'rm /sdtest')):
        with serial(command(kernel, card)) as vm:
            if b'booting XD1 from SD' not in receive(vm, ROOT_PROMPT, 60):
                raise AssertionError('Expected XD1 boot from SD')
            if expected:
                vm.stdin.write(b'cat /sdtest\r')
                if expected not in receive(vm, ROOT_PROMPT).splitlines():
                    raise AssertionError(f'Expected {expected!r} after SD reboot')
            vm.stdin.write(line + b'\r')
            if receive(vm, ROOT_PROMPT).splitlines() != [line, ROOT_PROMPT]:
                raise AssertionError(f'SD command failed: {line!r}')
            # Stop at the prompt so that writes cannot depend on a shell exit.
        if outside_xd(card, size) != baseline:
            raise AssertionError(f'Write outside XD1 after {line!r}')
    with serial(command(kernel, card)) as vm:
        receive(vm, ROOT_PROMPT, 60)
        # The SD card is a private writable copy. Exercise the user
        # filesystem clients with both explicit paths and redirected input.
        for line, expected in ((b'mkdir /armcli', []), (b'echo sample > /armcli/in', []),
                               (b'cp /armcli/in /armcli/tmp', []),
                               (b'mv /armcli/tmp /armcli/out', []),
                               (b'cat /armcli/in /armcli/out', [b'sample', b'sample']),
                               (b'cat < /armcli/out', [b'sample']),
                               (b'rm /armcli/out', []), (b'rm /armcli/in', []), (b'rm /armcli', [])):
            vm.stdin.write(line+b'\r')
            lines = receive(vm, ROOT_PROMPT).splitlines()
            if lines != [line, *expected, ROOT_PROMPT]:
                raise AssertionError(f'Filesystem command failed: {lines!r}')
        vm.stdin.write(b'ls\r')
        names = receive(vm, ROOT_PROMPT).splitlines()
        if b'bin/' not in names or b'sdtest' in names:
            raise AssertionError('Expected the original directory after deletion')
        vm.stdin.write(b'exit\r')
        receive(vm, b'Excelsior stopped\r\n')


def check_invalid(kernel, card):
    with serial(command(kernel, None)) as vm:
        output = receive(vm, b'Missing SD card\r\n', 15, expect_failure=True)
        if BOOT_FAILURE not in output or ROOT_PROMPT in output:
            raise AssertionError(f'Expected no-card failure: {output!r}')
    entry = PARTITION_TABLE + 16
    with card.open('rb') as image:
        mbr = image.read(SECTOR)
    for offset, value, message in (
            (510, b'\x00\x00', b'Invalid SD MBR'),
            (entry + 8, struct.pack('<I', XD_LBA - 1), b'Overlapping SD partitions'),
            (entry + 12, struct.pack('<I', SD_SIZE // SECTOR - XD_LBA + 1),
             b'Invalid SD partition bounds')):
        bad = bytearray(mbr)
        bad[offset:offset + len(value)] = value
        with card.open('r+b') as image:
            image.write(bad)
        with serial(command(kernel, card)) as vm:
            output = receive(vm, message + b'\r\n', 15, expect_failure=True)
            if BOOT_FAILURE not in output or ROOT_PROMPT in output:
                raise AssertionError(f'Expected SD rejection: {output!r}')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('kernel', type=Path)
    parser.add_argument('disk', type=Path)
    args = parser.parse_args()
    with tempfile.TemporaryDirectory() as tmp:
        card = Path(tmp) / 'sd.img'
        prepare_sd(card, args.disk)
        check_writes(args.kernel, card, args.disk.stat().st_size)
        check_invalid(args.kernel, card)
    print('Bare Pi 1: XD1 SD create, reboot, overwrite, remove, partition bounds and MBR OK')


if __name__ == '__main__':
    main()
