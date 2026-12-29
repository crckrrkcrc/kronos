program rm;
{$mode objfpc}{$H+}{$B-}
uses StdIO, tskArgs, osFiles;

procedure Run;
begin
  if tskArgs.Argc<>1 then StdIO.Fail('usage: rm PATH',nil);
  osFiles.Remove(tskArgs.Arg(0));
end;

begin
  Run
end.
