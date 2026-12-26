"""Archived graphics, dictionaries, cache traces and DOS media on scratch volumes."""
from pathlib import Path
from tempfile import TemporaryDirectory
import os
import re
import struct
import subprocess
import sys

from testoptional import ROOT, XD, interact, mkxd
from testpedtools import files
sys.path.insert(0, str(ROOT/'tools'))
import hosted_archive


def run(binary, source, target, command, extra=()):
    args = [binary, XD, '--device', f'xd2={source}', '--save-device', target, *extra]
    script = f'mount -rw /mnt xd2\ncd /mnt\n{command}\n'
    p = subprocess.run(args, input=script.encode(), capture_output=True, timeout=20)
    assert p.returncode == 0 and not p.stderr, (command, p.stdout[-120:], p.stderr[:200])
    return p.stdout


def mounted(binary,d,source,bits):
    def shell(image,script,dest=None,fail=False):
        args=[binary,XD,'--media',f'fd0={image}']
        if dest:
            args+=['--save-device',dest]
        p=subprocess.run(args,input=script.encode(),capture_output=True,timeout=12)
        assert p.returncode==int(fail), (script,p.stdout[-80:],p.stderr)
        if not fail:
            assert not p.stderr,p.stderr
        return p.stdout

    original=source.read_bytes()
    first=d/f'mounted{bits}'
    final=d/f'clean{bits}'
    shell(source,'mount -rw /mnt fd0\n',fail=True)
    shell(source,'mount /mnt fd0\nmkdir /mnt/refuse\n',fail=True)
    create='mount -rw /mnt fd0\nmkdir /mnt/docs\necho Hello > /mnt/docs/test.txt\n'
    if bits==12:
        create+='cp /mnt/HELLO.TXT /mnt/docs/large.bin\n'
    out=shell(source,create+'''mv /mnt/docs/test.txt /mnt/root.txt
cat /mnt/ROOT.TXT
unmount /mnt
mount -rw /mnt fd0
echo x > /mnt/root.txt
cat /mnt/root.txt
unmount /mnt
''',first)
    assert f'[FAT{bits}]'.encode() in out and b'Hello\n' in out and out.endswith(b'x\n'),out
    script='mount -rw /mnt fd0\ncat /mnt/ROOT.TXT\n'
    if bits==12:
        script+='cat /mnt/docs/large.bin\nrm /mnt/docs/large.bin\n'
    out=shell(first,script+'rm /mnt/root.txt\nrm /mnt/docs\nunmount /mnt\n',final)
    assert b'x\n' in out and (bits!=12 or b'A'*1024+b'Planet' in out),out[-120:]
    size=1024 if bits==12 else 16384
    assert final.read_bytes()[512:512+size*2]==original[512:512+size*2]
    assert source.read_bytes()==original


def chips_and_cpu(binary,d,checked):
    vol=mkxd.Volume.blank(4,'chip',0)
    program=bytearray(8192)
    # P4.1 process record and a boot routine printing '@' + 1 before HALT.
    struct.pack_into('<I',program,4,16)
    struct.pack_into('<6I',program,64,32,64,0,0,128,256)
    struct.pack_into('<I',program,128,256)
    code=bytes.fromhex('11 bb 0f 10 40 01 88 91 81')
    program[1024:1024+len(code)]=code
    vol._extend_root([('seed',vol.store_file(bytes(range(64)),0,0),mkxd.D_FILE),
                      ('INT.DISK',vol.store_file(program,0,0),mkxd.D_FILE)])
    vol.save(d/'chip')
    for n in (447,450):
        app=f'prom.{n}.pas'
        out=interact(binary,d/'chip',d/app,app+' seed',b'ENTER SELECTION',
                     b'BE\rP\rC\rR\rW\rcopy\rB\r')
        assert b'Erased' in out and b'Programmed 8 bytes' in out and b'errors.' not in out
        assert files(d/app)['copy']==bytes(range(64))
        checked.add(app)
    out=run(binary,d/'chip',d/'processor','int.841.pas')
    assert b'A\nKronos P4.1 stopped after 6 instructions' in out,out
    assert files(d/'processor')['INT.DISK']==program
    # Open, read four bytes from block 1 into word 300, add one, write
    # them back, close, halt. The read-only run must leave block 1 intact.
    io_code=bytes.fromhex('94 b1 01 11 2c 01 04 92 b1 11 2c 01 e4 01 11 2c 01 04 93 b1 95 b1 81')
    program[1024:1024+len(io_code)]=io_code
    struct.pack_into('<I',program,4096,41)
    vol=mkxd.Volume.blank(4,'cpu',0)
    vol._extend_root([('block.img',vol.store_file(program,0,0),mkxd.D_FILE)])
    vol.save(d/'io')
    for flag,expected in (('',41),('-w',42)):
        dest=d/('result'+flag)
        out=run(binary,d/'io',dest,'int.841.pas block.img '+flag)
        assert b'Kronos P4.1 stopped' in out,out
        assert struct.unpack_from('<I',files(dest)['block.img'],4096)==(expected,)
    checked.add('int.841.pas')


