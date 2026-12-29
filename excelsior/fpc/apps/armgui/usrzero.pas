unit UsrZero;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy, ExArmLegacy, UsrFileIO;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var Zeros: array[0..4095] of Byte;
    Bytes,Status,I: LongInt;

  {$I usrlegacy.inc}

begin
  if HelpOnly('usage: zero.pas  Fill free space with zeros and release it. Requires a writable current volume.'#10) then Exit;
  Status:=Stream(lgCreate,0,PAnsiChar(''));
  if Status<>0 then Api.CopyOp(Api.Context,cmStop,Status,nil);
  for I:=0 to High(Zeros) do Zeros[I]:=0;
  Bytes:=0;
  while Stream(lgWrite,SizeOf(Zeros),@Zeros)=SizeOf(Zeros) do begin
    Inc(Bytes,SizeOf(Zeros));
    { zero.m uses (bytes MOD 16)*blocksize, which is zero at each block. }
    Number(Api,Bytes shr 10,5);
    Api.Write(Api.Context,'K   '#13,5)
  end;
  Api.Write(Api.Context,#10,1);
  Status:=Stream(lgClose);
  if Status<>0 then Api.CopyOp(Api.Context,cmStop,Status,nil)
end;
end.
