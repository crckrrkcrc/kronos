program mkdir;
{$mode objfpc}{$H+}{$B-}
uses StdIO, tskArgs, osFiles;

procedure Run;
var I: LongInt;
begin
  if tskArgs.WordCount=0 then
    StdIO.WriteString('  "mkdir"  make directories utility program     (c) KRONOS'#10+
      'run'#10'   mkdir {directory_name}'#10'                                    Leopold, Dec 18 89'#10,-1)
  else for I:=0 to tskArgs.WordCount-1 do
    osFiles.Mkdir(tskArgs.WordAt(I));
end;

begin
  Run
end.
