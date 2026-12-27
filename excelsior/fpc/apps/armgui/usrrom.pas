unit UsrRom;
{$mode objfpc}{$H+}{$B-}
interface
implementation
uses ExArmApi, UsrFileIO;

{ i41/rom.m. Little-endian words are complemented and written backwards
  with all-ones fill between them. }
procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const JFL=$19; LGW=$21; NOP=$CB; LIW=$12; ADD=$88; SGW=$31; JBL=$1D;
var Data: array[0..2047] of Cardinal;
    Image: array[0..4095] of Cardinal;
    Stem: PAnsiChar;
    Path: TFilePath;
    Strings,Code,Entry: Cardinal;
    I,Offset,N: Integer;

  procedure Put(Value: Cardinal);
  begin
    Image[Offset]:=not Value;
    Dec(Offset,2)
  end;

begin
  if Api.HasFlag(Api.Context,'-','h') or (Api.WordCount<>1) then begin
    Api.Write(Api.Context,'usage: rom.i41.pas NAME   convert NAME.cod to NAME.rom'#10,-1);
    Exit
  end;
  Stem:=Api.Words[0];
  WithSuffix(Api,Stem,'.cod',Path);
  N:=FileSize(Api,Path,SizeOf(Data));
  if (N<68) or (N and 3<>0) then Api.Fail(Api.Context,'invalid code size',nil);
  ReadAt(Api,Path,0,@Data,N);
  Strings:=Data[3]; Code:=Data[4];
  if (Strings>2032) or (Code=0) or (Code>2032-Strings) or (16+Strings+Code>Cardinal(N shr 2)) then
    Api.Fail(Api.Context,'invalid code layout',nil);
  Entry:=Data[16+Strings];
  if Entry>=Code*4 then Api.Fail(Api.Context,'invalid entry point',nil);
  for I:=0 to High(Image) do Image[I]:=$FFFFFFFF;
  Offset:=High(Image)-1;
  Put(JFL or (((Code+Strings)*4-3) shl 8));
  for I:=17+Strings to 15+Strings+Code do Put(Data[I]);
  for I:=16 to 15+Integer(Strings) do Put(Data[I]);
  Put(LGW or (NOP shl 16) or (Cardinal(LIW) shl 24));
  Put(Code);
  Put(ADD or (SGW shl 8) or (1 shl 16) or (Cardinal(JBL) shl 24));
  Put((Code+Strings+3)*4+2-Entry);
  WithSuffix(Api,Stem,'.rom',Path);
  CreateFile(Api,Path,@Image,SizeOf(Image))
end;
end.
