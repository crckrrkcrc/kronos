"""Run the shell against original Kronos code and a second, disposable XD."""
from pathlib import Path
import re
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT.parents[1] / 'tools'))
import mkxd

BIN = Path(sys.argv[1]).resolve()
XD = ROOT.parent / 'xd/xd1.dsk'
BOOT = XD.with_name('xd0.dsk')


def shell(commands, *options, fail=False, disk=XD):
    p = subprocess.run([BIN/'exshell', disk, *options], input=commands.encode(),
                       capture_output=True, timeout=30)
    assert p.returncode == int(fail), (p.stderr[:400], p.stdout[-250:])
    if not fail:
        assert not p.stderr, p.stderr
    return p


def guest_commands():
    commands = (ROOT/'tests/ls-mx.cmd').read_text().splitlines()
    p = shell(''.join(f'/bin/ls.cod {args}\n' for args in commands))
    assert p.stdout == (ROOT/'tests/ls-mx.ref').read_bytes(), p.stdout[:250]
    assert b'list files tree' in shell('ls.cod -h\n').stdout
    p = shell('ls.cod -DF\necho.cod Привет\n', fail=True)
    assert b'illegal flag combination' in p.stdout and b'HALT 132' in p.stderr, p
    assert p.stdout.endswith('Привет\n'.encode()), p
    assert shell('mx.cod\n').stdout == b''
    p = shell('mx.cod missing\nmx.cod osFiles mxTEXT=/sys/os mxCPU=1\n', fail=True)
    assert b'missing.m (defErrors 143)' in p.stderr, p
    assert b'[1,IRT] "osFiles.m"' in p.stdout and b'osFiles.sym (defErrors 143)' in p.stderr, p
    print(f'Original ls.cod: {len(commands)} listings, help, HALT and mx.cod startup OK')


def compiler(work):
    image, saved = work/'source', work/'compiled'
    v = mkxd.Volume.blank(4, 'mx', 0)
    inputs = {p.name: p.read_bytes() for p in (ROOT/'tests/guest').glob('Load*')}
    inputs['sysref.m'] = (ROOT/'tests/guest/sysref.m').read_bytes()
    inputs['loadref.m'] = (ROOT/'tests/guest/loadref.m').read_bytes()
    inputs['ls.m'] = (ROOT.parent/'src/sys/util/major/ls.m').read_bytes()
    inputs['bad.m'] = b'MODULE bad;\r\nBEGIN unknown:=1 END bad.\r\n'
    v._extend_root([(name, v.store_file(data, 0, 0), mkxd.D_FILE)
                    for name, data in inputs.items()])
    v.save(image)
    original = image.read_bytes()
    commands = '''mount -rw /mnt xd2
cd /mnt
mx.cod LoadCount.d LoadCount LoadA.d LoadA LoadB.d LoadB loadref SYM=". /sym"
mx.cod sysref SYM=/sym
/mnt/sysref.cod
mx.cod bad
mx.cod ls SYM=/sym
mx.cod echo mxTEXT=/sys/util/major SYM=/sym
/mnt/echo.cod hello
'''
    p = shell(commands, '--device', f'xd2={image}', '--save-device', saved)
    events = [row[4:] for row in p.stdout.splitlines() if row.startswith(b'SYS ')]
    assert events == (ROOT/'tests/system.ref').read_bytes().splitlines(), p
    assert b'*** "bad"  errors: 1 ***' in p.stdout and b'unknown' in p.stdout, p
    assert b'"ls.cod" 853 words' in p.stdout and p.stdout.endswith(b'hello\n'), p
    assert image.read_bytes() == original
    disk = mkxd.Volume.load(saved)
    files = {name for name, _, _ in disk.read_dir(disk.inode(0))}
    assert {'LoadCount.sym', 'loadref.cod', 'ls.cod', 'ls.ref', 'echo.cod'} <= files
    assert not {'bad.cod', 'bad.ref'} & files
    mount = 'mount /mnt xd2\ncd /mnt\n'
    p = shell(mount + '/mnt/loadref.cod\n/mnt/loadref.cod\n/mnt/ls.cod -n1 /sys/os/osF*\n',
              '--device', f'xd2={saved}')
    events = b''.join(b'LOAD ' + line for line in (ROOT/'tests/loader.ref').read_bytes().splitlines(True))
    assert p.stdout.endswith(events*2 + b'/sys/os/\nosFileSystem.d\nosFileSystem.m\nosFiles.d\nosFiles.m\n'), p
    p = shell(mount + 'mx.cod ls SYM=/sym\n', '--device', f'xd2={image}', fail=True)
    assert b'read-only' in p.stderr, p
    print('MX: compile, diagnostics, saved XD, shared globals and task isolation OK')


