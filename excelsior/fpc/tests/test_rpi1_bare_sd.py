"""Boot the standalone kernel on a private SD image and verify writes across resets."""
import argparse
import hashlib
from pathlib import Path
import struct
import sys
import tempfile

from test_rpi1 import (BOOT_FAILURE, PARTITION_TABLE, ROOT_PROMPT, SD_SIZE, SECTOR,
                       XD_LBA, prepare_sd)
from test_rpi1_bare import receive, serial

sys.path.insert(0, str(Path(__file__).resolve().parents[3] / 'tools'))
from mkxd import D_FILE, D_HIDDEN, Volume
from rpi1_admin import check_admin
from test_rpi1_arm import probe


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


def check_patch(vm):
    # Three bytes form an incomplete last word. Cancelling and declining
    # must each release the writer and discard edits before the next open.
    vm.stdin.write(b'echo AB > /armcli.word\r')
    receive(vm, ROOT_PROMPT)
    vm.stdin.write(b'pasteof\r')
    assert receive(vm, ROOT_PROMPT) == b'pasteof\n132'+ROOT_PROMPT
    for flags, keys, expected in ((b'', b'H0A5958\nQ', b'AB'),
                                  (b'', b'0A5958\nWn', b'AB'),
                                  (b' -w', b'0A5958\nW', b'XY')):
        vm.stdin.write(b'patch /armcli.word'+flags+b'\r')
        receive(vm, b'00000000=000A4241 ')
        vm.stdin.write(keys)
        output = receive(vm, ROOT_PROMPT)
        if keys.startswith(b'H') and (b'XD files only.' not in output or b'-mem show' in output):
            raise AssertionError(f'Unexpected patch help: {output!r}')
        if b'00000000=000A5958 ' not in output or b'exshell:' in output:
            raise AssertionError(f'patch failed: {output[-512:]!r}')
        vm.stdin.write(b'cat /armcli.word\r')
        assert receive(vm, ROOT_PROMPT).splitlines() == [b'cat /armcli.word', expected, ROOT_PROMPT]
    vm.stdin.write(b'rm /armcli.word\r')
    receive(vm, ROOT_PROMPT)


def seed_archive(card, size):
    # Cross a 4 KiB boundary both during extraction and while reading CR LF.
    payload = b'a'*4095 + b'\r\nb'
    label = struct.pack('<4I', len(payload), 0x302, 0, 0)
    # Two bytes at offset two cross the three-byte file boundary.
    with tempfile.TemporaryDirectory() as tmp:
        folder = Path(tmp)
        probe(folder, 'pasteof', """
mov r1, #0
mov r2, #0
adr r3, filename
svc #24
cmp r0, #0
bne report
sub sp, sp, #16
add r3, sp, #8
str r3, [sp]
mov r2, #2
str r2, [sp, #4]
mov r1, #2
mov r3, sp
svc #24
add sp, sp, #16
report:
mov r1, r0
svc #4
bx lr
filename:
.asciz "/armcli.word"
.align 2""")
        program = (folder/'pasteof.cod').read_bytes()
    with card.open('r+b') as image:
        image.seek(XD_LBA * SECTOR)
        volume = Volume(image.read(size))
        entries = list(volume.read_dir(volume.inode(0)))
        bindir = next(i for name, i, _ in entries if name == 'bin')
        armdir = next(i for name, i, _ in volume.read_dir(volume.inode(bindir)) if name == 'arm')
        apps = list(volume.read_dir(volume.inode(armdir)))
        number = volume.store_file(program, 0, 0)
        volume._wr(volume._inode_off(number)+52, 0x222)
        apps.append(('pasteof.cod', number, D_FILE))
        volume.write_dir(armdir, apps, 0, 0)
        volume._wr(volume._inode_off(armdir)+52, 0x222)
        for name, data in [('armcli.pkr', bytes(4080)+label+payload),
                           ('armcli.cut', bytes(4080)+label+payload[:-1])]:
            entries.append((name, volume.store_file(data, 0, 0), D_FILE))
        volume.write_dir(0, entries, 0, 0)
        image.seek(XD_LBA * SECTOR)
        image.write(volume.data)


