program ConfigNet;
{$mode objfpc}{$H+}{$B-}
uses ExArmClock, ExArmCopy, BIO, osKernel;

procedure Run;
const UndefinedHost = $90;
begin
  { The only driver requested by confignet.m is arc0. This target has no
    ARCnet adapter. Check the host first, as in ip.definedriver. }
  if osKernel.ClockOp(clkHasHost,0,nil)=0 then
    BIO.CopyOp(cmStop,UndefinedHost,nil)
  else BIO.CopyOp(cmStop,copyMissing,nil)
end;

begin
  Run
end.
