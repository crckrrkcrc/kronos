unit UsrRoms;
{$mode objfpc}{$H+}{$B-}
interface
implementation
uses ExArmApi, UsrFileIO;

{ fw/2.2/roms.m. Two banks of 2048 rows with eight byte lanes. }
procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const Rows=2048; Lanes=8; Header=8192;
var Source: array[0..Rows*2*Lanes-1] of Byte;
    Data: array[0..Header+Rows*2-1] of Byte;
    I,J,K,Size: Integer;
    Name: array[0..6] of AnsiChar;
begin
  if (Api.WordCount=0) or Api.HasFlag(Api.Context,'-','h') then begin
    Api.Write(Api.Context,'  roms <filename>'#10,-1);
    Exit
  end;
  Size:=FileSize(Api,Api.Words[0]);
  if Size>SizeOf(Source) then Api.Fail(Api.Context,'Too long: ',Api.Words[0]);
  ReadAt(Api,Api.Words[0],0,@Source,Size);
  for I:=Size to High(Source) do Source[I]:=0;
  if FileSize(Api,'rt11')<512 then Api.Fail(Api.Context,'Short boot sector: rt11',nil);
  ReadAt(Api,'rt11',0,@Data,512);
  for I:=512 to High(Data) do Data[I]:=0;
  Name[2]:='.'; Name[3]:='F'; Name[4]:='I'; Name[5]:='L'; Name[6]:=#0;
  for I:=0 to 1 do for J:=0 to Lanes-1 do begin
    Name[0]:=Chr(I+48); Name[1]:=Chr(J+48);
    for K:=0 to Rows-1 do Data[Header+2*K]:=Source[(I*Rows+K)*Lanes+J];
    CreateFile(Api,Name,@Data,SizeOf(Data))
  end
end;
end.
