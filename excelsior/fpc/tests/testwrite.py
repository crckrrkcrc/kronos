"""Write only fresh copies. Verify bytes, maps, permissions and failed transactions."""
from pathlib import Path
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT.parents[1] / 'tools'))
import mkxd

BIN = Path(sys.argv[1]).resolve()
SHELL = BIN / 'exshell'


def shell(image, commands, dest=None, error=None, user=None):
    argv = [SHELL, image]
    if dest:
        argv.extend(['--save-as', dest])
    if user:
        argv.extend(['--as', user])
    original = image.read_bytes()
    p = subprocess.run(argv, input=commands.encode(), capture_output=True, timeout=30)
    assert image.read_bytes() == original
    if error is None:
        assert p.returncode == 0 and not p.stderr, (commands, p.stderr)
    else:
        assert p.returncode == 1 and error in p.stderr, (commands, p.stderr)
    return p.stdout


def node(v, *parts):
    n = 0
    for part in parts:
        n = next(i for name, i, _ in v.read_dir(v.inode(n)) if name == part)
    return n


def exercise(work):
    seed, saved, final = (work / name for name in ['seed', 'saved', 'final'])
    v = mkxd.Volume.blank(4, 'write', 0)
    payload = bytes(range(256)) * 200
    v._extend_root([('sample', v.store_file(payload, 0, 0), mkxd.D_FILE),
                    ('zero', v.store_file(b'', 0, 0), mkxd.D_FILE)])
    v.save(seed)
    programs = work / 'programs'
    output = shell(seed, "cat -h\necho 'abc\\ndef'\nmkdir one two\n", programs)
    assert output.endswith(b'abc\r\ndef\n')
    dirs = sorted(shell(programs, 'ls -1D\n').splitlines()[1:])
    assert dirs == [b'one/', b'two/'], dirs
    rows = output.replace(b'\r\n', b'\n') + b'\n'.join(dirs) + b'\n'
    assert rows == (ROOT / 'tests/programs.ref').read_bytes(), rows
    assert shell(programs, 'mkdir one three\npwd\n', work / 'aborted',
                 b'make directory "one"') == b'/\n'
    assert not (work / 'aborted').exists()
    assert shell(seed, "echo 'Привет'\necho\necho 'x\\'\n") == 'Привет\n\nx\\\n'.encode()
    free = (v.blocks_free(), v.inodes_free())
    assert shell(seed, """mkdir a
mkdir b
cd a
cp ../sample old
mv old Пример
cat Пример
cd ..
mv a b
cp zero b/a
mv b/a/zero /empty
""", saved) == payload
    v = mkxd.Volume.load(saved)
    directory = node(v, 'b', 'a')
    assert node(v, 'b', 'a', '..') == node(v, 'b')
    assert directory != node(v, 'b')
    item = v.inode(node(v, 'b', 'a', 'Пример'))
    assert item.is_long() and v.read_file(item) == payload
    assert v.inode(node(v, 'empty')).eof == 0
    assert shell(saved, 'cat /b/a/Пример\nrm /b/a/Пример\nrm empty\nrm b/a\nrm b\n', final) == payload
    v = mkxd.Volume.load(final)
    assert (v.blocks_free(), v.inodes_free()) == free
    assert shell(final, 'ls\n') == b'/\nzero\nsample\n'
    shell(seed, 'mkdir deny\n', error=b'2147484673')
    existing = saved.read_bytes()
    shell(seed, 'mkdir deny\n', saved, b'Destination exists')
    assert saved.read_bytes() == existing
    shell(seed, 'mkdir deny\n', seed, b'Destination exists')
    bad = work / 'failed'
    for cmd, reason in [('cp sample zero', b'141'), ('mv a b/a/loop', b'143'),
                        ('mv b b/a/loop', b'132'), ('rm b', b'130'),
                        ('cd b/a\nrm /b', b'130'), ('rm SYSTEM.BOOT', b'137'),
                        ('mkdir bad:name', b'131'), ('mkdir ' + 'a'*33, b'131'),
                        ('mkdir 🐉', b'131'), ('cp b file', b'160')]:
        shell(saved, 'mkdir first\n' + cmd + '\n', bad, reason)
        assert not bad.exists()
    assert shell(saved, 'rm b\ncat b/a/Пример\n', bad, b'130') == payload
    assert not bad.exists()
    # Grow beyond one directory block and shrink back, including an exact 32-byte name.
    names = ['x'*32] + [f'n{i}' for i in range(62)]
    shell(seed, ''.join('cp zero ' + name + '\n' for name in names), work / 'grow')
    grown = mkxd.Volume.load(work / 'grow')
    assert grown.inode(0).eof == (5+len(names))*64
    shell(work / 'grow', ''.join('rm ' + name + '\n' for name in names), work / 'shrink')
    shrunk = mkxd.Volume.load(work / 'shrink')
    assert (shrunk.blocks_free(), shrunk.inodes_free()) == free

    full = mkxd.Volume.blank(4, 'full', 0)
    full._extend_root([('large', full.store_file(b'Z' * (600*4096), 0, 0), mkxd.D_FILE)])
    full.save(work / 'full')
    assert shell(work / 'full', 'cp large duplicate\nls\n', bad, b'167') == b'/\nlarge\n'
    assert not bad.exists()
    assert shell(work / 'full', 'echo keep >target\ncp.mx -qvr large target\ncat target\nls\n', bad, b'167').startswith(b'keep\n')
    assert not bad.exists()
    # A full inode bitmap must also leave the current image untouched.
    full.data[full.iset_off:full.iset_off+full.iset_words*4] = bytes(full.iset_words*4)
    full.save(work / 'nofiles')
    shell(work / 'nofiles', 'mkdir blocked\n', bad, b'168')
    assert not bad.exists()

    # Exercise a second indirect block on both allocation and release.
    long = mkxd.Volume.blank(10, 'big', 0)
    payload = bytes(range(256)) * 16384
    number = long.store_file(payload, 0, 0)
    index, tail = long.alloc_block(), long.alloc_block()
    long._wr(long._inode_off(number) + 4, index)
    long._wr(long._inode_off(number) + 40, len(payload) + 3)
    long._wr(index * mkxd.BLOCK, tail)
    long.data[tail * mkxd.BLOCK:tail * mkxd.BLOCK+3] = b'end'
    long._extend_root([('original', number, mkxd.D_FILE)])
    long.save(work / 'long')
    shell(work / 'long', 'cp original copy\nrm original\n', work / 'replacement')
    assert shell(work / 'replacement', 'cat copy\n') == payload + b'end'
    assert mkxd.Volume.load(work / 'replacement').blocks_free() == long.blocks_free()

    disk = ROOT.parent / 'xd/xd1.dsk'
    # guest can read /sym but lacks the write bit there.
    shell(disk, 'cd /sym\nmkdir denied\n', bad, b'137', 'guest')
    assert not bad.exists()
    shell(disk, 'mkdir /sys/denied\n', bad, b'137', 'guest')
    assert not bad.exists()
    shell(disk, 'mkdir /scratch\ncp /sys/pure/ASCII.d /scratch\n', work / 'copy', user='sys')
    copy = mkxd.Volume.load(work / 'copy')
    assert copy.inode(node(copy, 'scratch')).pro == 0x02000FA0
    assert shell(work / 'copy', 'cat /scratch/ASCII.d\n') == shell(disk, 'cat /sys/pure/ASCII.d\n')