def check_clock(vm, first_boot):
    def issue(line, expected=b''):
        vm.stdin.write(line+b'\r')
        output = receive(vm, ROOT_PROMPT)
        if expected not in output[len(line)+1:] or (not expected and output.splitlines() != [line, ROOT_PROMPT]):
            raise AssertionError(f'Unexpected answer to {line!r}: {output!r}')
        return output[len(line)+1:]

    def show_date(line, expected):
        output = issue(line, expected)
        if not output.startswith(b'\x1b[7m ') or b'\x1b[27m\x1b[0K\n' not in output:
            raise AssertionError(f'Expected the date on the current line: {output!r}')

    # A configured zero address is distinct from an unset host. The next
    # boot starts with a fresh kernel even though it uses the same XD disk.
    issue(b'confignet', b'HALT 144')
    if first_boot:
        issue(b'sethost h=-1', b'HALT 132')
        issue(b'sethost h=0')
        issue(b'confignet', b'HALT 143')
        issue(b'sethost h=2', b'HALT 141')
        issue(b'dt 29/02/2001', b'illegal time/date specification')
        for key, year in [(b'+', b'1989.'), (b'-', b'1987.')]:
            show_date(b'dt 01/01/2020', b'2020.')
            vm.stdin.write(b'dt -e\r')
            receive(vm, b'\r\x1b[6C')
            vm.stdin.write(b'\x1b[D')
            receive(vm, b'\r\x1b[24C')
            vm.stdin.write(key+b'\r')
            if year not in receive(vm, ROOT_PROMPT):
                raise AssertionError(year)
        show_date(b'dt 29/02/2000,13:14.15', b'Tue  Feb 29  13:14.')
        vm.stdin.write(b'dt -e\r')
        receive(vm, b'\r\x1b[6C')
        vm.stdin.write(b'+')
        receive(vm, b'\r\x1b[6C')
        vm.stdin.write(b'\x1b')
        receive(vm, ROOT_PROMPT)
        show_date(b'dt', b'Tue  Feb 29  13:')
        issue(b'pwd', b'/\n')
        vm.stdin.write(b'dt -c\r')
        receive(vm, b'\x1b[?25l')
        vm.stdin.write(b'x')
        timer = receive(vm, ROOT_PROMPT)
        if b'\r\x1b[7m Tue  Feb 29' not in timer or b'\x1b[?25h' not in timer:
            raise AssertionError(f'Expected timer on the current line: {timer!r}')
        issue(b'echo x >/armcli.short')
        issue(b'tmspo /armcli.short', b'tmspo.read():  (defErrors 163)')
        issue(b'rm /armcli.short')
    else:
        issue(b'dt 31/12/99', b'Fri  Dec 31')
    issue(b'tmspo /armcli.clock')
    issue(b'ps -l $SON', b' tmspo timer ')
    issue(b'kill $SON')
    issue(b'dt', b'Tue  Feb 29  13:')


