unit load;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmShell, ExArmShellTools;

procedure ArmMain(const Api: TArmShellApi); cdecl; public name 'ArmMain';
var Options: TToolLoad;
    I: LongInt;
  {$I shelltool.inc}

begin
  Api.Service(shLoadOptions,0,@Options);
  if (Options.Count=0) or Options.Help then begin
    Text('   "load"  load codes utility program    (c) KRONOS'#10+
         'usage:'#10+
         '    load [-h] {module_name} [ALIAS=alias] [FATHER=father]'#10);
    Exit
  end;
  if (Options.Father>0) and (Options.Father<>Api.Service(shTaskId,0,nil)) then begin
    Text('TASK '); Number(Options.Father); Text('  (defErrors 143)'#10);
    Fail('load: HALT 143')
  end;
  for I:=0 to Options.Count-1 do Api.Service(shLoadCode,I,nil)
end;
end.
