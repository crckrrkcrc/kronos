"""Verify the Pi 1 application packer and optionally a complete output directory."""

import argparse
import os
from pathlib import Path
import re
import struct
import subprocess
import sys
import tempfile
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT/'tools'))
from rpi_arm import (ABI, AOT, CLI, COD, HEADER, LIBRARY, MAGIC, MX, SHELL, SHELL_COMMANDS, VERSION,
                     arm_roots, build_commit, checksum, cli_name, cli_sources, compile_program, is_program, module_ids,
                     pack, package, publish, relocations, user_source)


def check_user_source():
    interface = 'uses ExCodeTypes, ExDirectApi;\n'
    source = interface + """D.Words[D.Check(D.Frame^+4)] := D.Words[D.Global(2)];
Inc(D.Words[D.Check(v3)],4);
Dec(D.Words[D.Check(v2)],v7);
D.Bytes[D.ByteIndex(v2,v4)] := D.Bytes[D.ByteIndex(v1,v5)];
D.Invoke(D.Target(1),5);
D.Mask^ := v2;
if D.Mask^ and 2<>0 then Exit;
D.Words[D.Check(D.ProcessBase^+6)]:=$41;
v1 := D.Ports[Word(32698)];
D.Trap('HALT '+IntToStr(D.Argument()));
D.Trap('TRAP '+IntToStr(v1));
D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
v2 := Trunc(RealValue(v1));
v3 := D.Bytes[D.ByteIndex(D.Words[D.Check(D.Frame^+5)],0)];
D.Finished^ := True;
"""
    assert user_source(source) == """uses ExUserDirect;
D.WriteWord(D.Frame+4,D.ReadWord(D.Global(2)));
D.AddWord(v3,4);
D.AddWord(v2,-v7);
D.WriteByte(v2,v4,D.ReadByte(v1,v5));
D.Invoke(1,5);
D.WriteMask(v2);
if D.ReadMask() and 2<>0 then Exit;
D.WriteWord(D.ReadProcessBase()+6,$41);
v1 := D.ReadPort(Word(32698));
D.TrapValue(1,D.Argument());
D.TrapValue(0,v1);
D.TrapValue(2,D.ReadWord(D.Global(3)));
v2 := TruncBits(v1);
v3 := D.ReadByte(D.ReadWord(D.Frame+5),0);
D.Finish();
"""
    for unsupported in ('D.Words[D.Words[v1]];', "D.Trap('new diagnostic');",
                         'D.Ports[0] := 1;', 'D.Ports[Word(0)] := 1;', 'D.Mask^ := v2+3;'):
        try:
            user_source(interface+unsupported)
        except ValueError:
            continue
        raise AssertionError(f'Unsupported user operation: {unsupported}')


def read_name(data, pos):
    end = data.index(0, pos)
    assert 0 < end-pos <= 255
    assert not any(data[end:(end+4)&~3])
    return data[pos:end].decode('ascii'), (end+4)&~3


