"""Exercise the archived editor through the shell and an interactive terminal."""
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

if os.name == 'nt':
    from winconsole import console, isolated_console, pipe_ready
else:
    import pty
    import select
    import termios

from testoptional import interact, mkxd

APP = 'wm.789.pas'
SAVE = b'\x0bx'


def documents(path):
    disk = mkxd.Volume.load(path)
    return {n:disk.read_file(disk.inode(i)) for n,i,t in disk.read_dir(disk.inode(0))
            if t==mkxd.D_FILE}


def check(folder):
    with TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        src = tmp/'input'
        disk = mkxd.Volume.blank(4,'docs',0)
        original = {'demo':b'Hello\0World\0', 'empty':b'', 'single':b'one\0',
                    'long':(b'word '*16+b'end\0')*110, 'para':b'a '*45+b'end\0',
                    'mixed':b'one\r\ntwo\nthree\x1elast', 'max':b'z'*255+b'\0'}
        disk._extend_root([(n,disk.store_file(data,0,0),mkxd.D_FILE) for n,data in original.items()])
        disk.save(src)
        def edit(name, keys, tag, readonly=False):
            out = tmp/tag
            log = interact(folder/'excelsior',src,out,f'{APP} {name} -b',
                           b'WordMaker 2',keys+SAVE,readonly=readonly)
            result = documents(out)
            if readonly:
                assert b'close error' in log and result==original
                return
            assert b'Edited.' in log, log[-160:]
            if name in original:
                assert result[name+'.b']==original[name]
            return result[name]

        edit('demo',b'X','readonly',True)
        assert edit('new',b'yHello\rWorld','new')==original['demo']
        assert edit('demo',b'ABC\x15','undo')==original['demo']
        assert edit('demo',b'\x0bb\x0bk\x18\x0bc','copy')==b'Hello\0Hello\0World\0'
        assert edit('demo','\x11aWorld\rМир\rN\r'.encode(),'replace')=='Hello\0Мир\0'.encode('koi8-r')
        assert edit('empty',b'ABC','blank')==b'ABC\0'
        assert edit('single',b'','one')==original['single']
        assert edit('max',b'','limit')==original['max']
        assert edit('mixed',b'','lines')==b'one\0two\0three\0last\0'
        assert edit('long',b'X','blocks')==b'X'+original['long']
        para = edit('para',b'\x02','reformat')
        assert b'\x06\0' in para and para.replace(b'\x06\0',b' ').split()==original['para'].split()
        log = interact(folder/'excelsior',src,tmp/'resume',f'{APP} demo -b',
                       b'WordMaker 2',b'One\x0bsTwo'+SAVE)
        resumed = documents(tmp/'resume')
        assert resumed['demo']==b'TwoOne'+original['demo']
        assert resumed['demo.b']==b'One'+original['demo']
        assert documents(src)==original
    print('WordMaker shell OK')
    return {APP}


def terminal(folder):
    with TemporaryDirectory() as tmp:
        out = Path(tmp)/'edited'
        src = folder/'wm.dsk'
        original = documents(src)['wm.doc']
        command = [folder/'exwm',src,out,'wm.doc','-b']
        keys = 'Рус\x1b[DX'.encode()+SAVE
        if os.name == 'nt':
            with console(command, pipe=True) as tty:
                assert pipe_ready(tty.child.stdout, 10)
                assert tty.raw()
                tty.send(keys.decode())
                log, err = tty.child.communicate(timeout=10)
                assert not tty.child.returncode and not err and b'Edited.' in log,err
        else:
            master,slave = pty.openpty()
            try:
                old = termios.tcgetattr(slave)
                with subprocess.Popen(command,stdin=slave,stdout=subprocess.PIPE,stderr=subprocess.PIPE) as proc:
                    try:
                        assert select.select([proc.stdout],[],[],10)[0]
                        assert not termios.tcgetattr(slave)[3] & termios.ICANON
                        os.write(master,keys)
                        log,err = proc.communicate(timeout=10)
                        assert not proc.returncode and not err and b'Edited.' in log,err
                    finally:
                        if proc.poll() is None:
                            proc.kill()
                now = termios.tcgetattr(slave)
                flags = termios.ECHO | termios.ICANON | termios.ISIG | termios.IEXTEN
                assert old[0]==now[0] and old[3]&flags==now[3]&flags and old[6]==now[6]
            finally:
                os.close(master)
                os.close(slave)
        result = documents(out)
        assert result['wm.doc']=='РуXс'.encode('koi8-r')+original and result['wm.doc.b']==original
        assert subprocess.run(command,input=b'',capture_output=True,timeout=5).returncode
        assert documents(out)==result
        bad, rejected = Path(tmp)/'oversize', Path(tmp)/'rejected'
        disk = mkxd.Volume.blank(4,'long',0)
        disk._extend_root([('oversize',disk.store_file(b'a'*256+b'\0',0,0),mkxd.D_FILE)])
        disk.save(bad)
        fail = subprocess.run([folder/'exwm',bad,rejected,'oversize'],input=SAVE,
                              capture_output=True,timeout=5)
        assert fail.returncode and b'longer than 255' in fail.stdout and not rejected.exists()
    print('WordMaker terminal OK')


if __name__=='__main__':
    if os.name == 'nt':
        isolated_console()
    directory = Path(sys.argv[1]).resolve()
    check(directory)
    terminal(directory)
