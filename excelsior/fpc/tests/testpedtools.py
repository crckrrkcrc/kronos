"""Exercise the archived PED/CDS translators, rasterizer, gate queue and VE."""
import os
from pathlib import Path
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory

from testped import mkxd
from testoptional import interact, XD


def gate_model(gate):
    # Format 22: root, type, U1, then a net and a pin per leg.
    legs = 2 if gate in ('NOT', 'BUF') else 3
    count = 3+2*legs
    words = [22,count]+[0]*count

    def refs(items):
        pos = len(words)
        words.extend([len(items),*items])
        return pos

    def obj(index, tag, fields, name=None):
        words[2+index] = len(words)
        words.extend([index*256+tag,*fields])
        if name:
            words.extend([0]*(10-len(fields)))
            words.extend(struct.unpack('<4i',name.encode().ljust(16,b'\0')))

    empty = refs([])
    nets = list(range(3,count,2))
    root = refs([2,*nets])
    pins = refs([n+1 for n in nets])
    obj(0,4,[len(nets)+1,root,0,empty],'logic')
    obj(1,4,[0,empty,0,empty],gate)
    obj(2,3,[1,legs,pins],'U1')
    for no,n in enumerate(nets):
        obj(n,0,[1,refs([n+1]),-1,-1,-1],('A','GND','Q')[no] if legs==3 else ('A','Q')[no])
        obj(n+1,1,[no,n,2,0])
    return struct.pack(f'<{len(words)}i',*words)


def files(path):
    disk = mkxd.Volume.load(path)
    return {name:disk.read_file(disk.inode(i)) for name,i,t in disk.read_dir(disk.inode(0))
            if t==mkxd.D_FILE}


def run(folder, src, out, command):
    result = subprocess.run([folder/'excelsior',XD,'--device',f'xd2={src}','--save-device',out],
        input=f'mount -rw /mnt xd2\ncd /mnt\n{command}\n'.encode(),
        capture_output=True,timeout=20,check=True)
    assert not result.stderr, result.stderr
    return result.stdout


def logic(folder,tmp):
    gates = {'BUF':1,'NOT':0,'AND':0,'OR':1,'XOR':1}
    disk = mkxd.Volume.blank(4,'logic',0)
    disk._extend_root([(g,disk.store_file(gate_model(g),0,0),mkxd.D_FILE) for g in gates])
    disk.save(tmp/'logic')
    for n in (753,763):
        for gate,value in gates.items():
            data = run(folder,tmp/'logic',tmp/f'{n}{gate}',f'tm.{n}.pas {gate} -v')
            pin = 2 if gate in ('NOT','BUF') else 3
            assert f'U1  {pin} - {value}'.encode() in data and b'time 0 ms 1 ps' in data,data


def import_board(folder, tmp, app, data, early):
    kind = app[:3]
    if kind=='brd' and early:
        return  # Empty reader in CDS and PED 10.
    disk = mkxd.Volume.load(folder/'ped.dsk')
    entries = disk.read_dir(disk.inode(0))[3:]
    disk._extend_root(entries+[('back.'+kind,disk.store_file(data,0,0),mkxd.D_FILE)])
    source, target = tmp/('from-'+app), tmp/('to-'+app)
    disk.save(source)
    if kind=='brd':
        text = interact(folder/'excelsior',source,target,app+' back -r','слоев'.encode(),b'2\n')
        assert text.count(b'Undefined mask 24b')==3
    else:
        names = ('snp59','sip10','dip20','dip14','dip16')
        reply = ''.join(k+('.mdl' if early else '')+'\n' for k in names)
        text = interact(folder/'excelsior',source,target,app+' back -r',b'enter file name:',reply.encode())
        assert '139 сигналов и 23 чипов'.encode() in text
    result = files(target)['back' if early else 'back.mdl']
    assert result[:4]==struct.pack('<i',22) and len(result)>4096


def check(folder):
    source = folder/'ped.dsk'
    original = source.read_bytes()
    checked = set()
    with TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        logic(folder,tmp)
        for n in (747,757,774,778):
            early = n<770
            model = 'mbus.mdl' if early else 'mbus'
            if early:
                for kind,idx,args,marker in (
                    ('speed',n,'2',b'mounted'),
                    ('vs',n+4,model,b'RES2'),
                    ('tm',n+6,model+' -p',b'time 0 ms 0 ps')):
                    app = f'{kind}.{idx}.pas'
                    assert marker in run(folder,source,tmp/app,app+' '+args)
                    checked.add(app)
                app = f'tl.{n+1}.pas'
                interact(folder/'excelsior',source,tmp/app,app+' mbus.mdl -c',
                         'инструмента?'.encode(),b'y\n')
                assert files(tmp/app)['mbus'][:4]==struct.pack('<i',22)
                checked.add(app)
                app = f've.{n+2}.pas'
                subprocess.run([folder/'exgraph',source,app,'--smoke',tmp/app,'drawing','-n'],
                               env=dict(os.environ,SDL_VIDEODRIVER='dummy'),timeout=15,check=True)
                assert files(tmp/app)['drawing'].endswith(struct.pack('<6i',517,1,1,0,10,1))
                checked.add(app)
            for kind,idx,extent in (('brd',n+7 if early else n+1,17594),
                                    ('gph',n+8 if early else n+2,27270)):
                app = f'{kind}.{idx}.pas'
                interact(folder/'excelsior',source,tmp/app,f'{app} {model} -w',
                         'слоев'.encode(),b'2\n')
                data = files(tmp/app)[model+'.'+kind if kind=='gph' else 'mbus.brd']
                assert len(data)==extent,(app,len(data))
                import_board(folder,tmp,app,data,early)
                checked.add(app)
            app = 'bmp.%d.pas'%(n+9 if early else n)
            run(folder,source,tmp/app,f'{app} {model}\n{app} mbus -p')
            data = files(tmp/app)['mbus.pbm']
            magic, dimensions, body = data.split(b'\n',2)
            w,h = map(int,dimensions.split())
            assert magic==b'P4' and len(body)==((w+7)//8)*h and any(body)
            checked.add(app)
        for n in (767,769,771):
            app = f'chain.{n}.pas'
            assert b'D1' in run(folder,source,tmp/app,app+' tt.pcb -vt')
            checked.add(app)
            app = f'genlib.{n+1}.pas'
            assert b'DIP40' in run(folder,source,tmp/app,app)
            assert len(files(tmp/app)['LIB.pcb' if n==767 else 'LIB'])==2764
            checked.add(app)
    assert source.read_bytes()==original and len(checked)==28
    print('PED/CDS tools OK',len(checked))
    return checked


if __name__=='__main__':
    check(Path(sys.argv[1]).resolve())
