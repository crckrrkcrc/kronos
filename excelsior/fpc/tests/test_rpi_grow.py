"""Verify XD1 bitmap relocation on the stock disk and malformed copies."""

from pathlib import Path
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT/'tools'))
from rpi_grow import GUI_BYTES, grow, mkxd


def rejected(source, target):
    try:
        grow(source, target)
    except ValueError:
        assert not target.exists()
        return
    raise AssertionError('Accepted malformed or incompatible XD1')


def check():
    with tempfile.TemporaryDirectory() as work:
        source = Path(work)/'old.dsk'
        target = Path(work)/'new.dsk'
        data = (ROOT.parent/'xd/xd1.dsk').read_bytes()
        source.write_bytes(data)
        old = mkxd.Volume.load(source)
        grow(source, target)
        new = mkxd.Volume.load(target)
        assert source.read_bytes() == data
        assert len(new.data) == GUI_BYTES == new.b_no * mkxd.BLOCK
        assert old.inoL == new.inoL and old.inoH == new.inoH
        assert new.data[:mkxd.BLOCK] == old.data[:mkxd.BLOCK]
        assert new.data[old.inoL*mkxd.BLOCK:len(data)] == old.data[old.inoL*mkxd.BLOCK:]
        assert new.data[new.iset_off:new.iset_off+4*new.iset_words] == old.data[old.iset_off:old.iset_off+4*old.iset_words]
        assert all(old._get_bit(old.bset_off, i) == new._get_bit(new.bset_off, i)
                   for i in range(old.b_no))
        assert new.blocks_free() == old.blocks_free() + new.b_no - old.b_no
        assert new.inodes_free() == old.inodes_free()
        assert new.read_dir(new.inode(0)) == old.read_dir(old.inode(0))
        grow(target, Path(work)/'same.dsk')
        assert (Path(work)/'same.dsk').read_bytes() == new.data
        try:
            grow(source, target)
        except FileExistsError:
            assert target.read_bytes() == new.data
        else:
            raise AssertionError('Overwrote previous image')

        # Cards produced before the .cod migration used a 48 MiB partition.
        previous = Path(work)/'previous.dsk'
        earlier = mkxd.Volume.load(target)
        inode_map = earlier.data[earlier.iset_off:earlier.iset_off + 4*earlier.iset_words]
        del earlier.data[48*1024*1024:]
        earlier._wr(mkxd.BLOCK+20, len(earlier.data)//mkxd.BLOCK)
        earlier._parse_super()
        earlier.data[earlier.iset_off:earlier.iset_off + len(inode_map)] = inode_map
        earlier.save(previous)
        upgraded = Path(work)/'upgraded.dsk'
        grow(previous, upgraded)
        assert upgraded.read_bytes() == new.data

        invalid = Path(work)/'invalid.dsk'
        source.write_bytes(data[:-mkxd.BLOCK])
        rejected(source, invalid)
        old._wr(mkxd.BLOCK+24, 0)
        old.save(source)
        rejected(source, invalid)
        # A layout whose inode table would move cannot be expanded in place.
        old = mkxd.Volume.blank(13, 'large', 0)
        old._wr(mkxd.BLOCK+16, 24000)
        old._parse_super()
        old.save(source)
        rejected(source, invalid)


def check_installed(directory, installer):
    from rpi_arm import LIBRARY, package, words

    def child(volume, parent, name):
        return next(i for n,i,_ in volume.read_dir(volume.inode(parent)) if n == name)

    source = directory/'xd1-arm.dsk'
    volume = mkxd.Volume.load(source)
    arm = child(volume, child(volume, 0, 'bin'), 'arm')
    assert all(n != 'exuserlib.cod' for n,_,_ in volume.read_dir(volume.inode(arm)))
    # Force the Pascal installer to allocate two index pages. A reader
    # limited to ref[0] used to return the wrong bytes after the first 4 MiB.
    with tempfile.TemporaryDirectory() as work:
        folder = Path(work)
        name = 'exuserlib'
        code = bytes(range(256)) * (mkxd.WORDS * mkxd.BLOCK // 256) + b'last'
        data = package(name, LIBRARY, code, 4, 0, [], words([1, 0, 0, 1])+b'Probe\0\0\0')
        (folder/(name+'.cod')).write_bytes(data)
        target = folder/'installed.dsk'
        subprocess.run([installer, source, target, folder], check=True)
        volume = mkxd.Volume.load(target)
        arm = child(volume, child(volume, 0, 'bin'), 'arm')
        image = volume.inode(child(volume, arm, name+'.cod'))
        assert image.eof > mkxd.WORDS * mkxd.BLOCK
        assert volume.read_file(image) == data


if __name__ == '__main__':
    check()
    if len(sys.argv) > 1:
        check_installed(Path(sys.argv[1]), Path(sys.argv[2]))
    print('XD1: 63 MiB, bitmaps, preserved contents, damaged superblock and geometry OK')
