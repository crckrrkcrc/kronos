program du;
{$mode objfpc}{$H+}{$B-}
uses StdIO, tskArgs, osFiles;

procedure Run;
var Usage: osFiles.TUsage;
    Total,Percent: LongInt;
    Name: PAnsiChar;

  procedure SizeText(LabelText: PAnsiChar; Value: LongInt);
  var Part: LongInt;
  begin
    StdIO.WriteString(LabelText,-1);
    if Value>1000 then
    begin
      Part := Value div 1000;
      if Part<10 then StdIO.WriteString(' ',1);
      StdIO.WriteNumber(Part);
      StdIO.WriteString(',',1);
      Dec(Value,Part*1000);
    end;
    if Value<100 then StdIO.WriteString('0',1);
    if Value<10 then StdIO.WriteString('0',1);
    StdIO.WriteNumber(Value);
    StdIO.WriteString('K',1);
  end;

begin
  if tskArgs.HasFlag('-','h') then
  begin
    StdIO.WriteString('  "du"  disk usage utility program    (c) KRONOS'#10+
      'run'#10'   du  [path]'#10'                                         Leopold, Dec 28 89'#10,-1);
    Exit;
  end;
  if tskArgs.WordCount=0 then Name:='.' else Name:=tskArgs.WordAt(0);
  osFiles.DiskUsage(Name,@Usage);
  Total := (Usage.Available+Usage.Used) shr 10;
  StdIO.WriteString('at "',-1);
  StdIO.WriteString(Name,-1);
  SizeText('"  total: ',Total);
  Usage.Available := Usage.Available shr 10;
  Usage.Used := Usage.Used shr 10;
  { Stay within the freestanding ARM runtime, with no division helper. }
  Percent := 0;
  if Total>0 then
    while Usage.Available*100>=(Percent+1)*Total do Inc(Percent);
  SizeText('   free: ',Usage.Available);
  StdIO.WriteString(' (',2);
  StdIO.WriteNumber(Percent);
  StdIO.WriteString('%)',2);
  SizeText('   used: ',Usage.Used);
  StdIO.WriteString(' (',2);
  StdIO.WriteNumber(100-Percent);
  StdIO.WriteString('%)'#10,3);
end;

begin
  Run
end.
