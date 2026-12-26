"""SDL input, gameplay and the native record layout on a scratch XD."""
from pathlib import Path
from tempfile import TemporaryDirectory
import os
import struct
import subprocess
import sys

from testoptional import ROOT, XD
from testpedtools import files
sys.path.insert(0,str(ROOT/'tools'))
import hosted_games


def check(folder):
    checked=set()
    env=dict(os.environ,SDL_VIDEODRIVER='dummy',SDL_AUDIODRIVER='dummy')
    with TemporaryDirectory() as d:
        disk=Path(d)/'boards.dsk'
        hosted_games.build(disk)
        original=files(disk)
        for kind,ids in [('robot',(700,702,712)), ('r2',(699,701,711)),
                         ('piano',(799,801,803)), ('perc',(798,800,802)),
                         ('chess',(268,479,505))]:
            for i in ids:
                app=f'{kind}.{i}.pas'
                board=kind in ('robot','r2')
                save=Path(d)/(app+'.dsk')
                args=[folder/'exgraph',disk if board else XD,app,'--smoke']
                if board:
                    args.append(save)
                if kind=='perc':
                    args.append('10000')
                r=subprocess.run(args,env=env,capture_output=True,timeout=30)
                assert r.returncode==0 and b'SDL OK 800x300' in r.stdout,(app,r.stdout,r.stderr)
                if board:
                    assert b'4 steps.' in r.stdout,r.stdout
                    data=files(save)
                    records=data.pop('.'+kind+'.best')
                    width=84 if kind=='robot' else 148
                    assert data==original and len(records)==width*(60 if kind=='robot' else 30)
                    assert records[width:width+7]==b'Player\0'
                    assert struct.unpack_from('<i',records,width+16)==(4,)
                    rules=records[width+20:width+84]
                    assert (rules[37],rules[38])==(1,2)
                checked.add(app)
        # Continue on the same volume and verify that later scores preserve
        # the earlier records, including both R2 rule tables.
        previous=Path(d)/'r2.699.pas.dsk'
        for level,steps in [(2,18),(3,30)]:
            save=Path(d)/f'level{level}.dsk'
            args=[folder/'exgraph',previous,'r2.699.pas','--smoke',save,str(level)]
            r=subprocess.run(args,env=env,capture_output=True,timeout=30,check=True)
            assert f'{steps} steps.'.encode() in r.stdout,r.stdout
            old=files(previous)['.r2.best']
            new=files(save)['.r2.best']
            assert old[:level*148]==new[:level*148]
            assert struct.unpack_from('<i',new,level*148+16)==(steps,)
            previous=save
        assert files(disk)==original
    return checked


if __name__=='__main__':
    print('Games OK',sorted(check(Path(sys.argv[1]).resolve())))
