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
from rpi_cad import cad_modules, registry, user_module


def check_dispatch(directory):
    with tempfile.TemporaryDirectory() as temp:
        work = Path(temp)
        programs, _ = registry(work)
        cad_modules(work, programs)
        original = (work/'exstatic.inc').read_text()
        roots = arm_roots(programs)
    generated = set(map(int, re.findall(r'\bRun(\d+)\(PC, Direct\);', original)))
    # Hosted keeps native adapters for these user library modules.
    adapters = {33: 'NativeFormats', 34: 'NativeStrings', 75: 'NativeSorts'}
    lib = (generated - roots.keys()) | adapters.keys()
    assert len(lib) == 303
    dispatch = (directory/'exstatic.inc').read_text()
    assert not re.search(r'\bRun\d+\(', dispatch)
    assert set(map(int, re.findall(r'ArmLibraryEntry\((\d+)\)', dispatch))) == lib
    assert set(map(int, re.findall(r'LoadArmRoot\((\d+),', dispatch))) == roots.keys()
    expected = re.sub(r'\bRun(\d+)\(PC, Direct\);',
                      lambda m: ('RunArmRoot(PC, Direct);' if int(m[1]) in roots
                                 else f'RunArmRoot(PC, Direct, ArmLibraryEntry({m[1]}));'), original)
    for slot, handler in adapters.items():
        assert original.count(f'      {slot}: {handler};') == 1
        expected = expected.replace(f'{slot}: {handler};',
                                    f'{slot}: RunArmRoot(PC, Direct, ArmLibraryEntry({slot}));')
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
    assert 'NATIVESTRINGS' not in listing
    assert 'NATIVEFORMATS' not in listing


def check_user_unit(directory, slot, source, program):
    # Compile the same units as the ARM packer. Read entry PCs and data pools
    # independently from the kernel's generated initializer.
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        (work/'exlibinit.pas').write_bytes((directory/'exlibinit.pas').read_bytes())
        modules = [(slot, source)]
        if slot == 34:
            modules.append((33, 'src/sys/pure/exaot33_formats.pas'))
        for number, path in modules:
            unit = user_module(Path(path), work, number)
            unit.write_text(user_source(unit.read_text()))
        subprocess.run([os.environ.get('FPC','fpc'), '-B', '-Cr', '-Co', '-Ci',
                        '-Furuntime', '-Fu'+tmp, '-Futools', '-Fusrc/sys/pure', '-FU'+tmp, '-FE'+tmp,
                        f'tests/{program}.pas'], check=True)
        subprocess.run([work/program], check=True, timeout=30)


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
    check_user_unit(args.directory, 33, 'src/sys/pure/exaot33_formats.pas', 'testuserformats')
    check_user_unit(args.directory, 34, 'src/sys/pure/exaot34_strings.pas', 'testuserstrings')
    check_user_unit(args.directory, 75, 'src/sys/api/exaot75_sorts.pas', 'testusersorts')
    print(f'{len(slots)} named AOT exports loaded from exuserlib.cod OK')
