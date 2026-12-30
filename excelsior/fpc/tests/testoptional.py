"""Probe optional commands one process at a time. Never save the base image."""
import csv
import hashlib
import os
import re
import struct
import time
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
from collections import Counter

if os.name == 'nt':
    from winconsole import pipe_ready
else:
    import select

    def pipe_ready(stream, timeout):
        return bool(select.select([stream], [], [], timeout)[0])


ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT.parents[1]/'tools'))
import mkxd

XD = ROOT.parent/'xd/xd1.dsk'


def probe(binary, name):
    try:
        p = subprocess.run([binary,XD,'--trace'],input=(name+' -h\n').encode(),
                           capture_output=True,timeout=3)
    except subprocess.TimeoutExpired as exc:
        return 'timeout',len(exc.stdout or b''),''
    trace = f'[boot] osLoader native {name} task 2 parent 1'.encode()
    diag = b' '.join(line for line in p.stderr.splitlines() if not line.startswith(b'[boot]'))
    if trace not in p.stderr:
        raise AssertionError((name,p.returncode,p.stderr[:300]))
    if p.returncode<0 or p.returncode>1:
        status = 'crash'
    elif b'bootstrap only' in diag:
        status = 'bootstrap'
    elif (b'UTK6 test fixture unavailable' in diag or b'Multibus channel 15 unavailable' in diag
          or p.stdout==b'I8086 buffer not found.\n'):
        status = 'device'
    elif b'keyboard input closed' in diag:
        status = 'input'
    elif ((b'Can not read font from file' in p.stdout and not diag)
          or (b'ped_c.bmf' in diag and b'no such entry' in diag)):
        status = 'resource'
    elif p.returncode or diag:
        status = 'error'
    elif not p.stdout.strip():
        status = 'silent'
    elif b'usage:' in p.stdout.lower():
        status = 'usage'
    else:
        status = 'output'
    text = (diag or p.stdout)[:160].decode(errors='replace')
    return status,len(p.stdout),' '.join(text.split())


def workers(binary):
    for name in ('ipecho.140','pc.144','pcn.145','msdos.137'):
        script = (name+'.pas\nhello.pas\n').encode()
        result = subprocess.run([binary,XD,'--trace'],input=script,capture_output=True,timeout=10)
        trace = result.stderr
        assert result.stdout==b'Hello World\n', result
        assert result.returncode==(0 if name=='msdos.137' else 1), result
        if name!='msdos.137':
            assert b'HALT 143' in trace, result
        events = re.findall(rb'^\[boot\] osKernel (create|start|wait|finish) (\d+)',trace,re.M)
        assert events and events[0][0]==b'create', result
        worker = events[0][1]
        states = [event for event,ident in events if ident==worker]
        assert states[:3]==[b'create',b'start',b'wait'] and states[-1]==b'finish', result
        assert b'osKernel.pas PC=' not in trace, result


def ped(binary,run):
    seed = binary.parent/'ped.dsk'
    digest = hashlib.sha256(seed.read_bytes()).digest()
    expected = ('   0 разрывов пригодных к автотрассировке.\n'
                '   0 разрывов в цепях питания.\n'
                '   0 разрывов трассировщику обрабатывать запрещено.\n').encode()
    checked = set()
    with TemporaryDirectory() as tmp:
        for name in ('tn.571.pas','tn.648.pas'):
            data = run(f'mount /mnt xd2\ncd /mnt\n{name} mbus.mdl -s','--device',f'xd2={seed}')
            assert data.endswith(
                '  73 разрывов трассировщику обрабатывать запрещено.\n'.encode())
            checked.add(name)
        for name in ('sig.601.pas','sig.615.pas','sig.663.pas'):
            data = run(f'mount /mnt xd2\ncd /mnt\n{name} mbus -l','--device',f'xd2={seed}')
            assert b'Signal : GND' in data and b'Signal : int7' in data
            checked.add(name)
        data = run('mount /mnt xd2\ncd /mnt\nchain.660.pas mbus -vt','--device',f'xd2={seed}')
        assert b'int7' in data and b'D20' in data
        checked.add('chain.660.pas')
        for tn,tl in (('tn.602.pas','tl.386.pas'),('tn.617.pas','tl.616.pas'),
                      ('tn.665.pas','tl.664.pas')):
            script = f'mount /mnt xd2\ncd /mnt\n{tn} dip18'
            assert run(script,'--device',f'xd2={seed}').endswith(expected)
            changed = Path(tmp)/tl
            # Send the answer after the prompt so the shell cannot buffer it.
            with subprocess.Popen([binary,XD,'--device',f'xd2={seed}','--save-device',changed],
                                  stdin=subprocess.PIPE,stdout=subprocess.PIPE,
                                  stderr=subprocess.PIPE) as proc:
                try:
                    proc.stdin.write(f'mount -rw /mnt xd2\ncd /mnt\n{tl} dip18 -c\n'.encode())
                    proc.stdin.flush()
                    output = b''
                    deadline = time.monotonic()+12
                    while b'?' not in output:
                        remaining = deadline-time.monotonic()
                        assert remaining>0 and pipe_ready(proc.stdout,remaining), tl
                        data = os.read(proc.stdout.fileno(),4096)
                        assert data, (tl,output)
                        output+=data
                    assert 'выбором инструмента?'.encode() in output, output
                    tail,err = proc.communicate(b'y\n',timeout=10)
                    assert proc.returncode==0 and not err and tail==b'y\n', (tl,tail,err)
                finally:
                    if proc.poll() is None:
                        proc.kill()
            # The name written by ModelIO comes from the model header.
            assert run(script.replace('dip18','DIP18'),'--device',f'xd2={changed}').endswith(expected)
            checked.update([tn,tl])
        assert run('mount /mnt xd2\ncd /mnt\nfed.536.pas -h',
                   '--device',f'xd2={seed}').endswith(b'fed file_name\n')
        checked.add('fed.536.pas')
        for name in ('new.613.pas','new.661.pas'):
            assert b'<model>' in run(name+' -h')
            missing = subprocess.run([binary,XD],input=(name+' missingModel\n').encode(),
                                     capture_output=True,timeout=10)
            assert missing.returncode==1 and b'missingModel.mdl' in missing.stderr, missing
            changed = Path(tmp)/name
            run(f'mount -rw /mnt xd2\ncd /mnt\n{name} dip18',
                '--device',f'xd2={seed}','--save-device',changed)
            volume = mkxd.Volume.load(changed)
            entries = volume.read_dir(volume.inode(0))
            assert any(n=='DIP18.mdl' and volume.inode(i).eof>0 for n,i,_ in entries)
            assert run('mount /mnt xd2\ncd /mnt\ntn.617.pas DIP18',
                       '--device',f'xd2={changed}').endswith(expected)
            checked.add(name)
        shifted = []
        for name in ('shift.614.pas','shift.662.pas'):
            changed = Path(tmp)/name
            run(f'mount -rw /mnt xd2\ncd /mnt\n{name} dip18',
                '--device',f'xd2={seed}','--save-device',changed)
            volume = mkxd.Volume.load(changed)
            entries = volume.read_dir(volume.inode(0))
            inode = next(i for n,i,_ in entries if n=='DIP18.mdl')
            shifted.append(volume.read_file(volume.inode(inode)))
            assert run('mount /mnt xd2\ncd /mnt\ntn.617.pas DIP18',
                       '--device',f'xd2={changed}').endswith(expected)
            checked.add(name)
        original = (ROOT.parent/'src/users/eugene/ped-exciv/dip18.mdl').read_bytes()
        assert shifted[0]==shifted[1] and shifted[0]!=original
    assert digest==hashlib.sha256(seed.read_bytes()).digest()
    return checked


