program load;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, Tasks;

procedure Run;
var Options: TToolLoad;
    I: LongInt;

begin
  Tasks.LoadOptions(Options);
  if (Options.Count=0) or Options.Help then begin
    StdIO.WriteString('   "load"  load codes utility program    (c) KRONOS'#10+
         'usage:'#10+
         '    load [-h] {module_name} [ALIAS=alias] [FATHER=father]'#10);
    Exit
  end;
  if (Options.Father>0) and (Options.Father<>Tasks.SelfId) then begin
    StdIO.WriteString('TASK '); StdIO.WriteNumber(Options.Father); StdIO.WriteString('  (defErrors 143)'#10);
    StdIO.Fail('load: HALT 143')
  end;
  for I:=0 to Options.Count-1 do Tasks.LoadCode(I)
end;

begin
  Run
end.
