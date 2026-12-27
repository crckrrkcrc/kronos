{$mode objfpc}{$H+}{$B-}
{$if defined(ultibo) or defined(EX_RPI_BARE)}
unit ExPed;
interface
uses ExFiles{$ifdef EX_BARE_GUI}, ExRpiGraph, ExArmGui{$endif};
{$ifdef EX_BARE_GUI}
type
  TPedSession = class abstract
    Host: TRpiGraph;
    procedure Snapshot(out State: TBoardView); virtual; abstract;
    procedure Action(Operation: Integer; X,Y: Integer); virtual; abstract;
  end;
function OpenBoard(Files: TExFiles; const Model: string): TPedSession;
{$else}
procedure EditBoard(Files: TExFiles; const Model: string);
{$endif}
implementation
uses {$ifndef EX_BARE_GUI}ExRpiGraph,{$endif}
{$else}
program ExPed;
uses cthreads, ExFileSystem, ExFiles, ExSDLGraph,
{$endif}
  SysUtils, Math, Types, ExValues, ExFonts, ExPedBoard{$ifndef EX_BARE_GUI}, ExArmGui{$endif};

const
  W=640; H=360; View=boardView;
  Base=$FF101820; Panel=$FF192834; Border=$FF36505D;
  Paper=$FFE4F0EB; Muted=$FF92AFBB; Mint=$FF58E1BC;
  Copper=$FFF09C54; Blue=$FF518DD1; Gold=$FFFFDB75;
type
  TMode=(SelectMode,Moving,Routing);
  TEditor=class{$ifdef EX_BARE_GUI}(TPedSession){$endif}
    Board: TPedBoard;
    {$ifndef EX_BARE_GUI}
    Host: {$if defined(ultibo) or defined(EX_RPI_BARE)}TRpiGraph{$else}TSDLGraph{$endif};
    {$endif}
    ModelName: string;
    Font: ICell;
    Frame: array[0..W*H-1] of Cardinal;
    Scale: Double;
    Center,Mouse: TPoint;
    Mode: TMode;
    Picked,Selected,Net,Tool,Turns,Buttons: Integer;
    BlockedMoves,BlockedRoutes: Integer;
    Active: TTrace;
    Status: string;
    Save,Smoke,SingleLayer: Boolean;
    function Screen(P: TPoint): TPoint;
    function Cursor: TPoint;
    function RouteTarget(Via: Boolean): TPoint;
    procedure ExtendRoute(Via: Boolean);
    function PanStep: Integer;
    procedure Fit;
    procedure Dot(X,Y: Integer; Color: Cardinal);
    procedure Stroke(A,B: TPoint; R: Integer; Color: Cardinal);
    procedure Box(A,B: TPoint; Color: Cardinal);
    procedure LabelAt(X,Y: Integer; const S: string; Color: Cardinal);
    procedure Render;
    procedure Pick;
    {$ifndef EX_BARE_GUI}
    procedure Click;
    procedure Apply(ActionCode: TBoardAction);
    {$else}
    procedure Snapshot(out State: TBoardView); override;
    {$endif}
    {$ifdef EX_BARE_GUI}
    destructor Destroy; override;
    procedure Action(Operation: Integer; X,Y: Integer); override;
    {$else}
    procedure Key(K: Integer);
    {$if not defined(ultibo) and not defined(EX_RPI_BARE)}procedure TestEvents;{$endif}
    procedure Run;
    {$endif}
  end;

{ The long axis of mbus is Y. Display the board turned clockwise. }
function TEditor.Screen(P: TPoint): TPoint;
begin
  Result:=Point(View div 2+Round((P.Y-Center.Y)*Scale),
                H div 2+Round((P.X-Center.X)*Scale))
end;

function TEditor.Cursor: TPoint;
begin
  Result:=Point(12*Round((Center.X+(Mouse.Y-H div 2)/Scale)/12),
                12*Round((Center.Y+(Mouse.X-View div 2)/Scale)/12))
end;

function TEditor.RouteTarget(Via: Boolean): TPoint;
var L: TTrace; D,Best: Double;
  procedure Snap(P: TPoint);
  begin
    D:=Distance(Mouse,Screen(P),Screen(P));
    if D<Best then begin Best:=D; Result:=P end
  end;