def floppy(binary,folder):
    # 360 KiB FAT12, two FATs, one empty file at the start of the root.
    image = bytearray(360*1024)
    image[:11] = b'\xeb\x3c\x90MSDOS5.0'
    struct.pack_into('<HBHBHHBHHHI',image,11,512,2,1,2,112,720,253,2,9,2,0)
    image[510:515] = b'\x55\xaa\xfd\xff\xff'
    image[1536:1539] = image[512:515]
    image[2560:2572] = b'HELLO   TXT '
    seed = folder/'fd.img'
    seed.write_bytes(image)
    args = [binary,XD,'--media',f'fd0={seed}']
    protected = subprocess.run(args,input=b'msex.pas\n',capture_output=True,timeout=8)
    assert protected.returncode==1 and b'write-protected' in protected.stderr, protected
    names = {'msex.pas','msex.336.pas','msflx.pas'}
    for name in sorted(names):
        delete = name=='msflx.pas'
        command = name+(' /dev/fd0' if delete else '')
        # A later task must see both the keyboard table and its reset.
        setup = 'setkb.282.pas 161 231\nsetkb.282.pas 171 033\n'
        if name!='msex.336.pas':
            setup += 'setkb.282.pas -i\n'
        keys = {'msex.336.pas': b'qy', 'msex.pas': b'\x1b[21~y',
                'msflx.pas': b'dy\x1b'}[name]
        dest = folder/(name+'.img')
        with subprocess.Popen([*args,'--save-device',dest],stdin=subprocess.PIPE,
                              stdout=subprocess.PIPE,stderr=subprocess.PIPE) as proc:
            try:
                proc.stdin.write((setup+command+'\n').encode())
                proc.stdin.flush()
                output = b''
                deadline = time.monotonic()+10
                while b'HELLO' not in output:
                    remaining = deadline-time.monotonic()
                    assert remaining>0 and pipe_ready(proc.stdout,remaining), name
                    chunk = os.read(proc.stdout.fileno(),4096)
                    assert chunk, (name,output[-100:])
                    output += chunk
                tail,err = proc.communicate(keys,timeout=10)
                assert proc.returncode==0 and not err, (name,tail[-100:],err)
            finally:
                if proc.poll() is None:
                    proc.kill()
        saved = dest.read_bytes()
        if delete:
            assert saved[2560]==0xe5 and saved[:2560]==image[:2560] and saved[2592:]==image[2592:]
        else:
            assert saved==image
    assert seed.read_bytes()==image
    return names | {'setkb.282.pas'}


def logical_disk(binary,folder,run):
    seed = binary.parent/'ped.dsk'
    for i,command in enumerate(('ld.81.pas ld0 test.img -c s=12','ld.81.pas ld1 test.img')):
        saved = folder/f'ld{i}.dsk'
        out = run('mount -rw /mnt xd2\ncd /mnt\n'+command+'\nps',
                  '--device',f'xd2={seed}','--save-device',saved)
        assert b'ld.81.pas running' in out, out
        volume = mkxd.Volume.load(saved)
        entries = [k for n,k,_ in volume.read_dir(volume.inode(0)) if n=='test.img']
        assert len(entries)==1, entries
        data = volume.read_file(volume.inode(entries[0]))
        assert len(data)==4096+28 and data[-8:]==struct.pack('<I',12)+b'CXE\0'
        seed = saved
    # mkfs reads its confirmation directly from the keyboard after the
    # shell has consumed the command. Don't feed the response as a command.
    formatted = folder/'ld-formatted.dsk'
    prefix = 'mount -rw /mnt xd2\ncd /mnt\n'
    args = [binary,XD,'--device',f'xd2={seed}','--save-device',formatted]
    with subprocess.Popen(args,stdin=subprocess.PIPE,stdout=subprocess.PIPE,
                          stderr=subprocess.PIPE) as proc:
        def until(marker):
            data = b''
            deadline = time.monotonic()+10
            while marker not in data:
                remaining = deadline-time.monotonic()
                assert remaining>0 and pipe_ready(proc.stdout,remaining), data
                chunk = os.read(proc.stdout.fileno(),4096)
                assert chunk, data
                data += chunk
            return data
        try:
            proc.stdin.write((prefix+'mkdir point\nld.81.pas ld0 test.img\nmkfs ld0 TEST\n').encode())
            proc.stdin.flush()
            assert b'ld0' in until(b'sure?')
            proc.stdin.write(b'y')
            proc.stdin.flush()
            until(b'y\n')
            out,err = proc.communicate(b'mount -rw point ld0\necho persistent >point/note\n'
                                       b'unmount point\nmount point ld0\ncat point/note\n'
                                       b'unmount point\n',timeout=10)
            assert proc.returncode==0 and not err, (out,err)
            assert out.count(b'[TEST] mounted')==2 and out.endswith(b'persistent\n'), out
        finally:
            if proc.poll() is None:
                proc.kill()

    saved = folder/'ld-shutdown.dsk'
    commands = prefix+'ld.81.pas ld1 test.img\nmount -rw point ld1\n'
    out = run(commands+'cat point/note\necho shutdown >point/note',
              '--device',f'xd2={formatted}','--save-device',saved)
    assert out.endswith(b'persistent\n'), out
    # Pin the volume with the current directory, then stop its owner.
    # The pinned mount must become read-only and the name reusable.
    script = (commands+'ps\nmount point ld1\nmkfs ld1\ncd point\nkill 2\n'
              'cat note\necho bad >note\ncd ..\nunmount point\nmount point ld1\n'
              'ld.81.pas ld1 test.img\nmount point ld1\ncat point/note\nunmount point\n')
    result = subprocess.run([binary,XD,'--device',f'xd2={saved}','--save-device',folder/'ld-stop.dsk'],
                            input=script.encode(),capture_output=True,timeout=10)
    assert result.returncode==1 and b'2 ld.81.pas running' in result.stdout, result
    assert result.stdout.count(b'shutdown\n')==2, result
    assert b'HALT 130' in result.stderr and b'read-only' in result.stderr, result
    assert b'defErrors 143' in result.stderr and b'unknown task' not in result.stderr, result