def verify(data, expected=CLI, root=None):
    header = COD.unpack_from(data)
    assert COD.size == 64 and header[0] == VERSION == 0x03000002
    assert 4*header[11] == len(data) and header[12] == int.from_bytes(b'PAS', 'little')
    name, end = read_name(data, COD.size)
    start = COD.size+4*header[3]
    assert end <= start
    magic, abi, kind, size, text, entry, count, extra, digest = HEADER.unpack_from(data, len(data)-HEADER.size)
    assert (magic, abi, kind) == (MAGIC, ABI, expected)
    assert 0 <= entry < text <= size and not (entry | text | size) % 4
    assert size == 4*header[4]
    assert checksum(data[:-4]+bytes(4)) == digest
    reloc = len(data)-HEADER.size-4*count
    meta = reloc-extra
    pos = start+size+8*header[10]
    imports = []
    for _ in range(header[8]-1):
        stamp, = struct.unpack_from('<I', data, pos)
        module, pos = read_name(data, pos+4)
        imports.append((module, stamp))
    assert pos == meta
    if root:
        identities = module_ids()
        assert name == root.name and header[1] == identities[root.slot][1]
        assert imports == [identities[target] for target in root.imports]
        assert (header[3], header[7], header[9], header[10]) == (
            root.metadata.pool, root.metadata.globals, root.metadata.procs, root.metadata.multi)
        assert data[64:start]+data[meta:reloc]+data[start+size:start+size+8*header[10]] == root.metadata.data
    elif kind == LIBRARY:
        assert name == 'exuserlib' and extra >= 4
        assert struct.unpack_from('<I', data, meta)[0] > 0
    else:
        assert header[8:11] == (1, 0, 0) and extra == 0 and end == start
    code = bytearray(data[start:start+size])
    offsets = struct.unpack_from(f'<{count}I', data, reloc)
    assert list(offsets) == sorted(set(offsets))
    for pos in offsets:
        assert pos%4 == 0 and pos+4 <= size
        target, = struct.unpack_from('<I', code, pos)
        assert target < size
        struct.pack_into('<I', code, pos, 0x100000+target)
    return code


def check_failed_build():
    import rpi_arm

    def snapshot(folder):
        return {p.name: p.read_bytes() for p in folder.glob('*.cod')}

    with tempfile.TemporaryDirectory() as temp:
        output = Path(temp)/'bin-arm'
        output.mkdir()
        image = package('old', CLI, bytes(4), 4, 0, [])
        for name in ('ls', 'exit', 'exuserlib'):
            (output/(name+'.cod')).write_bytes(image)
        before = snapshot(output)
        generated = Path(temp)/'rpi-apps.csv'
        generated.write_bytes(b'original')
        with tempfile.TemporaryDirectory(dir=output) as temp_stage:
            stage = Path(temp_stage)
            (stage/'cad').mkdir()
            (stage/'cad/rpi-apps.csv').write_bytes(b'changed')
            (stage/'new.cod').write_bytes(image)
            foreign = output/'native.cod'
            foreign.write_bytes(bytes(64))
            original = snapshot(output)
            try:
                publish(stage, output, Path(temp))
            except ValueError:
                assert snapshot(output)==original and generated.read_bytes()==b'original'
            else:
                raise AssertionError('Published over a foreign package')
            foreign.unlink()
            blocked = Path(temp)/'rpicadfonts.inc'
            blocked.mkdir()
            (stage/'cad/rpicadfonts.inc').write_bytes(b'new')
            try:
                publish(stage, output, Path(temp))
            except ValueError:
                assert snapshot(output)==before and generated.read_bytes()==b'original'
            else:
                raise AssertionError('Published over an output directory')
        with (patch('rpi_arm.compile_program', return_value=[]),
              patch('rpi_arm.build_commit', return_value='unknown') as commit,
              patch('rpi_arm.pack', return_value=b'new'),
              patch('rpi_arm.subprocess.run'),
              patch('rpi_arm_gui.COMMANDS', ()),
              patch('rpi_arm_gui.build_gui'),
              patch('rpi_cad.generate', side_effect=RuntimeError('registry failed')) as generate):
            try:
                rpi_arm.build(output, 'fpc', Path(temp), True)
            except RuntimeError as error:
                assert str(error)=='registry failed'
            else:
                raise AssertionError('Registry generation failure was ignored')
            generate.assert_called_once()
            commit.assert_called_once()
        assert snapshot(output)==before


