"""Verify XD1 bitmap relocation on the stock disk and malformed copies."""

from pathlib import Path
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


if __name__ == '__main__':
    check()
    print('XD1: 48 MiB, bitmaps, preserved contents, damaged superblock and geometry OK')
