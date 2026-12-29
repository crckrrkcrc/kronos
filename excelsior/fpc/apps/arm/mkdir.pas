program mkdir;
{$mode objfpc}{$H+}{$B-}
uses StdIO, tskArgs, osFiles, osKernel;

procedure Run;
var I: LongInt;
begin
  if tskArgs.WordCount=0 then
    StdIO.WriteString('  "mkdir"  make directories utility program     (c) KRONOS'#10+
      'run'#10'   mkdir {directory_name}'#10'                                    Leopold, Dec 18 89'#10,-1)
  else for I:=0 to tskArgs.WordCount-1 do
  begin
    osFiles.Mkdir(tskArgs.WordAt(I));
    osKernel.Yield;
  end;
end;

begin
  Run
end.
