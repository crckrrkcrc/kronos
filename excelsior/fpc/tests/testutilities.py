"""Hosted file tools and graphics programs, using disposable disk images."""
import os
from pathlib import Path
import re
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory

from testoptional import ROOT, XD, interact, mkxd, reply_to_prompt
from testpedtools import files
from testfonts import strokes


def console(folder):
    binary=folder/'excelsior'

    def run(script,*options):
        p=subprocess.run([binary,XD,*options],input=(script+'\n').encode(),
                         capture_output=True,timeout=20)
        assert not p.returncode and not p.stderr,(script,p.stdout[-160:],p.stderr)
        return p.stdout

    # hel emits a complete soft character set, including eight-bit DCS.
    source=(ROOT.parent/'src/usr/util/hel.m').read_text().split('{',1)[1].split('}',1)[0]
    assert run('hel.pas')==bytes(int(n,8) for n in re.findall(r'([0-7]+)c',source))
    # This regression emits text only if ABC sorts after DEF.
    assert run('strtest.pas\nhello.pas')==b'Hello World\n'
    checked={'hel.pas','strtest.pas'}
    for name in ('dry.291.pas','dry.485.pas'):
        out=run(name)
        assert b'Dhrystone time for 50000 passes' in out
        assert re.search(rb'[1-9][0-9]* dhrystones/second',out),out
        checked.add(name)

    with TemporaryDirectory() as tmp:
        d=Path(tmp)
        font=(ROOT.parent/'src/users/bCad/bcmain.plf').read_bytes()
        text=b'X'*511+b'\x1eline two\x1e'+b'Z'*37
        block=bytes(range(256))*2
        seed=mkxd.Volume.blank(4,'utilities',0)
        seed._extend_root([(n,seed.store_file(data,0,0),mkxd.D_FILE) for n,data in
                           [('demo',b'Hello\x1e'),('font.plf',font),('story',text),('record',block)]])
        src=d/'seed'
        seed.save(src)
        glyphs,_=strokes(font)
        for name in ('f.194.pas','f.474.pas'):
            listing=run(f'mount /mnt xd2\n{name} /mnt/font.plf','--device',f'xd2={src}')
            values=[int(n,16) for n in re.findall(rb'0([0-9A-Fa-f]{8})h,',listing)]
            assert values[:2]==[16,24],listing[:130]
            # Descriptor addresses vary, lengths and stroke words must agree.
            assert values[3:514:2]==[(len(g)-1)&0xffffffff for g in glyphs]
            assert values[514:]==[v&0xffffffff for g in glyphs for v in g]
            checked.add(name)

        edited=d/'edited'
        log=interact(binary,src,edited,'ex.pas demo',b'READING',b'ABC\x05')
        assert b'WRITING' in log and b'i/o error' not in log
        assert files(edited)['demo']==b'ABCHello\x1e'
        result=d/'directory'
        log=interact(binary,edited,result,'kc.279.pas',b'Commander',b'7work\r0\r')
        assert b'Create the directory' in log and b'quit the commander' in log
        disk=mkxd.Volume.load(result)
        assert any(n=='work' and t==mkxd.D_DIR for n,i,t in disk.read_dir(disk.inode(0)))
        assert files(result)['demo']==b'ABCHello\x1e' and files(src)['demo']==b'Hello\x1e'
        checked.update(('ex.pas','kc.279.pas'))

        # Ten CP/M records span logical sectors 4 and 5, mapped to 4 and 7.
        data=bytearray([0xe5])*(800*512)
        data[:32]=bytes(32)
        data[1:12]=b'HELLO   TXT'
        data[15]=10
        data[16]=2
        data[4096:5120]=b'A'*1024
        data[7168:8192]=b'B'*1024
        image=d/'cpm'
        image.write_bytes(data)
        assert run('cpm.250.pas','--media',f'dk0={image}','--save-as',d/'import')==b'HELLO.TXT\n'
        assert files(d/'import')['HELLO.TXT']==b'A'*1024+b'B'*256
        assert image.read_bytes()==data
        checked.add('cpm.250.pas')

        # Initialize RT-11 on a blank copy, then reopen its first segment.
        blank=d/'blank'
        blank.write_bytes(bytes(800*512))
        formatted=d/'formatted'
        args=[binary,XD,'--media',f'fd0={blank}','--save-device',formatted]
        reply_to_prompt(args,'rtflx.253.pas ini','уверены'.encode(),b'y\r')
        assert not any(blank.read_bytes())
        assert struct.unpack_from('<5H',formatted.read_bytes(),3072)==(2,0,1,0,10)
        listing=run('rtflx.253.pas dir/f','--media',f'fd0={formatted}','--save-device',d/'listed')
        assert b'790 Free blocks' in listing and b'Directory segment 1' in listing,listing
        assert formatted.read_bytes()==(d/'listed').read_bytes()
        def transfer(disk,name,cmd):
            saved=d/(name+'.xd')
            out=run('mount -rw /mnt xd2\ncd /mnt\nrtflx.253.pas '+cmd,
                    '--device',f'xd2={src}','--save-device',saved,
                    '--media',f'fd0={disk}','--save-device',d/name)
            return out,files(saved)

        invalid=d/'unformatted'
        invalid.write_bytes(bytes([0xe5])*(800*512))
        message,_=transfer(invalid,'invalid','dir/f')
        assert b'RT-11' in message and (d/'invalid').read_bytes()==invalid.read_bytes()
        # A segment with no available extent must terminate the search.
        full=d/'full'
        content=bytearray(formatted.read_bytes())
        struct.pack_into('<H',content,3072+18,0)
        full.write_bytes(content)
        message,_=transfer(full,'no-space','cpt/q record block.bin')
        assert 'Переполнены'.encode() in message and (d/'no-space').read_bytes()==content

        transfer(formatted,'written','cpt/q/a story test.txt')
        # CR ends the first sector, LF starts the second.
        data=text.replace(b'\x1e',b'\r\n')+b'\x1a'
        assert (d/'written').read_bytes()[5120:5120+len(data)]==data
        _,returned=transfer(d/'written','read','cpf/a test.txt result')
        assert returned['result']==text
        transfer(d/'read','binary','cpt/q record block.bin')
        listing,_=transfer(d/'binary','dir','dir/f')
        assert b'2 Files' in listing and b'3 Blocks' in listing,listing
        _,returned=transfer(d/'dir','copied','cpf block.bin check')
        assert returned['check']==block
        transfer(d/'copied','deleted','del test.txt')
        listing,_=transfer(d/'deleted','last','dir/f')
        assert b'1 Files' in listing and b'789 Free blocks' in listing,listing
        checked.add('rtflx.253.pas')
    return checked


