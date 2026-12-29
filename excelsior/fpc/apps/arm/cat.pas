program cat;
{$mode objfpc}{$H+}{$B-}
uses StdIO, tskArgs, BIO, osKernel;

procedure Run;
var I: Integer;

  procedure CopyInput(Path: PAnsiChar);
  var Buffer: array[0..511] of Byte;
      Count,Request,Kind: LongInt;
  begin
    Kind := BIO.OpenInput(Path);
    if Kind<0 then StdIO.Fail('usage: cat PATH [PATH ...]',nil);
    if Kind=0 then Request:=SizeOf(Buffer) else Request:=1;
    repeat
      Count := BIO.ReadInput(@Buffer,Request);
      if Count=0 then Break;
      StdIO.WriteString(PAnsiChar(@Buffer),Count);
      osKernel.Yield;
    until False;
    BIO.CloseInput;
  end;

begin
  if tskArgs.HasFlag('-','h') then
    StdIO.WriteString('    "cat"  concatenate files utility programm    (c) KRONOS'#10+
      'usage:'#10'     cat  {file_name} [-h]'#10,-1)
  else if tskArgs.WordCount=0 then CopyInput(nil)
  else for I:=0 to tskArgs.WordCount-1 do CopyInput(tskArgs.WordAt(I));
end;

begin
  Run
end.
