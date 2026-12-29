program UsrSu;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, tskArgs, Tasks;

procedure Run;

begin
  if tskArgs.Argc<>0 then StdIO.Fail('su: unexpected argument');
  Tasks.ChangePrivilege
end;

begin
  Run
end.
