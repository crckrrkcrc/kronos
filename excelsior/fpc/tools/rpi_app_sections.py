"""Group preemptible Raspberry Pi application code using FPC input sections."""

import argparse
import csv
import re
import struct
import subprocess
from pathlib import Path


# GNU ld assigns each input section to its first match. Keep resource owners
# and callbacks reached by the kernel ahead of the application interval.
PROTECTED = [
    'exprogramimports*', 'exprograms_$$_registerprograms$*',
    'exoptionalapps_$$_registeroptional$*',
    'playxonix_$$_startgame', 'exdesktop_$$_showdesktop',
    'exped_$$_editboard$*', 'exped$_$teditor_$__$$_run',
    'exbcad$_$tcadwindow_$__$$_savedrawing$*',
    'exrpilrk_$$_run$*', 'exrpilrk_$$_checklrkfirst',
    'exrpisk_$$_readsymbols$*', 'exrpiarchive_$$_calculator$*',
    'exrpiarchive_$$_readdata$*', 'exrpiarchive_$$_dictionary$*',
    'exrpiextra_$$_readinput$*', 'exrpiextra_$$_vmstat$*',
    'exrpiarchive_$$_registerarchiveapps$*', 'exrpiextra_$$_registerextraapps$*',
]


def app_units(directory, cad):
    for path in sorted(Path('apps').glob('*.pas')):
        unit = path.stem.lower()
        if not path.stem.isascii() or not re.fullmatch(r'[a-z_][a-z0-9_]*', unit):
            raise ValueError(f'Invalid Pascal application name: {path}')
        if unit not in ('excelsior', 'excelsior_rpi1'):
            yield unit
    yield from ('exprogram*', 'exoptional*', 'exrpilrk', 'exrpiarchive',
                'exrpiextra', 'exrpisk', 'xonix')
    if cad:
        with (directory/'rpi-apps.csv').open(encoding='utf-8') as stream:
            numbers = {int(row['object']) for row in csv.DictReader(stream)
                       if row['status']=='registered' and row['object']}
        for number in sorted(numbers):
            yield f'exaot{number}_*'


def check_layout(text_end, start, size, symbols, bare):
    begin = symbols['__exapps_begin']
    end = symbols['__exapps_end']
    limit = symbols['__exguards_end']
    # UART and SD run all applications in USR. Their protected routines
    # still need guards, even though no SYS application can be preempted.
    empty = (bare and start < begin == end and
             not any(name.startswith(('EXBAREUSB_', 'TESTRPICONTEXT_', 'EXPREEMPTPROBE_'))
                     for name in symbols))
    if not (text_end <= start == symbols['__exapps_start'] <= begin and
            (begin < end or empty) and end == symbols['__exguards_begin'] and
            end+4+4096*8 == limit == start+size and end%4==0):
        raise ValueError('Invalid .exapps layout')