def corpus():
    v = mkxd.Volume.load(XD)

    def paths(n, prefix):
        for name, sub, kind in v.read_dir(v.inode(n)):
            if name == '..':
                continue
            if kind & mkxd.D_DIR:
                yield from paths(sub, prefix + name + '/')
            elif name.endswith('.cod'):
                yield prefix + name

    names = sorted(paths(0, '/'))
    assert len(names) == 158
    # Compare root reports, not imported modules repeated in other graphs.
    commands = 'BIN=". /bin /sys /ipr /usr/bin"\n'
    commands += ''.join(f'echo BEGIN ; load {path}\n' for path in names)
    p = shell(commands, fail=True)
    groups = p.stdout.split(b'BEGIN\n')[1:]
    assert len(groups) == len(names)
    rejected = set()
    for path, group in zip(names, groups):
        if not group:
            rejected.add(path)
        else:
            assert group.startswith(f'{Path(path).stem} {path} code='.encode()), (path, group[:100])
    assert rejected == {'/bin/netKernel.cod', '/bin/pc.cod', '/sys/test/krest.cod',
                        *(f'/ipr/{x}.cod' for x in ('KTV480', 'KTVcm', 'LD', 'PRwsIO',
                                                   'SIOcm', 'SIOmBUS', 'SIOqBUS', 'TT2VT52'))}, rejected
    assert p.stderr.count(b'time conflict:') == len(rejected), p.stderr
    print('XD1: 158 code headers, 147 linked graphs, 11 dependency timestamp conflicts')