def offline_net(binary,folder):
    disk = folder/'disk'
    original = bytes(range(256))*4
    disk.write_bytes(original)
    frame = folder/'request'
    def packet(data,src=1,dst=200):
        return (struct.pack('<BBH',src,dst,len(data))+data).ljust(512,b'\0')
    def request(name,data,unit='',error=b'',protected=False):
        frame.write_bytes(data)
        reply = folder/(name+'.reply')
        args = [binary,XD,'--media',f'arc0={frame}']
        if not protected:
            args += ['--save-device',reply]
        if unit:
            args += ['--media',f'{unit}={disk}','--save-device',folder/(name+'.disk')]
        command = name+(' c=1' if unit=='dos0' else '')
        result = subprocess.run(args,input=(command+'\n').encode(),capture_output=True,timeout=8)
        assert frame.read_bytes()==data and disk.read_bytes()==original
        if error:
            assert result.returncode==1 and error in result.stderr, result
        else:
            assert result.returncode==0 and not result.stderr, result
            return reply.read_bytes()
    echo = 'ipecho.140.pas'
    data = b'hello\0\xff'
    request(echo,packet(data),error=b'needs --save-device',protected=True)
    request(echo,bytes(512),error=b'invalid frame length')
    assert request(echo,packet(data))==packet(data,200,1)
    for name,unit,addr in [('pc.144.pas','dk5',4),('pcn.145.pas','dos0',1)]:
        # One read spanning two sectors and requiring two response frames.
        read = struct.pack('<6i',1,44,17,0,0,600)
        answer = request(name,packet(read)+bytes(512),unit)
        expected = b''.join(packet(struct.pack('<4i',44,pos,n,600)+original[17+pos:17+pos+n],200,addr)
                            for pos,n in [(0,492),(492,108)])
        assert answer==expected, (name,answer[:24],answer[512:536])
        assert (folder/(name+'.disk')).read_bytes()==original
        (folder/(name+'.disk')).unlink()
        (folder/(name+'.reply')).unlink()
        write = struct.pack('<6i',2,45,511,0,3,3)+b'XYZ'
        assert request(name,packet(write),unit)==packet(struct.pack('<4i',45,0,0,0),200,addr)
        assert (folder/(name+'.disk')).read_bytes()==original[:511]+b'XYZ'+original[514:]
    return {echo,'pc.144.pas','pcn.145.pas'}


def archives(binary,folder,run):
    seed = folder/'archive-source.dsk'
    disk = mkxd.Volume.blank(4,'ARCHIVE',0)
    files = {'tiny':b'x','empty':b'', 'binary':bytes(range(256))*40+b'hello'}
    disk._extend_root([(name,disk.store_file(data,0,0),mkxd.D_FILE)
                       for name,data in files.items()])
    disk.save(seed)
    mount = 'mount -rw /mnt xd2\ncd /mnt\n'
    for tag,create,listing,extract in (
        ('kar','kar.pas -q tiny tinycopy\nkar.pas -q * data','kar.pas -l data','kar.pas -qdt ../data.kar'),
        ('pkr','pkr.pas -q data *','pkr.pas -l data','pkr.pas -q ../data'),
        ('small','pkr.pas -mq data *','pkr.pas -l data','pkr.pas -q ../data')):
        packed = folder/(tag+'-archive.dsk')
        saved = folder/(tag+'-restore.dsk')
        out = run(mount+create,'--device',f'xd2={seed}','--save-device',packed)
        if tag=='kar':
            assert b'save  tiny' in out and b'tinycopy.kar' in out, out
        else:
            assert b'%' in out, out
        out = run(mount+listing+'\nmkdir dest\ncd dest\n'+extract,
                  '--device',f'xd2={packed}','--save-device',saved)
        disk = mkxd.Volume.load(saved)
        dest = next(i for n,i,_ in disk.read_dir(disk.inode(0)) if n=='dest')
        actual = {n:disk.read_file(disk.inode(i)) for n,i,k in disk.read_dir(disk.inode(dest))
                  if n in files}
        assert actual==files and all(name.encode() in out for name in files), tag

    saved = folder/'packed-code.dsk'
    run(mount+'pkc.pas -qv ascii BIN=/bin\npkc.pas -qv hi BIN=/bin',
        '--device',f'xd2={seed}','--save-device',saved)
    # Only kernel imports remain external. The command must find its own
    # library modules even after restarting without /bin on the search path.
    start = 'mount /mnt xd2\ncd /mnt\nset BIN=". /sys"\n'
    out = run(start+'ascii.cod -t\nhi.cod -h','--device',f'xd2={saved}')
    assert out.endswith(run('/bin/ascii.cod -t\n/bin/hi.cod -h')), out[-200:]
    disk = mkxd.Volume.load(saved)
    index = next(i for n,i,_ in disk.read_dir(disk.inode(0)) if n=='ascii.cod')
    data = disk.read_file(disk.inode(index))
    size = struct.unpack_from('<I',data,44)[0]*4
    assert data[size+64:size+73]==b'Terminal\0'
    for bad,reason in ((data[:-4],b'truncated packed module'),
                       (data+data[:size],b'duplicate packed root'),
                       (data[:size]+bytes(64),b'invalid packed size'),
                       (data[:44]+bytes(4)+data[48:],b'invalid .cod trailing data')):
        disk = mkxd.Volume.blank(4,'INVALID',0)
        disk._extend_root([('ascii.cod',disk.store_file(bad,0,0),mkxd.D_FILE)])
        broken = folder/'invalid-code.dsk'
        disk.save(broken)
        result = subprocess.run([binary,XD,'--device',f'xd2={broken}'],
                                input=(start+'ascii.cod -t\n').encode(),capture_output=True,timeout=15)
        assert result.returncode==1 and reason in result.stderr, result.stderr
    return {'kar.pas','pkr.pas','pkc.pas'}


