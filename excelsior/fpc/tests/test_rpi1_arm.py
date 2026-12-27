"""Replace, reject and preempt applications on one unchanged Pi 1 kernel."""

import argparse
from hashlib import sha256
from pathlib import Path
import shutil
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory

from test_rpi1_bare import ROOT_PROMPT, command, receive, serial

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT.parent.parent/'tools'))
sys.path.insert(0, str(ROOT/'tools'))
from mkxd import Volume
from rpi_arm import ABI, AOT, CLI, HEADER, MAGIC, checksum


def issue(vm, line, expected):
    vm.stdin.write(line+b'\r')
    output = receive(vm, ROOT_PROMPT)
    if not output.startswith(line+b'\n') or expected not in output[len(line)+1:-len(ROOT_PROMPT)]:
        raise AssertionError(f'Unexpected answer to {line!r}: {output[-512:]!r}')
    return output.splitlines()[1:-1]


def deny_untrusted(volume):
    def child(parent, name):
        return next(i for n,i,_ in volume.read_dir(volume.inode(parent)) if n == name)

    program = child(child(0, 'bin'), 'unsafe.arm')
    # Clear all write restrictions on this copy. Even su must refuse to
    # execute native code that every other user can overwrite.
    volume._wr(volume._inode_off(program)+52, 0)


def sealed(data):
    result = bytearray(data)
    struct.pack_into('<I', result, HEADER.size-4, 0)
    struct.pack_into('<I', result, HEADER.size-4, checksum(result))
    return result


def install_tests(folder):
    pwd = (folder/'pwd.arm').read_bytes()
    aot = bytearray(pwd)
    struct.pack_into('<I', aot, 8, AOT)
    (folder/'hi.arm').write_bytes(sealed(aot))
    (folder/'unsafe.arm').write_bytes(pwd)
    damaged = bytearray(pwd)
    damaged[-1] ^= 1
    (folder/'broken.arm').write_bytes(damaged)
    for name, field, value in (('badabi',1,ABI+1), ('badentry',5,1), ('badsize',3,0xfffffffc)):
        invalid = bytearray(pwd)
        struct.pack_into('<I', invalid, field*4, value)
        (folder/(name+'.arm')).write_bytes(sealed(invalid))
    # b . has no system calls, polling or way to exit on its own. Only an IRQ
    # can return control to the shell after the child has been scheduled.
    spin = HEADER.pack(MAGIC, ABI, CLI, 4, 4, 0, 0, 0, 0)+struct.pack('<I', 0xeafffffe)
    (folder/'spin.arm').write_bytes(sealed(spin))


def verify(kernel, source, installer, apps):
    fingerprint = sha256(kernel.read_bytes()).digest()
    original = sha256(source.read_bytes()).digest()
    with TemporaryDirectory() as tmp:
        folder = Path(tmp)/'apps'
        folder.mkdir()
        for name in ('pwd','whoami','ls','env','echo'):
            shutil.copyfile(apps/(name+'.arm'), folder/(name+'.arm'))
        install_tests(folder)
        disk = Path(tmp)/'installed.dsk'
        subprocess.run([installer, source, disk, folder], check=True)
        volume = Volume.load(disk)
        deny_untrusted(volume)
        volume.save(disk)
        with serial(command(kernel, disk)) as vm:
            receive(vm, ROOT_PROMPT, 90)
            issue(vm, b'hi', b'No history')
            for line, expected in (
                (b'pwd', b'/\n'), (b'whoami', b'su\n'), (b'env USER', b'su\n'),
                (b'echo hello arm', b'hello arm\n'), (b'ls /bin', b'pwd.arm\n'),
                (b'pwd x', b'pwd: unexpected argument'), (b'env BADKEY', b'unknown variable: BADKEY'),
                (b'ls -DF', b'ls: -D and -F cannot be combined'), (b'broken', b'invalid .arm checksum'),
                (b'badabi', b'invalid .arm type or ABI'), (b'badentry', b'invalid .arm section or entry'),
                (b'badsize', b'invalid .arm section or entry'), (b'unsafe', b'/bin/unsafe.arm (defErrors 137)'),
            ):
                issue(vm, line, expected)
            for name in (b'echo', b'echo.cod'):
                issue(vm, b'load '+name, b'echo.cod')
                issue(vm, b'{+echo} echo test', b'test')
                assert issue(vm, b'echo standalone', b'standalone') == [b'standalone']
            for _ in range(2):
                lines = issue(vm, b'spin & delay 0 ; ps ; kill $SON ; his $SON', b'spin running')
                if not any(b'spin stopped' in line and b'res=-1' in line for line in lines):
                    raise AssertionError(f'ARM loop did not stop: {lines!r}')
                assert issue(vm, b'pwd', b'/\n') == [b'/']
        # Install just the replacement on top of a previously bootable copy.
        update = Path(tmp)/'update'
        update.mkdir()
        shutil.copyfile(folder/'whoami.arm', update/'pwd.arm')
        shutil.copyfile(folder/'hi.arm', update/'env.arm')
        changed = Path(tmp)/'changed.dsk'
        subprocess.run([installer, disk, changed, update], check=True)
        with serial(command(kernel, changed)) as vm:
            receive(vm, ROOT_PROMPT, 90)
            assert issue(vm, b'pwd', b'su\n') == [b'su']
            issue(vm, b'env USER', b'invalid .arm type or ABI')
            assert issue(vm, b'echo retained', b'retained\n') == [b'retained']
        (folder/'pwd.arm').unlink()
        missing = Path(tmp)/'missing.dsk'
        subprocess.run([installer, source, missing, folder], check=True)
        with serial(command(kernel, missing)) as vm:
            receive(vm, ROOT_PROMPT, 90)
            issue(vm, b'pwd', b'missing program: /bin/pwd.arm')
            assert issue(vm, b'whoami', b'su\n') == [b'su']
    assert sha256(kernel.read_bytes()).digest() == fingerprint
    assert sha256(source.read_bytes()).digest() == original


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ('kernel','source','installer','apps'):
        parser.add_argument(argument, type=Path)
    args = parser.parse_args()
    verify(args.kernel, args.source, args.installer, args.apps)
    print('Pi 1 ARM disk replacement, invalid images, permissions and preemption OK')
