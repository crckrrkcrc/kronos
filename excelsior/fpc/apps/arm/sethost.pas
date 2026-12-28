unit SetHost;
{$mode objfpc}{$H+}{$B-}
interface
implementation
uses ExArmApi, ExArmClock, ExArmCopy;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var Address,Status: LongInt;
begin
  if not Api.ArgumentNumber(Api.Context,'h',Address) then Status := 1
  else Status := Api.ClockOp(Api.Context,clkSetHost,Address,nil);
  if Status<>0 then Api.CopyOp(Api.Context,cmStop,Status,nil)
end;
end.