begin
  if Via then Result:=Cursor+Board.Tools[Tool].ViaOffset
  else Result:=Cursor+Board.Tools[Tool].Offset;
  Best:=4;
  for L in Board.State.Tracks do
    if not L.Deleted and (L.Net=Net) and (L.Layers and Board.State.Layer<>0) then begin
      Snap(L.A); Snap(L.B)
    end
end;

function TEditor.PanStep: Integer;
begin
  Result:=Max(1,Round(45/Scale))
end;

procedure TEditor.Fit;
begin
  Center:=Point(Board.Size.X div 2,Board.Size.Y div 2);
  Scale:=Min((View-32)/Board.Size.Y,(H-64)/Board.Size.X)
end;

procedure TEditor.Dot(X,Y: Integer; Color: Cardinal);
begin
  if (X>=0) and (X<W) and (Y>=0) and (Y<H) then Frame[Y*W+X]:=Color
end;

procedure TEditor.Stroke(A,B: TPoint; R: Integer; Color: Cardinal);
var I,J,K,N,X,Y: Integer;
begin
  if (Max(A.X,B.X)<-R) or (Min(A.X,B.X)>View+R) or
     (Max(A.Y,B.Y)<-R) or (Min(A.Y,B.Y)>H+R) then Exit;
  N:=Max(1,Max(Abs(A.X-B.X),Abs(A.Y-B.Y)));
  for I:=0 to N do begin
    X:=A.X+Round((B.X-A.X)*(I/N)); Y:=A.Y+Round((B.Y-A.Y)*(I/N));
    for J:=-R to R do for K:=-R to R do
      if J*J+K*K<=R*R then Dot(X+J,Y+K,Color)
  end
end;

procedure TEditor.Box(A,B: TPoint; Color: Cardinal);
var X,Y: Integer;
begin
  for X:=Max(0,Min(A.X,B.X)) to Min(W-1,Max(A.X,B.X)) do begin
    Dot(X,A.Y,Color); Dot(X,B.Y,Color)
  end;
  for Y:=Max(0,Min(A.Y,B.Y)) to Min(H-1,Max(A.Y,B.Y)) do begin
    Dot(A.X,Y,Color); Dot(B.X,Y,Color)
  end
end;

procedure TEditor.LabelAt(X,Y: Integer; const S: string; Color: Cardinal);
var F: TFontCell; C: Char; I,J: Integer;
begin
  F:=FontOf(Font);
  for C in S do begin
    for J:=0 to F.H-1 do for I:=0 to F.W-1 do
      if F.Ink(Ord(C),I,J) then Dot(X+I,Y+F.H-1-J,Color);
    Inc(X,F.Advance(Ord(C)))
  end
end;

