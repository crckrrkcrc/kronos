program UsrFnt;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmLegacy, UsrFileIO, StdIO, tskArgs, BIO;

procedure Run;
const FileName='gt.fnt';
var Words: array[0..10000] of LongInt;
    I,Size,Last: LongInt;
    Info: TCopyRequest;
  {$I usrlegacy.inc}

begin
  if HelpOnly('usage: fnt.pas Read gt.fnt and print its words.'#10) then Exit;
  Info.Source:=FileName;
  CheckIO(BIO.CopyOp(cmStat,0,@Info),'');
  Size:=Info.Size;
  if (Size<0) or (Size>SizeOf(Words)) then CheckIO(copyBadParam,'');
  Words[0]:=0; Words[1]:=0; Words[2]:=0;
  if Size>0 then begin
    if Block(FileName,0,@Words,Size,'')<>Size then CheckIO(copyNoData,'')
  end;
  for I:=0 to 2 do begin
    Number(Words[I]);
    if I=2 then StdIO.WriteString(','#10,2) else StdIO.WriteString(', ',2)
  end;
  Last:=14;
  for I:=3 to (Size shr 2)-1 do begin
    Hex(Cardinal(Words[I]),3);
    StdIO.WriteString('h,',2);
    if I=Last then begin StdIO.WriteString(#10,1); Inc(Last,12) end
  end;
  StdIO.WriteString(#10,1)
end;

begin
  Run
end.
