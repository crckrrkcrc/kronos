"""Verify the bare GUI dispatcher and user library against the hosted graph."""

import argparse
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT/'tools'))
from rpi_app_sections import check_library
from hosted_apps import build
from rpi_arm import arm_roots, user_source
from rpi_arm_gui import DIRECT
from rpi_lib import write_initializers
from rpi_cad import aot_commands, cad_modules, legacy_module, registry, static_programs, user_module


LEGACY = {842: ('@Env286', 2), 843: ('@BIO', 18), 844: ('@FsPublic', 2), 845: ('@Args', 8),
          846: ('@Image', 5), 847: ('@Terminal', 27), 848: ('@Edit', 2), 849: ('@StdIO', 42),
          850: ('@ModelPbl', 5), 851: ('@Scheduler', 2), 852: ('@Strings', 11), 853: ('@KRONOS', 6),
          854: ('@cdsHeap', 4), 855: ('@CdsHash', 4), 856: ('@Resource', 2), 857: ('@Video', 17),
          858: ('@Pattern', 2), 859: ('@Keyboard', 2), 860: ('@Terminal286', 6), 861: ('@Time', 10),
          863: ('@Clock', 3), 864: ('@Random', 2), 865: ('@intExcp', 5), 866: ('@GameHost', 3),
          867: ('@Misc', 3), 868: ('@FileNames', 4), 869: ('@MouseDrv', 5), 870: ('@SIOmBUS', 4),
          871: ('@Toshiba', 2), 872: ('@WMHost', 9)}


