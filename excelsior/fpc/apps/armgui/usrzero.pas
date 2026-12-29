program UsrZero;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmLegacy, UsrFileIO, StdIO, tskArgs, BIO;

procedure Run;
var Zeros: array[0..4095] of Byte;
    Bytes,Status,I: LongInt;

  {$I usrlegacy.inc}

begin
  if HelpOnly('usage: zero.pas  Fill free space with zeros and release it. Requires a writable current volume.'#10) then Exit;
  Status:=Stream(lgCreate,0,PAnsiChar(''));
  if Status<>0 then BIO.CopyOp(cmStop,Status,nil);
  for I:=0 to High(Zeros) do Zeros[I]:=0;
  Bytes:=0;
  while Stream(lgWrite,SizeOf(Zeros),@Zeros)=SizeOf(Zeros) do begin
    Inc(Bytes,SizeOf(Zeros));
    { zero.m uses (bytes MOD 16)*blocksize, which is zero at each block. }
    Number(Bytes shr 10,5);
    StdIO.WriteString('K   '#13,5)
  end;
  StdIO.WriteString(#10,1);
  Status:=Stream(lgClose);
  if Status<>0 then BIO.CopyOp(cmStop,Status,nil)
end;

begin
  Run
end.