def exercise(work):
    echo = subprocess.check_output([BIN/'excat', XD, '/bin/echo.cod'])
    vol = mkxd.Volume.blank(4, 'extra', 0)

    def file(name, data):
        return name, vol.store_file(data, 0, 0), mkxd.D_FILE

    altered = bytearray(echo)
    # Change the literal compared to the character following a backslash.
    offset = altered.index(b'\x10n\xa4')
    altered[offset+1] = ord('x')
    bad = bytearray(echo)
    struct.pack_into('<I', bad, 16, 0xffffffff)
    # Replace echo's entry on the disposable volume with arithmetic probes.
    # NEQ, JF 1 skips an invalid opcode only for the expected result.
    arithmetic = bytearray(echo)
    probe = bytearray()
    for op, expected in [(b'\x8b', -3), (b'\xaf', 2), (b'\xe3\x01', -2),
                         (b'\xe3\x03', -1), (b'\xe3\x00', 0x1fffffff),
                         (b'\xe3\x02', 1)]:
        probe.extend(b'\x00\x07\x89\x03' + op + b'\x12' + struct.pack('<i', expected))
        probe.extend(b'\xa5\x1a\x01\xff')
    probe.append(0xca)
    assert len(probe) <= 24*4-4
    arithmetic[88:88+len(probe)] = probe
    trap = bytearray(echo)
    trap[88] = 0xff
    payload = bytes(range(256))*19 + b'last'
    header = bytes(4080) + struct.pack('<4I',len(payload),0x0302,0,0)
    vol._extend_root([file('archive',header+payload), file('short1',b'ab'), file('short2',b'ac'),
                      file('block1',b'q'*16386), file('block2',b'q'*16385+b'z'), file('pc',b'a\r\nb\rc\n'),
                      file('payload', b'mounted\n'), file('alt', altered), file('Пример.m', b'123'),
                      file('odd name>out', b'x'),
                      file('arith', arithmetic), file('bad', bad), file('trap', trap), file('short', echo[:-12])])
    image, saved, base = work/'extra', work/'saved', work/'root'
    vol.save(image)
    original = image.read_bytes()
    dev = ['--device', f'xd2={image}']
    mount = 'mount /mnt /dev/xd2\n'
    converted = work/'converted'
    p = shell('mou /mnt xd2\ntxc /mnt/pc /mnt/kr -Fp\n'
              'txc /mnt/kr /mnt/roundtrip -Tp\nunpkr /mnt/archive /mnt/extracted\n'
              'mou /mnt -r\n', *dev, '--save-device', converted)
    assert b'is released' in p.stdout and b'disk 2 [3]' in p.stdout, p
    for path, expected in [('kr',b'a\x1eb\x1ec\x1e'), ('roundtrip',b'a\r\nb\r\nc\r\n'),
                           ('extracted',payload)]:
        data = subprocess.check_output([BIN/'excat', converted, '/'+path])
        assert data == expected, (path,len(data),data[:20])
    assert image.read_bytes() == original
    assert shell('ascii -h\n').stdout == b'usage:\n  ascii [-tre]\n'
    table = shell('ascii -t\n').stdout
    assert b'000c:   ^@ ^A ^B' in table and b'360c:' in table
    same = shell(mount+'diff /mnt/payload /mnt\n', *dev).stdout
    assert same.count(b'/mnt/payload') == 2 and b'differences' not in same, same
    for left, right in [('short1','short2'), ('block1','block2')]:
        compared = shell(mount+f'diff /mnt/{left} /mnt/{right}\n', *dev).stdout
        assert compared.endswith(b'1 differences\n') and b' # ' in compared, compared
    dump = shell(mount+'diff /mnt/payload ofs=2\n', *dev).stdout
    assert b'00002: 75 6E 74 65 64 0A' in dump, dump
    date = shell('dt 29/02/2000,13:14.15\ndt\ndt 29/02/2001\n').stdout
    assert date.count(b'Tue  Feb 29  13:14.') == 2 and b'illegal time/date' in date, date
    assert b'dt v1.6.0' in shell('dt -#\n').stdout
    shell(mount+'{=echo /mnt/arith} echo\n', *dev)
    assert b'load codes utility' in shell('load -h\n').stdout
    loaded = shell('load /bin/echo.cod /bin/ls.cod\n').stdout
    assert loaded.startswith(b'echo /bin/echo.cod code=') and b'ls /bin/ls.cod code=' in loaded
    loaded = shell(mount+'load echo ALIAS="=echo /mnt/alt"\n', *dev)
    assert b'echo /mnt/alt code=24' in loaded.stdout, loaded
    assert b'TASK 999999' in shell('load echo FATHER=999999\n', fail=True).stderr
    hits = shell(mount+'find /mnt/Пр*.m\nfind /mnt/odd* -v cmd="echo [%s] %s"\n', *dev)
    assert hits.stdout.endswith('/mnt/Пример.m\n[/mnt/odd name>out] /mnt/odd name>out\n'.encode()), hits
    assert shell(mount+'find /mnt/SYSTEM.BOOT -f\n', *dev).stdout.endswith(b'/mnt/SYSTEM.BOOT\n')
    assert b'SYSTEM.BOOT' not in shell(mount+'find /mnt/SYSTEM.BOOT -y\n', *dev).stdout
    assert shell('find /sys//osFiles.m\n').stdout == b'/sys/os/osFiles.m\n'
    assert shell('find /sys/os/osFiles.m -f\nfind /sys/os -d\n').stdout == b''
    assert shell('find /sys/os/osFiles.m before=01/01/2000\n').stdout == b'/sys/os/osFiles.m\n'
    assert shell('find /sys/os/osFiles.m after=01/01/2000\n').stdout == b''
    assert b'illegal time' in shell('find /sys/os after=bad\n', fail=True).stdout
    assert b'without redirection' in shell('find /sys/os -v cmd="echo %s >out"\n', fail=True).stderr
    print('Translated ascii, mou, txc, unpkr, dt, diff, find and load on disposable XD OK')
    p = shell(mount+'ls.cod -nf /mnt/Пр*.m\nunmount /mnt\n', *dev)
    assert '/mnt/Пример.m\n'.encode() in p.stdout, p
    p = shell(mount+'cat /mnt/payload\ncd /mnt\npwd\ncd ..\nunmount /mnt\npwd\n', *dev)
    assert p.stdout.endswith(b'mounted\n/mnt\n/\n'), p
    p = shell(mount+'cd /mnt\nunmount /mnt\ncd /\necho bad >/mnt/no\nunmount /mnt\ncat /mnt/payload\n',
              *dev, fail=True)
    assert all(x in p.stderr for x in (b'130', b'read-only', b'143')), p
    assert b'137' in shell(mount, *dev, '--as', 'guest', fail=True).stderr
    assert b'143' in shell('mount /mnt /tmp/other\n', *dev, fail=True).stderr
    p = shell('', *dev, '--save-device', saved, '--save-as', saved, fail=True)
    assert b'Duplicate destination' in p.stderr and not saved.exists()
    assert b'disk usage utility' in shell('du -h\n').stdout
    assert b'143' in shell('du /missing\n', fail=True).stderr
    commands = '''mount -rw /mnt xd2
du /mnt
echo written >/mnt/new
cp /mnt/payload /copied
cp /copied /mnt/copy
unmount /mnt
mount /mnt xd2
cat /mnt/new /mnt/copy
cd /mnt
du
cd /
unmount /mnt
'''
    p = shell(commands, *dev, '--save-device', saved, '--save-as', base)
    assert b'written\nmounted\n' in p.stdout, p
    stats = re.findall(rb'free: +([0-9,]+)K', p.stdout)
    assert [int(n.replace(b',',b'')) for n in stats] == [
        disk.blocks_free()*4 for disk in (vol, mkxd.Volume.load(saved))], p.stdout
    assert shell('cat /new /copy\n', disk=saved).stdout == b'written\nmounted\n'
    assert shell('cat /copied\n', disk=base).stdout == b'mounted\n'
    assert image.read_bytes() == original
    p = shell('mount /mnt xd0\nls -1 /mnt\nunmount /mnt\n', '--device', f'xd0={BOOT}')
    assert b'profile.@' in p.stdout, p
    p = shell("echo.cod 'abc\\ndef'\n", '--as', 'sys')
    expected = (ROOT/'tests/programs.ref').read_bytes().splitlines()[-4:-2]
    assert p.stdout.splitlines() == expected == [b'abc', b'def']
    p = shell(mount+r"""{=echo /mnt/alt} load echo
unmount /mnt
{+echo} echo 'a\xb'
{-echo} echo 'a\xb'
""", *dev)
    assert b'echo /mnt/alt code=24' in p.stdout and p.stdout.endswith(b'a\r\nb\na\\xb\n'), p
    p = shell(mount+'''{=echo /mnt/bad} echo
{=echo /mnt/short} echo
{=echo /bin/ls.cod} echo
{+echo} echo
{-echo +echo} echo
{=echo /mnt/trap} echo & wait
his $SON
echo recovered
''', *dev, fail=True)
    for row in [b'invalid .cod size', b'invalid .cod name', b'invalid .cod import',
                b'module not loaded', b'duplicate alias', b'unsupported opcode']:
        assert row in p.stderr, (row,p.stderr)
    assert b'PC=4' in p.stdout and b'failed' in p.stdout and p.stdout.endswith(b'recovered\n'), p
    p = shell('echo.cod async & ps -l $SON ; wait ; his $SON\nps -usr -mem -tty -all\n')
    for row in [b'echo.cod ready', b'parent=1', b'echo.cod done', b'user=su', b'group=root',
                b'tty=-', b'stack=524288', b'elapsed=', b'async\n']:
        assert row in p.stdout, (row,p.stdout)
    print('Volumes, cross-volume copy, bytecode, aliases, traps and task diagnostics OK')