def check_dispatch(directory):
    with tempfile.TemporaryDirectory() as temp:
        work = Path(temp)
        # The same launcher keeps the translated program on the host.
        build(work)
        launcher = work/'exoptionalapps.pas'
        hosted = launcher.read_text(encoding='utf-8')
        programs, _ = registry(work, direct_commands=DIRECT)
        bare = launcher.read_text(encoding='utf-8')
        tile_games = {699, 700, 701, 702, 711, 712, 804, 805, 806, 807, 808, 809}
        graphics = tile_games | {477, 482, 798, 799, 800, 801, 802, 803, 840}
        commands = [('pedGD', 832), ('f', 194), ('f', 474), ('genlib', 768),
                    ('genlib', 770), ('genlib', 772), ('genlib', 791),
                    ('abcFilter', 820), ('abcFilter', 823), ('abcsem', 821), ('abcsem', 824),
                    ('dry', 291), ('dry', 485), ('dry', 451), ('dry', 577), ('dry', 159),
                    ('Speed', 747), ('Speed', 757), ('sort', 283), ('t', 477), ('t', 482),
                    ('testgraphics0', 840), ('piano', 799), ('piano', 801), ('piano', 803),
                    ('perc', 798), ('perc', 800), ('perc', 802)]
        for family, slots in [('udav', (805, 807, 809)), ('cave', (804, 806, 808)),
                              ('robot', (700, 702, 712)), ('r2', (699, 701, 711)),
                              ('sk86', (230, 330, 360, 578, 593)), ('l86', (217, 317, 592)),
                              ('lvme', (218, 319)), ('link', (304, 318, 350)), ('vs', (751, 761)),
                              ('shift', (614, 662)), ('sig', (601, 615, 663))]:
            commands.extend((family, slot) for slot in slots)
        # Check the public command and launcher for every migrated slot.
        batch = {21, 180, 268, 386, 447, 450, 479, 505, 571, 596, 602, 613,
                 616, 617, 648, 660, 661, 664, 665, 726, 727, 728, 731, 734,
                 738, 742, 746, 748, 749, 753, 754, 755, 756, 758, 759, 763,
                 764, 765, 766, 767, 769, 771, 774, 775, 776, 778, 779, 780,
                 794, 797, 810, 811, 812, 813, 814, 815, 817, 818, 819, 826,
                 827, 833, 834, 835}
        rows = {int(slot): name for name, slot in
                re.findall(r"RegisterModule\('([\w.]+)\.pas',\[\],0,nil,nil,@Launch(\d+)\)", bare)
                if int(slot) in batch}
        assert rows.keys() == batch
        for slot, cmd in rows.items():
            assert cmd in DIRECT
            assert f"G.ExecuteArmCLI(T,'{cmd}')" in bare
            assert re.search(fr"G.ExecuteStatic\(T,'\w+',{slot}\)", hosted)
            assert f"RegisterModule('{cmd}.pas',[],0,nil,nil,@Launch{slot})" in bare
        for module, slot in commands:
            command = 'dry' if slot == 159 else f'{module.lower()}.{slot}'
            registration = f"RegisterModule('{command}.pas',[],0,nil,nil,@Launch{slot})"
            assert registration in hosted and registration in bare
            assert f"G.ExecuteStatic(T,'{module}',{slot})" in hosted
            assert f"G.ExecuteArmCLI(T,'{command}')" in bare
            if slot in graphics:
                help_text = f"usage: {command}.pas [arguments]  F12 exits"
                assert bare.index(help_text) < bare.index(f"G.ExecuteArmCLI(T,'{command}')")
        # ExPrograms registers three unnumbered commands outside the launcher.
        # Restrict the hosted reference to the bare roots and their dependencies.
        removed = set(aot_commands(programs, False)) - set(aot_commands(programs, True))
        assert removed == {('xxx.pas', 704), ('crc.pas', 594), ('parity.pas', 679)}
        with patch('rpi_cad.STATIC', static_programs(True)):
            cad_modules(work, programs)
        original = (work/'exstatic.inc').read_text()
        roots = arm_roots(programs)
    generated = set(map(int, re.findall(r'\bRun(\d+)\(PC, Direct\);', original)))
    # Hosted keeps native adapters for these user library modules.
    adapters = {32: 'NativeASCII', 33: 'NativeFormats', 34: 'NativeStrings',
                38: 'NativeLexicon', 41: 'NativeStdIO', 44: 'NativeMyEditor',
                45: 'NativeArgs', 49: 'NativeDebug', 64: 'NativeRegExpr',
                74: 'NativeRealMath', 75: 'NativeSorts', 76: 'NativeFsWalk'}
    definitions = re.findall(r'^      (\d+): NativeDefinition;$', original, re.M)
    assert len(definitions) == 18
    adapters.update((int(slot), 'NativeDefinition') for slot in definitions)
    lib = (generated - roots.keys()) | adapters.keys() | LEGACY.keys()
    # The m86 readers and VisModel are now confined to the hosted registry.
    retired = {233, 235, 327, 331, 333, 334, 335, 363, 365, 579, 717, 750, 760}
    # The AOT editor is only used on the host. Keep its three private
    # adapters out of the production library, even when testing their ABI.
    assert len(lib) == 164 and lib.isdisjoint(retired | {61, 62, 63})
    # @Definition remains an import-only interface for the legacy library.
    declared = set(map(int, re.findall(r"Modules\[(\d+)\]\.Name := '@", original)))
    assert declared == LEGACY.keys() | {862}
    assert 862 not in lib
    assert "Modules[862].Name := '@Definition'; Modules[862].Procs := 1;" in original
    dispatch = (directory/'exstatic.inc').read_text()
    assert re.findall(r"Modules\[\d+\]\.Name := '(@\w+)'", dispatch) == ['@Definition']
    assert not re.search(r'\bRun\d+\(', dispatch)
    assert set(map(int, re.findall(r'ArmLibraryEntry\((\d+)\)', dispatch))) == lib
    assert set(map(int, re.findall(r'LoadArmRoot\((\d+),', dispatch))) == roots.keys()
    expected = re.sub(r'\bRun(\d+)\(PC, Direct\);',
                      lambda m: ('RunArmRoot(PC, Direct);' if int(m[1]) in roots
                                 else f'RunArmRoot(PC, Direct, ArmLibraryEntry({m[1]}));'), original)
    for slot, handler in adapters.items():
        assert original.count(f'      {slot}: {handler};') == 1
        expected = expected.replace(f'      {slot}: {handler};',
                                    f'      {slot}: RunArmRoot(PC, Direct, ArmLibraryEntry({slot}));')
    arms = []
    for slot, (name, count) in sorted(LEGACY.items()):
        size = {850: 25, 857: 19}.get(slot, 12)
        declaration = (f"Modules[{slot}].Name := '{name}'; Modules[{slot}].Procs := {count}; "
                       f"Modules[{slot}].Globals := {size};")
        assert declaration in original and declaration not in dispatch
        assert dispatch.count(f'    Init{slot}(Modules[{slot}]);') == 1
        arms.append(f'      {slot}: RunArmRoot(PC, Direct, ArmLibraryEntry({slot}));\n')
    expected = expected.replace("    else Trap('static module')", ''.join(arms)+"    else Trap('static module')")
    # Include the two nested case statements that select native CAD services.
    assert dispatch.split('  procedure RunBlock;', 1)[1] == expected.split('  procedure RunBlock;', 1)[1]
    metadata = (directory/'exlibinit.pas').read_text()
    assert set(map(int, re.findall(r'^procedure Init(\d+)\(', metadata, re.M))) == lib
    assert not re.search(r'\bprocedure Run\d+\(', metadata) and '{$L' not in metadata
    return lib


