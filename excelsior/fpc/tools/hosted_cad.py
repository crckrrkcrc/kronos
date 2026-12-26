"""Seed a disposable CDS and PWB volume using archived projects and fonts."""
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

from hosted_ped import ROOT, mkxd


def build(target):
    src = ROOT.parent/'src'
    users = src/'users'
    cds, pwb = users/'cds/cds', users/'leo/pwb'
    paths = [cds/name for name in ('ped_c.bmf','ped_p.bmf','ped_signs.bmf','tt.pcb','ee.pcb')]
    paths += [users/'eugene/ped/mbus.mdl',src/'fnt/font10.fnt',src/'sys/graph/pm.fnt']
    paths += [pwb/name for name in ('mem.con','t.con')]
    disk = mkxd.Volume.blank(8,'cad',0)
    data = {p.name:p.read_bytes() for p in paths}
    data['FONT10.fnt'] = data.pop('font10.fnt')
    data['PM.fnt'] = data.pop('pm.fnt')
    data['tt.pcb'] = data['tt.pcb'].ljust(4096,b'\0')
    for p in sorted(pwb.glob('*.pkg')):
        data[p.stem.upper()+'.pkg'] = p.read_bytes()
    disk._extend_root([(n,disk.store_file(b,0,0),mkxd.D_FILE) for n,b in data.items()])
    disk.save(target)


if __name__=='__main__':
    target, binary, boot = map(Path,sys.argv[1:])
    with TemporaryDirectory(dir=target.parent) as tmp:
        src, out = Path(tmp)/'seed', Path(tmp)/'boards'
        build(src)
        result = subprocess.run([binary,boot,'--device',f'xd2={src}','--save-device',out],
            input=b'mount -rw /mnt xd2\ncd /mnt\nchn.793.pas t -cy\nchn.793.pas mem -cy\n',
            capture_output=True,timeout=45,check=True)
        volume = mkxd.Volume.load(out)
        names = {n for n,i,t in volume.read_dir(volume.inode(0)) if t==mkxd.D_FILE}
        if result.stderr or not {'t.pwb','mem.pwb'} <= names:
            raise SystemExit(result.stderr or result.stdout[-500:])
        out.replace(target)
