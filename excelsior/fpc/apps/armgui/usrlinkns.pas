program UsrLinkNS;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmLegacy, UsrFileIO, StdIO, tskArgs, BIO;

{ users/eugene/ns/link.m and nsCmd.m. NS32k instructions start with
  little-endian opcodes but their immediate operands use big endian. }
procedure Run;
const
  Header=64;
  SB=$1000+Header;
  MD=SB-8;
var
  Input,Output: TFilePath;
  Page: array[0..65535] of Byte;
  Size,Offset,Count,Used,Globals,Code,Delta: Integer;
  {$I usrlegacy.inc}

  function Field(At: Integer): Integer;
  begin
    Result:=Page[At] or (Page[At+1] shl 8) or (Page[At+2] shl 16) or (Page[At+3] shl 24)
  end;

  procedure Emit(B: Integer);
  begin
    Page[Used]:=Byte(B); Inc(Used)
  end;

  procedure Address(Value: Integer);
  begin
    Emit(Value shr 24); Emit(Value shr 16); Emit(Value shr 8); Emit(Value)
  end;

begin
  if tskArgs.WordCount=0 then Exit;
  WithSuffix(tskArgs.WordAt(0),'.obj',Input);
  WithSuffix(tskArgs.WordAt(0),'.exe',Output);
  Size:=UsrFileIO.FileSize(Input);
  if Size<Header then StdIO.Fail('Short object file: ',Input);
  ReadAt(Input,0,@Page,Header);
  Globals:=Field(12); Code:=Field(16);
  if (Globals<0) or (Globals>Size-Header) or (Code<0) or
     (Code>Size-Header-Globals) then StdIO.Fail('Invalid object file: ',Input);
  Size:=Header+Globals+Code;
  Used:=0;
  Emit($AF); Emit($BF);                 { SPRD MOD,TOS }
  Emit($EF); Emit($A7); Address(MD);    { LPRD MOD,imm }
  Emit($6F); Emit($A5); Address(SB);    { LPRD SB,imm }
  Delta:=Header+Globals-Used;
  Emit(2);
  if Delta<=63 then Emit(Delta)
  else if Delta<=8191 then begin Emit($80 or (Delta shr 8)); Emit(Delta) end
  else begin
    if Delta>$1FFFFFFF then StdIO.Fail('Object too large: ',Input);
    Address(Delta or $C0000000)
  end;
  Emit($12); Emit(0);
  while Used<Header-8 do Emit(0);
  Emit(SB); Emit(SB shr 8);
  while Used<Header do Emit(0);
  CheckIO(Stream(lgCreate,0,PAnsiChar('')),Output);
  WriteBlock(@Page,Header,Output);
  Offset:=Header;
  while Offset<Size do begin
    Count:=Size-Offset;
    if Count>SizeOf(Page) then Count:=SizeOf(Page);
    ReadAt(Input,Offset,@Page,Count);
    WriteBlock(@Page,Count,Output);
    Inc(Offset,Count)
  end;
  CheckIO(Stream(lgPublish,0,@Output),Output)
end;

begin
  Run
end.