def graphics(folder):
    checked=set()
    for name in ('bcad.473','t.197','t.477','t.482','gc11.259','gc11.458'):
        app=name+'.pas'
        args=[folder/'exgraph',XD,app,'--smoke']
        if name.startswith('gc11'):
            args.append('sr71')
        p=subprocess.run(args,env=dict(os.environ,SDL_VIDEODRIVER='dummy'),
                         capture_output=True,timeout=20)
        assert not p.returncode and b'SDL OK 480x360' in p.stdout,(app,p.stdout,p.stderr)
        if name in ('t.477','t.482'):
            assert p.stdout.startswith(b''.join(f'y={22*i-1} color={i%16}\n'.encode() for i in range(1,17)))
            assert b'pixels=158400' in p.stdout
        elif name=='t.197':
            assert p.stdout.startswith(b'1 1 '),p.stdout
        else:
            if name.startswith('gc11'):
                assert b'sr71: polygons=430 tops=274' in p.stdout and b'1: [' in p.stdout
            assert int(re.search(rb'Changed pixels=(\d+)',p.stdout)[1])>1000,p.stdout
        checked.add(app)
    return checked


if __name__=='__main__':
    folder=Path(sys.argv[1]).resolve()
    print('Utilities OK',sorted(console(folder)|graphics(folder)))
