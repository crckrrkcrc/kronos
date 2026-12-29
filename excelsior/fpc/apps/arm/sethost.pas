program SetHost;
{$mode objfpc}{$H+}{$B-}
uses ExArmClock, ExArmCopy, tskArgs, BIO, osKernel;

procedure Run;
var Address,Status: LongInt;
begin
  if not tskArgs.ArgumentNumber('h',Address) then Status := 1
  else Status := osKernel.ClockOp(clkSetHost,Address,nil);
  if Status<>0 then BIO.CopyOp(cmStop,Status,nil)
end;

begin
  Run
end.