procedure TEditor.Render;
var I,J,R: Integer; P,Q: TPoint; Color: Cardinal; L: TTrace; S: string;
begin
  for I:=0 to High(Frame) do Frame[I]:=Base;
  P:=Screen(Point(0,0)); Q:=Screen(Board.Size);
  for I:=Max(0,P.X) to Min(View,Q.X) do
    for J:=Max(0,P.Y) to Min(H-1,Q.Y) do Dot(I,J,$FF143338);
  Box(P,Q,Muted);
  for J:=0 to 2 do for L in Board.State.Tracks do begin
    if L.Deleted then Continue;
    if SingleLayer and (L.Layers and Board.State.Layer=0) then Continue;
    if L.Net=Net then begin
      if J<>2 then Continue;
      Color:=Mint
    end else if L.Layers=3 then begin
      if J<>1 then Continue;
      Color:=Gold
    end else begin
      if J<>0 then Continue;
      if L.Layers=1 then Color:=Copper else Color:=Blue
    end;
    P:=Screen(L.A); Q:=Screen(L.B);
    R:=EnsureRange(Round(L.Radius*Scale),0,12);
    Stroke(P,Q,R,Color);
    if (L.A=L.B) and (L.Drill>0) and (R>=1) then
      Stroke(P,P,Min(R-1,R div 3),Base)
  end;
  for I:=0 to High(Board.State.Parts) do with Board.State.Parts[I] do begin
    P:=Screen(Origin); Q:=Screen(Origin+Rotate(Extent,Rotation));
    if Selected=I then Color:=Mint else Color:=Muted;
    Box(Point(Min(P.X,Q.X)-1,Min(P.Y,Q.Y)-1),
        Point(Max(P.X,Q.X)+1,Max(P.Y,Q.Y)+1),Color);
    if (Scale>0.09) or (I=Selected) then
      LabelAt(Min(P.X,Q.X),Min(P.Y,Q.Y)-15,Name,Paper)
  end;
  if (Mode=Moving) and (Selected>=0) and (Selected<Length(Board.State.Parts)) then with Board.State.Parts[Selected] do begin
    Box(Screen(Cursor),Screen(Cursor+Rotate(Extent,Rotation+Turns)),Mint);
    for I in Pads do if I>=0 then begin
      P:=Screen(Cursor+Rotate(Board.State.Tracks[I].A-Origin,Turns));
      Stroke(P,P,2,Mint)
    end
  end;
  if (Net>=0) and (Picked>=0) and (Mode=SelectMode) then
    with Board.State.Tracks[Picked] do Stroke(Screen(A),Screen(B),1,Paper);
  if (Net>=0) and (Mode<>Moving) then begin
    P:=Screen(Active.A);
    Box(P-Point(3,3),P+Point(3,3),Paper)
  end;
  if Mode=Routing then Stroke(Screen(Active.A),Screen(RouteTarget(False)),
    EnsureRange(Round(Board.Tools[Tool].Radius*Scale),0,12),Mint);
  LabelAt(12,8,'PED  /  '+ModelName,Mint);
  LabelAt(12,H-22,Status,Paper);
  for I:=View to W-1 do for J:=0 to H-1 do Dot(I,J,Panel);
  LabelAt(518,9,'EXCELSIOR   PED',Paper);
  LabelAt(518,30,IntToStr(Length(Board.State.Parts))+' parts',Muted);
  LabelAt(518,45,IntToStr(Length(Board.Nets))+' signals',Muted);
  LabelAt(518,68,'XY  '+IntToStr(Cursor.X)+' '+IntToStr(Cursor.Y),Paper);
  S:='-'; if (Selected>=0) and (Selected<Length(Board.State.Parts)) then S:=Board.State.Parts[Selected].Name;
  LabelAt(518,84,'Part  '+S,Mint);
  S:='-'; if Net>=0 then S:=Board.Nets[Net].Name;
  LabelAt(518,100,'Net   '+S,Mint);
  if Board.State.Layer=1 then LabelAt(518,116,'1  Solder',Copper)
  else LabelAt(518,116,'2  Component',Blue);
  if SingleLayer then LabelAt(518,130,'V  Show both',Muted)
  else LabelAt(518,130,'V  Isolate layer',Muted);
  if Active.Fixed then S:='fixed' else S:='free';
  LabelAt(518,149,'Tool '+IntToStr(Tool)+'   '+S,Gold);
  LabelAt(518,163,'R '+IntToStr(Board.Tools[Tool].Radius)+'   Via '+
    IntToStr(Board.Tools[Tool].ViaRadius)+'/'+IntToStr(Board.Tools[Tool].Drill),Muted);
  LabelAt(518,182,'Click   Select',Paper);
  LabelAt(518,196,'M / R   Move / turn',Paper);
  LabelAt(518,210,'T / I   Route / via',Paper);
  LabelAt(518,224,'1 / 2   Layer',Paper);
  LabelAt(518,238,'[ ] / U Tool / fix',Paper);
  LabelAt(518,252,'Z / Esc Undo / stop',Paper);
  LabelAt(518,270,'+ - 0   Zoom / fit',Muted);
  LabelAt(518,284,'Arrows  Pan',Muted);
  LabelAt(518,296,'E / Del Set / cut',Paper);
  LabelAt(518,311,'S    Save and exit',Gold);
  LabelAt(518,326,'F12  Discard',Muted);
  {$if defined(ultibo) or defined(EX_RPI_BARE)}
  for I:=-5 to 5 do begin
    Dot(Mouse.X+I,H-1-Mouse.Y,Gold);
    Dot(Mouse.X,H-1-Mouse.Y+I,Gold)
  end;
  {$endif}
  Host.Draw(Frame)
