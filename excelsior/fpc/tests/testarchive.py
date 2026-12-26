"""Build a runtime test against generated units from the actual source tree."""
import csv
from pathlib import Path
import shlex
import subprocess
import sys

dest = Path(sys.argv[1]).resolve()
out = dest/'archive-tests'
out.mkdir(exist_ok=True)
with (dest/'report.csv').open(encoding='utf-8-sig') as f:
    units = {r['source']: dest/r['output or first diagnostic'] for r in csv.DictReader(f)
             if r['status'] in ('suite','fragment','incomplete','archive')}
paths = [units['users/eugene/'+p+'.m'] for p in (
    'pc_test/test0','pc_test/test1','pc_test/test2','pc_test/test6','cds/vector','cds/pedDigitizer','cds/ModelPbl')]
names,types,expr,loops,vector,tablet,model = [p.stem for p in paths]
(out/'archiveunits.inc').write_text(','.join(p.stem for p in paths))
# $cx cases with a PASS marker and only WriteString/WriteLn imports.
checks = {
    names: [3,8,13,14,15,16,19,21,22,26,27,32,33,35,38,40,43,51,53,54,55,56,57,58,59,63,65,69,74,75],
    types: [1,4,5,6,9,15,20,21,26,29,31,40,44,46,47,49,50,55,56,58,59,66],
    expr: [3,8,9,11,12,14,15,16,23,27,31,32,33,37,38,39,40],
}
cases = []
for unit,indices in checks.items():
    for index in indices:
        cases.append(f"    H.Output:=''; {unit}.RunCase(H,{index});")
        cases.append(f"    Check((Pos('PASS',H.Output)>0) and (Pos('FAIL',H.Output)=0),'{unit}.{index} '+H.Output);")
(out/'archivecalls.inc').write_text('\n'.join(cases)+f"""
    H.Output:='';
    {loops}.RunCase(nil,1);
    {loops}.RunCase(nil,2);
    {names}.RunCase(H,2);
    H.X:=Num(0); H.Y:=Num(7);
    {vector}.Run(H,'Vector',[Num(5),Num(7)]);
    {tablet}.Run(nil,'SetWindow',[Num(2000),Num(120),Num(200)]);
    Check(not {tablet}.Run(nil,'BusyRead',[Num(0),Num(0),Num(0)]).V.Truth,'BusyRead');
    Rejected:=False;
    try {model}.Run(H,'',[]) except on EMxFault do Rejected:=True end;
    Check(Rejected,'missing dependency');
""")
subprocess.run([*shlex.split(sys.argv[2]),'-B','-Mobjfpc','-Cr','-Co','-Ci','-gl',
                '-Furuntime','-Fusrc/sys/lib','-Fusrc/sys/pure','-Fi'+str(out),'-FU'+str(out),'-FE'+str(out),
                *['-Fu'+str(p.parent) for p in paths],'tests/testarchive.pas'],check=True)
subprocess.run([out/'testarchive'],check=True,timeout=15)
