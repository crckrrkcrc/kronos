program SetHost;
{$mode objfpc}{$H+}{$B-}
uses ExProgram, ExArmApi, ExArmClock, ExArmCopy;

procedure Run(const Api: TArmApi);
var Address,Status: LongInt;
begin
  if not Api.ArgumentNumber(Api.Context,'h',Address) then Status := 1
  else Status := Api.ClockOp(Api.Context,clkSetHost,Address,nil);
  if Status<>0 then Api.CopyOp(Api.Context,cmStop,Status,nil)
end;

begin
  Run(CurrentApi^)
end.
