"""Check a native command against mkxd and a disposable volume."""
from hashlib import sha256
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT.parents[1] / 'tools'))
import mkxd

BIN = Path(sys.argv[1]).resolve()
DISK = ROOT.parent / 'xd/xd1.dsk'


def command(name, image, *paths, error=None):
    p = subprocess.run([BIN / name, image, *paths], capture_output=True, timeout=30)
    if error is None:
        assert p.returncode == 0 and not p.stderr, p.stderr
    else:
        assert p.returncode == 1 and f'defErrors {error})'.encode() in p.stderr, p.stderr
    return p.stdout


def cat(image, *paths, error=None):
    return command('excat', image, *paths, error=error)


def probe_task(name, image, ref):
    probe = subprocess.run([BIN / name, image], input=(ROOT / 'tests' / ref).read_bytes(),
                           stderr=subprocess.PIPE, timeout=15)
    if probe.returncode or (probe.stderr and b'\n0 unfreed memory blocks :' not in probe.stderr):
        raise AssertionError(probe.stderr.decode(errors='replace'))


def directories(image):
    v = mkxd.Volume.blank(4, 'dirs', 0)
    entries = []
    for name, value in [('left', 1), ('right', 2), ('locked', 3)]:
        number = v.alloc_inode()
        child = v.store_file(bytes([value]), 0, 0)
        v.write_dir(number, [('..', 0, mkxd.D_DIR | mkxd.D_HIDDEN),
                             ('public' if value == 3 else 'item', child, mkxd.D_FILE)], 0, 0)
        if value == 3:
            v._wr(v._inode_off(number)+52, 0x07030440)
        entries.append((name, number, mkxd.D_DIR))
    for name, mask in [('private', 0x440), ('group', 0x404)]:
        number = v.store_file(b'x', 0, 0)
        v._wr(v._inode_off(number)+52, 0x07030000 | mask)
        entries.append((name, number, mkxd.D_FILE))
    v._extend_root(entries)
    v.save(image)
    probe_task('testdirs', image, 'users.ref')
    assert command('exls', image, '-D') == b'/\nright/\nlocked/\nleft/\n'
    assert command('exls', image, '-Fr') == b'/\ngroup\nprivate\n'
    assert b'SYSTEM.BOOT\n' in command('exls', image, '-a')
    assert b'--rwx-wx-wx\t7\t3\t1\tprivate\n' in command('exls', image, '-l')
    assert cat(image, 'left/../right/item') == b'\x02'


def synthetic(image):
    v = mkxd.Volume.blank(6, 'probe', 0)
    block = mkxd.BLOCK
    source = (ROOT / 'tests/guest/LoadCount.m').read_bytes()
    payload = bytes(range(256)) * 16384
    number = v.store_file(payload, 0, 0)
    index, tail = v.alloc_block(), v.alloc_block()
    v._wr(v._inode_off(number) + 4, index)
    v._wr(v._inode_off(number) + 40, len(payload) + 3)
    v._wr(index*block, tail)
    v.data[tail*block:tail*block+3] = b'end'
    bad = v.store_file(b'x' * (block+1), 0, 0)
    v._wr(v._inode_off(bad) + 4, v.b_no)
    entries = [('large', number), ('broken', bad), ('LoadCount.m', v.store_file(source, 0, 0)),
               ('Пример', v.store_file(b'abc', 0, 0)), ('empty', v.store_file(b'', 0, 0))]
    v._extend_root([(name, n, mkxd.D_FILE) for name, n in entries])
    v.save(image)
    probe_task('testfiles', image, 'files.ref')
    assert cat(image, '/Пример', '/empty', '/large', '/LoadCount.m') == b'abc'+payload+b'end'+source
    assert cat(image, '/broken', error=164) == b'x'*block


def reference(volume, path):
    node = volume.inode(0)
    for part in path.strip('/').split('/'):
        number = next(n for name, n, _ in volume.read_dir(node) if name == part)
        node = volume.inode(number)
    return volume.read_file(node)


with TemporaryDirectory(dir=BIN) as work:
    directories(Path(work) / 'dirs.dsk')
    synthetic(Path(work) / 'scratch.dsk')
before = sha256(DISK.read_bytes()).digest()
paths = ['/sys/pure/ASCII.d', '/SYSTEM.BOOT', '/sys/os/osFiles.m']
v = mkxd.Volume(bytearray(DISK.read_bytes()))
for path, code in [('/missing', 143), ('/sys', 160), ('/sys/../x', 143),
                   ('/dev/xd1', 133), ('/SYSTEM.BOOT/x', 162)]:
    assert cat(DISK, path, error=code) == b''
assert cat(DISK, *paths) == b''.join(reference(v, path) for path in paths)
assert command('exls', DISK, '-1', '/', '/sys/os/') == (ROOT / 'tests/ls.ref').read_bytes()
assert b'\tsys\troot\t' in command('exls', DISK, '-u', '/')
assert cat(DISK, '--as', 'guest', paths[0], error=137) == b''
assert cat(DISK, '--as', 'sys', paths[0]) == reference(v, paths[0])
assert command('exls', DISK, '--as', 'guest', '/sys', error=137) == b''
assert before == sha256(DISK.read_bytes()).digest()
print('excat: XD1, concatenation, KOI8-R, 4 MiB boundary and errors OK')
