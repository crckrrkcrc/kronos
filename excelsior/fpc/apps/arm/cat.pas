unit cat;
{$mode objfpc}{$H+}{$B-}
interface
implementation
uses ExArmApi;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var I: Integer;

  procedure CopyInput(Path: PAnsiChar);
  var Buffer: array[0..511] of Byte;
      Count,Request,Kind: LongInt;
  begin
    Kind := Api.OpenInput(Api.Context,Path);
    if Kind<0 then Api.Fail(Api.Context,'usage: cat PATH [PATH ...]',nil);
    if Kind=0 then Request:=SizeOf(Buffer) else Request:=1;
    repeat
      Count := Api.ReadInput(Api.Context,@Buffer,Request);
      if Count=0 then Break;
      Api.Write(Api.Context,PAnsiChar(@Buffer),Count);
      Api.Yield(Api.Context);
    until False;
    Api.CloseInput(Api.Context);
  end;

begin
  if Api.HasFlag(Api.Context,'-','h') then
    Api.Write(Api.Context,'    "cat"  concatenate files utility programm    (c) KRONOS'#10+
      'usage:'#10'     cat  {file_name} [-h]'#10,-1)
  else if Api.WordCount=0 then CopyInput(nil)
  else for I:=0 to Api.WordCount-1 do CopyInput(Api.Words[I]);
end;
end.
