"""Check Pascal launchers and exercise the legacy library ABI in temporary fixtures."""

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
from hosted_apps import build
from rpi_arm import LIBRARY, arm_roots, package, user_source
from rpi_arm_gui import DIRECT, OPTIONAL
from rpi_lib import catalog, write_graph, write_initializers
from rpi_cad import aot_commands, arm_bindings, legacy_module, registry, static_programs, user_module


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
        programs, _ = registry(work, OPTIONAL, direct_commands=DIRECT)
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
        # Every translated hosted launcher retains its public name and gets
        # a matching CLI entry on bare GUI. No unregistered static call remains.
        assert not aot_commands(programs, True)
        assert not arm_roots(programs)
        assert '.ExecuteStatic(' not in bare and '.RunGraph(' not in bare
        for _,cmd,slot in programs:
            if cmd in OPTIONAL:
                continue
            stem = cmd.removesuffix('.pas')
            assert slot == '' and stem in DIRECT, cmd
            assert f"G.ExecuteArmCLI(T,'{stem}')" in bare, cmd
            assert f"RegisterModule('{cmd}'," in hosted, cmd
        assert all(not slot for command,slot in static_programs(True).values())
        for path,(cmd,slot) in static_programs(False).items():
            assert slot and cmd.removesuffix('.pas') in DIRECT
        assert "Graph.ExecuteArmCLI(T,'bcad')" in Path('platform/exrpicad.pas').read_text()
    assert not (directory/'bin-arm/exuserlib.cod').exists()
    installed = (directory/'exoptionalapps.pas').read_text(encoding='utf-8')
    assert '.ExecuteStatic(' not in installed
    assert set(re.findall(r"ExecuteArmCLI\(T,'([^']+)'\)", installed)) == set(DIRECT) - {
        'bcad', 'xxx', 'crc', 'parity'}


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
    # Existing adapter tests still rely on the original direct context offsets.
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


def check_user_unit(program, *slots):
    # Keep adapter tests independent of the installed command graph.
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        inputs = {}
        for number in slots:
            if number in LEGACY:
                unit = legacy_module(work, number, LEGACY[number][0])
            else:
                source, = Path('src').rglob(f'exaot{number}_*.pas')
                unit = user_module(source, work, number)
            inputs[number] = unit
        write_initializers(work, inputs)
        for unit in inputs.values():
            unit.write_text(user_source(unit.read_text()))
        subprocess.run([*host_fpc(), '-B', '-Cr', '-Co', '-Ci',
                        '-Furuntime', '-Fu'+tmp, '-Futools', '-Fusrc/sys/pure', '-Fusrc/sys/api',
                        '-Fusrc/sys/util/ex', '-FU'+tmp, '-FE'+tmp,
                        f'tests/{program}.pas'], check=True)
        subprocess.run([work/program], check=True, timeout=30)


def check_loader():
    # Keep the Pascal format and sparse binding checks for packages from
    # older cards. No shared library or binding table is installed.
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        exports = {32: ('ascii', (33, 34)), 33: ('formats', (34,))}
        arm_bindings(work, {32, 33, 34}, exports)
        write_graph(work, exports)
        metadata, imports = catalog(exports, {'ascii': 0, 'formats': 4})
        image = package('exuserlib', LIBRARY, bytes(0x100004), 8, 0, [], metadata, imports)
        (work/'exuserlib.cod').write_bytes(image)
        subprocess.run([*host_fpc(), '-B', '-Cr', '-Co', '-Ci', '-Furuntime', '-Fusrc/sys/def',
                        '-Fusrc/sys/pure', '-Fuplatform/bare', '-Fu'+tmp,
                        '-Fi'+tmp, '-FU'+tmp, '-FE'+tmp,
                        'tests/testrpilibformat.pas'], check=True)
        probe = work/'testrpilibformat'
        subprocess.run([probe, work/'exuserlib.cod'], check=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directory', type=Path)
    args = parser.parse_args()
    check_layout()
    check_dispatch(args.directory)
    check_image(args.directory)
    check_loader()
    check_context()
    check_user_unit('testturboeditor')
    check_user_unit('testuserlegacy', 852, 858, 867, 868)
    check_user_unit('testuserlegacydata', 846, 855, 864)
    check_user_unit('testuserlegacytime', 853, 861, 863)
    check_user_unit('testuserlegacyenv', 842, 844, 845)
    check_user_unit('testuserlegacytasks', 851, 854, 856)
    check_user_unit('testuserlegacyreactions', 850, 865)
    check_user_unit('testuserlegacyfiles', 843, 847, 848, 849, 860, 872)
    check_user_unit('testuserlegacydevices', 857, 859, 866, 869, 870, 871)
    check_user_unit('testuserbasic', 32, 49, 261, 460)
    check_user_unit('testuserformats', 33)
    check_user_unit('testuserstrings', 34, 33)
    check_user_unit('testuserio', 38, 41, 34, 33)
    check_user_unit('testuserwalk', 45, 76)
    check_user_unit('testusermacros', 44, 61)
    check_user_unit('testusereditor', 62, 63)
    check_user_unit('testuserregexpr', 64)
    check_user_unit('testuserrealmath', 74)
    check_user_unit('testusersorts', 75)
    print('CLI registry, isolated ARM package format and user service tests OK')
