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
from rpi_arm import (ABI, AOT, CLI, HEADER, MAGIC, META, SHELL, SHELL_COMMANDS,
                     arm_roots, checksum, cli_name, pack, publish, relocations, user_source)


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


def verify(data, expected=CLI, meta=b''):
    magic, abi, kind, size, text, entry, count, extra, digest = HEADER.unpack_from(data)
    assert (magic, abi, kind) == (MAGIC, ABI, expected)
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
        (output/'old.arm').write_bytes(b'old')
        (output/'keep.txt').write_bytes(b'keep')
        (stage/'new.arm').write_bytes(b'new')
        publish(stage, output)
        assert not (output/'old.arm').exists()
        assert (output/'new.arm').read_bytes() == b'new'
        assert (output/'keep.txt').read_bytes() == b'keep'


def check_directory(directory):
    files = {path.stem for path in directory.glob('*.arm')}
    names = {cli_name(path) for path in (ROOT/'apps/arm').glob('*.pas')}
    session = {'shell', 'login', 'version', 'delay', 'mem', 'his', 'ps', 'wait', 'stop', 'kill',
               'mount', 'unmount', 'load', 'set', 'unset', 'su', 'us', 'exit', 'chdir', 'home', 'bye'}
    assert session == {'shell', 'login', *SHELL_COMMANDS}
    assert session - {'bye'} <= names, sorted(session - {'bye'} - names)
    cli = names - session
    required = {'cp.mx', 'mv.mx', 'ln', 'rm.mx', 'find', 'diff', 'ascii', 'txc', 'unpkr',
                'mkfs', 'mknode', 'chmode', 'mou', 'dt', 'tmspo', 'patch', 'sethost', 'confignet'}
    assert required <= cli, sorted(required - cli)
    assert {'cpmx', 'mvmx', 'rmmx'}.isdisjoint(files)
    assert 'cd' in cli
    cli.add('ls.mx')
    assert (directory/'ls.mx.arm').read_bytes() == (directory/'ls.arm').read_bytes()
    programs = cli | session
    assert len(programs) == 54
    assert programs <= files, sorted(programs - files)
    assert (directory/'bye.arm').read_bytes() == (directory/'exit.arm').read_bytes()
    for name in cli:
        verify((directory/(name+'.arm')).read_bytes())
    for name in session:
        verify((directory/(name+'.arm')).read_bytes(), SHELL)
    if files != programs:
        from rpi_arm_gui import CLI_ALIASES, COMMANDS, OPTIONAL
        aliases = {source: source for source in CLI_ALIASES}
        for command, source in OPTIONAL.items():
            first = aliases.setdefault(source, command)
            if first != command:
                expected = (directory/(first+'.arm')).read_bytes()
                assert (directory/(command+'.arm')).read_bytes() == expected, command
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
        roots = arm_roots()
        assert len(roots) == 199
        assert roots[158].command == 'config' and roots[839].command == 'abc.839'
        assert files == programs | set(COMMANDS) | {root.command for root in roots.values()}
        assert len(files) == 301
        for name in COMMANDS:
            verify((directory/(name+'.arm')).read_bytes())
        for root in roots.values():
            assert META.unpack_from(root.metadata)[0] == root.slot
            verify((directory/(root.command+'.arm')).read_bytes(), AOT, root.metadata)
        kernel = directory.parent/'excelsior_rpi1.elf'
        if kernel.exists():
            symbols = subprocess.check_output(['arm-none-eabi-nm', kernel], text=True)
            for unit in ('EXRPIARCHIVE', 'EXRPISK', 'EXRPILRK'):
                assert not re.search(r'\b'+unit+r'_\$', symbols), unit
            slots = set(map(int, re.findall(r'\bEXAOT(\d+)_', symbols)))
            assert not slots.intersection(roots), sorted(slots.intersection(roots))
            # Native services still have Init, but no generated Run body may
            # remain in privileged code. Some library wrappers share a body
            # with a module outside the dispatcher's reachable slot set.
            assert not re.search(r'\bEXAOT\d+_\w+_\$\$_RUN\d+\$', symbols)
            users = set(map(int, re.findall(r'\bT USR_EXAOT(\d+)_', symbols)))
            assert len(users) >= 300 and not users.intersection(roots)
            assert not users.intersection(slots), sorted(users.intersection(slots))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directory', nargs='?', type=Path)
    args = parser.parse_args()
    check_user_source()
    check_publish()
    check_linker()
    check_rejections()
    if args.directory:
        check_directory(args.directory)
    print('ARM packages, invalid relocations and relocation at 1 MiB OK')