def patch_image(directory, image, bare=False):
    elf = directory/'excelsior_rpi1.elf'
    headers = subprocess.check_output(['arm-none-eabi-objdump', '-h', elf], text=True)
    sections = {}
    for line in headers.splitlines():
        fields = line.split()
        if len(fields)>=6 and fields[1] in ('.text', '.exapps', '.exuserlib'):
            size, address, load, offset = (int(value, 16) for value in fields[2:6])
            if address != load:
                raise ValueError(f'Unexpected load address: {line}')
            sections[fields[1]] = (address, size, offset)

    symbols = {}
    veneers = {}
    functions = []
    listing = subprocess.check_output(['arm-none-eabi-nm', '-nS', elf], text=True)
    if bare:
        # A stale unit search path can substitute the platform scheduler or
        # let the embedded RTL replace the kernel heap during initialization.
        for line in listing.splitlines():
            name = line.split()[-1].upper()
            if name.startswith(('THREADS_', 'PLATFORMRPI_', 'PLATFORM_', 'UNICODE_', 'ULTIBO_',
                                'HEAPMANAGER_', 'HEAPMGR_', 'BOOTRPI_$$_STARTUP')):
                raise ValueError(f'Unexpected bare kernel dependency: {name}')
    for line in listing.splitlines():
        fields = line.split()
        if len(fields) in (3, 4) and fields[-2] in ('T', 't'):
            addr = int(fields[0], 16)
            symbols[fields[-1]] = addr
            if fields[-1].endswith('_veneer'):
                veneers.setdefault(fields[-1], set()).add(addr)
            if len(fields)==4:
                functions.append((addr, addr+int(fields[1], 16)))

    base, text_size, text_offset = sections['.text']
    if bare and (symbols.get('_START') != base or base != 0x10000 or
                 not {'EX_BARE_ENTRY', 'EX_BARE_IRQ', 'EX_BARE_INIT_TLS', 'EX_BARE_TICKS64'} <= symbols.keys()):
        raise ValueError('Missing Excelsior boot, IRQ, TLS or embedded clock entry')
    start, size, offset = sections['.exapps']
    end = symbols['__exapps_end']
    limit = symbols['__exguards_end']
    check_layout(base+text_size, start, size, symbols, bare)
    binary = elf.read_bytes()
    kernel = (directory/image).read_bytes()
    if bare and (directory/'exstaticuses.inc').exists() and uses_library(directory):
        check_library(sections, symbols, binary, kernel, base, limit)
    code = binary[offset:offset+size]
    if (len(code)!=size or code!=kernel[start-base:limit-base] or
            binary[text_offset:text_offset+text_size]!=kernel[:text_size] or
            any(code[end-start:])):
        raise ValueError('ELF and kernel image differ or guard storage is occupied')

    def targets(name):
        return {symbols[name]} | veneers.get('__'+name+'_veneer', set())

    pushes = targets('fpc_pushexceptaddr')
    jumps = targets('fpc_setjmp')
    pops = targets('fpc_popaddrstack')
    for veneer in veneers.get('__fpc_setjmp_veneer', set()):
        section = next((s for s in sections.values() if s[0]<=veneer and veneer+8<=s[0]+s[1]), None)
        if not section or struct.unpack_from('<II', binary, section[2]+veneer-section[0]) != (
                0xe51ff004, symbols['fpc_setjmp']):
            raise ValueError('Unsupported fpc_setjmp veneer')

    intervals = []
    pairs = 0
    for lo, hi in functions:
        if not start <= lo < end or lo==hi:
            continue
        if hi>end or (lo|hi)&3:
            raise ValueError(f'Invalid ARM function {lo:#x}..{hi:#x}')
        guard = None
        expect_jump = False
        for pc in range(lo, hi, 4):
            word = struct.unpack_from('<I', code, pc-start)[0]
            # ARM BL has a signed 24-bit displacement relative to PC+8.
            target = pc+8+(((word & 0xffffff)^0x800000)-0x800000)*4
            if expect_jump:
                if word>>24 != 0xeb or target not in jumps:
                    raise ValueError(f'Expected BL fpc_setjmp at {pc:#x}')
                pairs += 1
                expect_jump = False
            if word>>24 == 0xeb:
                if target in pushes:
                    expect_jump = True
                if target in pops and guard is None:
                    # The handler is still installed until the BL executes.
                    guard = pc+4
        if expect_jump:
            raise ValueError(f'Incomplete exception frame at {hi:#x}')
        if guard is not None and guard < hi:
            intervals.append((guard, hi))
    if not pairs or not intervals or len(intervals)>4096:
        raise ValueError(f'Invalid exception guard count: {len(intervals)}, pairs: {pairs}')
    intervals.sort()
    if any(left[1]>right[0] for left, right in zip(intervals, intervals[1:])):
        raise ValueError('Overlapping exception guards')
    table = struct.pack('<I', len(intervals))+b''.join(struct.pack('<II', *item) for item in intervals)
    for path, position in ((elf, offset+end-start), (directory/image, end-base)):
        with path.open('r+b') as stream:
            stream.seek(position+4)
            if stream.write(table[4:])!=len(table)-4:
                raise IOError(f'Short write: {path}')
            stream.seek(position)
            stream.write(table[:4])
    print(f'{len(intervals)} exception guards, {pairs} verified frames')


def uses_library(directory):
    return 'ExLibInit,' in (directory/'exstaticuses.inc').read_text()


def check_library(sections, symbols, binary, kernel, base, guards_end):
    # ARMv6 protects a megabyte at a time. Never expose a neighbouring
    # privileged routine or writable kernel metadata through a partial page.
    start, size, offset = sections['.exuserlib']
    end = symbols['__exlib_end']
    limit = symbols['__exlib_limit']
    if not (guards_end <= start == symbols['__exlib_begin'] < end <= limit == start+size
            and (start | limit) % 0x100000 == 0 and end % 4 == 0):
        raise ValueError('Invalid user library layout')
    if offset+size > len(binary) or binary[offset:offset+size] != kernel[start-base:limit-base]:
        raise ValueError('ELF and user library image differ')
    if not any(name.startswith('USR_EXAOT') for name in symbols):
        raise ValueError('Missing user library')
    for name, address in symbols.items():
        if re.match(r'EXAOT\d+_.*_\$\$_RUN\d+\$', name):
            raise ValueError(f'Privileged AOT procedure: {name}')
        if name.startswith('USR_') and not start <= address < end:
            raise ValueError(f'User code outside library: {name}')


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('directory', type=Path)
    parser.add_argument('--cad', action='store_true')
    parser.add_argument('--patch')
    parser.add_argument('--bare', action='store_true')
    args = parser.parse_args()
    if args.patch:
        patch_image(args.directory, args.patch, args.bare)
        return
    with (args.directory/'exapps.ld').open('w', encoding='ascii') as script:
        script.write('SECTIONS {\n  .exapps : {\n    __exapps_start = .;\n')
        for pattern in PROTECTED:
            script.write(f'    *(.text.n_{pattern})\n')
        script.write('    __exapps_begin = .;\n')
        for unit in app_units(args.directory, args.cad):
            script.write(f'    *(.text.n_{unit}[$_]*)\n')
        script.write('    __exapps_end = .;\n    __exguards_begin = .;\n'
                     '    LONG(0)\n    . += 32768;\n    __exguards_end = .;\n')
        if args.cad and uses_library(args.directory):
            # Use section alignment, not an absolute VMA expression. FPC's
            # >ram cursor must advance before placing .data and .bss.
            script.write('  }\n  .exuserlib : ALIGN(0x100000) {\n'
                         '    __exlib_begin = .;\n    KEEP(*(.exuserlib))\n'
                         '    __exlib_end = .;\n    . = ALIGN(0x100000);\n'
                         '    __exlib_limit = .;\n')
        script.write('    _etext = .;\n  }\n} INSERT AFTER .text;\n')


if __name__ == '__main__':
    main()
