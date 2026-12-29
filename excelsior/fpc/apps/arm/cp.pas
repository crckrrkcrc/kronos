program cp;
{$mode objfpc}{$H+}{$B-}
uses StdIO, tskArgs, osFiles;

procedure Run;
begin
  if tskArgs.Argc<>2 then StdIO.Fail('usage: cp SOURCE DEST',nil);
  osFiles.Copy(tskArgs.Arg(0),tskArgs.Arg(1));
end;

begin
  Run
end.
