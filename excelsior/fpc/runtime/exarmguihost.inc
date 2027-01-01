{ One graphics session belongs to one CLI invocation. The SVC boundary
  only carries scalar operands, verified buffers and bounded byte strings. }
destructor TGuiSession.Destroy;
begin
  try
    if Win<>nil then Desktop.WMCall('dispose',[Win])
  finally
    if Board=nil then Graph.Free;
    Board.Free;
    Desktop.Free;
    Screen.Free;
    inherited Destroy
  end
end;

procedure GuiCall(var Call: TInvocation);
const
  GameWidth=800;
  GameHeight=280;
type
  TFrame = array[0..GameWidth*GameHeight-1] of Cardinal;
  PFrame = ^TFrame;
  PGuiPalette = ^TGuiPalette;
var
  Closing: TGuiSession;
  Op,Address: Cardinal;
  X,Y: Integer;
  Event: TGuiInput;
  Spec: TGuiWindow;
  Surface: TGuiSurface;
  State: TBoardView;
  Box: TBox;
  Model: string;
  Time: QWord;
  Changed: Boolean;

  procedure BadRequest;
  begin
    raise ECommandError.Create('invalid graphics operation')
  end;

  procedure RequireColor(Color: Integer);
  begin
    if (Color<0) or (Color>15) then BadRequest
  end;

  function IndexedSize: Boolean;
  begin
    Result:=((X=800) and (Y=300)) or ((X=480) and (Y=360))
  end;

  function Text: string;
  var Count: Integer;
      MaxBytes: SizeUInt;
  begin
    MaxBytes:=Readable(Call.Space,Address);
    Count:=0;
    while (Count<81) and (SizeUInt(Count)<MaxBytes) and (PAnsiChar(Address)[Count]<>#0) do
      Inc(Count);
    if (Count>80) or (SizeUInt(Count)=MaxBytes) then InvalidBuffer;
    Result:=ReadText(Call.Space,Address,Count)
  end;

begin
  Op:=Call.Space.R[0];
  X:=Integer(Call.Space.R[1]);
  Y:=Integer(Call.Space.R[2]);
  Address:=Call.Space.R[3];
  Call.Space.R[0]:=0;
  if (Op<guiGame) or (Op>guiWarp) then BadRequest;
  if Op=guiClosePanel then begin
    if (Call.Gui=nil) or (X<>0) or (Y<>0) or (Address<>0) then BadRequest;
    if (Call.Gui.Desktop<>nil) or (Call.Gui.Board<>nil) then BadRequest;
    Closing:=Call.Gui;
    Call.Gui:=nil;
    Closing.Free;
    Exit
  end;
  if Op in [guiGame,guiWindow,guiBoard,guiGameResources] then begin
    if Call.Gui<>nil then BadRequest;
    CheckForeground(Call.Task);
    Call.Gui:=TGuiSession.Create;
    with Call.Gui do
      case Op of
        guiGame: begin
          if not IndexedSize and ((X<>GameWidth) or (Y<>GameHeight)) then BadRequest;
          Graph:=TRpiGraph.CreatePanel(X,Y)
        end;
        guiGameResources: begin
          { Never let a user program choose a directory or a module number. }
          if (Y<>0) or (Address<>0) then BadRequest;
          case X of
            tilesRobot: PrepareResources(Call.Task,'',700);
            tilesCave: PrepareResources(Call.Task,'',804);
            tilesUdav: PrepareResources(Call.Task,'',805);
            tilesChess: PrepareResources(Call.Task,'',268);
            tilesLR: PrepareResources(Call.Task,'',810);
            tilesTetris: PrepareResources(Call.Task,'',811);
            tilesPed: PrepareResources(Call.Task,'ped',731);
            tilesCds: PrepareResources(Call.Task,'',794);
            tilesVector: PrepareResources(Call.Task,'ped',749);
            tilesEarlyPed: PrepareResources(Call.Task,'ped',726);
            else BadRequest
          end;
          if X in [tilesCds,tilesEarlyPed] then Graph:=TRpiGraph.CreatePanel(480,360)
          else Graph:=TRpiGraph.CreatePanel(800,300);
          Graph.Vector:=X=tilesVector;
          Graph.OriginAtZero:=X=tilesEarlyPed
        end;
        guiBoard: begin
          Model:='mbus';
          if Length(Call.Task.Args.Words)=0 then PrepareResources(Call.Task,'')
          else Model:=Call.Task.Args.Words[0];
          Board:=OpenBoard(Call.Task.Files,Model)
        end;
        guiWindow: begin
          if Readable(Call.Space,Address)<SizeOf(Spec) then InvalidBuffer;
          System.Move(Pointer(Address)^,Spec,SizeOf(Spec));
          if (Ord(Spec.LabelText[0])>60) or
             (Spec.W<160) or (Spec.W>640) or (Spec.H<100) or (Spec.H>480) or
             (Spec.X<0) or (Spec.X>640-Spec.W) or (Spec.Y<0) or (Spec.Y>480-Spec.H) or
             (Spec.ButtonX<0) or (Spec.ButtonX>Spec.W) or
             (Spec.ButtonY < -32) or (Spec.ButtonY>Spec.H) or
             (Spec.ButtonW<1) or (Spec.ButtonW>Spec.W-Spec.ButtonX) or
             (Spec.ButtonH<1) or (Spec.ButtonH>32) then BadRequest;
          Screen:=TGraphScreen.Create;
          Desktop:=TDesktop.Create(Screen);
          Graph:=TRpiGraph.CreateDesktop(Desktop);
          Win:=Scalar('pmWnd.WINDOW');
          Font:=DefaultFont;
          Desktop.WMCall('new',[Win]);
          Desktop.Call('resize',[Win,Num(Spec.W),Num(Spec.H)]);
          Desktop.Call('move',[Win,Num(Spec.X),Num(Spec.Y)]);
          Desktop.WMCall('button',[Win,Num(1),Num(0),Num(Spec.ButtonX),Num(Spec.ButtonY),
            Num(Spec.ButtonW),Num(Spec.ButtonH)]);
          Desktop.WMCall('buttoncolors',[Win,Num(1),Num(0),Num(1),Num(7)]);
          Desktop.WMCall('print',[Win,Num(1),Font],Spec.LabelText);
          Desktop.Call('open',[Win])
        end
      end;
    Exit
  end;
  if Call.Gui=nil then BadRequest;
  with Call.Gui do begin
    if Board<>nil then Graph:=Board.Host;
    if Graph.Quit then BadRequest;
    if Op=guiPoll then begin
      if (Desktop<>nil) or (X<0) or (X>100) then BadRequest;
      CheckWords(Call.Space,Address,SizeOf(Event));
      Time:=GetTickCount64;
      Changed:=Graph.Pump(X);
      if (Board=nil) and (GetTickCount64=Time) then Sleep(1);
      Event.Key:=Graph.Key;
      if Graph.Quit then Event.Key:=-1;
      Graph.Key:=0;
      Event.DX:=Graph.DX;
      Event.DY:=Graph.DY;
      Event.Buttons:=Graph.Buttons;
      Event.Time:=GetTickCount64;
      System.Move(Event,Pointer(Address)^,SizeOf(Event));
      if Graph.Quit then Call.Space.R[0]:=High(Cardinal)
      else Call.Space.R[0]:=Ord(Changed);
      Exit
    end;
    if Board<>nil then begin
      if Op=guiBoardState then begin
        CheckWords(Call.Space,Address,SizeOf(State));
        Board.Snapshot(State);
        System.Move(State,Pointer(Address)^,SizeOf(State))
      end else Board.Action(Op,X,Y);
      Exit
    end;
    if Desktop=nil then begin
      case Op of
        guiWarp: begin
          if (Address<>0) or not Graph.Warp(X,Y) then BadRequest
        end;
        guiFrame: begin
          if (X<>GameWidth) or (Y<>GameHeight) or not Graph.PanelSize(X,Y) then BadRequest;
          CheckWords(Call.Space,Address,SizeOf(TFrame));
          Graph.Draw(PFrame(Address)^)
        end;
        guiIndexedFrame: begin
          { Bound both factors before calculating the size of the user buffer. }
          if not IndexedSize or not Graph.PanelSize(X,Y) then BadRequest;
          CheckWords(Call.Space,Address,SizeOf(TGuiPalette)+X*Y);
          if not Graph.DrawIndexed(PGuiPalette(Address)^,
              Slice(PByteArray(Address+SizeOf(TGuiPalette))^,X*Y)) then BadRequest
        end;
        guiShowTone: begin
          if not Graph.PanelSize(800,300) or (X<1) or (X>65535) or (Y<>0) then BadRequest;
          Graph.ShowTone(X)
        end;
        guiCaption: begin
          if (X<0) or (X>96) then BadRequest;
          Graph.Caption(ReadText(Call.Space,Address,X))
        end;
      else BadRequest end;
      Exit
    end;
    if Drawing and not (Op in [guiPattern,guiLabel,guiEllipse,guiInk,guiPresent]) then
      BadRequest;
    case Op of
      guiMonitor: begin
        if (X<0) or (X>100) then BadRequest;
        Changed:=Graph.Pump(X);
        if Changed then Desktop.WMCall('monitor',[]);
        if Graph.Quit or Win.V.Deref.V.Field('closed').V.Truth then
          Call.Space.R[0]:=High(Cardinal)
        else if Changed then begin
          Call.Space.R[0]:=1;
          if Desktop.WMValue('resized').V.Truth or (Desktop.WMValue('abutton').V.N=1) then
            Call.Space.R[0]:=2
        end
      end;
      guiSurface: begin
        CheckWords(Call.Space,Address,SizeOf(Surface));
        Drawing:=Desktop.Surface(Win,Brush.Map);
        if not Drawing then Exit;
        Box:=GetBox(Win.V.Deref);
        Surface.Width:=Box.W;
        Surface.Height:=Box.H;
        Surface.Pressed:=Ord(Desktop.WMCall('pressed',[Win,Num(1)]).V.Truth);
        Brush.Bind(Win.V.Deref.V.Field('inner'));
        System.Move(Surface,Pointer(Address)^,SizeOf(Surface));
        Call.Space.R[0]:=1
      end;
      guiPresent: begin
        if Drawing then begin
          Desktop.Changed(Win,Brush.Map);
          Drawing:=False
        end;
        Desktop.Cursor.Toggle(True);
        Graph.Present
      end;
      guiPattern: begin
        if not Drawing then BadRequest;
        RequireColor(X); RequireColor(Y);
        Box:=GetBox(Win.V.Deref);
        Brush.Color:=X; Brush.Back:=X;
        Brush.Rect(0,0,Box.W,Box.H,False);
        Brush.Color:=Y; Brush.Tile(Brush.Clip,12,12,nil)
      end;
      guiLabel: begin
        if not Drawing or (X < -100) or (X>480) then BadRequest;
        RequireColor(Y);
        Brush.Color:=Y;
        Brush.Text(14,X,FontOf(Font),Text)
      end;
      guiInk: begin
        if not Drawing then BadRequest;
        RequireColor(X);
        Brush.Color:=X
      end;
      guiEllipse: begin
        if not Drawing or (X<1) or (X>320) or (Y<1) or (Y>240) then BadRequest;
        Box:=GetBox(Win.V.Deref);
        Brush.Ellipse(Box.W div 2-4,Box.H div 2-26,X,Y,False)
      end
    else BadRequest end
  end
end;
