program UsrGph;
{$mode objfpc}{$H+}{$B-}{$J-}{$codepage utf8}
uses ExArmCopy, StdIO, tskArgs, BIO, UsrFileIO;

{$I usrpcbfile.inc}

procedure Run;
type
  TRecord128=array[0..127] of Byte;
  TToolSet=array[0..15] of Integer;
  TCaption=array[0..16] of AnsiChar;
var
  Stem: PAnsiChar;
  Path: TBoardPath;
  Board,Layers,Idx: Integer;
  Rec: TRecord128;
  Current,Title: TCaption;
  Routing,GridX,GridY,DrillGrid,Clearance,Resist: Integer;
  Tracks,MoveX,MoveY,Outer,Inner,ToolType,Drill,OffX,OffY: TToolSet;
  {$define PlotBoard}
  {$I usrpcbmodel.inc}
  {$I usrpcbnodes.inc}
  {$I usrpcbdraw.inc}
  {$I usrpcbpath.inc}
  {$I usrpcbdialog.inc}
  {$I usrpcbstream.inc}


  function Flag(C: AnsiChar): Boolean;
  begin
    Result:=tskArgs.HasFlag('-',C)
  end;

  procedure NL;
  begin Text(#10) end;

  procedure Clear;
  var N: Integer;
  begin
    for N:=0 to High(Rec) do Rec[N]:=0
  end;

  function Get16(I: Integer): Integer;
  begin Result:=Rec[I] or (Rec[I+1] shl 8) end;

  procedure Put16(I,V: Integer);
  begin Rec[I]:=Byte(V); Rec[I+1]:=Byte(V shr 8) end;

  procedure SetName(I: Integer; Name: PAnsiChar);
  var J: Integer;
  begin
    for J:=0 to 7 do begin
      if Name^=#0 then Rec[I+J]:=32
      else begin Rec[I+J]:=Ord(Name^); Inc(Name) end
    end
  end;

  procedure GetName(I: Integer; var Name: TCaption);
  var J: Integer;
  begin
    J:=0;
    while (J<8) and (Rec[I+J]>32) do begin Name[J]:=Chr(Rec[I+J]); Inc(J) end;
    while J<=16 do begin Name[J]:=#0; Inc(J) end
  end;

  function RecordSize(Kind: Byte): Integer;
  begin
    case Kind of
      $21,$22: Result:=10;
      $23,$25: Result:=8;
      $24: Result:=20;
      $27,$20,$30: Result:=12;
      $04: Result:=52;
      $34: Result:=18;
      $26: Result:=36;
      $31: Result:=68;
      $33: Result:=50;
    else Result:=128 end
  end;

  {$I usrpcbtech.inc}
  {$I usrpcbgphwrite.inc}
  {$I usrpcbgphread.inc}
begin
  if tskArgs.WordCount=0 then Stem:='' else Stem:=tskArgs.WordAt(0);
  if not (Flag('w') or Flag('r') or Flag('v')) then begin
    Text('gph <name> -rt'#10'  чтение gph файла'#10'gph <name> -wt'#10'  запись gph файла'#10);
    Exit
  end;
  if Stem[0]=#0 then Bad;
  Board:=0;
  for Idx:=0 to 15 do begin
    Tracks[Idx]:=0; MoveX[Idx]:=0; MoveY[Idx]:=0;
    Outer[Idx]:=0; Inner[Idx]:=0;
    ToolType[Idx]:=0; Drill[Idx]:=0; OffX[Idx]:=0; OffY[Idx]:=0
  end;
  Routing:=0; GridX:=0; GridY:=0; DrillGrid:=0; Clearance:=0; Resist:=0;
  PathOf(Stem,'.gph',Path);
  if Flag('r') then begin
    InitRoot(Stem); Board:=Obj[0]; ReadGPH(False);
    SaveArtwork(Stem);
    if Flag('t') then Technology(True)
  end else if Flag('w') then begin
    if Flag('t') then Technology(False);
    LoadArtwork(Stem); Board:=Obj[0]; ExportGPH
  end else ReadGPH(True)
end;

begin
  Run
end.
