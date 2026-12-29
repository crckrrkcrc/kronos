program UsrUs;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, tskArgs, Tasks;

procedure Run;

begin
  if tskArgs.Argc<>0 then StdIO.Fail('us: unexpected argument');
  Tasks.ChangePrivilege
end;

begin
  Run
end.
