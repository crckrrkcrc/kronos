program UsrRoms;
{$mode objfpc}{$H+}{$B-}
uses UsrFileIO, StdIO, tskArgs;

{ fw/2.2/roms.m. Two banks of 2048 rows with eight byte lanes. }
procedure Run;
const Rows=2048; Lanes=8; Header=8192;
var Source: array[0..Rows*2*Lanes-1] of Byte;
    Data: array[0..Header+Rows*2-1] of Byte;
    I,J,K,Size: Integer;
    Name: array[0..6] of AnsiChar;
begin
  if (tskArgs.WordCount=0) or tskArgs.HasFlag('-','h') then begin
    StdIO.WriteString('  roms <filename>'#10,-1);
    Exit
  end;
  Size:=FileSize(tskArgs.WordAt(0));
  if Size>SizeOf(Source) then StdIO.Fail('Too long: ',tskArgs.WordAt(0));
  ReadAt(tskArgs.WordAt(0),0,@Source,Size);
  for I:=Size to High(Source) do Source[I]:=0;
  if FileSize('rt11')<512 then StdIO.Fail('Short boot sector: rt11',nil);
  ReadAt('rt11',0,@Data,512);
  for I:=512 to High(Data) do Data[I]:=0;
  Name[2]:='.'; Name[3]:='F'; Name[4]:='I'; Name[5]:='L'; Name[6]:=#0;
  for I:=0 to 1 do for J:=0 to Lanes-1 do begin
    Name[0]:=Chr(I+48); Name[1]:=Chr(J+48);
    for K:=0 to Rows-1 do Data[Header+2*K]:=Source[(I*Rows+K)*Lanes+J];
    CreateFile(Name,@Data,SizeOf(Data))
  end
end;

begin
  Run
end.
