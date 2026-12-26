"""Create a WordMaker volume with the archived manual in native line format."""
from pathlib import Path
import sys

from hosted_ped import ROOT, mkxd


def build(path):
    data = (ROOT.parent/'src/users/misc/wordmaker/wm.doc').read_bytes()
    lines = data.replace(b'\r\n',b'\n').replace(b'\r',b'\n').split(b'\n')
    if lines[-1]==b'':
        lines.pop()
    if max(map(len,lines))>255:
        raise ValueError('WordMaker line too long')
    disk = mkxd.Volume.blank(4,'wm',0)
    inode = disk.store_file(b'\0'.join(lines)+b'\0',0,0)
    disk._extend_root([('wm.doc',inode,mkxd.D_FILE)])
    disk.save(path)


if __name__=='__main__':
    build(Path(sys.argv[1]))
