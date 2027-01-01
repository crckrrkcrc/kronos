unit ExArmClock;
{$mode objfpc}{$H+}
interface

{ ClockOp returns a signed value in r0. Only clkUnpack and clkPack
  exchange a six-word calendar. clkScan reads a terminated date string.
  Clock values use local seconds since 1 January 1986. }
const
  clkTime = 0;
  clkSetTime = 1;
  clkUptime = 2;
  clkUnpack = 3;
  clkPack = 4;
  clkScan = 5;
  clkDelayMs = 6;
  clkReadKey = 7;  { 0 maps LF to CR, 1 maps DEL to BS. EOF returns -1. }
  clkTextKey = 3;  { Like mode 1, but keep Enter distinct from Ctrl-J. }
  clkEditorKey = 2;  { clkReadKey mode for foreground editors that bind Ctrl-C/U/X. }
  clkReady = 8;
  clkIsTty = 9;
  { With Value=0 return a Boolean. Older kernels return 0/1 for all
    selectors, so callers must check dimensions before using them. }
  ttyColumns = 1;
  ttyRows = 2;
  clkStyle = 10;   { Track reset and cursor restoration on task exit. }
  clkDetach = 11;
  clkSetHost = 12;
  clkHasHost = 13;
  clkCanSet = 14;

type
  PArmDate = ^TArmDate;
  TArmDate = record
    Year,Month,Day,Hour,Minute,Second: LongInt;
  end;

implementation
end.