def link_commands(work):
    seed, linked, saved = (work / name for name in ('links', 'linked', 'moved'))
    mkxd.Volume.blank(4, 'links', 0).save(seed)
    captured = work / 'captured'
    shell(seed, """mkdir src dst
echo test >src/test.m
ln -q '(src)$0/*$1.m' 'dst/$0-$1.pas'
""", captured)
    v = mkxd.Volume.load(captured)
    assert node(v, 'src', 'test.m') == node(v, 'dst', 'src-test.pas')
    out = shell(seed, """mkdir src dst src/sub dst/sub
echo hello >src/sub/a
ln -q src//* dst/$@/$.
ln -qx src/sub/a dst/sub/a
ln -q src/sub/a secret +H
echo changed >dst/sub/a
chmode -q secret pro=--rw-r-----
cat src/sub/a
mknode pointer mou0 pro=--rw-r-----
""", linked)
    assert b'--rw-r-----' in out and out.endswith(b'changed\n'), out
    v = mkxd.Volume.load(linked)
    number = node(v, 'src', 'sub', 'a')
    assert node(v, 'dst', 'sub', 'a') == node(v, 'secret') == number
    assert v.inode(number).links == 3 and v.inode(number).pro == 0xFB9
    flags = {name: k for name, _, k in v.read_dir(v.inode(0))}
    assert flags['secret'] & mkxd.D_HIDDEN and flags['pointer'] == mkxd.D_ESC
    device = node(v, 'pointer')
    start = v._inode_off(device)
    assert v.data[start:start+32] == b'mou0'+bytes(28)
    inode = v.inode(device)
    assert (inode.mode, inode.links, inode.eof, inode.pro) == (8, 1, 0, 0xFB9)
    shell(linked, """rm secret
mv.mx -q dst/sub/a dst/b
mv.mx -qd src/sub dst/new
rm.mx -qz pointer
""", saved)
    v = mkxd.Volume.load(saved)
    assert node(v, 'dst', 'b') == node(v, 'dst', 'new', 'a') == number
    assert node(v, 'dst', 'new', '..') == node(v, 'dst')
    assert v.inode(number).links == 2
    assert shell(saved, 'cat dst/b dst/new/a\n') == b'changed\nchanged\n'
    assert 'pointer' not in [n for n, _, _ in v.read_dir(v.inode(0))]
    # Original ln exits via HALT without a status. mv reports a failed
    # relink, then requests restoration of the original name.
    collision = work / 'collision'
    p = subprocess.run([SHELL, saved, '--save-as', collision],
                       input=b'echo keep >other\nmv.mx -q dst/b other\nln -q dst/b other\n',
                       capture_output=True, timeout=15)
    assert p.returncode == 0 and p.stderr.count(b'defErrors 141') == 2, p
    assert shell(collision, 'cat dst/b other\n') == b'changed\nkeep\n'
    assert mkxd.Volume.load(collision).inode(number).links == 2
    disk = ROOT.parent / 'xd/xd1.dsk'
    dest, extra = work/'cross', work/'aux'
    p = subprocess.run([SHELL, disk, '--save-as', dest, '--device', f'xd2={seed}',
                        '--save-device', extra], capture_output=True, timeout=20,
                       input=b'echo x >sample\nmount -rw /mnt xd2\nln -q sample /mnt/link\n'
                             b'mv.mx -q sample /mnt/moved\nchmode -q sample owner=sys\n')
    assert p.returncode == 0 and p.stderr.count(b'defErrors 161') == 2, p
    assert extra.read_bytes() == seed.read_bytes()
    v = mkxd.Volume.load(dest)
    assert v.inode(node(v, 'sample')).pro == 0x02000FA0
    assert shell(dest, 'cat sample\n') == b'x\n'
    shell(dest, 'chmode -q /sym/ASCII.sym a-r\n', work/'denied-mode', b'137', 'guest')
    print('XD hard links, atomic moves, access masks, owner and device inodes OK')


