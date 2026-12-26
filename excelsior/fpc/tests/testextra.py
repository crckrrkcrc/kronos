"""Archived math, model conversion and window programs on temporary media."""
import fcntl
import math
import os
from pathlib import Path
import pty
import re
import select
import struct
import subprocess
import sys
import termios
from tempfile import TemporaryDirectory
import time

from testoptional import XD, interact, mkxd
from testpedtools import files, run
from testarchiveapps import hosted_archive


def old_model():
    # v21. Root, one net and a conductor with a hole.
    words = [21,3,9,24,39,1,1,0,0]
    words += [4,1,5,0,7]+[0]*6+list(struct.unpack('<4i',b'old'.ljust(16,b'\0')))
    words += [256,0,8,-1,2,-1]+[0]*5+list(struct.unpack('<4i',b'net'.ljust(16,b'\0')))
    words += [517,3,10,20,5,0,0,0,30,40,7]
    return struct.pack(f'<{len(words)}i',*words)


def terminal(folder, disk, output):
    master, slave = pty.openpty()
    fcntl.ioctl(slave,termios.TIOCSWINSZ,struct.pack('HHHH',24,80,0,0))
    attrs = termios.tcgetattr(slave)
    args = [folder/'excelsior',XD,'--device',f'xd2={disk}','--save-device',output]
    proc = subprocess.Popen(args,stdin=slave,stdout=slave,stderr=slave)

    def exchange(keys, prompt):
        if keys:
            os.write(master,keys)
        deadline = time.monotonic()+10
        data = b''
        while prompt not in data:
            assert select.select([master],[],[],max(0,deadline-time.monotonic()))[0],data[-150:]
            data += os.read(master,4096)
        return data

    try:
        shell = b'su /mnt ! '
        exchange(b'',b'su / ! ')
        exchange(b'mount -rw /mnt xd2\r',b'su / ! ')
        exchange(b'cd /mnt\r',shell)
        page = exchange(b'abc.836.pas\r',b'ABC> ')
        assert b'\x1b[24;1H' in page and b'\x1b[2;1H' in page, page
        assert 'назад'.encode() in exchange(b'aback\r',b'ABC> ')
        exchange(b'*\r',b'Space: next page')
        exchange(b'\x1b',b'ABC> ')
        exchange(b'/q\r',shell)
        question = exchange(b'logic.826.pas\r',b' = ')
        values = {k:v==b'1' for k,v in re.findall(rb'([A-E])=([01])',question)}
        expr = question.splitlines()[-1].split()[0]
        assert len(values)==5 and re.fullmatch(rb'\^[A-E]|[A-E][+&][A-E]',expr),question
        if expr.startswith(b'^'):
            answer = not values[expr[1:]]
        else:
            left,right = values[expr[:1]],values[expr[2:]]
            answer = left and right if expr[1:2]==b'&' else left or right
        time.sleep(1.08)
        result = exchange(b'1' if answer else b'0',b' = ')
        assert b'OK' in result and re.search(rb'1:0, result=[23], time=[1-9]',result),result
        exchange(b'\x1b',shell)
        os.write(master,b'\x04')
        assert proc.wait(timeout=10)==0
        assert termios.tcgetattr(slave)==attrs
    finally:
        if proc.poll() is None:
            proc.kill()
            proc.wait()
        os.close(slave)
        os.close(master)


