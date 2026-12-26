"""Drive the SDL event queue, then inspect format 22 without the Pascal reader."""
from collections import Counter
from pathlib import Path
import os
import struct
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT.parents[1]/'tools'))
import mkxd


def inspect(path,name='mbus.mdl'):
    disk = mkxd.Volume.load(path)
    inode = next(i for n,i,_ in disk.read_dir(disk.inode(0)) if n==name)
    data = disk.read_file(disk.inode(inode))
    words = struct.unpack('<%di'%(len(data)//4),data)
    assert words[:2]==(22,1061)
    offsets = words[2:2+words[1]]
    chips,tracks = {},Counter()
    for i in offsets:
        tag = words[i]&255
        name = data[4*i+44:4*i+60].split(b'\0')[0]
        if tag==3:
            chips[name] = words[i+4:i+7]
        if tag!=0 or words[i+4]==-1:
            continue
        chain = offsets[words[i+4]]
        assert words[chain]&255==5
        for j in range(chain+3,chain+3+words[chain+1]*3,3):
            start,end,flags = words[j:j+3]
            r = (flags&0xffffffff)>>20
            x,y = (start&65535)+r-32768,((start>>16)&65535)+r-32768
            u,v = (end&65535)-r-32768,((end>>16)&65535)-r-32768
            tracks[name,x,y,u,v,flags] += 1
    return chips,tracks


def opposite_layer_fixture(src,path):
    # Keep the obstacle at X=288 only on the component side. A via at
    # X=264 must still fail when routing from the clear solder side.
    disk = mkxd.Volume.load(src)
    files = {n:bytearray(disk.read_file(disk.inode(i)))
             for n,i,_ in disk.read_dir(disk.inode(0)) if n in ('mbus.mdl','ped.tools')}
    def segment(layer):
        start = (32768+288-7) | ((32768-7)<<16)
        end = (32768+288+7) | ((32768+4704+7)<<16)
        return struct.pack('<3I',start,end,(7<<20)|(layer<<12)|1)
    data = files['mbus.mdl']
    assert data.count(segment(1))==1
    files['mbus.mdl'] = data.replace(segment(1),segment(2))
    struct.pack_into('<3i',files['ped.tools'],4*32,6,21,2)
    out = mkxd.Volume.blank(4,'VIA',0)
    out._extend_root([(n,out.store_file(bytes(b),0,0),mkxd.D_FILE) for n,b in files.items()])
    out.save(path)


def check(folder):
    src = folder/'ped.dsk'
    original = src.read_bytes()
    chips,expected = inspect(src)
    assert len(chips)==23 and chips[b'D1']==(1008,5568,0)
    assert sum(expected.values())==2025
    with tempfile.TemporaryDirectory() as tmp:
        dest = Path(tmp)/'saved.dsk'
        args = [folder/'exped',src,'mbus',dest,'--smoke']
        env = dict(os.environ,SDL_VIDEODRIVER='dummy')
        cut = Path(tmp)/'cut.dsk'
        subprocess.run([args[0],src,'mbus',cut,'--cut'],env=env,check=True,timeout=15)
        parts,tracks = inspect(cut)
        assert parts==chips
        edited = expected.copy()
        for y,end in ((6120,6768),(7056,7776)):
            assert edited.pop((b'^AD0',960,y,960,end,(5<<20)|0x2006))==1
        edited[(b'^AD0',960,7056,960,7776,(7<<20)|0x2007)] += 1
        assert tracks==edited
        subprocess.run(args,env=env,check=True,timeout=15)
        parts,actual = inspect(dest)
        chips[b'D1'] = (144,1212,1)
        assert parts==chips
        for dx in range(0,960,96):
            for dy in (0,288):
                old = (1008+dx,5568+dy)
                pad, = [p for p in expected if p[1:5]==old+old]
                assert expected.pop(pad)==1
                new = (144+dy,1212-dx)
                expected[(pad[0],*new,*new,pad[5])] += 1
        # Tool 4, fixed, solder side. The pad connects both layers.
        # Tool 7, unfixed, component side. Check all packed attributes.
        expected.update([
            (b'^AD0',144,1212,240,1212,(7<<20)|(1<<12)|3),
            (b'^AD0',240,1212,240,1212,(19<<20)|(3<<12)|(1<<4)|7),
            (b'^AD0',240,1212,240,1356,(15<<20)|(2<<12)|2),
        ])
        assert actual==expected,(actual-expected,expected-actual)
        saved = dest.read_bytes()
        again = subprocess.run(args,env=env,capture_output=True,timeout=10)
        assert again.returncode and b'output already exists' in again.stderr
        assert dest.read_bytes()==saved and src.read_bytes()==original
        other = Path(tmp)/'opposite.dsk'
        second = Path(tmp)/'second.dsk'
        opposite_layer_fixture(src,other)
        subprocess.run([args[0],other,'mbus',second,'--smoke'],env=env,check=True,timeout=15)
        parts,actual = inspect(second)
        assert parts==chips
        def replace_flags(key,old,new):
            assert expected.pop((*key,old))==1
            expected[(*key,new)] += 1
        replace_flags((b'..board..',288,0,288,4704),(7<<20)|0x1001,(7<<20)|0x2001)
        replace_flags((b'^AD0',144,1212,240,1212),(7<<20)|0x1003,(6<<20)|0x1003)
        replace_flags((b'^AD0',240,1212,240,1212),(19<<20)|0x3017,(21<<20)|0x3027)
        assert actual==expected,(actual-expected,expected-actual)
        print('PED SDL OK: D1 rotated, 20 pads, two layers, one via, source intact')


if __name__=='__main__':
    check(Path(sys.argv[1]).resolve())
