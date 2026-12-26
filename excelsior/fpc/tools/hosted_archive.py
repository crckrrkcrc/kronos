"""Stage the archived Labtam resources, layout project and ABC vocabulary on XD."""
from pathlib import Path
import sys
import struct
from hosted_ped import ROOT, mkxd


def demo_disk():
    """A small P4.1 bootstrap for int.m, independent of the missing system disk."""
    image=bytearray(4096)
    # Process descriptor, globals, empty operand stack and code in word units.
    struct.pack_into('<I',image,4,16)
    struct.pack_into('<6I',image,64,32,64,0,0,128,256)
    struct.pack_into('<I',image,128,256)
    code=bytearray()
    for ch in b'Excelsior INT demo':
        # LI16 console address, LI8 character, IO 1.
        code.extend((0x11,0xbb,0x0f,0x10,ch,0x91))
    code.append(0x81)
    image[1024:1024+len(code)]=code
    return bytes(image)


def build(target):
    src=ROOT.parent/'src'
    games=src/'users/leo/game'
    box=src/'users/misc/box'
    data={p.name:p.read_bytes() for p in games.glob('.udav.[0-9]')}
    data.update({name:(games/name).read_bytes() for name in ('lr.bmf','lr.dat','tetris.best')})
    data['INT.DISK']=demo_disk()
    data['FONT10.fnt']=(src/'fnt/font10.fnt').read_bytes()
    data['.udav.pict']=(games/'.udav.pic').read_bytes()
    # Cave and Udav use 16x8 tiles, in different orders. Mark a stone on a
    # target with both its outline and the target's centre.
    rows=data['.udav.pict'].split(b'\x1e')
    tiles=[rows[i+1:i+9] for i in range(0,108,9)]
    marked=tiles[10].copy()
    for i in (3,4):
        marked[i]=marked[i][:6].ljust(6)+b'****'+marked[i][10:]
    data['.cave.pict']=b''.join(b'\x1e'.join(t)+b'\x1e-\x1e' for t in
                                (tiles[0],tiles[2],tiles[3],tiles[10],tiles[11],marked))
    data['.cave.22']=(games/'.22').read_bytes()
    for name,row in [('.cave.1','Ш> O.Ш'),('.udav.6','Ш[->@=Ш')]:
        wall='Ш'*len(row)
        data[name]=('\x1e'.join([wall,row,wall])+'\x1e').encode('koi8-r')
    data.update({p.name:p.read_bytes() for p in box.glob('*.top')})
    data['te.setup']=(box/'te.set').read_text().replace('/usr1/igo/te/','').replace('\n','\x1e').encode()
    data['vvv.abc']=(src/'users/eugene/abc_new/vvv.abc').read_bytes()
    data['pyramid.3db']=(ROOT/'tools/pyramid.3db').read_bytes().replace(b'\r\n',b'\n').replace(b'\n',b'\x1e')
    data['mbus.mdl']=(src/'users/eugene/ped/mbus.mdl').read_bytes()
    disk=mkxd.Volume.blank(4,'archive',0)
    disk._extend_root([(n,disk.store_file(b,0,0),mkxd.D_FILE) for n,b in data.items()])
    disk.save(target)


if __name__=='__main__':
    build(Path(sys.argv[1]))