def check_writes(kernel, card, size):
    baseline = outside_xd(card, size)
    seed_archive(card, size)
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
            if expected != b'new':
                check_clock(vm, expected is None)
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
        for line, expected in ((b'mkdir /armcli', []),
                               (b'cd /armcli ; pwd > /armcli.cwd ; cd >> /armcli.cwd ; cd /', []),
                               (b'echo sample > /armcli/in', []),
                               (b'cp /armcli/in /armcli/tmp', []),
                               (b'cp.mx -qvd /armcli/in /armcli/new/', [b'/armcli/new/in']),
                               (b'cat /armcli/new/in', [b'sample']),
                               (b'cp.mx -qmx /armcli/in /armcli/new/in', []),
                               (b'cat /armcli/in', [b'sample']),
                               (b'cp.mx -qmv /armcli/new/in /armcli/moved', [b'/armcli/moved']),
                               (b'cat /armcli/moved', [b'sample']),
                               (b'rm /armcli/new', []), (b'rm /armcli/moved', []),
                               (b'mv /armcli/tmp /armcli/out', []),
                               (b'mv.mx -q /armcli/out /armcli/in',
                                [b'/armcli/in', b'link("in")  (defErrors 141)']),
                               (b'cat /armcli/in /armcli/out', [b'sample', b'sample']),
                               (b'mv.mx -qx /armcli/out /armcli/in', []),
                               (b'mv.mx -q /armcli/out /armcli/done', [b'/armcli/done']),
                               (b'mkdir /armcli/dst', []), (b'mkdir /armcli/dst/done', []),
                               # Destination checks precede the source timestamp filter.
                               (b'mv.mx -qx /armcli/done /armcli/dst/ after=01/01/99,00:00',
                                [b'"done"  (defErrors 160)', b'exshell: HALT 160']),
                               (b'mv.mx -qo /armcli/done /armcli/dst/ after=01/01/99,00:00',
                                [b'"done"  (defErrors 160)', b'exshell: HALT 160']),
                               (b'rm /armcli/dst/done', []), (b'rm /armcli/dst', []),
                               (b'mkdir /armcli/sub', []),
                               (b'mv.mx -q /armcli/done /armcli/sub/', [b'/armcli/sub/done']),
                               (b'mv.mx -qd /armcli/sub /armcli/moved', [b'/armcli/moved']),
                               (b'mv.mx -q /armcli/moved/done /armcli/out', [b'/armcli/out']),
                               (b'rm /armcli/moved', []),
                               (b'cat < /armcli/out', [b'sample']),
                               (b'ln -q /armcli/out /armcli/link', [b'/armcli/link']),
                               (b'echo changed > /armcli/link', []),
                               (b'cat /armcli/out', [b'changed']),
                               (b'rm.mx -q /armcli/link', [b'/armcli/link']),
                               (b'cat /armcli/out', [b'changed']),
                               (b'find /armcli/o* -q cmd="echo [%s]"', [b'[/armcli/out]']),
                               (b'txc /armcli/out /armcli/kr -Fp', []),
                               (b'txc /armcli/kr /armcli/pc -Tp', []),
                               (b'cat /armcli/pc', [b'changed']),
                               (b'txc /armcli/in /armcli/pc -Fp',
                                [b'"/armcli/pc":  (defErrors 141)', b'exshell: HALT 1']),
                               (b'cat /armcli/pc', [b'changed']),
                               (b'unpkr /armcli/out /armcli/broken',
                                [b'', b'"/armcli/out"  (defErrors 163) "/armcli/broken"']),
                               # A short payload must leave the name available for retry.
                               (b'unpkr /armcli.cut /armcli.data',
                                [b'This is disk 2 [3]. It has 4098 bytes of pkr data',
                                 b'', b'"/armcli.cut"  (defErrors 163) "/armcli.data"']),
                               (b'unpkr /armcli.pkr /armcli.data',
                                [b'This is disk 2 [3]. It has 4098 bytes of pkr data']),
                               (b'txc /armcli.data /armcli.text -Fp', []),
                               (b'txc /armcli.text /armcli.dos -Tp', []),
                               (b'txc /armcli.data /armcli.dos2 -Tp', []),
                               (b'rm /armcli/kr', []), (b'rm /armcli/pc', []),
                               (b'rm /armcli/out', []), (b'rm /armcli/in', []), (b'rm /armcli', [])):
            vm.stdin.write(line+b'\r')
            lines = receive(vm, ROOT_PROMPT).splitlines()
            if lines != [line, *expected, ROOT_PROMPT]:
                raise AssertionError(f'Filesystem command failed: {lines!r}')
        def verify_line(line, expected=b''):
            vm.stdin.write(line+b'\r')
            output = receive(vm, ROOT_PROMPT)
            if sorted(output.splitlines()[1:-1]) != sorted(expected.splitlines()):
                raise AssertionError(output)

        verify_line(b'mkdir x y y/p y/pa y/pb')
        verify_line(b'echo one >x/a')
        verify_line(b'echo two >x/b')
        # A final A in a cursor sequence must never confirm all links.
        vm.stdin.write(b'ln x/* y/p/\r')
        for _ in range(2):
            prompt = receive(vm, b'?')
            if ROOT_PROMPT in prompt:
                raise AssertionError(f'ln stopped before confirmation: {prompt!r}')
            vm.stdin.write(b'\x1b[A\x1bOA\x9bA\x1b[1;2A\x1b[[A\x9b[An')
        receive(vm, ROOT_PROMPT)
        verify_line(b'ls y/p', b'y/p/\n')
        verify_line(b'cat x/a', b'one\n')
        verify_line(b'cat x/b', b'two\n')
        vm.stdin.write(b'rm.mx x/*\r')
        for answer in (b'A', b'n', b'n'):
            receive(vm, b'?')
            vm.stdin.write(answer)
        receive(vm, ROOT_PROMPT)
        verify_line(b'cat x/a', b'one\n')
        verify_line(b'cat x/b', b'two\n')
        verify_line(b'ln -q x/* y/p$./$.', b'y/pa/a\ny/pb/b\n')
        verify_line(b'cat y/pa/a', b'one\n')
        verify_line(b'cat y/pb/b', b'two\n')
        check_patch(vm)
        # A second open must not replace the first stream used by diff.
        vm.stdin.write(b'diff /armcli.data /armcli.text\r')
        output = receive(vm, ROOT_PROMPT)
        if b'2 differences' not in output.splitlines() or b'00FF8:' not in output or b'01000:' not in output:
            raise AssertionError(f'Incorrect two-file comparison: {output[-512:]!r}')
        vm.stdin.write(b'ls\r')
        names = receive(vm, ROOT_PROMPT).splitlines()
        if b'bin/' not in names or b'sdtest' in names:
            raise AssertionError('Expected the original directory after deletion')
        check_admin(vm, receive, ROOT_PROMPT)
        vm.stdin.write(b'exit\r')
        receive(vm, b'Excelsior stopped\r\n')
    with card.open('rb') as image:
        image.seek(XD_LBA * SECTOR)
        volume = Volume(image.read(size))
    # Compare persisted bytes. Terminal output normalizes line endings.
    files = {name: i for name, i, _ in volume.read_dir(volume.inode(0))}
    assert volume.read_file(volume.inode(files['armcli.cwd'])) == b'/armcli\n#current directory: /armcli\n'
    # tmspo stores the clock in one little-endian Kronos word.
    clock = files['armcli.clock']
    assert any(i == clock and mode & D_HIDDEN for _, i, mode in volume.read_dir(volume.inode(0)))
    stamp, = struct.unpack('<I', volume.read_file(volume.inode(clock)))
    assert 0 <= stamp - 0x1aa34827 < 180, stamp
    for name, tail in [('data', b'\r\nb'), ('text', b'\x1eb'), ('dos', b'\r\nb'), ('dos2', b'\r\r\nb')]:
        assert volume.read_file(volume.inode(files['armcli.'+name])) == b'a'*4095 + tail, name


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