def check_named_imports():
    from rpi_arm import module_interface
    sample = Path('src/sys/api/exaot77_lzw0.pas').read_text()
    changed = sample.replace('76,90,87,48,', '76,90,87,49,', 1)
    assert len(sample)==len(changed) and module_interface(sample)!=module_interface(changed)
    moved_source = re.sub(r'Imports\[(\d+)\]\.Target := \d+;', r'Imports[\1].Target := 31;', sample)
    assert sample!=moved_source and module_interface(sample)==module_interface(moved_source)

    # The package must survive a complete permutation of the dispatcher's slots.
    ids = module_ids()
    assert len({name for name, _ in ids.values()}) == len(ids)
    assert ids[47][0] != ids[89][0] and ids[129][0] != ids[286][0]
    moved = {len(ids)-i: ident for i, ident in enumerate(ids.values())}
    reverse = {ident: index for index, ident in moved.items()}
    # Retain format coverage for old cards even though no AOT roots ship.
    probes = [('config.pas', 158), ('abc.839.pas', 839)]
    for root in arm_roots([('', name, slot) for name, slot in probes]).values():
        imports = [ids[n] for n in root.imports]
        data = package(root.name, AOT, bytes(4), 4, 0, [], root.metadata, imports, ids[root.slot][1])
        verify(data, AOT, root)
        packed = package(root.name, AOT, bytes(4), 4, 0, [], root.metadata,
                         [moved[reverse[item]] for item in imports], ids[root.slot][1])
        assert data == packed


def check_loader(loader):
    with tempfile.TemporaryDirectory() as work:
        path = Path(work)/'probe.cod'
        data = package('Probe', AOT, struct.pack('<2I', 4, 0xE12FFF1E), 8, 0, [0],
                       MX(2, 1, 0, 0, 5, b'Probe\0\0\0'+bytes(4)),
                       [('Fonts:sys.graph.Fonts.m', 7), ('@BIO', 0xEA010203)], 0xFEEFC000)

        def run(content, error=''):
            path.write_bytes(content)
            subprocess.run([loader.resolve(), path, 'invalid .cod '+error if error else ''], check=True)

        def corrupt(pos, value, error):
            changed = bytearray(data)
            struct.pack_into('<I', changed, pos, value)
            changed[-4:] = bytes(4)
            struct.pack_into('<I', changed, len(changed)-4, checksum(changed))
            run(changed, error)

        run(data)
        run(data[:63], 'size')
        run(data[:-1]+bytes([data[-1]^1]), 'checksum')
        corrupt(0, 2, 'type or ABI')
        corrupt(12, 0xffffffff, 'size')
        corrupt(32, 257, 'module layout')
        corrupt(40, 0xffffffff, 'module layout')
        corrupt(72, 8, 'relocation target')
        corrupt(80, 8, 'import version Fonts:sys.graph.Fonts.m')
        corrupt(84, int.from_bytes(b'Fake', 'little'), 'missing import Fakes:sys.graph.Fonts.m')
        corrupt(len(data)-HEADER.size-4, 3, 'relocation offset')
        corrupt(len(data)-HEADER.size+24, 0xffffffff, 'relocation count')
        corrupt(len(data)-HEADER.size+28, 0xffffffff, 'metadata size')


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
        assert verify(pack(elf, SHELL, b''), SHELL) == relocated
        try:
            pack(elf, SHELL, b'unexpected')
        except ValueError:
            pass
        else:
            raise AssertionError('Accepted metadata in a shell package')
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
        image = package('new', CLI, bytes(4), 4, 0, [])
        (output/'old.cod').write_bytes(image)
        (output/'keep.txt').write_bytes(b'keep')
        (stage/'new.cod').write_bytes(image)
        # A partial or previous host directory can contain a Kronos file.
        for name in ('new.cod', 'keep.cod'):
            native = output/name
            native.write_bytes(bytes(64))
            try:
                publish(stage, output)
            except ValueError:
                assert native.read_bytes() == bytes(64)
                assert (stage/'new.cod').is_file() and (output/'old.cod').is_file()
            else:
                raise AssertionError('Replaced a native .cod')
            native.unlink()
        (output/'exuserlib.cod').write_bytes(package('exuserlib', LIBRARY, bytes(4), 4, 0, []))
        publish(stage, output)
        assert not (output/'old.cod').exists()
        assert not (output/'exuserlib.cod').exists()
        assert (output/'new.cod').read_bytes() == image
        assert (output/'keep.txt').read_bytes() == b'keep'