def cad_libraries(binary,folder,run):
    import xml.etree.ElementTree as xml
    source = ROOT.parent/'src/users/eugene/ped-exciv'
    resources = mkxd.Volume.load(binary.parent/'ped.dsk')
    # Keep fonts and tool settings but omit all existing models. PED must
    # reopen the new files, even on a case-insensitive host.
    disk = mkxd.Volume.blank(4,'LIB',0)
    disk._extend_root([(n,disk.store_file(resources.read_file(resources.inode(i)),0,0),mkxd.D_FILE)
                       for n,i,_ in resources.read_dir(resources.inode(0))
                       if n.endswith('.bmf') or n=='ped.tools'])
    seed = folder/'tools.dsk'
    disk.save(seed)
    def generate(name,commands,volume=seed):
        dest = folder/(name+'.dsk')
        output = run('mount -rw /mnt xd2\ncd /mnt\n'+commands,
                     '--device',f'xd2={volume}','--save-device',dest)
        image = mkxd.Volume.load(dest)
        files = {n:image.read_file(image.inode(i)) for n,i,_ in image.read_dir(image.inode(0))
                 if n.endswith(('.mdl','.svg'))}
        return dest,files,output
    def reopen(dest,model):
        out = run('mount /mnt xd2\ncd /mnt\ntn.602.pas '+model,'--device',f'xd2={dest}')
        assert 'разрывов в цепях питания'.encode() in out, out
    def words(data):
        return struct.unpack('<%di'%(len(data)//4),data)
    def meaningful(data):
        # Compare the table, lists, objects and packed segments. Old files
        # retain unused bytes after the NUL of the chip name and last record.
        w = words(data)
        assert w[0]==22 and w[1]>0
        last = w[w[1]+1]
        assert w[last]&255==5
        end = 4*(last+3+w[last+1]*3)
        name = (w[2]+11)*4
        return data[:data.index(b'\0',name,name+16)]+data[name+16:end]
    checked = set()
    board = (source.parent/'ped/mbus.mdl').read_bytes()
    broken = bytearray(board)
    pin = struct.unpack_from('<i',board,4*(2+4))[0]
    assert struct.unpack_from('<4i',board,4*pin)==(4*256+1,0,3,5)
    struct.pack_into('<2i',broken,4*(pin+2),-1,-1)
    # Put a chip in a spare slot in signal 259. SetSig must UnTie it
    # during iteration while retaining all the valid pins.
    w = words(board)
    tied = w[w[2+259]+2]
    spare = tied+1+w[tied+1:tied+1+w[tied]].index(-1)
    struct.pack_into('<i',broken,4*spare,5)
    disk = mkxd.Volume.blank(4,'BOARD',0)
    disk._extend_root([('mbus.mdl',disk.store_file(bytes(broken),0,0),mkxd.D_FILE)])
    damaged = folder/'broken.dsk'
    disk.save(damaged)
    for cmd in ('bad','bad10'):
        dest,files,_ = generate(cmd,cmd+'.pas mbus',damaged)
        assert files['mbus.mdl'][:len(board)]==board
        _,again,_ = generate(cmd+'-reload',cmd+'.pas mbus',dest)
        assert again==files
        checked.add(cmd+'.pas')
    invalid = bytearray(board)
    struct.pack_into('<i',invalid,4*(pin+2),w[1])
    disk = mkxd.Volume.blank(4,'INVALID',0)
    disk._extend_root([('mbus.mdl',disk.store_file(bytes(invalid),0,0),mkxd.D_FILE)])
    corrupt = folder/'invalid.dsk'
    disk.save(corrupt)
    failure = subprocess.run([binary,XD,'--device',f'xd2={corrupt}'],
                             input=b'mount /mnt xd2\ncd /mnt\nbad.pas mbus\nhello.pas\n',
                             capture_output=True,timeout=10)
    assert failure.returncode==1 and b'invalid model' in failure.stderr, failure
    assert b'hello' in failure.stdout.lower(), failure
    for cmd,count in [('genlib',22),('genlib6',21),('genlib_iv',21)]:
        dest,files,out = generate(cmd,cmd+'.pas')
        assert len(files)==count and b'DIP64\n' in out, (cmd,files.keys())
        for ref in source.glob('*.mdl'):
            key = ref.stem.upper()+'.mdl'
            assert meaningful(files[key])==meaningful(ref.read_bytes()), (cmd,key)
        reopen(dest,'DIP8')
        checked.add(cmd+'.pas')
    for cmd in ('genlib_cds','genlib10'):
        dest,files,_ = generate(cmd,cmd+'.pas')
        assert set(files)=={'SNP59.mdl','PLAN18.mdl'}
        w = words(files['SNP59.mdl'])
        root = w[2]
        assert w[:2]==(22,97) and w[root+1]==w[root+3]==96
        assert w[root+5:root+7]==(31*96,192)
        reopen(dest,'PLAN18')
        checked.add(cmd+'.pas')
    for cmd in ('cremdl','cremdl10'):
        dest,files,_ = generate(cmd,cmd+'.pas -q demo p=8 d=3 x=6 y=6\n'+cmd+'.pas -q strip p=4 s=2')
        for name,pins in [('demo',[(0,0),(96,0),(192,0),(288,0),(288,288),(192,288),(96,288),(0,288)]),
                          ('strip',[(0,0),(96,0),(192,0),(288,0)])]:
            w = words(files[name+'.mdl'])
            assert w[:2]==(22,1+len(pins))
            root = w[2]
            if name=='demo':
                assert w[root+5:root+7]==(288,288)
            for i,(x,y) in enumerate(pins):
                idx = w[w[root+4]+1+i]
                assert idx==w[w[root+2]+1+i]
                start = w[2+idx]
                assert w[start:start+6]==(idx*256+2,-1,i,0,x,y)
        reopen(dest,'demo')
        checked.add(cmd+'.pas')
    for cmd in ('plotter','plotter_leo'):
        _,files,_ = generate(cmd,cmd+'.pas >test.svg')
        svg = xml.fromstring(files['test.svg'])
        ns = '{http://www.w3.org/2000/svg}'
        assert svg.tag==ns+'svg' and svg[0].get('transform')=='scale(1,-1)'
        line,circle = svg[0]
        assert line.tag==ns+'line' and line.attrib==dict(x1='0',y1='0',x2='200',y2='200')
        assert circle.tag==ns+'circle' and circle.attrib==dict(cx='100',cy='100',r='80')
        checked.add(cmd+'.pas')
    return checked


def interact(binary,source,target,command,prompt,reply,readonly=False):
    mount = ("mount" if readonly else "mount -rw") + " /mnt xd2\ncd /mnt\n"
    args = [binary,XD,'--device',f'xd2={source}','--save-device',target]
    return reply_to_prompt(args,mount+command,prompt,reply)


def reply_to_prompt(args,command,prompt,reply):
    with subprocess.Popen(args,stdin=subprocess.PIPE,stdout=subprocess.PIPE,
                          stderr=subprocess.PIPE) as proc:
        try:
            proc.stdin.write((command+'\n').encode())
            proc.stdin.flush()
            text = b''
            deadline = time.monotonic()+10
            while prompt not in text:
                left = deadline-time.monotonic()
                assert left>0 and pipe_ready(proc.stdout,left), text[-100:]
                block = os.read(proc.stdout.fileno(),4096)
                assert block, text[-100:]
                text += block
            rest,err = proc.communicate(reply,timeout=10)
            assert not err and proc.returncode==0, (rest[-100:],err)
            return text+rest
        finally:
            if proc.poll() is None:
                proc.kill()
                proc.wait()


def cad_editors(binary,folder):
    source = binary.parent/'ped.dsk'
    def edit(cmd,reply,volume=source):
        path = folder/(cmd+'.dsk')
        prompt = 'Имя сигнала: ' if cmd.startswith('sig') else 'Имя компонента: '
        out = interact(binary,volume,path,cmd+'.pas mbus',prompt.encode(),reply.encode())
        return path,out.decode()
    def board(path):
        disk = mkxd.Volume.load(path)
        inode = next(i for n,i,_ in disk.read_dir(disk.inode(0)) if n=='mbus.mdl')
        data = disk.read_file(disk.inode(inode))
        w = struct.unpack('<%di'%(len(data)//4),data)
        chips,signals,segments = {},{},Counter()
        for i in w[2:2+w[1]]:
            tag = w[i]&255
            name = data[4*i+44:4*i+60].split(b'\0')[0].decode('koi8-r')
            if tag==3:
                chips[name] = w[i+4:i+7]
            elif tag==0:
                signals[name] = w[i+6]
                if w[i+4]==-1:
                    continue
                chain = w[2+w[i+4]]
                assert w[chain]&255==5
                for j in range(chain+3,chain+3+3*w[chain+1],3):
                    start,end,flags = w[j:j+3]
                    radius = (flags&0xffffffff)>>20
                    x = (start&65535)+radius-32768
                    y = ((start>>16)&65535)+radius-32768
                    if x==(end&65535)-radius-32768 and y==((end>>16)&65535)-radius-32768:
                        segments[(name,x,y)] += 1
                    else:
                        segments[(name,start,end,flags)] += 1
        return chips,signals,segments,w[1]
    original,signals,tracks,count = board(source)
    assert original['D1']==(1008,5568,0) and signals['GND']==5
    renamed,text = edit('sig','GND\nfixed\nfantom\npower\nname\nЗЕМЛЯ\nbye\n\n')
    assert 'Сигнал ЗЕМЛЯ' in text
    expected = dict(signals)
    del expected['GND']
    expected['ЗЕМЛЯ'] = 2
    assert board(renamed)[1]==expected
    restored,text = edit('sig10','ЗЕМЛЯ\nname\nGND\npower\nfantom\nfixed\nbye\n\n',renamed)
    assert 'Атрибуты : fantom' in text
    assert board(restored)==board(source)
    # The confirmation is one keystroke, followed by the next line command.
    moved,text = edit('chp','D1\nmove\n1280\n4000\n1\nybye\n\n')
    assert '1280 4000' in text
    rotated = tracks.copy()
    pads = [(dx,dy) for dx in range(0,960,96) for dy in (0,288)]
    for dx,dy in pads:
        point, = [p for p in tracks if p[1:]==(1008+dx,5568+dy)]
        assert rotated.pop(point)==1
        rotated[(point[0],1280+dy,4000-dx)] += 1
    assert board(moved)==(dict(original,D1=(1280,4000,1)),signals,rotated,count)
    positioned,text = edit('chp10','D1\nposition\n1008\n5568\n0\nybye\n\n',moved)
    assert 'Координаты: 1280 4000' in text
    assert board(positioned)==(original,signals,rotated,count)
    rebuilt = folder/'rebuilt.dsk'
    interact(binary,source,rebuilt,'chp.pas mbus','Имя компонента'.encode(),
             b'D1\ndelete\ninsert\nmove\n1200\n4200\n2\nnbye\n\n')
    assert board(rebuilt)==board(source)
    removed = folder/'removed.dsk'
    interact(binary,source,removed,'chp10.pas mbus','Имя компонента'.encode(),b'D1\nkill\n\n')
    chips,after,remaining,total = board(removed)
    assert chips=={k:v for k,v in original.items() if k!='D1'}
    assert after==signals and total==count-21 and sum(remaining.values())==sum(tracks.values())-20
    return {'sig.pas','sig10.pas','chp.pas','chp10.pas'}


def legacy_io(binary,folder,run):
    for name in ('pc_t9p5d7.pas','m2_t9p5d7.pas'):
        assert run(name)==b'PERMITS IMPOSSIBLE CASE LABEL...9.5-7 '
    mount = 'mount -rw /mnt xd2\ncd /mnt\n'
    seed = folder/'legacy.dsk'
    saved = folder/'converted.dsk'
    disk = mkxd.Volume.blank(4,'LEGACY',0)
    values = bytes(range(256))*8
    items = {'tabs':b't\tab\r\n'*1500,'lines':b'a\x1e'*2100,'empty':b'',
             'gt.fnt':struct.pack('<5I',1,3,7,18,255),'DUMP':struct.pack('<II',123,999),
             'image':bytes(b for b in values for _ in range(8))}
    disk._extend_root([(n,disk.store_file(c,0,0),mkxd.D_FILE) for n,c in items.items()])
    disk.save(seed)
    out = run(mount+'rus.pas tabs\nrus.pas -w lines\nrus.pas empty\nfnt.pas',
              '--device',f'xd2={seed}','--save-device',saved)
    assert out.endswith(b'1, 3, 7,\n012h,0FFh,\n'), out
    assert seed.read_bytes()==disk.data
    def read(path,name):
        volume = mkxd.Volume.load(path)
        entries = [i for n,i,_ in volume.read_dir(volume.inode(0)) if n==name]
        assert len(entries)==1, name
        return volume.read_file(volume.inode(entries[0]))
    assert read(saved,'tabs')==b't       ab\n'*1500
    assert read(saved,'lines')==b'a\r\n'*2100
    assert read(saved,'empty')==b''

    inspected = folder/'inspected.dsk'
    assert b'00000001=000003E7' in interact(binary,seed,inspected,'dmp.pas',b'00000000=0000007B',b'1/q')
    assert read(inspected,'DUMP')==items['DUMP']
    encoded,decoded = folder/'encoded.dsk',folder/'decoded.dsk'
    interact(binary,seed,encoded,'prg48.pas -w image',b'Output name?',b'out.abs\n')
    data = read(encoded,'out.abs')
    assert len(data)==64*39+7
    for i in range(64):
        record = data[i*39:(i+1)*39]
        assert record[:6]==struct.pack('<HHH',1,38,i*32)
        assert record[6:-1]==values[i*32:(i+1)*32] and sum(record)%256==0
    assert data[-7:]==bytes([1,0,6,0,0,0,249])
    interact(binary,encoded,decoded,'prg48.pas -r out.abs',b'Output file:',b'out.rom\n')
    # readABS populates rom[adr][0] only. The other seven samples are zero.
    assert read(decoded,'out.rom')==b''.join(bytes([b])+bytes(7) for b in values)
    # Expanding tabs takes eight blocks. Fail after writing the first
    # blocks of the anonymous file, then reread the source in the same session.
    full = mkxd.Volume.blank(4,'FULL',0)
    original = b'\t'*4096
    source = full.store_file(original,0,0)
    filler = full.store_file(bytes((full.blocks_free()-3)*4096),0,0)
    full._extend_root([('tabs',source,mkxd.D_FILE),('fill',filler,mkxd.D_FILE)])
    full.save(folder/'full.dsk')
    failed = subprocess.run([binary,XD,'--device',f'xd2={folder}/full.dsk',
                             '--save-device',folder/'after-full.dsk'],
                            input=(mount+'rus.pas tabs\ncat tabs\n').encode(),
                            capture_output=True,timeout=15)
    assert failed.returncode==1 and b'defErrors 167' in failed.stderr, failed.stderr
    assert failed.stdout.split(b'\n',1)[1]==original
    # A larger font cannot fit in fnt.m's fixed 10001-word buffer.
    broken = folder/'oversize.dsk'
    bad = mkxd.Volume.blank(4,'BOUND',0)
    bad._extend_root([('gt.fnt',bad.store_file(bytes(40005),0,0),mkxd.D_FILE)])
    bad.save(broken)
    denied = subprocess.run([binary,XD,'--device',f'xd2={broken}'],
                            input=b'mount /mnt xd2\ncd /mnt\nfnt.pas\n',
                            capture_output=True,timeout=10)
    assert denied.returncode==1 and b'defErrors 132' in denied.stderr, denied
    return {'pc_t9p5d7.pas','m2_t9p5d7.pas','rus.pas','fnt.pas','dmp.pas','prg48.pas'}


def utility_sessions(binary,folder,run):
    disk = mkxd.Volume.blank(4,'TOOLS',0)
    items = {'job':b'echo $1\x1epwd\x1e', 'note':b'first line\x1esecond line\x1e',
             'events':b'CHOOSE XX-XX-XX: demo; 31-Feb-2001: skip; END; TEXT demo; Meeting END; TEXT skip; Never END.',
             'one':'143 Первый словарь\x1e'.encode('koi8-r'), 'two':'8Fh Второй словарь\n'.encode()}
    disk._extend_root([(n,disk.store_file(data,0,0),mkxd.D_FILE) for n,data in items.items()])
    seed = folder/'utilities.dsk'
    saved = folder/'accounts.dsk'
    disk.save(seed)
    start = 'mount /mnt xd2\ncd /mnt\nset ETC=.\n'
    device = ('--device',f'xd2={seed}')
    out = run(start.replace('mount ','mount -rw ')+'human.pas +c\ncat PASS.WD',
              *device,'--save-device',saved)
    assert b'G    000 root\x1eU +  000 su' in out and out.endswith(b'shell\x1e'), out
    out = run(start+'human.pas -i','--device',f'xd2={saved}')
    assert not out.split(b'\n',1)[1], out
    for name in ('mshell.pas','mshell.295.pas'):
        out = run(start+name+' <job sample',*device)
        assert out.endswith(b' sample\n/mnt\n'), out
    out = run(start+'ptp.pas +t -qht note lines=10 width=50',*device)
    assert b'Printing "note"' in out and b'first line\r\n' in out and b'second line\r\n' in out, out
    out = run(start+'remind.281.pas events',*device)
    assert b'mention for' in out and b'Meeting' in out and b'Never' not in out, out
    # The lexicon server is task 2. Resolve the same error from different
    # catalogs, stop the owner, and reuse the device name with new data.
    out = run(start+'lexicon.82.pas lang one two\nset HISTORY="[Missing: 12 34 ]"\n'
              'set MSG=/dev/lang0\nhi.pas\nset MSG=/dev/lang1\nhi.pas\n'
              'kill 2\nlexicon.82.pas lang two\nset MSG=/dev/lang0\nhi.pas',*device)
    assert out.count(b'12 34 <-')==3 and out.count('Первый словарь'.encode())==1 and out.count('Второй словарь'.encode())==2, out
    assert run('hi.pas 9999')==b'no such task 9999\n'

    # Send keys after vx takes over stdin from the line-oriented shell.
    with subprocess.Popen([binary,XD],stdin=subprocess.PIPE,stdout=subprocess.PIPE,
                          stderr=subprocess.PIPE) as proc:
        try:
            proc.stdin.write(b'set ETC=/etc\nset BIN=/bin\nvx.pas -r ascii\n')
            proc.stdin.flush()
            out = b''
            deadline = time.monotonic()+10
            while b'pc: E3' not in out:
                remaining = deadline-time.monotonic()
                assert remaining>0 and pipe_ready(proc.stdout,remaining), out[-150:]
                block = os.read(proc.stdout.fileno(),4096)
                assert block, out[-150:]
                out += block
            assert b'ascii PROCEDURE' in out and b'[ 0] BEGIN' in out, out
            rest,err = proc.communicate(b'\x1b\x1by',timeout=10)
            assert proc.returncode==0 and not err and b'Exit vx?' in rest, (rest[-100:],err)
        finally:
            if proc.poll() is None:
                proc.kill()
                proc.wait()
    return {'human.pas','mshell.pas','mshell.295.pas','ptp.pas','remind.281.pas',
            'hi.pas','lexicon.82.pas','vx.pas'}


def linked_programs(binary,folder,run,saved,bundle):
    # Reopen the saved disk in a fresh process. Only the unlinked imports
    # (e.g. lowLevel) should need the system search path.
    start = 'mount /mnt xd2\ncd /mnt\nset BIN=". /bin /sys"\n'
    outputs = ('bundle.cod -h','bundle.cod','chart.cod -t','say.cod one two')
    originals = ('/bin/hi.cod -h','/bin/hi.cod','/bin/ascii.cod -t','/bin/echo.cod one two')
    for command,original in zip(outputs,originals):
        out = run(start+command,'--device',f'xd2={saved}')
        expected = run(original)
        assert expected and out.split(b'\n',1)[1]==expected, (command,out[:120],expected[:90])

    # Corrupt one word at a time, leaving the outer MX header intact.
    words = struct.unpack('<%dI'%(len(bundle)//4),bundle)
    rel,ext,multi,init = words[20:24]
    for offset,value,reason in (
            (20,0xffffffff,b'word'),
            (rel+1,words[rel+2],b'relocation'),
            (words[ext+1],words[8],b'external import'),
            (multi+1,0,b'unused table entries'),
            (words[words[24]],0xffffffff,b'procedure'),
            (init+1,words[init+2],b'initialization order')):
        bad = bytearray(bundle)
        if offset==init+1:
            struct.pack_into('<I',bad,(init+2)*4,words[init+1])
        struct.pack_into('<I',bad,offset*4,value)
        disk = mkxd.Volume.blank(4,'BADLINK',0)
        disk._extend_root([('bundle.cod',disk.store_file(bytes(bad),0,0),mkxd.D_FILE)])
        broken = folder/'badlink.dsk'
        disk.save(broken)
        result = subprocess.run([binary,XD,'--device',f'xd2={broken}'],
                                input=(start+'bundle.cod -h\n').encode(),capture_output=True,timeout=15)
        assert result.returncode==1 and b'invalid link '+reason in result.stderr, (offset,result.stderr)


def system_utilities(binary,folder,run):
    volume = mkxd.Volume.blank(4,'TEST',0)
    volume._extend_root([('note',volume.store_file(b'hello',0,0),mkxd.D_FILE)])
    original = bytes(volume.data)
    volume._clear_bit(volume.bset_off,777)
    seed = folder/'broken.dsk'
    volume.save(seed)
    media = ('--media',f'xd2={seed}')
    assert b'check & correct' in run('fschk.pas -h',*media)
    for name in ('dsu.pas','dsu.293.pas'):
        out = run(name+' -l',*media)
        assert all(s in out for s in (b'xd2',b'8192',b'wpro')), out
    assert b'verifying completed' in run('dsu.pas -v xd2',*media)
    denied = subprocess.run([binary,XD,*media],input=b'fsdb.pas /dev/xd2 +W\n',
                            capture_output=True,timeout=15)
    assert denied.returncode and b'security violation' in denied.stdout, denied
    for name in ('fschk.pas','fsdb.pas','fsdb.294.pas'):
        command = name+' /dev/xd2'
        assert b'777' in run(command,*media)
        clean = folder/(name+'.dsk')
        run(command+' +W',*media,'--save-device',clean)
        assert clean.read_bytes()==original, name
        if name.startswith('fsdb'):
            out = run(name+' -v /dev/xd2','--media',f'xd2={clean}')
            assert b'0/0     bad/busy' in out and b'8/0     bad/busy' not in out, out[-100:]
    assert seed.read_bytes()==volume.data

    for config in ('config.pas','config.292.pas'):
        saved = folder/(config+'.dsk')
        script = 'mount -rw /mnt xd2\ncd /mnt\nset BIN=/bin\n'+config+' -m lowLevel cpu=2'
        if config=='config.pas':
            script += '\nlink.pas -aq bundle hi\nlink.pas -aq chart ascii\nlink.pas -aq say echo\nmkdir dest\necho aaa >a\necho bbb >b\noldmv.pas a b dest'
        out = run(script,'--device',f'xd2={clean}','--save-device',saved)
        disk = mkxd.Volume.load(saved)
        entries = {n:i for n,i,_ in disk.read_dir(disk.inode(0))}
        boot = disk.read_file(disk.inode(entries['lowLevel.boot']))
        assert struct.unpack_from('<II',boot)==(144,144) and b'defCodes\0' in boot and b'lowLevel\0' in boot
        read = 'mount /mnt xd2\ncd /mnt\nset BIN=/bin\n'+config+' -l lowLevel'
        if config=='config.pas':
            assert b'xRef\n' in out and b'Keyboard\n' in out, out
            bundle = disk.read_file(disk.inode(entries['bundle.cod']))
            assert struct.unpack_from('<I',bundle)==(258,) and bundle[64:71]==b'bundle\0' and len(bundle)==36820
            linked_programs(binary,folder,run,saved,bundle)
            assert 'a' not in entries and 'b' not in entries
            read += '\ncat dest/a\ncat dest/b'
        out = run(read,'--device',f'xd2={saved}')
        assert b'000 "defCodes"' in out and b'000 "lowLevel"' in out, out
        if config=='config.pas':
            assert out.endswith(b'aaa\nbbb\n'), out
    return {'fschk.pas','fsdb.pas','fsdb.294.pas','dsu.pas','dsu.293.pas',
            'config.pas','config.292.pas','link.pas','oldmv.pas'}


def scenarios(binary):
    def run(script, *args):
        result = subprocess.run([binary,XD,*args],input=(script+'\n').encode(),
                                capture_output=True,timeout=15,check=True)
        assert not result.stderr, (script,result.stderr[:300])
        return result.stdout

    for name in ('ld.81.pas','setkb.282.pas','zero.pas','nettest.pas','msex.pas',
                 'msex.336.pas','msflx.pas','pc.144.pas','pcn.145.pas','ipecho.140.pas',
                 'bcad.473.pas','chess.268.pas','chess.479.pas','chess.505.pas'):
        assert run(name+' -h').startswith(('usage: '+name+' ').encode()), name
    # Exercise failure paths without the help adapter. The shell must
    # accept the next command even after a guest pointer fault.
    for name,reason in [('t.300.pas',b'NIL pointer dereference'),
                        ('bcad.473.pas',b'font load failed'),
                        ('chess.268.pas',b'font load failed')]:
        failure = subprocess.run([binary,XD],input=(name+'\nhello.pas\n').encode(),
                                 capture_output=True,timeout=10)
        assert failure.returncode==1 and reason in failure.stderr, failure
        assert failure.stdout.endswith(b'Hello World\n'), failure
    for name in ('zero.pas','nettest.pas'):
        result = subprocess.run([binary,XD],input=(name+'\n').encode(),
                                capture_output=True,timeout=5)
        assert b'HALT -2147482623 (volume is write-protected)' in result.stderr, result
    assert run('turbohi.pas')==b'No history\n'
    assert b'<source file>' in run('turbo2x.181.pas -h')
    for name in ('run.229.pas','run.303.pas','run.329.pas'):
        assert run(name+' program')==b'I8086 buffer not found.\n'
    diagnostics = {'krest7.pas','krest7.488.pas','krest.487.pas','krest.154.pas'}
    for name in diagnostics:
        output = run(name)
        if name!='krest.154.pas':  # P2.6 writes to IGD memory
            assert b'TEST 904' in output and output.rstrip().endswith(b'KREST FINISHED'), name
    benchmarks = {'dry.pas','dry.451.pas','dry.577.pas'}
    for name in benchmarks:
        output = run(name)
        assert re.search(rb'[1-9][0-9]* drystones/second',output), (name,output)

    # Exercise the Shell -> osKernel import twice in one host process.
    pattern = 'find.177.pas /sys/os/osF*'
    matches = sorted(b'/sys/os/'+name for name in
                     (b'osFiles.m',b'osFiles.d',b'osFileSystem.m',b'osFileSystem.d'))
    assert sorted(run(pattern+'\n'+pattern).splitlines())==sorted(matches*2)
    for name in ('mshell.pas','mshell.295.pas','pm.179.pas','lexicon.82.pas'):
        assert b'usage:' in run(name+' -h').lower(), name
    assert b'chain <file name>' in run('chain.660.pas -h')
    # ModelPbl must unwind to the caller's handler, including its error message.
    failure = subprocess.run([binary,XD],input=b'chain.660.pas noSuchModel -v\n',
                             capture_output=True,timeout=15)
    assert failure.returncode==1 and b'noSuchModel.mdl' in failure.stdout, failure
    assert b'no such entry' in failure.stdout and b'HALT 1' in failure.stderr, failure
    assert run('hello.pas')==b'Hello World\n'
    assert run('heap_tst.pas num=6 str=Hi test')==b'num=6\nstr=Hi\ntest\n'
    assert run('oldls.pas /sys/pure/ASCII.d').split()==[b'/sys/pure/',b'ASCII.d']
    assert b'DEFINITION MODULE ASCII;' in run('grep.pas p=MODULE /sys/pure/ASCII.d')
    assert not run('grep.pas p=NONE999 /sys/pure/ASCII.d')
    with TemporaryDirectory() as tmp:
        seed, changed = Path(tmp)/'seed', Path(tmp)/'changed'
        vol = mkxd.Volume.blank(4,'data',0)
        files = [('profile.@',b'seed\x1e'),('list',b'z\x1ea\x1em\x1e')]
        # mx86/coSym.d v5, one module header and one inSym.access_import record.
        sym = (struct.pack('<5I',0x4d5953ff,5,20,0,0)+b'\x50Example\0MX\0\x80\x00\x8c'
               +struct.pack('<3i',0,42,7)+b'\xfd')
        files.append(('Example.sym',sym))
        files.append(('FONT10.fnt',(ROOT.parent/'src/fnt/font10.fnt').read_bytes()))
        vol._extend_root([(name,vol.store_file(data,0,0),mkxd.D_FILE) for name,data in files])
        vol.save(seed)
        out = run('mount /mnt xd2\ncd /mnt\nset SYM=.\nsk86.578.pas Example',
                  '--device',f'xd2={seed}')
        assert b'DEFINITION MODULE Example; [ no  7, ofs   42]' in out, out
        out = run('mount -rw /mnt xd2\ncd /mnt\nturbo2x.181.pas /sys/pure/ASCII.d',
                  '--device',f'xd2={seed}','--save-device',Path(tmp)/'symbols')
        assert b'no errors' in out and b'"ASCII.sym"' in out, out
        symbols = mkxd.Volume.load(Path(tmp)/'symbols')
        assert any(n=='ASCII.sym' and symbols.inode(i).eof>20
                   for n,i,_ in symbols.read_dir(symbols.inode(0)))
        out = run('mount -rw /mnt xd2\ncd /mnt\nzero.pas',
                  '--device',f'xd2={seed}','--save-device',Path(tmp)/'zero')
        assert b'  4K' in out and b'1024K' in out, out[-120:]
        cleared = mkxd.Volume.load(Path(tmp)/'zero')
        assert cleared.read_dir(cleared.inode(0))==vol.read_dir(vol.inode(0))
        assert run('nettest.pas','--save-as',Path(tmp)/'net')==b' eof = 0\n eof = 6291456\n'
        # Read through Excelsior since the file spans two indirect blocks.
        data = subprocess.run([binary,Path(tmp)/'net'],input=b'cat /DATA.NET\n',
                              capture_output=True,check=True,timeout=15)
        assert not data.stderr and len(data.stdout)==6*1024*1024
        assert data.stdout[-2:]==b'\x01\x00' and not any(data.stdout[:-2])
        # Exercise both Labtam planes and the synchronous block interface with
        # the bundled font. No terminal is attached, so a read must report EOF.
        for name in ('chess.268.pas','chess.479.pas','chess.505.pas'):
            script = f'mount /mnt xd2\ncd /mnt\n{name}\n'
            board = subprocess.run([binary,XD,'--device',f'xd2={seed}'],
                                   input=script.encode(),capture_output=True,timeout=10)
            assert board.returncode==1 and b'keyboard input closed' in board.stderr, board
        script = ('mount -rw /mnt xd2\nsort.283.pas /mnt/list\nsort.283.pas +h /mnt/list\n'
                  'set HOME=/mnt\nset DEMO=abc\nsenv.pas DEMO')
        out = run(script,'--device',f'xd2={seed}','--save-device',changed)
        assert out.split(b'\n',1)[1]==b'a\nm\nz\n'*2, out
        read = 'mount /mnt xd2\ncat /mnt/profile.@'
        assert run(read,'--device',f'xd2={changed}').endswith(b'seed\x1e%END\nDEMO="abc"\n')
        assert run(read,'--device',f'xd2={seed}').endswith(b'seed\x1e')
    workers(binary)
    checked = {'turbohi.pas','turbo2x.181.pas','sk86.578.pas','nettest.pas','zero.pas'}
    with TemporaryDirectory() as tmp:
        checked |= cad_libraries(binary,Path(tmp),run)
        checked |= cad_editors(binary,Path(tmp))
        checked |= legacy_io(binary,Path(tmp),run)
        checked |= utility_sessions(binary,Path(tmp),run)
        checked |= archives(binary,Path(tmp),run)
        checked |= system_utilities(binary,Path(tmp),run)
        logical_disk(binary,Path(tmp),run)
        checked.add('ld.81.pas')
        checked |= floppy(binary,Path(tmp))
        checked |= offline_net(binary,Path(tmp))
    return checked | diagnostics | benchmarks | ped(binary,run) | {'find.177.pas','hello.pas','heap_tst.pas','oldls.pas','grep.pas','sort.283.pas','senv.pas'}


def check(folder):
    binary = folder/'excelsior'
    digest = hashlib.sha256(XD.read_bytes()).digest()
    with (folder/'apps.csv').open() as stream:
        rows = list(csv.DictReader(stream))
    listing = subprocess.run([binary,XD],input=b'apps.pas\n',capture_output=True,
                             timeout=15,check=True)
    assert not listing.stderr and listing.stdout.decode().splitlines()==sorted(
        row['command']+'  '+row['source'] for row in rows)
    checked = scenarios(binary)
    import testutilities
    checked.update(testutilities.console(folder))
    import testarchiveapps
    checked.update(testarchiveapps.console(folder))
    import testextra
    checked.update(testextra.console(folder))
    import testwm
    checked.update(testwm.check(folder))
    if '--ped-graph' in sys.argv[2:]:
        import testpedclassic
        checked.update(testpedclassic.check(folder))
        import testpedtools
        checked.update(testpedtools.check(folder))
        import testcad
        checked.update(testcad.check(folder))
        import testfonts
        checked.update(testfonts.check(folder))
        checked.update(testutilities.graphics(folder))
        checked.update(testarchiveapps.graphics(folder))
        checked.update(testextra.graphics(folder))
        import testgames
        checked.update(testgames.check(folder))
    assert checked <= {r['command'] for r in rows}
    counts = Counter()
    with (folder/'probes.csv').open('w',newline='') as stream:
        writer = csv.writer(stream,lineterminator='\n')
        writer.writerow(['source','command','status','bytes','scenario','preview'])
        for row in rows:
            status,size,text = probe(binary,row['command'])
            counts[status]+=1
            writer.writerow([row['source'],row['command'],status,size,'ok' if row['command'] in checked else '',text])
            stream.flush()
    print(len(rows),'entries',dict(counts))
    assert digest==hashlib.sha256(XD.read_bytes()).digest()
    assert not counts['crash'], 'host process crash'
    with (folder/'probes.csv').open() as stream:
        for row in csv.DictReader(stream):
            if 'osKernel.pas PC=' in row['preview']:
                assert 'bounds' not in row['preview'], row


if __name__=='__main__':
    check(Path(sys.argv[1]).resolve())