end;

procedure TEditor.Pick;
var I: Integer; P,Q: TPoint; D,Best: Double; L: TTrace;
begin
  Picked:=-1; Selected:=-1; Net:=-1; Best:=7/Scale;
  for I:=0 to High(Board.State.Parts) do with Board.State.Parts[I] do begin
    P:=Screen(Origin); Q:=Screen(Origin+Rotate(Extent,Rotation));
    if InRange(Mouse.X,Min(P.X,Q.X)-2,Max(P.X,Q.X)+2) and
       InRange(Mouse.Y,Min(P.Y,Q.Y)-2,Max(P.Y,Q.Y)+2) then Selected:=I
  end;
  for I:=0 to High(Board.State.Tracks) do begin
    L:=Board.State.Tracks[I];
    if L.Deleted or (L.Layers and Board.State.Layer=0) then Continue;
    D:=Distance(Cursor,L.A,L.B);
    if D>=Best then Continue;
    Best:=D; Net:=L.Net; Picked:=I;
    if Distance(Cursor,L.A,L.A)<Distance(Cursor,L.B,L.B) then Active.A:=L.A
    else Active.A:=L.B
  end;
  if Picked>=0 then begin
    Status:='E applies tool and fixed flag, Del removes line'
  end else Status:='Select a component or a signal pad'
end;

procedure TEditor.ExtendRoute(Via: Boolean);
begin
  if (Mode<>Routing) or (Mouse.X>=View) then Exit;
  if Via and (Board.Tools[Tool].ViaRadius=0) then begin
    Status:='No via for this tool. Use [ or ] to change tools'; Exit
  end;
  Active.B:=RouteTarget(Via);
  Active.Net:=Net;
  if Board.Route(Active,Board.Tools[Tool],Via) then begin
    Active.A:=Active.B;
    if Via then Status:='Layer changed. Click to continue, Esc to finish'
    else Status:='Click for next segment, I for via, Esc to finish'
  end else begin
    Inc(BlockedRoutes);
    Status:='Blocked: short circuit, duplicate, invalid tool or board edge'
  end
end;

{$ifndef EX_BARE_GUI}
procedure TEditor.Click;
begin
  if Mouse.X>=View then Exit;
  case Mode of
    SelectMode: Pick;
    Moving: if Board.Place(Selected,Cursor,Turns) then begin
      Mode:=SelectMode; Net:=-1; Status:='Pads moved. Existing tracks stay in place.'
    end else begin
      Inc(BlockedMoves);
      Status:='Blocked: overlap, missing pad or board edge'
    end;
    Routing: ExtendRoute(False)
  end
end;

