"""Embed the standalone HID decoder for USB input before mounting XD1."""

import argparse
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory

from rpi_arm import CLI, pack


def build(output, compiler, rtl):
    with TemporaryDirectory(dir=output) as temp:
        work = Path(temp)
        source = Path('platform/bare/exuserhid.pas')
        subprocess.run([compiler, '-n', '-Sc', '-Tembedded', '-Parm', '-CpARMV6',
                        '-CfVFPV2', '-CaEABIHF', '-CIARM', '-XParm-none-eabi-',
                        f'-Fu{rtl}', f'-Fu{source.parent}', f'-FU{work}', f'-FE{work}',
                        source], check=True)
        elf = work / 'hid.elf'
        subprocess.run(['arm-none-eabi-ld', '--emit-relocs', '--gc-sections', '--fatal-warnings',
                        '-T', 'platform/bare/app.ld', '-e', 'DecodeHID', '-o', elf,
                        work / 'exuserhid.o'], check=True)
        image = pack(elf, CLI, b'')
        rows = [','.join(map(str, image[i:i+24])) for i in range(0, len(image), 24)]
        inc = work / 'exuserhid.inc'
        inc.write_text(f'const DecoderImage: array[0..{len(image)-1}] of Byte = (\n'
                       + ',\n'.join(rows) + ');\n')
        inc.replace(output / inc.name)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--compiler', required=True)
    parser.add_argument('--rtl', type=Path, required=True)
    args = parser.parse_args()
    build(args.output, args.compiler, args.rtl)