def media_copy(work, seed, data):
    blank = work/'blank'
    blank.write_bytes(bytes(81920))
    parts = [work/'part0', work/'part1']
    def run(cmd, images, outputs=(), dest=None, error=None):
        args = [SHELL, seed]
        for i, image in enumerate(images):
            args.extend(['--media', f'fd{i}={image}'])
            if outputs:
                args.extend(['--save-device', outputs[i]])
        if dest:
            args.extend(['--save-as', dest])
        p = subprocess.run(args, input=cmd.encode(), capture_output=True, timeout=15)
        if error:
            assert p.returncode == 1 and error in p.stderr, p.stderr
            assert not any(out.exists() for out in outputs)
            assert not dest or not dest.exists()
        else:
            assert p.returncode == 0 and not p.stderr, p.stderr
        return p.stdout

    run('cp.mx -Rv source /dev/fd0,/dev/fd1\n', [blank,blank], parts)
    assert blank.read_bytes() == bytes(81920)
    for i, part in enumerate(parts):
        start = i*(81920-4096)
        chunk = data[start:start+81920-4096]
        raw = part.read_bytes()
        assert raw[2048:2056] == b'cpRv0.0\0' and raw[2056:2063] == b'source\0'
        assert struct.unpack_from('<4I', raw, 2088) == (i, start, len(chunk), len(data))
        assert raw[4096:4096+len(chunk)] == chunk
    restored = work/'restored'
    run('cp.mx -Rv /dev/fd0,/dev/fd1 result\n', parts, dest=restored)
    assert shell(restored,'cat result\n') == data
    unchanged = run('cp.mx -R source /dev/fd0\ncp.mx -z /dev/fd0 check\ncat check\n',
                    [blank], [work/'incomplete'], work/'short-set', error=b'167')
    assert unchanged == blank.read_bytes()
    run('cp.mx -R /dev/fd0 result\n', [parts[0]], dest=work/'short-read', error=b'defErrors')
    run('cp.mx -R /dev/fd0,/dev/fd1 bad\n', parts[::-1], dest=work/'badorder',error=b'132')
    run('cp.mx -R source /dev/fd0\n', [blank],error=b'read-only')
    run('cp.mx -R /dev/fd0 result\n', [blank], dest=work/'badheader',error=b'164')
    raw = work/'raw'
    run('cp.mx -zv source /dev/fd0\n', [work/'rawblank'], [raw])
    assert raw.read_bytes() == data
    assert run('cp.mx -zv /dev/fd0 result\ncat result\n', [raw],dest=work/'rawrestore') == data
    print('cp.mx: cpRv0.0 multivolume roundtrip, invalid media and raw copies OK')