def format_errors(work):
    seed = work/'formatseed'
    mkxd.Volume.blank(4, 'test', 0).save(seed)
    before = seed.read_bytes()
    dev = ('--device', f'xd2={seed}')
    assert b'--save-device' in shell('mkfs xd2\n', *dev, fail=True).stderr
    for i, (command, options, code) in enumerate([
        ('mkfs xd2', ('--as','guest'), 137),
        ('mount /mnt xd2\nmkfs xd2', (), 130),
        ('mkfs xd2 fs=9', (), 164),
        ('mkfs /', (), 143),
    ]):
        out = work/f'format-error-{i}'
        p = shell(command+'\n', *dev, '--save-device', out, *options, fail=True)
        assert f'defErrors {code}'.encode() in p.stderr, p
        assert not out.exists() or out.read_bytes() == before
    assert seed.read_bytes() == before
    print('mkfs device access, mounted volume, filesystem type and root guards OK')


def remove_tree(work):
    seed, saved = work/'rmseed', work/'rmsaved'
    mkxd.Volume.blank(4, 'test', 0).save(seed)
    original = seed.read_bytes()
    long_name = 'a'*32
    p = shell(f"""mkdir tmp
echo stay >a
echo long >{long_name}
echo first >tmp/a
echo second >tmp/b
rm.mx a & wait
rm.mx a after=01/01/2030 -q
rm.mx {long_name} -q
rm.mx tmp/a -q
rm.mx tmp -qd
ls -1 tmp
rm.mx tmp/* -q
rm.mx tmp -qd
ls -1 /
""", '--save-as', saved, disk=seed)
    assert b'independent run mode' in p.stdout and b'tmp/\nb\n' in p.stdout, p
    assert p.stdout.endswith(b'/\na\n') and seed.read_bytes() == original, p
    assert shell('ls -1 /\n', disk=saved).stdout == b'/\na\n'
    assert b'remove files tree' in shell('rm.mx -h\n', disk=seed).stdout
    p = shell('rm.mx -q a after=bad\n', fail=True, disk=saved)
    assert b'illegal time' in p.stdout and b'132' in p.stderr, p
    print('rm.mx filters, background guard, directory removal and reload OK')


