"""Exercise the native archive commands with throwaway XD and floppy images."""
from pathlib import Path
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory

from testoptional import XD, mkxd, ROOT
from testpedtools import files


def image(payload):
    """Interleave a 77-track, 26-sector lab disk as in the original lint.m."""
    data=bytearray(77*26*128)
    order=[0,13,7,20,1,14,8,21,2,15,9,22,3,16,10,23,4,17,11,24,5,18,12,25,6,19]
    for i,c in enumerate(payload,4*4096):
        track,sector=divmod(i//128,26)
        data[(track*26+order[sector])*128+i%128]=c
    return data


def entry(name):
    return b'###HDR### '+name.ljust(16)+b'\x1e'


def check(binary,d):
    def run(source,cmd,media=None,fail=False):
        dest=d/(str(len(list(d.iterdir())))+'.dsk')
        args=[binary,XD,'--device',f'xd2={source}','--save-device',dest]
        if media is not None:
            (d/'disk.img').write_bytes(image(media) if isinstance(media,bytes) else media)
            args+=['--media',f'fd0={d/"disk.img"}']
        script=f'mount -rw /mnt xd2\ncd /mnt\n{cmd}\n'
        p=subprocess.run(args,input=script.encode(),capture_output=True,timeout=25)
        assert p.returncode==int(fail),(cmd,p.returncode,p.stderr[:162],p.stdout[-120:])
        assert bool(p.stderr)==fail,(cmd,p.stderr[:162])
        return p.stdout,dest

    xd=mkxd.Volume.blank(4,'archive',0)
    words=(ROOT.parent/'src/users/eugene/abc_new/vvv.abc').read_bytes()
    legacy=struct.pack('<117I',468,*[0]*116)+struct.pack('<4i',0,0,0,0)
    shared=struct.pack('<117I',468,*[0]*116)+b''.join(
        struct.pack('<4i',0,484+16*i if i<25999 else 0,i*6,0) for i in range(26000))
    broken=struct.pack('<7i',7,0,7,1,8,1,0)+b'a\0\0\0b\0\0\0'
    code=struct.pack('<19I',2,0,0,1,2,*[0]*11,0x61746164,4,0x10203040)
    seed={'source.abc':words,'sample.obj':b'a','bad.abc':broken,
          'many.x':shared,'many.r':b''.join(f'{i:05d}\x1e'.encode() for i in range(26000)),
          'many.t':b'X'*255+b'\x1e',
          'sample.cod':code,'truncated.cod':code[:-4],
          'old.x':legacy,'old.r':b'zword\x1e','old.t':b'translation\x1e'}
    # coSym.d v5 with the eight-byte krSym.access_import. The file offset
    # skips a private compiler word between the header and the symbol tags.
    module = (struct.pack('<6I',0x4d5953ff,5,24,0,0,99)
              + b'\x50Sample\0MX\0\x80\x00\x88' + struct.pack('<ii',0,42))
    var = b'\x34Count\0\x83\x85\x90' + struct.pack('<4i',2,1,0,64)
    body = (module + b'\x24\x2a\xa0\x83' + var + b'\x53\x81\x82\x2a\0\x09'
            + b'\x56\xa4' + struct.pack('<9i',1,2,1,4,1,0x1234,0x5678,14,25) + b'\xfd')
    seed.update({'Sample.sym':body, 'Sample.ref':body, 'short.sym':body[:-2],
                 'bad.sym':module+b'\x56\x03\xff\xff\xff\x7f'})
    xd._extend_root([(nm,xd.store_file(data,0,0),mkxd.D_FILE) for nm,data in seed.items()])
    xd.save(d/'seed')
    out,_=run(d/'seed','set SYM=.\nsk.pas Sample')
    for token in (b'DEFINITION MODULE Sample;', b'[ 42 ]', b'pointer', b'linkage',
                  b'INT', b'{var,RO}', b'glo 1,2', b"'Count'", b'xpos', b'42, 9',
                  b'POOL:  00001234', b'CODE:  00005678', b'MGLO:  14,25'):
        assert token in out,(token,out)
    out,_=run(d/'seed','set REF=.\nsk.pas -r -x Sample')
    assert b'MODULE Sample;' in out and b'xpos' not in out,out
    for name in ('short','bad'):
        run(d/'seed','set SYM=.\nsk.pas '+name,fail=True)
    out,saved=run(d/'seed','stat.pas\nre.m86o.pas sample\nexcal.pas 2+3*4\nabc_t.pas -c')
    assert b'2+3*4 = 14' in out,out
    run(saved,'excal.pas 1/0',fail=True)
    for label,count,offset in [('blocks',xd.total_blocks,xd.bset_off),('files',xd.i_no,xd.iset_off)]:
        free=sum((xd.data[offset+i//8]>>(i%8))&1 for i in range(count))
        assert f'of {label}:'.encode() in out and f'{count}, used/free {count-free}/{free}'.encode() in out,out
    assert files(saved)['vvv.abc']==b''
    out,_=run(saved,'abc_old_t.pas -h')
    assert b'usage: abc_old_t.pas' in out,out
    run(saved,'abc_t.pas -m -o many',fail=True)
    out,merged=run(saved,'rom.i41.pas sample\nabc_t.pas -m source')
    rom=struct.unpack('<4096I',files(merged)['sample.rom'])
    assert tuple(~word & 0xffffffff for word in rom[-2::-2][:7])==(
        0x919,0x10203040,0x61746164,0x12cb0021,2,0x1d013188,22)
    assert all(word==0xffffffff for word in rom[1::2])
    run(saved,'rom.i41.pas truncated',fail=True)
    assert b'2964 words' in out,out
    out,old=run(merged,'abc_old_t.pas -m -o old')
    assert b'1 words' in out,out
    out,_=run(old,'abc_t.pas aback\nabc_old_t.pas zword')
    assert b'aback = ' in out and b'zword = translation' in out,out
    run(old,'abc_t.pas -m bad',fail=True)
    run(old,'re.m86o.pas missing',fail=True)
    payload=b'Z'*4200+b'###XYZ###'
    disk=entry(b'ONE.l')+payload+entry(b'TWO.txt')+b'data'+b'###EOF###'
    out,saved=run(old,'lint.pas -a fd0 .',disk)
    data=files(saved)
    assert data['ONE.cod']==payload and data['TWO.txt']==b'data',out
    for archive in (entry(b'../tmp')+b'###EOF###',entry(b'bad'),disk,b'',bytearray(),bytearray(4096),
                    entry(b'name\x1b')+b'###EOF###',entry(b'name\t')+b'###EOF###'):
        run(saved,'lint.pas -a fd0 .',archive,fail=True)
    print('Archive dictionaries, object file, volume statistics and lab disk extraction OK')


if __name__=='__main__':
    with TemporaryDirectory() as tmp:
        check(Path(sys.argv[1]).resolve(),Path(tmp))
