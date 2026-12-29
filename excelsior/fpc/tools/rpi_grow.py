"""Make room for the bare GUI application set on a copy of the XD1 volume."""

import argparse
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[3] / 'tools'))
import mkxd


# The last 63 MiB of the SD card hold the GUI programs and shared code.
GUI_BYTES = (128 - 65) * 1024 * 1024


def grow(source, target):
    size = source.stat().st_size
    if not 3 * mkxd.BLOCK <= size <= GUI_BYTES or size % mkxd.BLOCK:
        raise ValueError('Invalid XD1 image size')
    volume = mkxd.Volume.load(source)
    if (volume.magic != mkxd.CXE or volume.b_no != volume.total_blocks or
            volume.i_no < 3 or volume.inoH >= volume.b_no or not volume.inode(0).is_dir()):
        raise ValueError('Invalid XD1 superblock or root directory')
    if size < GUI_BYTES:
        # The block map grows towards the inode map. Move only that bitmap.
        # Shifting the inode table or any file blocks would require rebuilding
        # the volume, including all references outside the superblock.
        start = volume.inoL
        before = volume.b_no
        inode_map = volume.data[volume.iset_off:volume.iset_off + 4*volume.iset_words]
        volume.data.extend(bytes(GUI_BYTES-size))
        volume._wr(mkxd.BLOCK+20, GUI_BYTES // mkxd.BLOCK)
        volume._parse_super()
        if volume.inoL != start:
            raise ValueError('Larger XD1 bitmaps would move the inode table')
        volume.data[volume.iset_off:volume.iset_off + len(inode_map)] = inode_map
        for block in range(before, volume.b_no):
            volume.data[volume.bset_off + block//8] |= 1 << (block % 8)
    with target.open('xb') as stream:
        stream.write(volume.data)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source', type=Path)
    parser.add_argument('target', type=Path)
    args = parser.parse_args()
    try:
        grow(args.source, args.target)
    except (ValueError, OSError) as exc:
        parser.error(str(exc))