def check_user_modules():
    # Keep ABI tables inside the user RTL, including code shared through includes.
    forbidden = re.compile(r'\b(?:ExProgram|ExArmApi|TArmApi|TArmShellApi|CurrentApi)\b|\bApi\s*\.', re.I)
    sources = [ROOT/'runtime'/name for name in ('exarmlsuser.inc', 'exarmcopyroll.inc')]
    for folder in (ROOT/'apps/arm', ROOT/'apps/armgui'):
        sources.extend(path for path in folder.rglob('*') if path.suffix in ('.pas', '.inc'))
    for source in sources:
        match = forbidden.search(source.read_text(encoding='utf-8'))
        assert not match, f'{source} accesses {match[0]} directly'


def check_commands():
    for source in cli_sources(ROOT/'apps/arm'):
        assert is_program(source), source
    # Require a Pascal program for every registered GUI implementation,
    # including shared sources selected by compiler defines.
    from rpi_arm_gui import CLI_ALIASES, DIRECT, GUI, OPTIONAL, program_source
    for name in (set(GUI) | set(OPTIONAL.values()) | set(DIRECT.values())) - CLI_ALIASES:
        source, _ = program_source(name)
        assert is_program(source), source

    with tempfile.TemporaryDirectory() as temp:
        folder = Path(temp)
        (folder/'programs').mkdir()
        legacy = folder/'usrexit.pas'
        legacy.write_text("{ Example:\nprogram sample;\n}\nunit UsrExit; interface implementation end.")
        assert not is_program(legacy)
        modern = folder/'newcmd.pas'
        modern.write_text("{$mode objfpc} program NewCmd; begin end.")
        assert is_program(modern)
        for duplicate in ('exit', 'bye', 'ls.mx', 'exuserlib'):
            source = folder/'programs'/(duplicate+'.pas')
            source.touch()
            try:
                cli_sources(folder)
            except ValueError:
                source.unlink()
            else:
                raise AssertionError(f'Accepted duplicate command {duplicate}')


def check_build_commit():
    with patch('subprocess.check_output', return_value='0123456789abc\n'):
        assert build_commit() == '0123456789abc'
    with patch('subprocess.check_output', return_value="invalid'"):
        assert build_commit() == 'unknown'
    with patch('subprocess.check_output', side_effect=FileNotFoundError):
        assert build_commit() == 'unknown'
    with patch('subprocess.check_output', side_effect=subprocess.CalledProcessError(128, 'git')):
        assert build_commit() == 'unknown'