def console(folder):
    checked=set()
    with TemporaryDirectory() as tmp:
        d=Path(tmp)
        seed=d/'src'
        hosted_archive.build(seed)
        terminal(folder,seed,d/'tty')
        checked.add('logic.826.pas')
        # Build the session independently of the Pascal writer.
        volume=mkxd.Volume.blank(4,'archive',0)
        session=b'\x1e'.join([b'abc v2.5.0 /11-Mar-89/ (c) KRONOS',b'',b'word',b'saved translation']
                              +[b'',b'']*19+[b'*'+b' '*19,b'aback',b''])
        entries={'.ABC.SAVE':session,'vvv.abc':files(seed)['vvv.abc']}
        volume._extend_root([(name,volume.store_file(data,0,0),mkxd.D_FILE) for name,data in entries.items()])
        volume.save(d/'manual')
        restored=interact(folder/'excelsior',d/'manual',d/'restored','abc.836.pas',b'ABC>',b'/r\r/n\r/q\r')
        assert b'*word = saved translation' in restored and b'aback = ' in restored,restored[-300:]
        for n in range(836,840):
            app=f'abc.{n}.pas'
            data=interact(folder/'excelsior',seed,d/app,app+' log',b'ABC>',
                          b'abate/b\raback/b\r/v\r/n\r/n\raba*\rtestword/e\rtranslation\r/q\r')
            log=files(d/app)['log']
            assert log.startswith(b'aback = ') and log.index(b'abate = ')<log.rindex(b'aback = '), log[:200]
            assert b'aback = ' in data and b'abate = ' in data, data[-160:]
            data=interact(folder/'excelsior',d/app,d/f'del{n}',app,b'ABC>',
                          b'testword\rtestword/d\ry/q\r')
            assert b'testword = translation' in data and b'Deleted' in data,data[-200:]
            assert b'translation' not in run(folder,d/f'del{n}',d/f'lookup{n}','abc_test.818.pas -s testword')
            suspended = d/f'suspend{n}'
            result=interact(folder/'excelsior',seed,suspended,app+' record',b'ABC>',
                            b'abate/b\r/!\recho ABC-SHELL\r\raback\r/e\r')
            assert b'ABC>>> ' in result and b'ABC-SHELL\n' in result, result[-300:]
            before=files(suspended)
            records=before['.ABC.SAVE'].split(b'\x1e')
            assert records[:3]==[b'abc v2.5.0 /11-Mar-89/ (c) KRONOS',b'record',b'aback']
            assert records[42:]==[b' '*20,b'abate',b''],records[42:]
            continued = d/f'continue{n}'
            result=interact(folder/'excelsior',suspended,continued,app,b'ABC>',b'/r\r/n\r/q\r')
            after=files(continued)
            assert b'aback = ' in result and b'abate = ' in result and '.ABC.SAVE' not in after
            assert after['record'].startswith(before['record']+b'abate = ')
            checked.add(app)
        rows=run(folder,seed,d/'square','pedgd.832.pas').splitlines()[1:]
        assert len(rows)==21
        for i,row in enumerate(rows):
            x,a,b=row.split()
            assert int(x)==i and int(a)==math.isqrt(i) and abs(float(b)-math.sqrt(i))<0.01, row
        checked.add('pedgd.832.pas')
        run(folder,seed,d/'board','cnv.833.pas mbus')
        board=files(d/'board')
        assert board['mbus.mdl']==files(seed)['mbus.mdl']
        assert b'int7' in board['mbus.pcb'] and b'init' in board['mbus.pcb']
        checked.add('cnv.833.pas')
        vol=mkxd.Volume.blank(4,'legacy',0)
        vol._extend_root([('old.mdl',vol.store_file(old_model(),0,0),mkxd.D_FILE)])
        vol.save(d/'old')
        for n in (834,835):
            app=f'newcond.{n}.pas'
            run(folder,d/'old',d/app,app+' old')
            model=files(d/app)['old.mdl']
            magic,count,root,net,track=struct.unpack_from('<5i',model)
            assert (magic,count)==(22,3) and root<net<track
            assert struct.unpack_from('<9i',model,track*4)==(517,2,2,10,20,5,30,40,7)
            # A modern model must not be passed through the v21 reader.
            result=subprocess.run([folder/'excelsior',XD,'--device',f'xd2={seed}',
                                   '--save-device',d/f'rejected{n}'],
                       input=f'mount -rw /mnt xd2\ncd /mnt\n{app} mbus\n'.encode(),
                       capture_output=True,timeout=10)
            assert result.returncode==1 and b'Expected model version 21, got 22' in result.stdout
            if (d/f'rejected{n}').exists():
                assert files(d/f'rejected{n}')['mbus.mdl']==board['mbus.mdl']
            checked.add(app)
        for n in (828,829):
            app=f'd31g.{n}.pas'
            data=run(folder,seed,d/app,app+' pyramid')
            assert b'triangles=6 tops=5' in data and 'pyramid.objg1' in files(d/app)
            checked.add(app)
    return checked


def graphics(folder):
    def render(app,disk,*args):
        p=subprocess.run([folder/'exgraph',disk,app,'--smoke',*args],capture_output=True,
                         env=dict(os.environ,SDL_VIDEODRIVER='dummy'),timeout=20)
        assert p.returncode==0 and b'SDL OK' in p.stdout,(app,p.stdout,p.stderr)
        return p.stdout

    checked=set()
    for app in ('orbit.827.pas','dpm.830.pas','dwnd.831.pas','testgraphics0.840.pas'):
        data=render(app,XD)
        if app.startswith('testgraphics0'):
            assert b'y=351 color=0' in data and b'pixels=158400' in data
        elif app.startswith('orbit'):
            assert b'800x300' in data and int(re.search(rb'pixels=(\d+)',data)[1])>20000
        else:
            assert int(re.search(rb'Changed pixels=(\d+)',data)[1])>500
        checked.add(app)
    with TemporaryDirectory() as tmp:
        d=Path(tmp)
        pcx=bytearray(128)
        pcx[:4]=bytes([10,5,1,1])
        struct.pack_into('<HH',pcx,8,15,3)
        pcx[65]=pcx[66]=2
        frames=[]
        for value in (0,255):
            (d/'paper.pcx').write_bytes(pcx+bytes([0xc4,value])*4)
            frames.append(render('dwnd.831.pas',XD,d/'paper.pcx'))
        assert frames[0]!=frames[1],frames
        hosted_archive.build(d/'seed')
        for n,viewer in ((828,259),(829,458)):
            run(folder,d/'seed',d/str(n),f'd31g.{n}.pas pyramid')
            data=render(f'gc11.{viewer}.pas',d/str(n),'pyramid')
            assert b'pyramid: polygons=6 tops=5' in data and b'1: [' in data
            assert int(re.search(rb'Changed pixels=(\d+)',data)[1])>1000
    return checked


if __name__=='__main__':
    folder=Path(sys.argv[1]).resolve()
    print(len(console(folder)|graphics(folder)),'additional commands OK')
