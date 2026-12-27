program TestRpiRecover;
{$mode objfpc}{$H+}{$C+}

type
  TBCM2835SystemTimerRegisters = record
    CS, CLO, C1, C3: LongWord;
  end;
const
  BCM2835_SYSTEM_TIMER_CS_1 = 1 shl 1;
  BCM2835_SYSTEM_TIMER_CS_3 = 1 shl 3;
  PeriodUS = 20000;

{$I ../platform/exrpirecover.inc}

procedure Check(NowUS, Compare, Status, Expected: LongWord);
var Timer: TBCM2835SystemTimerRegisters;
begin
  Timer.CS := Status;
  Timer.CLO := NowUS;
  Timer.C1 := Compare;
  Timer.C3 := Compare;
  RecoverTimers(Timer);
  Assert(Timer.CS=Status);
  Assert(Timer.CLO=NowUS);
  if (Status and BCM2835_SYSTEM_TIMER_CS_1)<>0 then Assert(Timer.C1=Compare)
  else Assert(Timer.C1=Expected);
  if (Status and BCM2835_SYSTEM_TIMER_CS_3)<>0 then Assert(Timer.C3=Compare)
  else Assert(Timer.C3=Expected);
end;

var Regs: TBCM2835SystemTimerRegisters;
begin
  Check(0,0,0,0);
  Check(1000,1001,0,1001);
  Check(20000,1,0,1);
  Check(20001,1,0,21001);
  Check(50000,1,2,51000);
  Check(50000,1,8,51000);
  Check(50000,1,10,1);
  Check($FFFFFF00,$00000100,0,$00000100);
  Check($FFFFFF00,$FFFF0000,4,$000002E8);
  Check($00001000,$FFFF0000,0,$000013E8);
  Check($80000000,0,0,0);
  Regs.CS := 0;
  Regs.CLO := 50000;
  Regs.C1 := 25000;
  Regs.C3 := 50100;
  RecoverTimers(Regs);
  Assert((Regs.C1=51000) and (Regs.C3=50100));
  WriteLn('RPi 1 QEMU: timer compare, pending IRQ and rollover OK');
end.