def check_programs(compiler, rtl):
    with tempfile.TemporaryDirectory() as tmp:
        folder = Path(tmp)
        with patch.dict(os.environ, SOURCE_DATE_EPOCH='0'), patch('rpi_arm.build_commit', return_value='0123456789ab'):
            for name in ('version', 'dt'):
                objects = compile_program(ROOT/'apps/arm'/(name+'.pas'), folder, compiler, rtl, shell=name=='version')
                assert b'commit 0123456789ab built 1970-01-01 00:00:00 UTC' in objects[0].read_bytes()

        def compile_source(name, text, shell=False):
            directory = folder/'session' if shell else folder
            directory.mkdir(exist_ok=True)
            source = directory/(name+'.pas')
            source.write_text('program '+name+';\n{$mode objfpc}{$H+}\n'+text)
            return compile_program(source, folder, compiler, rtl, shell=shell)

        flags = ['arm-none-eabi-ld', '--emit-relocs', '--gc-sections', '--fatal-warnings',
                 '-T', ROOT/'platform/bare/app.ld', '-e', 'ArmMain', '-o', folder/'sample.elf']
        objects = compile_source('sample', """uses StdIO, tskArgs, SysUtils;
begin
  if tskArgs.Argc>0 then StdIO.WriteString(tskArgs.Arg(0));
  StdIO.WriteNumber(High(Cardinal));
  WriteLn(GetCurrentDir)
end.""")
        subprocess.run([*flags, *objects], check=True)
        verify(pack(folder/'sample.elf', CLI, b''))

        cli_objects = objects
        objects = compile_source('sample', """uses StdIO, tskArgs;
begin
  if tskArgs.Argc>0 then StdIO.WriteString(tskArgs.Arg(0));
  StdIO.WriteNumber(Low(LongInt))
end.""", shell=True)
        assert set(objects).isdisjoint(cli_objects)
        subprocess.run([*flags, *objects], check=True)
        verify(pack(folder/'sample.elf', SHELL, b''), SHELL)

        # A unit may have a startup hook even if its body is never called.
        (folder/'stateful.pas').write_text(
            "unit Stateful; interface implementation initialization WriteLn('init') end.")
        try:
            compile_source('startup', 'uses SysUtils, Stateful; begin WriteLn(GetCurrentDir) end.')
        except ValueError as error:
            assert 'INIT$_$STATEFUL' in str(error)
        else:
            raise AssertionError('Ignored program initializer')

        objects = compile_source('mutable', """uses SysUtils;
var Path: PAnsiChar;
procedure Store;
begin Path := GetCurrentDir end;
begin Store; WriteLn(Path) end.""")
        result = subprocess.run([*flags, *objects], capture_output=True, text=True)
        assert result.returncode and 'requires writable globals' in result.stderr, result.stderr