def copy_commands(work):
    seed, saved, revised = (work / name for name in ('copyseed', 'copies', 'revised'))
    v = mkxd.Volume.blank(4, 'cp', 0)
    data = bytes(range(256)) * 513
    n = v.store_file(data, 123, 456)
    v._extend_root([('source', n, mkxd.D_FILE), ('empty', v.store_file(b'', 0, 0), mkxd.D_FILE)])
    v.save(seed)
    shell(seed, """mkdir src src/sub
echo content >src/sub/test.m
cp.mx -qdv 'src//*$1.m' 'dst/$@/$1.pas'
cp.mx -qvd source empty archive
cp.mx -qv source visible +H
echo old >other
ln -q other alias
cp.mx -qv source other
""", saved)
    assert shell(saved, 'cat dst/sub/test.pas alias other archive/source archive/empty\n') == b'content\nold\n'+data*2
    v = mkxd.Volume.load(saved)
    assert node(v, 'alias') != node(v, 'other')
    assert v.inode(node(v, 'alias')).links == 1
    assert any(k & mkxd.D_HIDDEN for name, _, k in v.read_dir(v.inode(0)) if name == 'visible')
    a = v.inode(node(v, 'archive', 'source'))
    assert (a.ctime, a.wtime, a.eof) == (123, 456, len(data))
    shell(saved, """ln -q alias second
cp.mx -qcv source alias
cp.mx -qrx empty other
cp.mx -qo source absent
cp.mx -qb empty archive/empty
cp.mx -qvWC source new
cp.mx -qrv visible moved
""", revised)
    assert shell(revised, 'cat second other moved\n') == data*3
    v = mkxd.Volume.load(revised)
    assert node(v, 'alias') == node(v, 'second')
    assert v.inode(node(v, 'alias')).links == 2
    assert v.inode(node(v, 'new')).wtime != 456
    names = {name for name, _, _ in v.read_dir(v.inode(0))}
    assert 'empty' in names and not {'absent','visible'} & names
    assert shell(revised, 'cp.mx -qm alias second\ncat alias\n', work/'badcopy', b'132') == data
    rights = work/'rights'
    shell(seed, '''chmode -q source pro=--rw-r-----
cp.mx -qUv source retained
cp.mx -qA empty retained
cp.mx -qB source empty
cp.mx -q source filtered after=01/01/99,00:00
''', rights)
    v = mkxd.Volume.load(rights)
    assert v.inode(node(v, 'retained')).pro == v.inode(n).pro == 0xFB9
    assert shell(rights,'cat retained empty\n') == data
    assert 'filtered' not in {name for name, _, _ in v.read_dir(v.inode(0))}
    shell(seed, 'cp.mx -qox empty other\n', None, b'invalid flag')
    (work/'rawblank').write_bytes(bytes(len(data)))
    media_copy(work,seed,data)
    disk = ROOT.parent / 'xd/xd1.dsk'
    extra = work/'copyextra'
    p = subprocess.run([SHELL, disk, '--save-as', work/'copyroot', '--device', f'xd2={seed}',
                        '--save-device', extra], capture_output=True, timeout=30,
                       input=b'mount -rw /mnt xd2\ncp.mx -qv /mnt/source test\n'
                             b'cp.mx -qvr test /mnt/result owner=sys\ncat /mnt/result\n')
    assert p.returncode == 0 and not p.stderr and p.stdout.endswith(data), (p.stderr,p.stdout[:100])
    v = mkxd.Volume.load(extra)
    assert v.inode(node(v,'result')).pro == 0x02000FA0
    assert v.inode(node(v,'result')).wtime == 456
    print('cp.mx: verified tree copies, timestamps, links, filters, move and mounted XD OK')


with TemporaryDirectory(dir=BIN) as tmp:
    copy_commands(Path(tmp))
    link_commands(Path(tmp))
    exercise(Path(tmp))
print('XD writes: remount, maps, rollback, no overwrite, disk full and permissions OK')
