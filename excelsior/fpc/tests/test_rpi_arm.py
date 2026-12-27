"""Verify the Pi 1 application packer and optionally a complete output directory."""

import argparse
from pathlib import Path
import re
import struct
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT/'tools'))
from rpi_arm import ABI, AOT, CLI, HEADER, MAGIC, META, arm_roots, checksum, pack, publish, relocations


def verify(data, meta=b''):
    magic, abi, kind, size, text, entry, count, extra, digest = HEADER.unpack_from(data)
    assert (magic, abi, kind) == (MAGIC, ABI, AOT if meta else CLI)
    assert 0 <= entry < text <= size and not (entry | text | size) % 4
    assert extra == len(meta) and len(data) == HEADER.size+size+4*count+extra
    assert data[HEADER.size+size+4*count:] == meta
    assert checksum(data[:HEADER.size-4] + bytes(4) + data[HEADER.size:]) == digest
    code = bytearray(data[HEADER.size:HEADER.size+size])
    offsets = struct.unpack_from(f'<{count}I', data, HEADER.size+size)
    assert list(offsets) == sorted(set(offsets))
    for pos in offsets:
        assert pos%4 == 0 and pos+4 <= size
        target, = struct.unpack_from('<I', code, pos)
        assert target < size
        struct.pack_into('<I', code, pos, 0x100000+target)
    return code


def check_linker():
    # One pointer in the literal pool, one in the next section at relative
    # offset zero. Compare both against a second link at the real load address.
    with tempfile.TemporaryDirectory() as tmp:
        directory = Path(tmp)
        obj = directory/'probe.o'
        subprocess.run(['arm-none-eabi-as', '-march=armv6', '-o', obj, '-'], text=True, check=True,
                       input=""".text
.global ArmMain
ArmMain:
  ldr r0, =label
  bl next
  bx lr
next:
  bx lr
.ltorg
.section .rodata
label:
  .word ArmMain
""")
        flags = ['arm-none-eabi-ld', '--emit-relocs', '--gc-sections', '-T', ROOT/'platform/bare/app.ld',
                 '-e', 'ArmMain', obj]
        elf = directory/'probe.elf'
        subprocess.run([*flags, '-o', elf], check=True)
        relocated = verify(pack(elf, CLI, b''))
        subprocess.run([*flags, '-Ttext=0x100000', '-o', elf], check=True)
        reference = directory/'probe.bin'
        subprocess.run(['arm-none-eabi-objcopy', '-O', 'binary', elf, reference], check=True)
        assert relocated == reference.read_bytes()


def check_rejections():
    listing = 'RELOCATION RECORDS FOR [.text]:\n'
    valid = '00000000 R_ARM_ABS32 .text\n'
    for bad in (valid*2, '00000001 R_ARM_ABS32 .text', '00000004 R_ARM_ABS32 .text',
                '00000000 R_ARM_ABS32 missing', '00000000 R_ARM_GOT32 .text',
                '00000000 R_ARM_CALL .text'):
        try:
            relocations(listing+bad, bytes(4), 4, {'.text':'.text'})
        except ValueError:
            continue
        raise AssertionError(f'Accepted invalid relocation: {bad}')


def check_publish():
    with tempfile.TemporaryDirectory() as tmp:
        output = Path(tmp)
        stage = output/'stage'
        stage.mkdir()
        (output/'old.arm').write_bytes(b'old')
        (output/'keep.txt').write_bytes(b'keep')
        (stage/'new.arm').write_bytes(b'new')
        publish(stage, output)
        assert not (output/'old.arm').exists()
        assert (output/'new.arm').read_bytes() == b'new'
        assert (output/'keep.txt').read_bytes() == b'keep'


def check_directory(directory):
    files = {path.stem for path in directory.glob('*.arm')}
    cli = {path.stem for path in (ROOT/'apps/arm').glob('*.pas')}
    assert cli <= files
    for name in cli:
        verify((directory/(name+'.arm')).read_bytes())
    if files != cli:
        roots = arm_roots()
        assert files == cli | {root.command for root in roots.values()}
        for root in roots.values():
            assert META.unpack_from(root.metadata)[0] == root.slot
            verify((directory/(root.command+'.arm')).read_bytes(), root.metadata)
        kernel = directory.parent/'excelsior_rpi1.elf'
        if kernel.exists():
            symbols = subprocess.check_output(['arm-none-eabi-nm', kernel], text=True)
            slots = set(map(int, re.findall(r'\bEXAOT(\d+)_', symbols)))
            assert slots and not slots.intersection(roots), sorted(slots.intersection(roots))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directory', nargs='?', type=Path)
    args = parser.parse_args()
    check_publish()
    check_linker()
    check_rejections()
    if args.directory:
        check_directory(args.directory)
    print('ARM packages, invalid relocations and relocation at 1 MiB OK')