def spooler(work):
    seed, saved = work/'spoolseed', work/'spoolsaved'
    mkxd.Volume.blank(4, 'test', 0).save(seed)
    before = seed.read_bytes()
    p = shell('dt 29/02/2000,13:14.15\ntmspo clock\nps -l $SON\nkill $SON\necho done\n',
              '--save-as', saved, disk=seed)
    assert b'tmspo timer' in p.stdout and p.stdout.endswith(b'done\n'), p
    assert seed.read_bytes() == before
    v = mkxd.Volume.load(saved)
    [(number, flags)] = [(n, k) for name, n, k in v.read_dir(v.inode(0)) if name == 'clock']
    assert flags & mkxd.D_HIDDEN
    stamp, = struct.unpack('<I', v.read_file(v.inode(number)))
    assert 0 <= stamp - 0x1aa34827 < 5, stamp
    p = shell('tmspo clock\ndt\necho resumed\n', '--save-as', work/'resume', disk=saved)
    assert b'Tue  Feb 29  13:14.' in p.stdout and p.stdout.endswith(b'resumed\n'), p
    shell('tmspo clock & echo done\n', '--save-as', work/'async', disk=saved)
    p = shell('echo x >short\ntmspo short\n', '--save-as', work/'short', disk=seed, fail=True)
    assert b'163' in p.stderr, p
    print('tmspo clock file, detach, kill, session shutdown and short read OK')


with TemporaryDirectory(dir=BIN) as tmp:
    format_errors(Path(tmp))
    remove_tree(Path(tmp))
    spooler(Path(tmp))
    exercise(Path(tmp))
    compiler(Path(tmp))
guest_commands()
corpus()
