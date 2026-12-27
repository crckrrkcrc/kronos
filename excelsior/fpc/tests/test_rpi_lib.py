"""Verify the bare GUI dispatcher and user library against the hosted graph."""

import argparse
from pathlib import Path
import re
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT/'tools'))
from rpi_app_sections import check_library
from rpi_arm import arm_roots
from rpi_cad import cad_modules, registry
from rpi_lib import validate_sections


def check_dispatch(directory):
    with tempfile.TemporaryDirectory() as temp:
        work = Path(temp)
        programs, _ = registry(work)
        cad_modules(work, programs)
        original = (work/'exstatic.inc').read_text()
        roots = arm_roots(programs)
    generated = set(map(int, re.findall(r'\bRun(\d+)\(PC, Direct\);', original)))
    lib = generated - roots.keys()
    assert len(lib) == 300
    dispatch = (directory/'exstatic.inc').read_text()
    assert not re.search(r'\bRun\d+\(', dispatch)
    assert set(map(int, re.findall(r'@RunLib(\d+)\)', dispatch))) == lib
    assert set(map(int, re.findall(r'LoadArmRoot\((\d+),', dispatch))) == roots.keys()
    expected = re.sub(r'\bRun(\d+)\(PC, Direct\);',
                      lambda m: ('RunArmRoot(PC, Direct);' if int(m[1]) in roots
                                 else f'RunArmRoot(PC, Direct, @RunLib{m[1]});'), original)
    # Include the two nested case statements that select native CAD services.
    assert dispatch.split('  procedure RunBlock;', 1)[1] == expected.split('  procedure RunBlock;', 1)[1]
    metadata = (directory/'exlibinit.pas').read_text()
    assert set(map(int, re.findall(r'^procedure Init(\d+)\(', metadata, re.M))) == lib
    assert not re.search(r'\bprocedure Run\d+\(', metadata)
    return lib


def check_layout():
    page = 1 << 20
    code = bytes(page)
    symbols = {'__exlib_begin': page, '__exlib_end': page+16,
               '__exlib_limit': 2*page, 'USR_EXAOT1_EXAMPLE': page}
    sections = {'.exuserlib': (page, page, 0)}
    check_library(sections, symbols, code, code, page, page)
    for bad in ({'__exlib_begin': page-4}, {'__exlib_limit': 2*page+4},
                {'__exlib_end': 2*page+4}, {'USR_EXAOT1_EXAMPLE': page-4},
                {'EXAOT1_EXAMPLE_$$_RUN1$LONGINT$TDIRECTCONTEXT': 4}):
        try:
            check_library(sections, {**symbols, **bad}, code, code, page, page)
        except ValueError:
            continue
        raise AssertionError(f'Accepted invalid library: {bad}')


def check_image(directory, libraries):
    validate_sections(directory/'exuserlib.o')
    listing = subprocess.check_output(['arm-none-eabi-nm', directory/'excelsior_rpi1.elf'], text=True)
    addresses = {name: int(value, 16) for value, name in re.findall(
        r'^([a-fA-F0-9]+) [tTD] (\S+)$', listing, re.M)}
    begin = addresses['__exlib_begin']
    end = addresses['__exlib_end']
    limit = addresses['__exlib_limit']
    assert (begin | limit) % 0x100000 == 0 and begin < end <= limit <= addresses['_data']
    found = set()
    for name, address in addresses.items():
        match = re.match(r'(USR_)?EXAOT(\d+)_.*_\$\$_RUN(\d+)\$', name)
        if match:
            assert match[1] and match[2] == match[3] and begin <= address < end, name
            found.add(int(match[2]))
    assert libraries <= found, sorted(libraries-found)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directory', type=Path)
    args = parser.parse_args()
    check_layout()
    slots = check_dispatch(args.directory)
    check_image(args.directory, slots)
    print(f'{len(slots)} AOT library slots in shared user text OK')
