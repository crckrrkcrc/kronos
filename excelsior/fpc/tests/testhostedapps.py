"""Exercise registered programs via osBoot on disposable volumes."""
from pathlib import Path
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT.parents[1]/'tools'))
import mkxd


def check(binary):
    def run(script, *options, error=None):
        result = subprocess.run([binary,ROOT.parent/'xd/xd1.dsk',*options],
                                input=script.encode(),capture_output=True,timeout=30)
        if result.returncode != int(error is not None) or (
                error not in result.stderr if error else result.stderr):
            raise AssertionError((script,result.returncode,result.stderr,result.stdout[-200:]))
        return result.stdout

    assert b'360c:' in run('ascii -t\n')
    assert b'echo /bin/echo.cod code=' in run('load /bin/echo.cod\n')
    assert b'time = ' in run('time echo timed\n')
    assert b'Tue  Feb 29  13:14.' in run('dt 29/02/2000,13:14.15\ndt\n')
    run('patch -mem\n', error=b'only XD files')
    with TemporaryDirectory() as tmp:
        seed, saved = Path(tmp)/'seed',Path(tmp)/'saved'
        volume = mkxd.Volume.blank(4,'audit',0)
        payload = bytes(range(256))*19+b'last'
        archive = bytes(4080)+struct.pack('<4I',len(payload),0x0302,0,0)+payload
        volume._extend_root([(name,volume.store_file(data,0,0),mkxd.D_FILE)
                             for name,data in [('archive',archive),('pc',b'a\r\nb\rc\n')]])
        volume.save(seed)
        device = ('--device',f'xd2={seed}')
        run('mkfs xd2\n',*device,error=b'--save-device')
        run('tmspo missing\n',error=b'tmspo.create()')
        out = run('''mou /mnt xd2
cd /mnt
txc pc kr -Fp
unpkr archive extracted
cp.mx -q kr copy
mv.mx -q copy moved
ln -q moved link
chmode -q link pro=--rw-r-----
mknode pointer mou0 pro=--rw-r-----
rm.mx -q moved
cd /
mou /mnt -r
''',*device,'--save-device',saved)
        assert b'is released' in out
        disk = mkxd.Volume.load(saved)
        entries = {n:(i,k) for n,i,k in disk.read_dir(disk.inode(0))}
        assert 'copy' not in entries and 'moved' not in entries
        assert entries['pointer'][1]==mkxd.D_ESC
        assert disk.inode(entries['link'][0]).pro==0xFB9
        for name,expected in [('kr',b'a\x1eb\x1ec\x1e'),('link',b'a\x1eb\x1ec\x1e'),('extracted',payload)]:
            assert disk.read_file(disk.inode(entries[name][0]))==expected, name
    print('Hosted command execution, device errors and saved file contents OK')


if __name__=='__main__':
    check(Path(sys.argv[1]).resolve())
