"""Compare Pascal shell commands with XD1 code files in separate processes."""
from collections import Counter
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[1]
XD = ROOT.parent / 'xd/xd1.dsk'
sys.path.insert(0, str(ROOT.parents[1] / 'tools'))
import mkxd

# cp.mx documents the host-specific options. Pin both help texts.
CP_HELP = ('2246a53eb4b6c6bb94a9fb03051971506cf5ec11f49b2e42f8b8b0ef79564320', '60d8ead4035283362611e3e3428fd445756b5b718adcb1e1caf82ef7ffe1d613')
HELP = ('mkdir cp.mx mv.mx rm.mx mkfs mknode chmode ln tmspo patch dt find '
        'diff ascii mou txc unpkr cat echo du ls.mx')


def cases(hosted=False):
    yield from (name+' -h' for name in HELP.split())
    yield from ('cat /sys/pure/ASCII.d','du /sys/os','mkdir sample',
                'diff /sys/pure/ASCII.d /sys/pure/ASCII.d',
                'diff /sys/pure/ASCII.d /sys/pure',
                'diff /sys/os/osFiles.m /sys/os/osFiles.d',
                'find /sys/os/osF*','find /sys/os/osF* after=01/03/92','cat < /sys/pure/ASCII.d',
                'cat /sys/pure/ASCII.d /sys/os/osFiles.m','du')
    yield from ('ls.mx '+args for args in (ROOT/'tests/ls-mx.cmd').read_text().splitlines())
    yield from ('echo '+arg for arg in ('hello', 'Привет', '"a;b" c', 'a=b', 'one two three'))
    yield 'ls.mx -DF'
    # mx.pas is registered only in the separate static-shell build.
    if not hosted:
        yield 'mx.pas ls mxTEXT=/sys/util/major SYM=/sym'


def run(binary, command, save):
    args = [binary, XD]
    if save:
        args.extend(['--save-as', save])
    return subprocess.run(args, input=(command+'\n').encode(), capture_output=True, timeout=20)


def code(image):
    volume = mkxd.Volume.load(image)
    node = next(i for name,i,_ in volume.read_dir(volume.inode(0)) if name=='ls.cod')
    data = bytearray(volume.read_file(volume.inode(node)))
    # Both compilations use XD1 interfaces, so only the compilation dates vary.
    data[4:12] = bytes(8)
    return data


def compare(binary, command, folder):
    name, _, args = command.partition(' ')
    original = '/bin/'+name.split('.')[0]+'.cod '+args
    compiler = name=='mx.pas'
    if compiler:
        suffix = '\n/ls.cod -n1 /sys/os/osF*'
        original += suffix
        command += suffix
    mkdir = command=='mkdir sample'
    images = [folder/'original',folder/'pascal'] if compiler or mkdir else [None,None]
    ref = run(binary,original,images[0])
    pas = run(binary,command,images[1])
    if command=='ls.mx -DF':
        if (pas.returncode==ref.returncode==1 and pas.stdout==ref.stdout and
                b'illegal flag combination' in ref.stdout and
                pas.stderr==b'exshell: HALT(132)\n' and
                ref.stderr==b'exshell: /bin/ls.cod PC=3267: HALT 132\n'):
            return 'match'
    if pas.returncode or pas.stderr:
        raise ValueError(('Pascal',pas.returncode,pas.stderr[:250]))
    if ref.returncode or ref.stderr:
        raise ValueError(('Kronos',ref.returncode,ref.stderr[:250]))
    if mkdir:
        for image in images:
            volume = mkxd.Volume.load(image)
            if not any(n=='sample' and k & mkxd.D_DIR for n,_,k in volume.read_dir(volume.inode(0))):
                raise ValueError('missing sample directory')
    elif command=='cat /sys/pure/ASCII.d':
        disk = mkxd.Volume.load(XD)
        node = 0
        for part in args.strip('/').split('/'):
            node = next(i for n,i,_ in disk.read_dir(disk.inode(node)) if n==part)
        if disk.read_file(disk.inode(node))!=pas.stdout:
            raise ValueError('cat differs from XD file contents')
    elif not pas.stdout:
        raise ValueError('empty Pascal output')
    a,b = ref.stdout,pas.stdout
    if compiler:
        if not a.endswith(b'/sys/os/\nosFiles.m\nosFiles.d\nosFileSystem.m\nosFileSystem.d\n'):
            raise ValueError('rebuilt ls failed')
        if code(images[0])!=code(images[1]):
            raise ValueError('different ls.cod')
        a,b = [re.sub(rb' time +[-0-9]+cp \+ [-0-9]+io',b'',out) for out in (a,b)]
    if a==b and (a or mkdir):
        return 'match'
    if command=='patch -h' and b==b'XD files only. The original -mem mode is unavailable.\n'+a:
        return 'help_difference'
    if command=='cp.mx -h' and (hashlib.sha256(a).hexdigest(),hashlib.sha256(b).hexdigest())==CP_HELP:
        return 'help_difference'
    raise ValueError(('output',len(a),len(b),a[-140:],b[-140:]))


def main(binary, report):
    rows = []
    for command in cases(hosted='--hosted' in sys.argv[3:]):
        row = dict(command=command)
        try:
            with TemporaryDirectory() as tmp:
                row['status'] = compare(binary,command,Path(tmp))
        except Exception as exc:
            row.update(status='failed',detail=str(exc))
        rows.append(row)
        if row['status']!='match':
            print(row['status'], command, row.get('detail',''))
    report.parent.mkdir(parents=True, exist_ok=True)
    report.write_text(json.dumps(rows,ensure_ascii=False,indent=2)+'\n')
    counts = Counter(row['status'] for row in rows)
    print(len(rows),'cases,',len({row['command'].split()[0] for row in rows}),'commands',dict(counts))
    return int(bool(counts['failed']) or ('--strict' in sys.argv[3:] and counts['match']!=len(rows)))


if __name__=='__main__':
    sys.exit(main(Path(sys.argv[1]).resolve(),Path(sys.argv[2])))
