"""Verify RPi command registration and the complete static import closure."""
import csv
from pathlib import Path
import re
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'tools'))
from rpi_cad import COMPILERS, DEVICES, ARCHIVE, STATIC, NATIVE, generate


def verify(folder):
    optional = generate(folder)
    with (ROOT.parent/'PORT-APPS.csv').open(encoding='utf-8-sig') as source:
        desktop = {row['source']:row['command'] for row in csv.DictReader(source) if row['command']}
    assert COMPILERS | DEVICES <= desktop.keys()
    assert {path:cmd for path,cmd,_ in optional} == {
        path:cmd for path,cmd in desktop.items() if path not in COMPILERS | DEVICES}
    with (folder/'rpi-apps.csv').open() as source:
        rows = list(csv.DictReader(source))
    with (ROOT/'src/INDEX.csv').open() as source:
        index = {row[0]:row[1] for row in list(csv.reader(source))[1:]}
    with (ROOT.parent/'PORT-HOSTED.csv').open(encoding='utf-8-sig') as source:
        programs = {row['source'] for row in csv.DictReader(source) if row['kind']=='program'}
    assert len(rows)==len(programs) and {r['source'] for r in rows}==programs <= index.keys()
    assert all(r['command'] or r['reason'] for r in rows)
    aliases = [r for r in rows if r['status']=='alias']
    assert any(r['source'].endswith('/dsuui.m') and r['command']=='dsu.293.pas' for r in aliases)
    for row in aliases:
        assert (ROOT.parent/row['source']).read_bytes().replace(b'\r\n',b'\n') == (
            ROOT.parent/row['reason']).read_bytes().replace(b'\r\n',b'\n')
    assert {r['source'] for r in rows if r['status']=='registered'} == (
        {path for path,_,_ in optional} | STATIC.keys() | ARCHIVE.keys() | NATIVE.keys())
    code = (folder/'exoptionalapps.pas').read_text()
    assert 'examples  platform/exrpicad.pas' in code
    assert r'msdos.137.pas /dev/fd0 PATH [LOCAL]  FAT12/16 read-only image C:\fd0.img' in code
    assert '-w overwrite same size' not in code
    assert '--media' not in code and '--save-device' not in code and '--save-as' not in code
    for row in aliases:
        assert f"Show('{row['command']}  {row['source']}');" in code
    assert "ExRpiCAD.RunGraph(T,G,'ped',726)" in code
    assert "ExRpiCAD.RunGraph(T,G,'ped',731)" in code
    assert "G.ExecuteStatic(T,'ped',726)" not in code
    assert 'ConfigureGraph' not in code and 'make -C excelsior/fpc' not in code
    assert "Show('mx.pas " not in code
    assert "Show('crc.pas " in code
    dispatcher = (folder/'exstatic.inc').read_text()
    used = set(map(int,re.findall(r'    Init(\d+)\(',dispatcher)))
    units = (folder/'exstaticuses.inc').read_text()
    assert used==set(map(int,re.findall(r'ExAot(\d+)_',units)))
    assert used==set(map(int,re.findall(r'^      (\d+): ',dispatcher,re.M)))
    virtual = set(map(int,re.findall(r"Modules\[(\d+)\]\.Name := '@",dispatcher)))
    assert virtual and virtual.isdisjoint(used)
    for row in rows:
        if row['object'] and row['status']!='alias':
            idx=int(row['object'])
            assert idx in used and Path(index[row['source']]).name.startswith(f'exaot{idx}_'),row
    by_id = {int(re.match(r'exaot(\d+)_',p.name)[1]):p for p in (ROOT/'src').rglob('exaot*_*.pas')}
    for idx in used:
        imports=set(map(int,re.findall(r'Imports\[\d+\]\.Target := (\d+);',by_id[idx].read_text())))
        assert imports <= used | virtual,idx
    print(len(rows),'programs checked,',len(used),'static units')


if __name__=='__main__':
    with tempfile.TemporaryDirectory() as tmp:
        verify(Path(tmp))