def check_directory(directory):
    files = {path.stem for path in directory.glob('*.cod')}
    names = {cli_name(path) for path in cli_sources(ROOT/'apps/arm')}
    session = {'shell', 'login', 'version', 'delay', 'mem', 'his', 'ps', 'wait', 'stop', 'kill',
               'mount', 'unmount', 'load', 'set', 'unset', 'su', 'us', 'exit', 'chdir', 'home', 'bye'}
    assert session == {'shell', 'login', *SHELL_COMMANDS}
    assert session - {'bye'} <= names, sorted(session - {'bye'} - names)
    cli = names - session
    required = {'cp.mx', 'mv.mx', 'ln', 'rm.mx', 'find', 'diff', 'ascii', 'txc', 'unpkr',
                'mkfs', 'mknode', 'chmode', 'mou', 'dt', 'tmspo', 'patch', 'sethost', 'confignet'}
    assert required <= cli, sorted(required - cli)
    assert {'cpmx', 'mvmx', 'rmmx'}.isdisjoint(files)
    assert {'cd','pwd'} <= cli
    cli.add('ls.mx')
    assert (directory/'ls.mx.cod').read_bytes() == (directory/'ls.cod').read_bytes()
    programs = cli | session
    assert len(programs) == 54
    assert programs <= files, sorted(programs - files)
    assert (directory/'bye.cod').read_bytes() == (directory/'exit.cod').read_bytes()
    for name in cli:
        verify((directory/(name+'.cod')).read_bytes())
    for name in session:
        verify((directory/(name+'.cod')).read_bytes(), SHELL)
    if files != programs:
        from rpi_arm_gui import CLI_ALIASES, COMMANDS, DIRECT, OPTIONAL
        assert len(OPTIONAL) == 45 and len(DIRECT) == 199
        aliases = {source: source for source in CLI_ALIASES}
        for command, source in (OPTIONAL | DIRECT).items():
            first = aliases.setdefault(source, command)
            if first != command:
                expected = (directory/(first+'.cod')).read_bytes()
                assert (directory/(command+'.cod')).read_bytes() == expected, command
        migrated = {
            'examples',
            'oldls.pas', 'oldmv.pas', 'stat.pas', 're.m86o.pas', 'rom.i41.pas',
            'roms.pas', 'vmstat.pas', 'vmstat2.pas', 'vobj.pas',
            'cremdl.pas', 'cremdl10.pas', 'genlib.pas', 'genlib6.pas',
            'genlib_iv.pas', 'genlib_cds.pas', 'genlib10.pas',
            'nettest.pas', 'zero.pas', 'prg48.pas', 'rus.pas', 'dmp.pas', 'fnt.pas', 'senv.pas',
            'bad.pas', 'bad10.pas', 'chp.pas', 'chp10.pas', 'sig.pas', 'sig10.pas',
            'sk.pas', 'lrk.pas', 'excal.pas', 'abc_t.pas', 'abc_old_t.pas', 'lint.pas',
        }
        assert migrated <= files, sorted(migrated - files)
        required = directory.parent/'exrequiredoptional.inc'
        if required.exists():
            commands = set(re.findall(r"Name='([^']+)'", required.read_text()))
            assert migrated <= commands, sorted(migrated - commands)
        registry = directory.parent/'exoptionalapps.pas'
        if registry.exists():
            entries = set(re.findall(r"RegisterModule\('([^']+)'", registry.read_text(encoding='utf-8')))
            assert migrated.isdisjoint(entries), sorted(migrated & entries)
        assert not arm_roots()
        records = directory.parent/'rpi-apps.csv'
        if records.exists():
            import csv
            with records.open(encoding='utf-8') as inventory:
                assert not any(row['object'] for row in csv.DictReader(inventory))
        direct = {21, 159, 194, 283, 291, 451, 474, 477, 482, 485, 577, 594, 679, 704, 747, 757,
                  768, 770, 772, 791, 798, 799, 800, 801, 802, 803, 820, 821, 823, 824, 832, 840,
                  217, 218, 230, 304, 317, 318, 319, 330, 350, 360, 578, 592, 593,
                  601, 614, 615, 662, 663, 751, 761,
                  699, 700, 701, 702, 711, 712, 804, 805, 806, 807, 808, 809,
                  180, 268, 386, 447, 450, 479, 505, 571, 596, 602, 613, 616,
                  617, 648, 660, 661, 664, 665, 726, 727, 728, 731, 734, 738,
                  742, 746, 748, 749, 753, 754, 755, 756, 758, 759, 763, 764,
                  765, 766, 767, 769, 771, 774, 775, 776, 778, 779, 780, 794,
                  797, 810, 811, 812, 813, 814, 815, 817, 818, 819, 826, 827,
                  833, 834, 835,
                  14, 81, 82, 137, 140, 144, 145, 154, 158, 160, 161, 162,
                  163, 164, 165, 166, 167, 168, 170, 171, 172, 173, 174, 175,
                  176, 177, 179, 181, 193, 195, 196, 197, 228, 250, 253, 259,
                  271, 279, 281, 282, 292, 293, 294, 295, 300, 302, 336, 367,
                  458, 473, 475, 476, 487, 488, 536, 789, 790, 793, 795, 796,
                  816, 822, 825, 828, 829, 830, 831, 836, 837, 838, 839, 841}
        # Check numbered slots and the public names of the unnumbered launchers.
        unnumbered = {'turbohi', 'dry', 'ex', 'bcad', 'crc', 'parity', 'xxx',
                      'config', 'dsu', 'fschk', 'fsdb', 'grep', 'hi', 'human', 'kar', 'krest7',
                      'link', 'msex', 'msflx', 'mshell', 'pkc', 'pkr', 'ptp', 'vx'}
        assert {cmd for cmd in DIRECT if '.' not in cmd} == unnumbered
        assert {int(cmd.split('.')[-1]) for cmd in DIRECT if '.' in cmd} == direct - {
            14, 21, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 170, 171, 172,
            173, 174, 175, 176, 193, 594, 679, 704}
        for command in DIRECT:
            assert command in COMMANDS and command+'.pas' not in files
        for a,b in [('f.194', 'f.474'), ('genlib.770', 'genlib.772'), ('dry.291', 'dry.485'),
                    ('abcfilter.820', 'abcfilter.823'), ('abcsem.821', 'abcsem.824'),
                    ('dry', 'dry.451'), ('speed.747', 'speed.757'),
                    ('t.477', 't.482'), ('t.477', 'testgraphics0.840'),
                    ('piano.799', 'piano.801'), ('piano.799', 'piano.803'),
                    ('perc.798', 'perc.800'), ('perc.798', 'perc.802')]:
            assert (directory/(a+'.cod')).read_bytes() == (directory/(b+'.cod')).read_bytes(), a
        assert (directory/'abcfilter.820.cod').read_bytes() != (directory/'abcsem.821.cod').read_bytes()
        assert len({(directory/f'dry.{slot}.cod').read_bytes() for slot in (291, 451, 577)}) == 3
        assert (directory/'genlib.768.cod').read_bytes() != (directory/'genlib.770.cod').read_bytes()
        for family, slots in [('udav', (805, 807, 809)), ('cave', (804, 806, 808)),
                              ('robot', (700, 702, 712)), ('r2', (699, 701, 711)),
                              ('sk86', (230, 330, 360)), ('l86', (217, 317)), ('lvme', (218, 319)),
                              ('link', (304, 318, 350)), ('vs', (751, 761)),
                              ('shift', (614, 662)), ('sig', (601, 615, 663)),
                              ('chess', (268, 479, 505)), ('lr', (810, 812, 814)),
                              ('tetris', (811, 813, 815)), ('chain', (769, 771)),
                              ('new', (613, 661)), ('newcond', (834, 835)),
                              ('ve', (749, 759)), ('ped', (726, 727, 728)), ('ped', (742, 746)),
                              ('tn', (602, 617, 665)), ('tl', (386, 616, 664))]:
            assert len({(directory/f'{family}.{slot}.cod').read_bytes() for slot in slots}) == 1, family
        for variants in [('robot.700', 'r2.699'), ('cave.804', 'udav.805'),
                         ('sk86.230', 'sk86.578', 'sk86.593'), ('l86.217', 'l86.592', 'lvme.218'),
                         ('vs.751', 'shift.614', 'sig.601')]:
            assert len({(directory/(cmd+'.cod')).read_bytes() for cmd in variants}) == len(variants), variants
        assert files == programs | set(COMMANDS)
        assert len(files) == 301
        for name in COMMANDS:
            verify((directory/(name+'.cod')).read_bytes())
        kernel = directory.parent/'excelsior_rpi1.elf'
        if kernel.exists():
            symbols = subprocess.check_output(['arm-none-eabi-nm', kernel], text=True)
            for unit in ('EXRPIARCHIVE', 'EXRPISK', 'EXRPILRK'):
                assert not re.search(r'\b'+unit+r'_\$', symbols), unit
            assert not re.search(r'\b(?:USR_)?EXAOT\d+_|EXARMLIBFORMAT_|LOADARMLIBRARY', symbols)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directory', nargs='?', type=Path)
    parser.add_argument('--loader', type=Path, help='host format test built with FPC')
    parser.add_argument('--compiler', help='ARM cross-compiler for program tests')
    parser.add_argument('--rtl', type=Path, help='embedded RTL for program tests')
    args = parser.parse_args()
    if bool(args.compiler) != bool(args.rtl):
        parser.error('--compiler and --rtl must be supplied together')
    check_commands()
    check_build_commit()
    check_user_modules()
    if args.compiler:
        check_programs(args.compiler, args.rtl)
        print('ARM Pascal CLI and shell startup, initializer and writable state checks OK')
    check_user_source()
    check_named_imports()
    check_publish()
    check_failed_build()
    if args.loader:
        check_loader(args.loader)
        print('ARM .cod parser, named bindings and malformed packages OK')
    else:
        check_linker()
        check_rejections()
        print('ARM .cod packages, invalid relocations and relocation at 1 MiB OK')
    if args.directory:
        check_directory(args.directory)
