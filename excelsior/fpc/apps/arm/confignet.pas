unit ConfigNet;
{$mode objfpc}{$H+}{$B-}
interface
implementation
uses ExArmApi, ExArmClock, ExArmCopy;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const UndefinedHost = $90;
begin
  { The only driver requested by confignet.m is arc0. This target has no
    ARCnet adapter. Check the host first, as in ip.definedriver. }
  if Api.ClockOp(Api.Context,clkHasHost,0,nil)=0 then
    Api.CopyOp(Api.Context,cmStop,UndefinedHost,nil)
  else Api.CopyOp(Api.Context,cmStop,copyMissing,nil)
end;
end.
