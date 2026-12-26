"""Verify the linked ARM preemption interval before running the context test."""

from pathlib import Path
import struct
import subprocess
import sys


def check(elf):
    symbols = {}
    pops = set()
    for line in subprocess.check_output(['arm-none-eabi-nm', elf], text=True).splitlines():
        fields = line.split()
        if len(fields)==3 and fields[1] in ('T', 't'):
            symbols[fields[2]] = int(fields[0], 16)
            if fields[2] in ('fpc_popaddrstack', '__fpc_popaddrstack_veneer'):
                pops.add(int(fields[0], 16))
    begin = symbols['__exapps_begin']
    end = symbols['__exapps_end']
    for unit in ('EXPREEMPTPROBE', 'EXKERNEL', 'TESTRPICONTEXT'):
        addresses = [addr for name, addr in symbols.items()
                     if name.startswith((unit+'_$', unit+'$'))]
        if not addresses:
            raise ValueError(f'Missing code for {unit}')
        for addr in addresses:
            if (begin <= addr < end) != (unit=='EXPREEMPTPROBE'):
                raise ValueError(f'Unexpected placement of {unit} at {addr:#x}')

    if not end == symbols['__exguards_begin'] < symbols['__exguards_end'] <= symbols['_etext']:
        raise ValueError('Invalid exception guard layout')
    headers = subprocess.check_output(['arm-none-eabi-objdump', '-h', elf], text=True)
    sections = [line.split() for line in headers.splitlines() if line.strip()]
    base = next(int(row[3], 16) for row in sections if row[1:2]==['.text'])
    image = Path(elf).with_name('kernel.qimg').read_bytes()
    count, = struct.unpack_from('<I', image, end-base)
    if not 0 < count <= 4096:
        raise ValueError(f'Invalid guard count: {count}')
    previous = symbols['__exapps_start']
    for index in range(count):
        lo, hi = struct.unpack_from('<II', image, end-base+4+index*8)
        if not previous+4 <= lo < hi <= end or (lo|hi)&3:
            raise ValueError(f'Invalid guard {index}: {lo:#x}..{hi:#x}')
        word, = struct.unpack_from('<I', image, lo-base-4)
        target = lo+4+(((word & 0xffffff)^0x800000)-0x800000)*4
        if word>>24 != 0xeb or target not in pops:
            raise ValueError(f'Expected BL fpc_popaddrstack before {lo:#x}')
        previous = hi


if __name__ == '__main__':
    check(sys.argv[1])
