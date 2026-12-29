unit UsrFnt;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy, ExArmLegacy, UsrFileIO;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const FileName='gt.fnt';
var Words: array[0..10000] of LongInt;
    I,Size,Last: LongInt;
    Info: TCopyRequest;
  {$I usrlegacy.inc}

begin
  if HelpOnly('usage: fnt.pas Read gt.fnt and print its words.'#10) then Exit;
  Info.Source:=FileName;
  CheckIO(Api.CopyOp(Api.Context,cmStat,0,@Info),'');
  Size:=Info.Size;
  if (Size<0) or (Size>SizeOf(Words)) then CheckIO(copyBadParam,'');
  Words[0]:=0; Words[1]:=0; Words[2]:=0;
  if Size>0 then begin
    if Block(FileName,0,@Words,Size,'')<>Size then CheckIO(copyNoData,'')
  end;
  for I:=0 to 2 do begin
    Number(Api,Words[I]);
    if I=2 then Api.Write(Api.Context,','#10,2) else Api.Write(Api.Context,', ',2)
  end;
  Last:=14;
  for I:=3 to (Size shr 2)-1 do begin
    Hex(Cardinal(Words[I]),3);
    Api.Write(Api.Context,'h,',2);
    if I=Last then begin Api.Write(Api.Context,#10,1); Inc(Last,12) end
  end;
  Api.Write(Api.Context,#10,1)
end;
end.
