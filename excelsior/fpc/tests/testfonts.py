"""Exercise font edits through SDL and independently inspect the saved glyphs."""
import os
from pathlib import Path
import re
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory

from testoptional import ROOT
from testpedtools import files
sys.path.insert(0,str(ROOT/'tools'))
import hosted_fonts


def strokes(data):
    words = struct.unpack(f'<{len(data)//4}i',data)
    assert words[:2]==(16,24)
    result = []
    pos = 2
    for _ in range(256):
        count = words[pos]+1
        assert count>=0
        pos += 1
        result.append(words[pos:pos+count])
        pos += count
    assert len(words)-pos==256
    return result,words[pos:]


def raster(data):
    magic,state,width,height,first,last,_,_,size,_ = struct.unpack_from('<10I',data)
    assert (magic,state,width,height,first,last)==(0x544e4f46,4,6,12,0,255)
    start = 40+256*8
    assert start+size*4==len(data)
    bits = int.from_bytes(data[start:],'little')
    result = []
    for c in range(256):
        w,h = data[40+c],data[296+c]
        offset, = struct.unpack_from('<i',data,40+1024+4*c)
        glyph = 0 if offset<0 else (bits>>offset)&((1<<(w*h))-1)
        result.append((w,h,data[552+c],data[808+c],glyph))
    return result


def check(folder):
    checked = set()

    def launch(src, app, *args):
        r = subprocess.run([folder/'exgraph',src,app,*args],timeout=25,
            env=dict(os.environ,SDL_VIDEODRIVER='dummy'),capture_output=True)
        assert r.returncode==0 and b'SDL OK' in r.stdout,r
        checked.add(app)
        return r.stdout

    with TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        src = tmp/'seed'
        hosted_fonts.build(src)
        original = files(src)

        def edit(disk,app,name):
            out = tmp/(app+name+disk.name)
            log = launch(disk,app,'--font','--smoke',out,name)
            result = files(out)
            before = files(disk)
            assert before.keys()==result.keys()
            assert {k for k in result if result[k]!=before[k]}=={name}, log
            return out,result[name]

        for app in ('pf.195.pas','pf.475.pas','pfe.196.pas','pfe.476.pas'):
            out,data = edit(src,app,'main.plf')
            glyphs,widths = strokes(original['main.plf'])
            glyphs[65] += (1,)
            assert strokes(data)==(glyphs,widths),app

        # Reopen PFE's drawing with PF and draw the same stroke to erase it.
        _,second = edit(out,'pf.195.pas','main.plf')
        assert strokes(second)==strokes(original['main.plf'])

        for app in ('fed.795.pas','fed.796.pas'):
            out,data = edit(src,app,'6x12.fnt')
            old,new = map(raster,(original['6x12.fnt'],data))
            assert [c for c in range(256) if old[c]!=new[c]]==[65],app
            assert (old[65][-1]^new[65][-1]).bit_count()==1
        log = launch(out,'fed.795.pas','--font','--smoke',tmp/'again','6x12.fnt')
        assert b'FED saved' in log and raster(files(tmp/'again')['6x12.fnt'])==new

        # This proportional FNT starts at 33. Its 223-byte tables need a
        # padding byte on disk, not an extra byte in the 256-entry array.
        out,data = edit(src,'fed.795.pas','px11.fnt')
        assert data[:40]==original['px11.fnt'][:40]
        assert struct.unpack_from('<4i',data,8)==(11,11,33,255)
        assert all(data[40+224*i+223]==0 for i in range(4))
        assert data[-1]==data[-225]==0

        out,data = edit(src,'fed.536.pas','ped_c.bmf')
        # BMF stores two transient pointers before the rows of the glyphs.
        before = bytearray(original['ped_c.bmf'][16:])
        before[(65*12+11)*4] ^= 1
        assert data[16:]==before
        _,restored = edit(out,'fed.536.pas','ped_c.bmf')
        assert restored[16:]==original['ped_c.bmf'][16:]
        log = launch(src,'t.797.pas','--smoke')
        assert int(re.search(rb'800x300 pixels=(\d+)',log)[1])>2000,log
        assert files(src)==original
    return checked


if __name__=='__main__':
    print('Font editors and TED OK',sorted(check(Path(sys.argv[1]).resolve())))
