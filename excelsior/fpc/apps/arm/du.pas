unit du;
{$mode objfpc}{$H+}{$B-}
interface
implementation
uses ExArmApi;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var Usage: TArmUsage;
    Total,Percent: LongInt;
    Name: PAnsiChar;

  procedure SizeText(LabelText: PAnsiChar; Value: LongInt);
  var Part: LongInt;
  begin
    Api.Write(Api.Context,LabelText,-1);
    if Value>1000 then
    begin
      Part := Value div 1000;
      if Part<10 then Api.Write(Api.Context,' ',1);
      Api.WriteNumber(Api.Context,Part);
      Api.Write(Api.Context,',',1);
      Dec(Value,Part*1000);
    end;
    if Value<100 then Api.Write(Api.Context,'0',1);
    if Value<10 then Api.Write(Api.Context,'0',1);
    Api.WriteNumber(Api.Context,Value);
    Api.Write(Api.Context,'K',1);
  end;

begin
  if Api.HasFlag(Api.Context,'-','h') then
  begin
    Api.Write(Api.Context,'  "du"  disk usage utility program    (c) KRONOS'#10+
      'run'#10'   du  [path]'#10'                                         Leopold, Dec 28 89'#10,-1);
    Exit;
  end;
  if Api.WordCount=0 then Name:='.' else Name:=Api.Words[0];
  Api.DiskUsage(Api.Context,Name,@Usage);
  Total := (Usage.Available+Usage.Used) shr 10;
  Api.Write(Api.Context,'at "',-1);
  Api.Write(Api.Context,Name,-1);
  SizeText('"  total: ',Total);
  Usage.Available := Usage.Available shr 10;
  Usage.Used := Usage.Used shr 10;
  { Stay within the freestanding ARM runtime, with no division helper. }
  Percent := 0;
  if Total>0 then
    while Usage.Available*100>=(Percent+1)*Total do Inc(Percent);
  SizeText('   free: ',Usage.Available);
  Api.Write(Api.Context,' (',2);
  Api.WriteNumber(Api.Context,Percent);
  Api.Write(Api.Context,'%)',2);
  SizeText('   used: ',Usage.Used);
  Api.Write(Api.Context,' (',2);
  Api.WriteNumber(Api.Context,100-Percent);
  Api.Write(Api.Context,'%)'#10,3);
end;
end.