procedure TEditor.Apply(ActionCode: TBoardAction);
var Step,I,Next: Integer;
begin
  Step:=PanStep;
  case ActionCode of
    baCancel: begin Mode:=SelectMode; Status:='Select a component or a signal pad' end;
    { Screen maps board X to downward rows and board Y to rightward columns. }
    baUp: Dec(Center.X,Step);
    baDown: Inc(Center.X,Step);
    baRight: Inc(Center.Y,Step);
    baLeft: Dec(Center.Y,Step);
    baFit: Fit;
    baSolder,baComponent: begin
      Board.State.Layer:=1+Ord(ActionCode=baComponent); Mode:=SelectMode; Net:=-1;
      Status:='Select a signal on this layer'
    end;
    baIsolate: SingleLayer:=not SingleLayer;
    baVia: ExtendRoute(True);
    baDelete,baEdit: if (Mode=SelectMode) and (Net>=0) and (Picked>=0) then begin
      if Board.EditTrack(Picked,ActionCode=baDelete,Active.Fixed,Board.Tools[Tool].Radius) then begin
        Status:='Track updated. Z to undo'; Picked:=-1; Net:=-1
      end else Status:='Blocked: pad, outline or short circuit'
    end;
    baFix: Active.Fixed:=not Active.Fixed;
    baPrevious,baNext: begin
      if ActionCode=baPrevious then Step:=-1 else Step:=1;
      for I:=1 to Length(Board.Tools) do begin
        Next:=(Tool+I*Step) and 31;
        if Board.Tools[Next].Radius>0 then begin Tool:=Next; Break end
      end
    end;
    baZoomIn: begin
      if Mouse.X<View then Center:=Cursor;
      Scale:=Min(Max(Scale,1.0),Scale*1.6)
    end;
    baZoomOut: Scale:=Max(0.01,Scale/1.6);
    baMove: if Selected>=0 then begin
      Mode:=Moving; Turns:=0; Status:='Click to place origin, R to rotate, Esc to cancel'
    end;
    baRotate: if Mode=Moving then Turns:=(Turns+1) and 3;
    baRoute: if Net>=0 then begin
      Picked:=-1; Mode:=Routing; Status:='Click for next segment, Esc to finish'
    end;
    baUndo: begin
      Board.Undo; Mode:=SelectMode; Net:=-1; Selected:=-1;
      Status:='Select a component or a signal pad'
    end;
    baSave: begin Save:=True; Host.Quit:=True end
  end
end;


{$else}
procedure TEditor.Snapshot(out State: TBoardView);
var I: Integer;
begin
  State.Mode:=Ord(Mode);
  State.MouseX:=Mouse.X;
  State.Selected:=Selected;
  State.Net:=Net;
  State.Picked:=Picked;
  State.Tool:=Tool;
  State.PanStep:=PanStep;
  State.ToolMask:=0;
  for I:=0 to High(Board.Tools) do
    if Board.Tools[I].Radius>0 then State.ToolMask:=State.ToolMask or (Cardinal(1) shl I)
end;
{$endif}

{$ifdef EX_BARE_GUI}
destructor TEditor.Destroy;
begin
  Host.Free;
  Board.Free;
  inherited Destroy
end;

procedure TEditor.Action(Operation: Integer; X,Y: Integer);
begin
  case Operation of
    guiMotion: begin
      if (X < -W) or (X>W) or (Y < -H) or (Y>H) then
        raise Exception.Create('Invalid pointer motion');
      Mouse.X:=EnsureRange(Mouse.X+X,0,W-1);
      Mouse.Y:=EnsureRange(Mouse.Y-Y,0,H-1)
    end;
    guiEdit: begin
      if (X<0) or (X>Ord(High(TBoardOperation))) then
        raise Exception.Create('Invalid board operation');
      case TBoardOperation(X) of
        boPick: if Mode=SelectMode then Pick;
        boPlace: begin
          if (Selected<0) or (Selected>=Length(Board.State.Parts)) or (Mode<>Moving) then raise Exception.Create('Invalid placement');
          if Board.Place(Selected,Cursor,Turns) then begin
            Mode:=SelectMode; Net:=-1; Status:='Pads moved. Existing tracks stay in place.'
          end else Status:='Blocked: overlap, missing pad or board edge'
        end;
        boExtend: ExtendRoute(Y<>0);
        boCancel: begin Mode:=SelectMode; Status:='Select a component or a signal pad' end;
        boPanX,boPanY: begin
          if (Y < -PanStep) or (Y>PanStep) then raise Exception.Create('Invalid pan');
          if X=Ord(boPanX) then Center.X:=EnsureRange(Int64(Center.X)+Y,-10000000,10000000)
          else Center.Y:=EnsureRange(Int64(Center.Y)+Y,-10000000,10000000)
        end;
        boFit: Fit;
        boLayer: begin
          if (Y<>1) and (Y<>2) then raise Exception.Create('Invalid board layer');
          Board.State.Layer:=Y; Mode:=SelectMode; Net:=-1;
          Status:='Select a signal on this layer'
        end;
        boIsolate: SingleLayer:=not SingleLayer;
        boModify: if (Mode=SelectMode) and (Net>=0) and (Picked>=0) then begin
          if Board.EditTrack(Picked,Y<>0,Active.Fixed,Board.Tools[Tool].Radius) then begin
            Status:='Track updated. Z to undo'; Picked:=-1; Net:=-1
          end else Status:='Blocked: pad, outline or short circuit'
        end;
        boFix: Active.Fixed:=not Active.Fixed;
        boTool: begin
          if (Y<0) or (Y>High(Board.Tools)) or (Board.Tools[Y].Radius<=0) then
            raise Exception.Create('Invalid board tool');
          Tool:=Y
        end;
        boCenter: Center:=Cursor;
        boScale: if Y>0 then Scale:=Min(Max(Scale,1.0),Scale*1.6)
                 else Scale:=Max(0.01,Scale/1.6);
        boMove: if (Selected>=0) and (Selected<Length(Board.State.Parts)) then begin
          Mode:=Moving; Turns:=0; Status:='Click to place origin, R to rotate, Esc to cancel'
        end;
        boTurn: if Mode=Moving then Turns:=(Turns+1) and 3;
        boRoute: if Net>=0 then begin
          Picked:=-1; Mode:=Routing; Status:='Click for next segment, Esc to finish'
        end;
        boUndo: begin
          Board.Undo; Mode:=SelectMode; Net:=-1; Selected:=-1;
          Status:='Select a component or a signal pad'
        end
      end
    end;
    guiRender: Render;
    guiSave: begin Board.WriteBoard; Host.Quit:=True end;
    else raise Exception.Create('Invalid board request')
  end
