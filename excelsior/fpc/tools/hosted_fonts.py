"""Prepare an XD workspace with copies of the three original font formats."""
from pathlib import Path
import sys
from hosted_ped import ROOT, mkxd


def build(target):
    src = ROOT.parent/'src'
    users = src/'users'
    data = {'FONT10.fnt': (src/'fnt/font10.fnt').read_bytes(),
            'PM.fnt': (users/'leo/fed/pm.fnt').read_bytes()}
    for folder,pattern in [('cds/cds','*.bmf'),('leo/fed','*.fnt'),('bCad','*.plf')]:
        for path in sorted((users/folder).glob(pattern)):
            if path.name.lower()!='pm.fnt':
                data[path.name] = path.read_bytes()
    for name in ('bcDesk1.fnt','bcDesk2.fnt','bcSpec.fnt','bcPM.fnt','bcMain.plf'):
        path = next(p for p in (users/'bCad').iterdir() if p.name.lower()==name.lower())
        data.pop(path.name,None)
        data[name] = path.read_bytes()
    disk = mkxd.Volume.blank(4,'fonts',0)
    disk._extend_root([(n,disk.store_file(b,0,0),mkxd.D_FILE) for n,b in data.items()])
    disk.save(target)


if __name__=='__main__':
    build(Path(sys.argv[1]))
