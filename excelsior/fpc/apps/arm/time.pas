program time;
{$mode objfpc}{$H+}{$B-}
uses StdIO, tskArgs, osKernel, Execute;

procedure Run;
var Start,Elapsed: Cardinal;
begin
  if tskArgs.Argc=0 then Exit;
  Start := osKernel.ClockMs;
  Execute.ExecArgs;
  Elapsed := osKernel.ClockMs-Start;
  StdIO.WriteString('time = ',-1);
  StdIO.WriteNumber(Elapsed div 1000);
  StdIO.WriteString('.',1);
  Dec(Elapsed,(Elapsed div 1000)*1000);
  if Elapsed<100 then StdIO.WriteString('0',1);
  if Elapsed<10 then StdIO.WriteString('0',1);
  StdIO.WriteNumber(Elapsed);
  StdIO.WriteString(' secs'#10,-1);
end;

begin
  Run
end.