def dos(binary, d):
    # FAT12, cluster chain 2 -> 4 -> EOF, with a gap after the first KiB.
    image=bytearray(360*1024)
    image[:11]=b'\xeb\x3c\x90MSDOS5.0'
    struct.pack_into('<HBHBHHBHHHI',image,11,512,2,1,2,112,720,253,2,9,2,0)
    image[510:518]=b'\x55\xaa\xfd\xff\xff\x04\xf0\xff'
    image[518:520]=b'\xff\x0f'
    image[1536:1544]=image[512:520]
    image[2560:2572]=b'HELLO   TXT '
    struct.pack_into('<HI',image,2586,2,1030)
    image[6144:7168]=b'A'*1024
    image[8192:8198]=b'Planet'
    seed = d/'fd'
    seed.write_bytes(image)
    disk=mkxd.Volume.blank(4,'test',0)
    disk._extend_root([('input',disk.store_file(b'B'*1030,0,0),mkxd.D_FILE),
                       ('short',disk.store_file(b'B'*1029,0,0),mkxd.D_FILE)])
    disk.save(d/'src')
    for i, cmd in enumerate(['HELLO.TXT copy','hello.txt input -w']):
        out = d/f'copy{i}'
        fd = d/f'fd{i}'
        result = run(binary, d/'src', out, 'msdos.137.pas /dev/fd0 '+cmd,
                     ['--media', f'fd0={seed}', '--save-device', fd])
        assert b'MSDOS 1030 bytes' in result, result
        if i == 0:
            assert files(out)['copy'] == b'A'*1024+b'Planet'
            assert fd.read_bytes() == image
        else:
            expected = image.copy()
            expected[6144:7168] = b'B'*1024
            expected[8192:8198] = b'B'*6
            assert fd.read_bytes() == expected
        assert seed.read_bytes() == image

    def reject(source,cmd,code):
        fd = d/('reject-'+str(code)+'-'+source.name)
        original=source.read_bytes()
        args = [binary,XD,'--device',f'xd2={d}/src','--media',f'fd0={source}','--save-device',fd]
        script = f'mount /mnt xd2\ncd /mnt\nmsdos.137.pas /dev/fd0 {cmd}\n'
        p = subprocess.run(args,input=script.encode(),capture_output=True,timeout=10)
        assert p.returncode == 1 and f'MSDOS error {code}'.encode() in p.stdout, (cmd,p.stdout,p.stderr)
        assert source.read_bytes()==original and (not fd.exists() or fd.read_bytes()==original)

    reject(seed,'HELLO.TXT short -w',132)
    reject(seed,'-c hello.txt input',141)
    reject(seed,'-d ../hello.txt',131)
    broken=image.copy()
    broken[1539]^=1
    (d/'mismatch').write_bytes(broken)
    reject(d/'mismatch','-d HELLO.TXT',164)
    broken[515]=broken[1539]=2
    (d/'cycle').write_bytes(broken)
    reject(d/'cycle','-d HELLO.TXT',164)

    # One free cluster only. A two-cluster copy must roll back the first
    # allocation without disturbing directory entries or either FAT.
    full=image.copy()
    for c in range(6,356):
        k=512+c+c//2
        v=struct.unpack_from('<H',full,k)[0]
        struct.pack_into('<H',full,k,v | (0xfff0 if c%2 else 0xfff))
    full[1536:2560]=full[512:1536]
    (d/'full').write_bytes(full)
    for bad in ('cycle','mismatch','full'):
        dest=d/('failure-'+bad)
        script='mount -rw /mnt fd0\n'
        if bad=='full':
            script+='cp /mnt/hello.txt /mnt/too.big\n'
        p=subprocess.run([binary,XD,'--media',f'fd0={d/bad}','--save-device',dest],
                         input=script.encode(),capture_output=True,timeout=10)
        assert p.returncode==1 and p.stderr,(bad,p.stdout,p.stderr)
        if dest.exists():
            assert dest.read_bytes()==(d/bad).read_bytes()

    for bits in (12,16):
        source = seed
        if bits==16:
            fat = bytearray(4096*1024)
            fat[:512]=image[:512]
            struct.pack_into('<HBHBHHBHHHI',fat,11,512,1,1,2,112,8192,248,32,32,2,0)
            fat[512:516]=fat[16896:16900]=b'\xf8\xff\xff\xff'
            source=d/'base16'
            source.write_bytes(fat)
        mounted(binary,d,source,bits)
        for step,cmd in enumerate(['-m DOCS','-c docs/NEW.TXT input','DOCS/new.txt back',
                                   '-d docs/new.txt','-d DOCS']):
            out=d/f'local{bits}-{step}'
            target=d/f'fat{bits}-{step}'
            result=run(binary,d/'src',out,'msdos.137.pas /dev/fd0 '+cmd,
                       ['--media',f'fd0={source}','--save-device',target])
            assert b'MSDOS ' in result, result
            if step==2:
                assert files(out)['back']==b'B'*1030
                reject(target,'-d DOCS',143)
            raw=target.read_bytes()
            size=1024 if bits==12 else 16384
            assert raw[512:512+size]==raw[512+size:512+size*2]
            source=target
        assert raw[512:512+size]==(image if bits==12 else fat)[512:512+size]
    assert seed.read_bytes()==image


