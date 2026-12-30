program UsrParity;
{$mode objfpc}{$H+}{$B-}
uses ExArmCopy, ExArmLegacy, StdIO, tskArgs, BIO;

procedure Run;
var Rom: array[0..32767] of Byte;
    Name: PAnsiChar;
    Bit,Size,Count,I,J: LongInt;
    Fold,Mask: Byte;
  {$I usrlegacy.inc}
begin
  if (tskArgs.WordCount=0) or (tskArgs.WordAt(0)[0]=#0) or
     not tskArgs.ArgumentNumber('b',Bit) then begin
    WriteString('parity <rom name> b=<bit no>'#10);
    Exit
  end;
  if (Bit<0) or (Bit>63) then StdIO.Fail('parity bit must be in 0..63');

  { The legacy update stream preserves the inode and everything past
    the first 4096 words of eight bytes each, including a partial word. }
  Name:=tskArgs.WordAt(0);
  CheckIO(Stream(lgUpdate,0,Name),Name);
  Size:=Stream(lgSize);
  if Size>SizeOf(Rom) then Size:=SizeOf(Rom);
  Size:=Size and not 7;
  if Size>0 then begin
    Count:=Stream(lgRead,Size,@Rom);
    if Count<0 then CheckIO(-Count,Name);
    if Count<>Size then CheckIO(copyNoData,Name);
    Mask:=1 shl (Bit and 7);
    I:=0;
    while I<Size do begin
      Fold:=0;
      for J:=0 to 7 do Fold:=Fold xor Rom[I+J];
      Fold:=Fold xor (Fold shr 4);
      Fold:=Fold xor (Fold shr 2);
      Fold:=Fold xor (Fold shr 1);
      J:=I+(Bit shr 3);
      if not Odd(Fold) then Rom[J]:=Rom[J] xor Mask;
      Inc(I,8)
    end;
    CheckIO(Stream(lgSeek,0),Name);
    WriteBlock(@Rom,Size,Name)
  end;
  CheckIO(Stream(lgClose),Name)
end;

begin
  Run
end.
