"""Compare the Pascal reader with the independent XD inventory and synthetic images."""
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT.parents[1] / 'tools'))
import mkxd

BUILD = ROOT / 'build'
DISK = ROOT.parent / 'xd/xd1.dsk'


def run(image, *args, fail=False):
    p = subprocess.run([BUILD / 'xdread', image, *args], capture_output=True, timeout=10)
    if p.returncode != int(fail) or (fail and not p.stderr.startswith(b'xdread: ')):
        raise AssertionError((args, p.returncode, p.stderr[:200]))
    return p.stdout


def verify_volume(work):
    ref = json.loads((BUILD / 'xd1.json').read_text())
    entries = ref['entries']
    assert run(DISK, 'info') == b'Label: sys\nBlocks: 5210\nInodes: 5184\n'
    rows = run(DISK, 'tree').decode().splitlines()
    found = {}
    for row in rows:
        kind, size, path = row.split('\t')
        found['/' + path] = (kind, size)
    assert len(rows) == len(found) and found.keys() == entries.keys()
    count = total = 0
    target = work / 'file'
    for name, item in entries.items():
        assert found[name] == (item['type'][0].upper(), str(item.get('size', '-'))), name
        if item['type'] == 'file':
            run(DISK, 'extract', name, target)
            data = target.read_bytes()
            assert len(data) == item['size'] and sha256(data).hexdigest() == item['sha256'], name
            target.unlink()
            count += 1
            total += len(data)
    assert count == 1030 and len(found) == 1115
    print(f'XD1: {len(found)} entries, {count} files, {total} bytes verified')
    assert 'D\t-\tos' in run(DISK, 'ls', '/sys').decode().splitlines()
    raw = run(DISK, 'cat', '/sys/pure/ASCII.d')
    assert sha256(raw).hexdigest() == entries['/sys/pure/ASCII.d']['sha256']
    assert run(DISK, 'text', '/sys/pure/ASCII.d') == raw.replace(b'\x1e', b'\n').decode('koi8-r').encode()
    for path in ('/dev/xd1', '/sys', '/sys/../etc', '/missing', '/SYSTEM.BOOT/.'):
        run(DISK, 'cat', path, fail=True)
    run(DISK, 'ls', '/SYSTEM.BOOT', fail=True)
    target.write_bytes(b'keep')
    run(DISK, 'extract', '/SYSTEM.BOOT', target, fail=True)
    assert target.read_bytes() == b'keep'
    assert sha256(DISK.read_bytes()).hexdigest() == ref['disks'][DISK.name]


def verify_synthetic(work):
    image = work / 'test.dsk'
    v = mkxd.Volume.blank(6, 'probe', 0)
    block = mkxd.BLOCK
    payload = bytes(range(256)) * 16384
    number = v.store_file(payload, 0, 0)
    # Extend the 4 MiB file beyond the builder's single-index limit.
    index, tail = v.alloc_block(), v.alloc_block()
    v._wr(v._inode_off(number) + 4, index)
    v._wr(v._inode_off(number) + 40, len(payload) + 3)
    v._wr(index*block, tail)
    v.data[tail*block:tail*block+3] = b'end'
    v._extend_root([('Пример', number, mkxd.D_FILE)])
    v.save(image)
    assert run(image, 'cat', '/Пример') == payload + b'end'
    assert 'Пример' in run(image, 'tree').decode()
    image.write_bytes(v.data[:-1])
    run(image, 'tree', fail=True)
    root = v.inode(0).ref[0]*block
    mutations = [
        (v.bset_off, v._rd(v.bset_off) | 1), # metadata marked free
        (v.iset_off, v._rd(v.iset_off) | 2), # reserved inode marked free
        (block+24, 0),                       # signature
        (block+16, -1),                      # inode table
        (root+3*64+48, v.i_no),              # invalid inode
        (root+3*64+48, v.i_no-1),            # unallocated inode
        (v._inode_off(number)+40, -1),       # invalid EOF
        (v._inode_off(number), 1),           # metadata as index
        (index*block, v.b_no),               # out-of-range data
        (index*block, v.b_no-1),             # unallocated data
    ]
    for pos, bad in mutations:
        old = v._rd(pos)
        v._wr(pos, bad)
        v.save(image)
        run(image, 'extract', '/Пример', work / 'bad', fail=True)
        assert not (work / 'bad').exists()
        v._wr(pos, old)
    v._extend_root([('cycle', 0, mkxd.D_DIR)])
    v.save(image)
    run(image, 'tree', fail=True)
    print('XD synthetic: second index, KOI8-R, malformed image checks OK')


if __name__ == '__main__':
    with TemporaryDirectory(dir=BUILD) as directory:
        verify_synthetic(Path(directory))
        verify_volume(Path(directory))
