program UsrTurbo2x;
{$mode objfpc}{$H+}{$B-}{$J-}
uses UsrFileIO, ExArmCopy, ExArmClock, StdIO, tskArgs, BIO, osKernel;

{$I usrmxcompile.inc}

begin
  if tskArgs.HasFlag('-','h') or (tskArgs.WordCount=0) then
    StdIO.WriteString('usage: turbo2x <source file>'#10)
  else Compile(tskArgs.WordAt(0))
end.