def console(folder):
    binary = folder/'excelsior'
    checked = {'msdos.137.pas','csh.817.pas'}
    with TemporaryDirectory() as tmp:
        d = Path(tmp)
        dos(binary,d)
        chips_and_cpu(binary,d,checked)
        trace = bytes(600*4096)+struct.pack('<1024I',*([1,2,3,1]*256))
        vol = mkxd.Volume.blank(6,'sample',0)
        vol._extend_root([('ADR.ST',vol.store_file(trace,0,0),mkxd.D_FILE)])
        vol.save(d/'trace')
        out = run(binary,d/'trace',d/'cache','csh.817.pas')
        assert len(re.findall(rb'rd=\s*1024 mem=\s*3\b',out)) == 4, out
        hosted_archive.build(d/'dict')
        assert b'Excelsior INT demo' in run(binary,d/'dict',d/'demo','int.841.pas')
        mkxd.Volume.blank(4,'test',0).save(d/'blank')
        for i in range(2):
            abc = f'abc_test.{818+i}.pas'
            vocab = f'voc.{822+3*i}.pas'
            for app,args in [(abc,'-s aback'),(f'abcsem.{821+3*i}.pas','aback'),
                             (f'abcfilter.{820+3*i}.pas','AbAcK')]:
                out = run(binary,d/'dict',d/app,app+' '+args)
                assert 'назад'.encode() in out, out
                checked.add(app)
            db = d/(abc+'.db')
            interact(binary,d/'blank',db,abc,b'create?',b'ytestword\rtranslation\r/q\r')
            assert b'translation' in run(binary,db,d/f'query{i}',abc+' -s testword')
            out = run(binary,db,d/f'merge{i}',vocab+' -m vvv')
            assert b'1 words' in out and 'tmp.abc' in files(d/f'merge{i}'), out
            checked.add(vocab)
            interact(binary,db,d/f'deleted{i}',abc,b'ABC>',b'testword/d\ry/q\r')
            assert b'translation' not in run(binary,d/f'deleted{i}',d/f'lookup{i}',abc+' -s testword')
    return checked


def graphics(folder):
    checked = set()
    env = dict(os.environ,SDL_VIDEODRIVER='dummy',SDL_AUDIODRIVER='dummy')
    with TemporaryDirectory() as tmp:
        d = Path(tmp)
        seed = d/'archive'
        hosted_archive.build(seed)
        for n in [*range(804,817),804,805]:
            name = ('cave','udav')[n%2] if n<810 else ('lr','tetris')[n%2] if n<816 else 'te'
            app = f'{name}.{n}.pas'
            archive_board = app in checked
            target = d/(app+'.original' if archive_board else app)
            args = [folder/'exgraph',seed,app,'--smoke',target]
            if name in ('cave','udav'):
                if archive_board:
                    args.append('22' if name=='cave' else '0')
                else:
                    args.append('1' if name=='cave' else '6')
            p = subprocess.run(args,env=env,capture_output=True,timeout=15,stdin=subprocess.DEVNULL)
            assert not p.returncode and b'SDL OK' in p.stdout, (app,p.stdout,p.stderr)
            assert re.search(rb'Changed pixels=[1-9]',p.stdout), p.stdout
            if name=='tetris':
                # Two rows, ten 20 ms ticks each, before any movement key.
                elapsed = re.search(rb'Two fall steps ms=(\d+)',p.stdout)
                assert elapsed and int(elapsed[1]) >= 360, (app,p.stdout)
            data = files(target)
            if archive_board:
                continue
            if name in ('cave','udav'):
                pos = 24 if name=='cave' else 120
                record = data[f'.{name}.best']
                assert record[pos:pos+6]==b'Player' and struct.unpack_from('<I',record,pos+16)==(2,)
            if name=='te':
                assert b'work.top' in data['te.setup'] and len(data['work.top'])>48, data['te.setup']
                kind,x,y,right,top=struct.unpack_from('<5i',data['work.top'],16)
                assert (kind,right-x+1,top-y+1)==(1,8,4)
                assert b'a1\x00' in data['work.top']
                assert data['te.setup'].startswith(b'6\x1e')
                reopened = d/'te-reopened'
                subprocess.run([folder/'exgraph',target,app,'--smoke',reopened],
                               env=env,stdin=subprocess.DEVNULL,capture_output=True,
                               timeout=15,check=True)
                restored = files(reopened)
                assert restored['te.setup'].startswith(b'7\x1e')
                assert restored['te.setup'].count(b'work.top')==2
                assert restored['work.top']==data['work.top']
            checked.add(app)
    return checked


if __name__ == '__main__':
    folder = Path(sys.argv[1]).resolve()
    print(len(console(folder) | graphics(folder)), 'archive commands OK')
