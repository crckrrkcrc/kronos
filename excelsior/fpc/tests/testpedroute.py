"""Cut a real trace in SDL, repair it with tl, and reopen the saved volume."""
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

from testped import inspect

sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'tools'))
from ped_board import board, violations


def geometry():
    top = (3<<20)|(1<<12)
    bottom = (3<<20)|(2<<12)
    trace = (b'A',(0,0),(300,0),top)
    for start,end,flags,expected in (
        ((150,-100),(150,100),top,True),
        ((150,-100),(150,100),bottom,False),
        ((150,14),(150,14),top,False),
        ((150,13),(150,13),top|bottom,True),
        ((310,9),(400,20),top,True),
        ((310,10),(400,20),top,False)):
        assert bool(violations([trace,(b'B',start,end,flags)]))==expected
        assert not violations([trace,(b'A',start,end,flags)])



def check(ped, apps, boot):
    geometry()
    with TemporaryDirectory() as tmp:
        source = ped/'ped.dsk'
        cut, routed = Path(tmp)/'cut.dsk', Path(tmp)/'routed.dsk'
        subprocess.run([ped/'exped', source, 'mbus', cut, '--cut'],
                       env=dict(os.environ, SDL_VIDEODRIVER='dummy'), check=True, timeout=15)
        original = cut.read_bytes()
        command = [sys.executable, 'tools/ped_route.py', apps/'excelsior', boot, cut, 'mbus', routed]
        report = subprocess.check_output(command, timeout=230).decode()
        assert '1 → 0' in report, report
        assert cut.read_bytes()==original
        chips, tracks = inspect(cut)
        parts, actual = inspect(routed)
        assert chips==parts and tracks!=actual
        assert all(actual[key]>=count for key,count in tracks.items() if key[-1]&1)
        assert not violations(board(routed,'mbus')[1])-violations(board(cut,'mbus')[1])
        saved = routed.read_bytes()
        retry = subprocess.run(command, capture_output=True, timeout=10)
        assert retry.returncode and routed.read_bytes()==saved
        print('PED tl + tn OK, 1 → 0, fixed segments preserved')


if __name__=='__main__':
    check(*(Path(p).resolve() for p in sys.argv[1:]))
