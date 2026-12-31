program UsrPedClassic;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmGui, Terminal, ExArmCopy, StdIO, tskArgs, BIO, UsrFileIO;
{$I usrpcbfile.inc}

{$ifdef PED_EARLY}
const Width=480; Height=360; Border=12;
type
  TPanel=record
    Palette: TGuiPalette;
    Pixels: array[0..Height-1,0..Width-1] of Byte
  end;
  TMenuFont=record
    Width,Height,Base,Proportions: Integer;
    Bits: array[0..4351] of Cardinal
  end;
{$else}
{$I usrgamevideo.inc}
const Border=48;
{$endif}

procedure Run;
{$ifdef PED_PCB}
{$I usrpcb.inc}
{$I usrpcbedit.inc}
{$else}
{$define GUIBoard}
{$I usrpcbmodel.inc}
{$I usrpcbnodes.inc}
{$I usrpcbdraw.inc}
{$endif}
type
  TStroke=record X1,Y1,X2,Y2,Radius,Layers,Lock: Integer end;
const
  Steps: array[0..5] of Integer=(48,24,12,6,3,1);
var
  Screen: TPanel;
  {$ifdef PED_EARLY}
  Font: TMenuFont;
  MouseX,MouseY,Buttons: Integer;
  {$else}
  Font: TBitmapFont;
  {$endif}
  FileName,Line: TBoardPath;
  Name: TLabel16;
  Loaded,Quit,InRoute,Fixed,Check: Boolean;
  BoardWidth,BoardHeight,CursorX,CursorY,WindowX,WindowY,Zoom,Speed,Layer,
  Selected,LastX,LastY,Tool,PinTool: Integer;
  {$ifndef PED_PCB}
  Root: Integer;
  {$endif}

