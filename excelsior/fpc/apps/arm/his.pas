program his;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, tskArgs, Tasks;

procedure Run;
var Id: LongInt;
    Line: PAnsiChar;

begin
  if tskArgs.Argc>1 then StdIO.Fail('usage: his [TASK]');
  if tskArgs.Argc=1 then begin
    Id := Tasks.IntegerArg(0);
    Line := Tasks.History(Id)
  end else begin
    Line := Tasks.LastError;
    if Line^=#0 then Exit
  end;
  StdIO.WriteString(Line); StdIO.WriteString(#10)
end;

begin
  Run
end.
