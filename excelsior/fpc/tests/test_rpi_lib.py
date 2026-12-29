"""Verify the bare GUI dispatcher and user library against the hosted graph."""

import argparse
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT/'tools'))
from rpi_app_sections import check_library
from rpi_arm import arm_roots, user_source
from rpi_cad import cad_modules, registry, user_sorts


def check_dispatch(directory):
    with tempfile.TemporaryDirectory() as temp:
        work = Path(temp)
        programs, _ = registry(work)
        cad_modules(work, programs)
        original = (work/'exstatic.inc').read_text()
        roots = arm_roots(programs)
    generated = set(map(int, re.findall(r'\bRun(\d+)\(PC, Direct\);', original)))
    # Hosted keeps the native adapter. ARM exports Sorts from exuserlib.
    assert original.count('      75: NativeSorts;') == 1
    lib = (generated - roots.keys()) | {75}
    assert len(lib) == 301
    dispatch = (directory/'exstatic.inc').read_text()
    assert not re.search(r'\bRun\d+\(', dispatch)
    assert set(map(int, re.findall(r'ArmLibraryEntry\((\d+)\)', dispatch))) == lib
    assert set(map(int, re.findall(r'LoadArmRoot\((\d+),', dispatch))) == roots.keys()
    expected = re.sub(r'\bRun(\d+)\(PC, Direct\);',
                      lambda m: ('RunArmRoot(PC, Direct);' if int(m[1]) in roots
                                 else f'RunArmRoot(PC, Direct, ArmLibraryEntry({m[1]}));'), original)
    expected = expected.replace('75: NativeSorts;', '75: RunArmRoot(PC, Direct, ArmLibraryEntry(75));')
    # Include the two nested case statements that select native CAD services.
    assert dispatch.split('  procedure RunBlock;', 1)[1] == expected.split('  procedure RunBlock;', 1)[1]
    metadata = (directory/'exlibinit.pas').read_text()
    assert set(map(int, re.findall(r'^procedure Init(\d+)\(', metadata, re.M))) == lib
    assert not re.search(r'\bprocedure Run\d+\(', metadata) and '{$L' not in metadata
    return lib


def check_layout():
    check_library({}, {})
    for sections, symbols in (({'.exuserlib': (0, 4, 0)}, {}),
                              ({}, {'__exlib_begin': 0x100000}),
                              ({}, {'USR_EXAOT1_EXAMPLE': 4}),
                              ({}, {'EXAOT1_EXAMPLE_$$_RUN1$LONGINT$TDIRECTCONTEXT': 4})):
        try:
            check_library(sections, symbols)
        except ValueError:
            continue
        raise AssertionError(f'Linked user code: {sections} {symbols}')


def check_image(directory):
    listing = subprocess.check_output(['arm-none-eabi-nm', directory/'excelsior_rpi1.elf'], text=True)
    symbols = {name: int(value, 16) for value, name in re.findall(
        r'^([a-fA-F0-9]+) [tTD] (\S+)$', listing, re.M)}
    check_library({}, symbols)
    assert 'NATIVESORTS' not in listing and 'EXSORTS_' not in listing


def check_sorts(directory):
    # Compile the same translated unit as the ARM packer. Read entry PCs and
    # the KOI8-R pool independently from the kernel's generated initializer.
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        (work/'exlibinit.pas').write_bytes((directory/'exlibinit.pas').read_bytes())
        unit = user_sorts(Path('src/sys/api/exaot75_sorts.pas'), work)
        unit.write_text(user_source(unit.read_text()))
        subprocess.run([os.environ.get('FPC','fpc'), '-B', '-Cr', '-Co', '-Ci',
                        '-Furuntime', '-Fu'+tmp, '-FU'+tmp, '-FE'+tmp,
                        'tests/testusersorts.pas'], check=True)
        subprocess.run([work/'testusersorts'], check=True, timeout=30)


def check_loader(directory):
    # Compile the actual library binder on the host against the ARM build's
    # trusted interface map. This also catches sparse slot/catalogue mixups.
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        for name in ('exarmbindings.pas', 'exlibexports.inc'):
            (work/name).write_bytes((directory/name).read_bytes())
        subprocess.run([os.environ.get('FPC','fpc'), '-B', '-Cr', '-Co', '-Ci', '-Furuntime', '-Fusrc/sys/def',
                        '-Fusrc/sys/pure', '-Fuplatform/bare', '-Fu'+tmp,
                        '-Fi'+tmp, '-FU'+tmp, '-FE'+tmp,
                        'tests/testrpilibformat.pas'], check=True)
        probe = work/'testrpilibformat'
        subprocess.run([probe, directory/'bin-arm/exuserlib.cod'], check=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directory', type=Path)
    args = parser.parse_args()
    check_layout()
    slots = check_dispatch(args.directory)
    check_image(args.directory)
    check_loader(args.directory)
    check_sorts(args.directory)
    print(f'{len(slots)} named AOT exports loaded from exuserlib.cod OK')
