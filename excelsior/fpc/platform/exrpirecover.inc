{ QEMU can deschedule the CPU between Ultibo's CLO read and compare write.
  Leave one C2 period for normal delivery. A pending match belongs to Ultibo.
  Comparing modulo 2^32 is unambiguous within half a counter cycle. }
{$push}{$Q-}{$R-}
procedure RecoverTimers(var Regs: TBCM2835SystemTimerRegisters);
const
  RetryUS = 1000;
var
  NowUS: LongWord;

  procedure CheckCompare(var Compare: LongWord; Bit: LongWord); inline;
  var Late: LongWord;
  begin
    Late := NowUS-Compare;
    if (Late>=PeriodUS) and (Late<$80000000) and ((Regs.CS and Bit)=0) then
      Compare := NowUS+RetryUS;
  end;
begin
  NowUS := Regs.CLO;
  CheckCompare(Regs.C1,BCM2835_SYSTEM_TIMER_CS_1);
  CheckCompare(Regs.C3,BCM2835_SYSTEM_TIMER_CS_3);
end;
{$pop}