procedure CopyName(Dest,Source: PAnsiChar);
var J: Integer;
begin
  J:=0;
  while (J<15) and (Source[J]<>#0) and (Source[J]<>'/') do begin
    Dest[J]:=Source[J]; Inc(J)
  end;
  Dest[J]:=#0
end;

procedure LoadBoard(Stem: PAnsiChar);
{$if defined(PED_PCB) and defined(PCB_EXTENSION)}
var I: Integer;
{$endif}
begin
  Loaded:=False;
  {$ifdef PED_PCB}
  {$ifdef PCB_EXTENSION}
  I:=0;
  while (I<15) and (Stem[I]<>#0) and (Stem[I]<>'.') do begin
    Name[I]:=Stem[I]; Inc(I)
  end;
  Name[I]:=#0;
  PathOf(@Name,'.pcb',FileName);
  {$else}
  PathOf(Stem,'',FileName);
  {$endif}
  PCBLoad(@FileName);
  CopyName(@Name,PCBName(1));
  BoardWidth:=P[5]; BoardHeight:=P[6];
  {$else}
  PathOf(Stem,{$ifdef PED_EARLY}'.mdl'{$else}''{$endif},FileName);
  Nodes:=0; UsedWords:=0;
  Root:=ObjectOf(LoadModel(@FileName,22),TypeTag);
  CopyName(@Name,PAnsiChar(@W[Root+11]));
  BoardWidth:=W[Root+5]; BoardHeight:=W[Root+6];
  {$endif}
  if (Cardinal(BoardWidth)>65535) or (Cardinal(BoardHeight)>65535) then Bad;
  CursorX:=BoardWidth div 96*48; CursorY:=BoardHeight div 96*48;
  WindowX:=CursorX; WindowY:=CursorY;
  Loaded:=True; Selected:=-1; InRoute:=False; Zoom:=2
end;

procedure SaveBoard(AsName: PAnsiChar; Reopen: Boolean);
begin
  if (AsName<>nil) and (AsName^<>#0) then CopyName(@Name,AsName);
  {$ifdef PED_PCB}
  PathOf(@Name,{$ifdef PCB_EXTENSION}'.pcb'{$else}''{$endif},FileName);
  CopyName(PCBName(1),@Name);
  PCBSave(@FileName);
  {$else}
  if Name[0]=#0 then Bad;
  PathOf(@Name,{$ifdef PED_EARLY}'.mdl'{$else}''{$endif},FileName);
  CopyName(@W[Root+11],@Name);
  WriteModel(@FileName,False,{$ifdef PED_EARLY}True{$else}False{$endif});
  { The disk writer relocates references in place. }
  if Reopen then LoadBoard(@Name)
  {$endif}
end;

function SignalCount: Integer;
begin
  {$ifdef PED_PCB}
  Result:=NetCount
  {$else}
  Result:=W[Root+1]
  {$endif}
end;

function SignalAt(Index: Integer): Integer;
begin
  {$ifdef PED_PCB}
  Result:=Nets[Index]
  {$else}
  Result:=ListItem(Root+1,Index);
  if (Result>=0) and (ModelTag(Result)<>SignalTag) then Result:=-1
  {$endif}
end;

function SignalName(Net: Integer): PAnsiChar;
begin
  {$ifdef PED_PCB}
  Result:=PCBName(Net+1)
  {$else}
  Result:=NodeName(Net)
  {$endif}
end;

function TrackSize(Net: Integer): Integer;
{$ifndef PED_PCB}
var T: Integer;
{$endif}
begin
  {$ifdef PED_PCB}
  Result:=P[Net+8]
  {$else}
  T:=TrackOf(Net);
  if T=0 then Exit(0);
  Result:=W[T+2]
  {$endif}
end;

procedure ReadStroke(Net,N: Integer; out S: TStroke);
{$ifdef PED_PCB}
var J,U,V,F,A: Integer;
{$else}
var Raw: TTrace;
{$endif}
begin
  if Cardinal(N)>=Cardinal(TrackSize(Net)) then Bad;
  {$ifdef PED_PCB}
  J:=Net+9+3*N;
  U:=P[J]; V:=P[J+1]; F:=P[J+2];
  S.Radius:=F shr 20;
  S.X1:=(U and 65535)-32768+S.Radius;
  S.Y1:=(U shr 16)-32768+S.Radius;
  S.X2:=(V and 65535)-32768-S.Radius;
  S.Y2:=(V shr 16)-32768-S.Radius;
  S.Layers:=F shr 12 and 255; S.Lock:=F and 1;
  if F and 2=0 then begin A:=S.Y1; S.Y1:=S.Y2; S.Y2:=A end
  {$else}
  DecodeSegment(TrackOf(Net)+3+N*3,Raw);
  S.X1:=Raw.X1; S.X2:=Raw.X2; S.Y1:=Raw.Y1; S.Y2:=Raw.Y2;
  S.Layers:=Raw.Layers; S.Radius:=Raw.Radius; S.Lock:=Raw.Locked
  {$endif}
end;

procedure InsertStroke(Net: Integer; S: TStroke; Drill: Integer);
{$ifdef PED_PCB}
var J,T,F: Integer;
{$else}
var Raw: TTrace;
{$endif}
begin
  {$ifdef PED_PCB}
  J:=Net+9+P[Net+8]*3;
  ResizeCopper(Net+8,P[Net+8]+1);
  F:=S.Radius shl 20 or S.Layers shl 12 or Drill shl 4 or S.Lock;
  if (S.X1>S.X2)=(S.Y1>S.Y2) then F:=F or 2;
  if S.X1>S.X2 then begin T:=S.X1; S.X1:=S.X2; S.X2:=T end;
  if S.Y1>S.Y2 then begin T:=S.Y1; S.Y1:=S.Y2; S.Y2:=T end;
  P[J]:=(S.X1-S.Radius+32768) and 65535 or ((S.Y1-S.Radius+32768) shl 16);
  P[J+1]:=(S.X2+S.Radius+32768) and 65535 or ((S.Y2+S.Radius+32768) shl 16);
  P[J+2]:=F
  {$else}
  Raw.X1:=S.X1; Raw.X2:=S.X2; Raw.Y1:=S.Y1; Raw.Y2:=S.Y2;
  Raw.Radius:=S.Radius; Raw.Drill:=Drill; Raw.Locked:=S.Lock; Raw.Layers:=S.Layers;
  AppendSegment(Net,Raw)
  {$endif}
end;

procedure EraseStroke(Net,N: Integer);
var J,K,Last: Integer;
begin
  Last:=TrackSize(Net)-1;
  if (Last<0) or (Cardinal(N)>Cardinal(Last)) then Bad;
  {$ifdef PED_PCB}
  J:=Net+9;
  for K:=0 to 2 do P[J+N*3+K]:=P[J+Last*3+K];
  ResizeCopper(Net+8,Last)
  {$else}
  J:=TrackOf(Net)+3;
  for K:=0 to 2 do W[J+N*3+K]:=W[J+Last*3+K];
  W[J-1]:=Last
  {$endif}
end;

procedure Box(A,B,C,D,Ink: Integer);
var J,K: Integer;
begin
  if A<0 then A:=0;
  if B<0 then B:=0;
  if C>=Width then C:=Width-1;
  if D>=Height then D:=Height-1;
  for J:=B to D do for K:=A to C do Screen.Pixels[J,K]:=Ink
end;

procedure PrintAt(X,Y,Ink: Integer; S: PAnsiChar);
var I,J,N,B: Integer; Mask: Cardinal;
begin
  while (S^<>#0) and (X<Width) do begin
    N:=Ord(S^);
    {$ifdef PED_EARLY}
    B:=Font.Width;
    {$else}
    B:=10;
    {$endif}
    for J:=0 to Font.Height-1 do begin
      {$ifdef PED_EARLY}
      Mask:=Font.Bits[N*Font.Height+J];
      {$else}
      Mask:=Font.Rows[N,J];
      {$endif}
      for I:=0 to B-1 do
        if Odd(Mask shr I) and (Cardinal(X+I)<Width) and (Cardinal(Y+J)<Height) then
          Screen.Pixels[J+Y,I+X]:=Ink
    end;
    Inc(X,B); Inc(S)
  end
end;

procedure Present;
begin
  Terminal.Gui(guiIndexedFrame,Width,Height,@Screen)
end;

function Input: Integer;
var E: TGuiInput;
begin
  repeat
    if Terminal.Gui(guiPoll,20,0,@E)<0 then begin Quit:=True; Exit(-1) end;
    {$ifdef PED_EARLY}
    if (E.DX<>0) or (E.DY<>0) or (E.Buttons<>Buttons) then begin
      Inc(MouseX,E.DX); Inc(MouseY,E.DY);
      if MouseX<0 then MouseX:=0 else if MouseX>=Width then MouseX:=Width-1;
      if MouseY<0 then MouseY:=0 else if MouseY>=Height then MouseY:=Height-1;
      Buttons:=E.Buttons;
      if Buttons<>0 then Exit(256);
      Exit(257)
    end;
    {$endif}
  until E.Key<>0;
  Result:=E.Key
end;

function ReadLine(Prompt: PAnsiChar; out Dest: TBoardPath; OnScreen: Boolean=False): Boolean;
var N,K: Integer;
begin
  if not OnScreen then Text(Prompt);
  N:=0;
  repeat
    Dest[N]:=#0;
    if OnScreen then begin
      Box(0,0,Width-1,15,0); PrintAt(0,0,3,Prompt);
      PrintAt(130,0,3,@Dest); Present;
      K:=Input
    end else begin
      BIO.CopyOp(cmFlush,0,nil);
      K:=BIO.CopyOp(cmReadKey,1,nil)
    end;
    case K of
      -1: begin Quit:=True; Exit(False) end;
      10,13,30: Break;
      27: Exit(False);
      8,127: if N>0 then begin
        Dec(N); if not OnScreen then Text(#8' '#8)
      end;
    else if (K>=32) and (K<=255) and (N<High(Dest)) then begin
      Dest[N]:=Chr(K);
      if not OnScreen then StdIO.WriteString(@Dest[N],1);
      Inc(N)
    end end
  until False;
  if not OnScreen then Text(#10);
  Result:=True
end;

function Ask(Prompt: PAnsiChar): Boolean;
var K: Integer;
begin
  Text(Prompt); BIO.CopyOp(cmFlush,0,nil);
  repeat
    K:=BIO.CopyOp(cmReadKey,1,nil);
    if K<0 then begin Quit:=True; Exit(False) end
  until K in [Ord('y'),Ord('Y'),Ord('n'),Ord('N')];
  StdIO.WriteString(PAnsiChar(@K),1); Text(#10);
  Result:=K in [Ord('y'),Ord('Y')]
end;

{$I usrpedview.inc}

{$ifdef PED_EARLY}
{$I usrpedmenu.inc}
{$else}
procedure Commands;
var C,Arg: PAnsiChar; K: Integer;
begin
  if tskArgs.WordCount>0 then LoadBoard(tskArgs.WordAt(0));
  while not Quit do begin
    if not ReadLine('ped>',Line) then Continue;
    C:=@Line;
    while C^=' ' do Inc(C);
    if C^=#0 then Continue;
    Arg:=C;
    while Arg^>' ' do Inc(Arg);
    while Arg^=' ' do Inc(Arg);
    case C^ of
      'v': if Loaded then begin
        Terminal.Gui(guiGame,Width,Height,nil);
        Editor;
        if not Quit then Terminal.Gui(guiClosePanel,0,0,nil)
      end else Text('No model for edit.'#10);
      'c': if Ask('Cansel? ') then Exit;
      'r': if Arg^<>#0 then LoadBoard(Arg);
      'w': if Loaded then begin
        Text('Write to file ');
        if Arg^<>#0 then Field(Arg) else Field(@Name);
        if Ask('? ') then SaveBoard(Arg,True)
      end else Text('No model for write.'#10);
      'e': begin if Loaded then SaveBoard(nil,False); Exit end;
      'n': if Loaded and Ask('Remove model? ') then Loaded:=False;
      't': begin
        Text('Track tool 1..9: '); BIO.CopyOp(cmFlush,0,nil);
        K:=BIO.CopyOp(cmReadKey,1,nil);
        if K in [49..57] then Tool:=K-48;
        Text(#10)
      end;
      'h': Text('v        - edit board'#10'c        - cansel'#10+
        'r <name> - read model'#10'w <name> - write model'#10+
        'e        - write model & exit'#10'n        - remove model from memory'#10+
        't        - tools menu'#10'h        - help'#10);
    else Text('Illegal command.'#10) end
  end
end;
{$endif}

begin
  Loaded:=False; Quit:=False; Tool:=4; PinTool:=5; Fixed:=True; Check:=True;
  Layer:=0; Speed:=48;
  {$ifdef PED_EARLY}
  Terminal.Gui(guiGameResources,tilesEarlyPed,0,nil);
  Menu
  {$else}
  BeginVideo(Screen,Font,tilesPed);
  Terminal.Gui(guiClosePanel,0,0,nil);
  Commands
  {$endif}
end;

begin
  Run
end.
