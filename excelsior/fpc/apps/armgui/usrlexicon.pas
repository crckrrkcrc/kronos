program UsrLexicon;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmClock, StdIO, tskArgs, BIO, osKernel;

procedure Run;
{$I usrtextio.inc}
var
  Device: array[0..7] of AnsiChar;
  Prefix,Path: PAnsiChar;
  I,N: Integer;
begin
  if Flag('h') or (tskArgs.WordCount<2) then begin
    Print(#10'   "LEXICON"   lexicons driver program    (c) KRONOS'#10+
      'usage:'#10'    & LEXICON  device_name FILE0 FILE1 ....'#10#10+
      '                                     Leo, Jan 19 90'#10);
    Exit
  end;
  Prefix:=WordAt(0); N:=Span(Prefix);
  if N>6 then N:=6;
  if (N=0) or (tskArgs.WordCount>11) then Error('expected a name and up to ten catalogs');
  for I:=0 to N-1 do Device[I]:=Prefix[I];
  Device[N+1]:=#0;
  for I:=1 to tskArgs.WordCount-1 do begin
    Path:=WordAt(I);
    if not Stat(Path) then Check(copyMissing,Path);
    if Req.Size>1024*1024 then Check(copyTooLarge,Path);
    Service(cmOpen,Path);
    Device[N]:=AnsiChar(Ord('0')+I-1);
    Check(Service(cmPublishMessages,@Device),@Device)
  end;
  osKernel.ClockOp(clkDetach,0,nil);
  repeat osKernel.ClockOp(clkDelayMs,10000,nil) until False
end;

begin
  Run
end.
