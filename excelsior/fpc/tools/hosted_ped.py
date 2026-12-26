"""Build the disposable PED resource volume from the archived project files."""
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT.parents[1]/'tools'))
import mkxd


def build(target):
    source = ROOT.parent/'src/users/eugene/ped-exciv'
    files = [source/name for name in ('ped_c.bmf','ped_signs.bmf','ped.tools')]
    files.append(ROOT.parent/'src/users/cds/cds/ped_p.bmf')
    files.extend([source.parent/'ped/mbus.mdl',source.parent/'ped.1/tt.pcb'])
    files.extend(sorted(source.glob('*.mdl')))
    volume = mkxd.Volume.blank(4,'ped',0)
    volume._extend_root([(p.name,volume.store_file(p.read_bytes(),0,0),mkxd.D_FILE)
                         for p in files])
    volume.save(target)


if __name__=='__main__':
    build(Path(sys.argv[1]))
