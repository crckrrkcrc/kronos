program UsrBrd;
{$mode objfpc}{$H+}{$B-}{$J-}{$codepage utf8}
uses ExArmCopy, StdIO, tskArgs, BIO, UsrFileIO;

{$I usrpcbfile.inc}

procedure Run;
const
  { Tool numbers in BRDin/BRDout are octal, diameters are in microns. }
  Codes: array[0..13] of Byte=(11,12,13,17,18,19,21,22,29,45,46,47,48,49);
  Dia: array[0..13] of Integer=(2200,1400,350,150,2800,1300,800,2000,1000,500,250,75,1400,2800);
  Bars: array[0..3] of Integer=(0,48,144,240);
var
  Stem: PAnsiChar;
  Path: TBoardPath;
  Masks: array[0..255] of Integer;
  Layers,ShiftX,ShiftY,I: Integer;
  {$define PlotBoard}
  {$I usrpcbmodel.inc}
  {$I usrpcbnodes.inc}
  {$I usrpcbdraw.inc}
  {$I usrpcbpath.inc}
  {$I usrpcbdialog.inc}
  {$I usrpcbstream.inc}

  function Position(V: Integer): Integer;
  begin
    Result:=V*25 div 24;
    if Result*24>V*25 then Dec(Result)
  end;

  procedure UnitRecord(Tool,Plane,X1,Y1,X2,Y2: Integer; Dot: Boolean);
  var Op: Integer;
  begin
    if Dot then Op:=$1000 else Op:=$2000;
    EmitWord(Op or (Plane shl 8) or Tool);
    EmitWord(X1); EmitWord(Y1);
    if not Dot then begin EmitWord(X2); EmitWord(Y2) end
  end;

  procedure PlotLine(Mask,X1,Y1,X2,Y2,PlaneMask: Integer);
  var Layer: Integer;
  begin
    for Layer:=0 to Layers-1 do
      if PlaneMask and (1 shl Layer)<>0 then
        UnitRecord(Mask,Layers-Layer,X1,Y1,X2,Y2,False)
  end;

  procedure Plot(var S: TTrace);
  var X,Y,U,V,Tool,K: Integer;
      IsVias: Boolean;
  begin
    Tool:=0;
    for K:=1 to High(Masks) do
      if Abs(Masks[K]-2*S.Radius)<Abs(Masks[Tool]-2*S.Radius) then Tool:=K;
    {$ifndef PED_CDS}
    if Tool=13 then Tool:=46;
    {$endif}
    X:=Position(S.X1)+ShiftX; Y:=Position(S.Y1)+ShiftY;
    U:=Position(S.X2)+ShiftX; V:=Position(S.Y2)+ShiftY;
    IsVias:=(S.Drill>0) and (S.X1=S.X2) and (S.Y1=S.Y2);
    {$ifdef PED_CDS}
    if S.Drill>0 then UnitRecord(Tool,0,X,Y,0,0,True);
    {$else}
    if IsVias then UnitRecord(Tool,0,X,Y,0,0,True);
    {$endif}
    if not IsVias then PlotLine(Tool,X,Y,U,V,S.Layers)
  end;

  procedure ExportBRD;
  var I,J,A,K,Net: Integer; S: TTrace;
  begin
    UnitRecord(20,0,200,600,0,0,True);
    UnitRecord(20,0,1600,100,0,0,True);
    UnitRecord(20,0,10800,100,0,0,True);
    for I:=0 to 1 do for J:=0 to 3 do begin
      A:=3200+I*5200; K:=Position(Bars[J]);
      PlotLine(18,A,K,A+500,K,255)
    end;
    for I:=0 to W[Obj[0]+1]-1 do begin
      Net:=ListItem(Obj[0]+1,I);
      if (Net=-1) or (ModelTag(Net)<>SignalTag) then Continue;
      A:=TrackOf(Net);
      if A=0 then Continue;
      for J:=0 to W[A+2]-1 do begin
        DecodeSegment(A+3+3*J,S);
        Plot(S)
      end
    end;
    EmitWord(0)
  end;

  {$ifndef PED_CDS}
  procedure ImportBRD;
  var Root,Net,Size,Cursor,Count,Place,Mask,Layer,Kind: Integer;
      Page: array[0..1023] of Integer;
      S: TTrace;

    function Input: Integer;
    begin
      if Cursor=Count then begin
        if Place>=Size then StdIO.Fail('Illegal file structure.');
        Count:=Size-Place;
        if Count>SizeOf(Page) then Count:=SizeOf(Page);
        ReadAt(@Path,Place,@Page,Count);
        Inc(Place,Count); Cursor:=0
      end;
      Result:=PWord(@Page)[Cursor div 2]; Inc(Cursor,2)
    end;

    function Snap: Integer;
    begin
      Result:=(Input*24 div 25+12) div 24*24
    end;

  begin
    InitRoot(Stem);
    Root:=Obj[0];
    Net:=NewSignal(Root,'..free..');
    Size:=UsrFileIO.FileSize(@Path);
    if Size and 1<>0 then Bad;
    Cursor:=0; Count:=0; Place:=0;
    while True do begin
      Kind:=Input;
      Mask:=Kind and 255; Layer:=(Kind shr 8) and 15; Kind:=Kind shr 12;
      if Kind=0 then Break;
      S.X1:=Snap; S.Y1:=Snap;
      if Kind=1 then begin
        S.X2:=S.X1; S.Y2:=S.Y1; S.Drill:=1; S.Layers:=(1 shl Layers)-1
      end else if Kind=2 then begin
        S.X2:=Snap; S.Y2:=Snap; S.Drill:=0;
        if Layer>Layers then Bad;
        S.Layers:=1 shl (Layers-Layer)
      end else StdIO.Fail('Illegal file structure.');
      if Masks[Mask]=0 then begin
        Text('Undefined mask ');
        if Mask>=64 then Number(Mask shr 6);
        if Mask>=8 then Number(Mask shr 3 and 7);
        Number(Mask and 7); Text('b. Ignored.'#10);
        Continue
      end;
      S.Locked:=1; S.Radius:=Masks[Mask];
      AppendSegment(Net,S)
    end;
    SaveArtwork(Stem)
  end;
  {$endif}

begin
  if tskArgs.WordCount=0 then Stem:='' else Stem:=tskArgs.WordAt(0);
  {$ifdef PED_CDS}
  if tskArgs.HasFlag('-','r') then Exit;
  {$endif}
  if not (tskArgs.HasFlag('-','r') or tskArgs.HasFlag('-','w')) then begin
    Text('brd <name> -r'#10'  чтение brd файла'#10'brd <name> -w'#10'  запись brd файла'#10);
    Exit
  end;
  for I:=0 to High(Masks) do Masks[I]:=0;
  if tskArgs.HasFlag('-','r') then begin
    {$ifdef PED_CDS}
    Exit
    {$else}
    if Stem[0]=#0 then Bad;
    Layers:=PromptNumber('Введите количество слоев в плате: ',1,8);
    for I:=0 to High(Codes) do Masks[Codes[I]]:=(Dia[I]*24+625) div 1250;
    PathOf(Stem,'.brd',Path);
    ImportBRD
    {$endif}
  end else begin
    LoadArtwork(Stem);
    Layers:=PromptNumber('Введите количество слоев в плате: ',1,8);
    for I:=0 to High(Codes) do begin
      {$ifdef PED_CDS}
      if not (Codes[I] in [13,17,18,19,21,22,29]) then Continue;
      {$endif}
      Masks[Codes[I]]:=Dia[I]*24 div 625
    end;
    ShiftX:=600; ShiftY:=600;
    {$ifndef PED_CDS}
    if not tskArgs.ArgumentNumber('x',ShiftX) then ShiftX:=600;
    if not tskArgs.ArgumentNumber('y',ShiftY) then ShiftY:=600;
    {$endif}
    FilenameFromRoot(Obj[0],'.brd',Path);
    BeginFile(@Path,-1); ExportBRD;
    BeginFile(@Path,ByteCount); ExportBRD;
    EndFile
  end
end;

begin
  Run
end.