def host_fpc():
    flags = ['-Px86_64', '-Twin64'] if os.name == 'nt' else []
    return [os.environ.get('FPC','fpc'), *flags]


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
    for name in ('ASCII', 'DEBUG', 'REALMATH', 'REGEXPR', 'DEFINITION', 'STRINGS', 'FORMATS',
                 'MYEDITOR', 'MACROS', 'EDITORMEMORY', 'EDITORTEXT',
                 'LEXICON', 'STDIO', 'ARGS', 'FSWALK'):
        assert 'NATIVE'+name not in listing, name
    for name in ('EXMYEDITOR_', 'EXEXMACRO_', 'EXEXMEM_', 'EXEXTEX_'):
        assert name not in listing, name


def check_context():
    # ABI 7 applications keep their precompiled offsets, including when
    # the dynamically loaded library requests the new task service.
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        source = work/'testarmcontext.pas'
        source.write_text("""program TestArmContext;
{$mode objfpc}{$C+}
uses ExUserDirect;
var D: TArmDirect;
begin
  Assert(Ord(aoTrapValue)=44);
  Assert(Ord(aoTaskService)=45);
  Assert(PtrUInt(@D.MX)-PtrUInt(@D)=46*SizeOf(Pointer));
  Assert(PtrUInt(@D.PoolBase)-PtrUInt(@D.MX)=SizeOf(Pointer)+16);
  {$if SizeOf(Pointer)=4}
  Assert(SizeOf(TArmDirect)=212);
  {$endif}
end.
""")
        subprocess.run([*host_fpc(), '-B', '-Cr', '-Co', '-Ci',
                        '-dEX_RPI_BARE', '-Furuntime', '-FU'+tmp, '-FE'+tmp,
                        source], check=True)
        subprocess.run([work/'testarmcontext'], check=True, timeout=30)


def check_user_unit(directory, program, *slots):
    # Compile the same units as the ARM packer. Read entry PCs and data pools
    # independently from the kernel's generated initializer.
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        isolated = program in ('testusermacros', 'testusereditor')
        inputs = {}
        for number in slots:
            if number in LEGACY:
                unit = legacy_module(work, number, LEGACY[number][0])
            else:
                source, = Path('src').rglob(f'exaot{number}_*.pas')
                unit = user_module(source, work, number)
            inputs[number] = unit
        if isolated:
            # Exercise archived Ex adapters without forcing the editor's
            # private entries back into the installed ARM export directory.
            write_initializers(work, inputs)
        else:
            (work/'exlibinit.pas').write_bytes((directory/'exlibinit.pas').read_bytes())
        for unit in inputs.values():
            unit.write_text(user_source(unit.read_text()))
        subprocess.run([*host_fpc(), '-B', '-Cr', '-Co', '-Ci',
                        '-Furuntime', '-Fu'+tmp, '-Futools', '-Fusrc/sys/pure', '-Fusrc/sys/api',
                        '-Fusrc/sys/util/ex', '-FU'+tmp, '-FE'+tmp,
                        f'tests/{program}.pas'], check=True)
        subprocess.run([work/program], check=True, timeout=30)


def check_loader(directory):
    # Compile the actual library binder on the host against the ARM build's
    # trusted interface map. This also catches sparse slot/catalogue mixups.
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        for name in ('exarmbindings.pas', 'exlibexports.inc'):
            (work/name).write_bytes((directory/name).read_bytes())
        subprocess.run([*host_fpc(), '-B', '-Cr', '-Co', '-Ci', '-Furuntime', '-Fusrc/sys/def',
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
    check_context()
    check_user_unit(args.directory, 'testturboeditor')
    check_user_unit(args.directory, 'testuserlegacy', 852, 858, 867, 868)
    check_user_unit(args.directory, 'testuserlegacydata', 846, 855, 864)
    check_user_unit(args.directory, 'testuserlegacytime', 853, 861, 863)
    check_user_unit(args.directory, 'testuserlegacyenv', 842, 844, 845)
    check_user_unit(args.directory, 'testuserlegacytasks', 851, 854, 856)
    check_user_unit(args.directory, 'testuserlegacyreactions', 850, 865)
    check_user_unit(args.directory, 'testuserlegacyfiles', 843, 847, 848, 849, 860, 872)
    check_user_unit(args.directory, 'testuserlegacydevices', 857, 859, 866, 869, 870, 871)
    check_user_unit(args.directory, 'testuserbasic', 32, 49, 261, 460)
    check_user_unit(args.directory, 'testuserformats', 33)
    check_user_unit(args.directory, 'testuserstrings', 34, 33)
    check_user_unit(args.directory, 'testuserio', 38, 41, 34, 33)
    check_user_unit(args.directory, 'testuserwalk', 45, 76)
    check_user_unit(args.directory, 'testusermacros', 44, 61)
    check_user_unit(args.directory, 'testusereditor', 62, 63)
    check_user_unit(args.directory, 'testuserregexpr', 64)
    check_user_unit(args.directory, 'testuserrealmath', 74)
    check_user_unit(args.directory, 'testusersorts', 75)
    print(f'{len(slots)} named AOT exports loaded from exuserlib.cod OK')