end;

function OpenBoard(Files: TExFiles; const Model: string): TPedSession;
var Editor: TEditor;
begin
  Editor:=TEditor.Create;
  try
    with Editor do begin
      ModelName:=Model;
      Board:=TPedBoard.Create(Files,Model);
      Font:=DefaultFont; Tool:=Board.DefaultTool; Active.Fixed:=True; Selected:=-1; Net:=-1;
      Mouse:=Point(W div 2,H-1-H div 2);
      Status:='Select a component or a signal pad';
      Host:=TRpiGraph.CreatePanel(W,H);
      Fit
    end;
    Result:=Editor
  except
    Editor.Free;
    raise
  end
end;

{$else}
procedure TEditor.Key(K: Integer);
begin
  Apply(BoardAction(K))
end;

{$if not defined(ultibo) and not defined(EX_RPI_BARE)}
procedure TEditor.TestEvents;
  procedure Hit(P: TPoint);
  begin
    P:=Screen(P);
    Host.PushClick(P.X,H-1-P.Y,True); Host.PushClick(P.X,H-1-P.Y,False)
  end;
  procedure ViaAt(P: TPoint);
  begin
    P:=Screen(P);
    Host.PushClick(P.X,H-1-P.Y,False);
    Host.PushKey(Ord('i'))
  end;
begin
  if ParamStr(4)='--cut' then begin
    Host.PushKey(Ord('2'));
    Hit(Point(960,7440)); Host.PushKey(Ord('e'));
    Hit(Point(960,7440)); Host.PushKey(127); Host.PushKey(Ord('z'));
    Hit(Point(960,6360)); Host.PushKey(127);
    Host.PushKey(Ord('s')); Exit
  end;
  Hit(Point(1440,5712)); Host.PushKey(Ord('m')); Host.PushKey(Ord('r'));
  Hit(Point(480,1200)); { GND bus blocks this location }
  Hit(Point(132,1200));
  Hit(Point(132,1200)); Host.PushKey(Ord('t'));
  Hit(Point(720,1200)); { crossing the other pad must be rejected }
  ViaAt(Point(264,1200)); { pad overlaps ..board.. even though the track fits }
  ViaAt(Point(240,1200)); Host.PushKey(Ord('z'));
  Hit(Point(132,1200)); Host.PushKey(Ord('t'));
  Hit(Point(240,1200)); Host.PushKey(Ord('i'));
  Host.PushKey(Ord('i')); Host.PushKey(Ord('i')); { reuse the via }
  Host.PushKey(Ord(']')); Host.PushKey(Ord(']')); Host.PushKey(Ord(']'));
  Host.PushKey(Ord('u'));
  Hit(Point(360,1200)); Hit(Point(240,1360)); Host.PushKey(27); Host.PushKey(Ord('s'))
end;

{$endif}
procedure TEditor.Run;
var Old,Budget: Integer; Changed: Boolean;
begin
  Font:=DefaultFont; Tool:=Board.DefaultTool; Active.Fixed:=True; Selected:=-1; Net:=-1;
  Mouse:=Point(W div 2,H-1-H div 2);
  Status:='Select a component or a signal pad';
  {$if defined(ultibo) or defined(EX_RPI_BARE)}
  Host:=TRpiGraph.CreatePanel(W,H);
  {$else}
  Host:=TSDLGraph.CreatePanel('Excelsior | PED | '+ModelName,W,H);
  {$endif}
  try
    Fit; Render;
    {$if not defined(ultibo) and not defined(EX_RPI_BARE)}if Smoke then TestEvents;{$endif}
    Budget:=100;
    while not Host.Quit do begin
      if Smoke then begin Dec(Budget); if Budget=0 then raise Exception.Create('SDL timeout') end;
      Changed:=Host.Pump(100);
      if Host.Quit then Break;
      if Changed then begin
        Inc(Mouse.X,Host.DX); Dec(Mouse.Y,Host.DY);
        Old:=Buttons; Buttons:=Host.Buttons;
        if (Buttons and 1<>0) and (Old and 1=0) then Click
      end;
      if Host.Key<>0 then begin Key(Host.Key); Host.Key:=0; Changed:=True end;
      if Changed and not Host.Quit then Render
    end;
    {$if not defined(ultibo) and not defined(EX_RPI_BARE)}
    if Smoke and (ParamStr(4)='--smoke') and ((BlockedMoves<>1) or (BlockedRoutes<>3) or not Save) then
      raise Exception.CreateFmt('unexpected result: blocked moves=%d, blocked routes=%d, save=%d',
        [BlockedMoves,BlockedRoutes,Ord(Save)]);
    if Smoke then WriteLn('PED SDL parts=',Length(Board.State.Parts),
      ' nets=',Length(Board.Nets),' segments=',Length(Board.State.Tracks))
    {$endif}
  finally Host.Free end
end;

{$if defined(ultibo) or defined(EX_RPI_BARE)}
procedure EditBoard(Files: TExFiles; const Model: string);
var Editor: TEditor;
begin
  Editor:=TEditor.Create;
  try
    Editor.ModelName:=Model;
    Editor.Board:=TPedBoard.Create(Files,Model);
    Editor.Run;
    if Editor.Save then Editor.Board.WriteBoard
  finally Editor.Board.Free; Editor.Free end
end;
{$else}
procedure Main;
var Disk: TXDFileSystem; Volume: IExVolume; Files: TExFiles; Editor: TEditor;
begin
  if ParamCount<3 then raise Exception.Create('usage: exped INPUT.dsk MODEL OUTPUT.dsk [--smoke]');
  if FileExists(ParamStr(3)) then raise Exception.Create('output already exists: '+ParamStr(3));
  Disk:=TXDFileSystem.Create(ParamStr(1),True);
  Volume:=Disk;
  Files:=TExFiles.Create(Volume);
  Editor:=TEditor.Create;
  try
    Editor.ModelName:=ParamStr(2);
    Editor.Board:=TPedBoard.Create(Files,Editor.ModelName);
    Editor.Smoke:=(ParamStr(4)='--smoke') or (ParamStr(4)='--cut');
    Editor.Run;
    if Editor.Save then begin
      Editor.Board.WriteBoard;
      Disk.SaveNew(ParamStr(3));
      WriteLn('Saved ',ParamStr(3))
    end
  finally Editor.Board.Free; Editor.Free; Files.Free end
end;

begin
  {$ifdef Darwin}
  SetExceptionMask([exInvalidOp,exDenormalized,exZeroDivide,exOverflow,exUnderflow,exPrecision]);
  {$endif}
  try Main except
    on E: Exception do begin WriteLn(StdErr,'exped: ',E.Message); ExitCode:=1 end
  end
{$endif}
{$endif}
end.
