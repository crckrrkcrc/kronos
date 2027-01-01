program UsrBCad;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmGui, ExArmCopy, ExArmLegacy, ExUserMath, Terminal, osFiles, BIO, StdIO, tskArgs;

{ users/bCad/bcad.m. The application owns the model, views and menus. The
  panel is only an indexed display and a source of input events. }
procedure Run;
{$I usrbcadpanel.inc}
{$I usrbcadfiles.inc}
{$I usrbcadmodel.inc}
{$I usrbcadview.inc}
var
  SaveX,SaveY: Integer;
  Finish: Boolean;
  Pending: TAction;

{$I usrbcadtools.inc}

procedure OpenMenu(ID: Integer);
begin
  Action:=Menu; MenuID:=ID; Row:=-1;
  MovePointer(MenuX[ID]+41,332-(17*MenuRows[ID] div 2));
  Notice:=nil; StrokeCount:=0
end;

procedure Cancel;
begin
  if Action=Menu then begin
    Action:=Idle
  end else begin
    MovePointer(SaveX,SaveY); Action:=Menu;
    Row:=-1
  end;
  StrokeCount:=0; Selected:=-1; Notice:=nil
end;

procedure StartTool(M: TAction; N: Integer);
begin
  Action:=M; Tool:=N; StrokeCount:=0; Notice:=nil;
  SaveX:=MouseX; SaveY:=MouseY; Selected:=-1;
  PanX:=100; PanY:=100
end;

procedure Choose(N: Integer);
begin
  if Cardinal(N)>=Cardinal(MenuRows[MenuID]) then Exit;
  StartTool(Menu,N);
  case MenuID of
    0: if N<>7 then begin Action:=Picture; MovePointer(LeftEdge+100,BottomEdge+100) end;
    1: if N in [0..4] then Action:=Editing
       else if N>5 then Notice:='Select a polyline or group in the model';
    2: case N of
         0,2: Scale:=Limit(Scale*2,1,16);
         1,5: ResetView;
         3: begin Scale:=Scale*2; if Scale>16 then Scale:=1 end;
         4: begin OriginX:=AtCursor.X-75; OriginY:=AtCursor.Y-45 end;
         6: Scale:=Limit(Scale shr 1,1,16)
       end;
    3: case N of
         0: begin ChooseFile('.bdf',@Path); Action:=WriteAs end;
         1: begin ChooseFile('.bdf',''); Action:=ReadAs end;
         2: begin ChooseFile('.mcr',''); Action:=SaveMacro end;
         3: begin ChooseFile('.mcr',''); Action:=LoadMacro end;
         4,5: begin Action:=Confirm; Pending:=Idle end;
         6: begin ChooseFile('.plt',''); Action:=PlotAs end
       end;
    4: case N of
         0: Action:=Options;
         1: LineStyle:=(LineStyle+1) and 3;
         2: begin Steps:=Steps*2; if Steps>80 then Steps:=5 end;
         3: Grid:=not Grid;
         4: begin Action:=NewLayer; InputSize:=0; Buffer[0]:=#0 end;
         5: GridSnap:=not GridSnap
       end;
    5: if N<2 then Action:=Dimension else Notice:='Select a radial or angular reference';
    6: case N of
         0: begin Action:=NewModelName; InputSize:=0; Buffer[0]:=#0 end;
         1: begin ChooseFile('.bdf',''); Action:=ReadAs end;
         2,3: SaveDrawing(@Path);
         4: begin Action:=Confirm; Pending:=NewModelName end
       end
  end;
  Row:=-1
end;

procedure SelectMenu;
var I,K: Integer;
begin
  if Clicked and (MouseY>=343) then begin
    for I:=0 to 6 do
      if (MouseX>=MenuX[I]) and (MouseX<MenuX[I+1]) then begin OpenMenu(I); Exit end;
    Action:=Idle; Exit
  end;
  K:=KeyCode;
  if (K>=65) and (K<=90) then Inc(K,32);
  if Action=Idle then begin
    for I:=0 to 6 do if K=Ord('pevfsdm'[I+1]) then begin OpenMenu(I); Exit end;
    if Clicked and (MouseY>=240) and (MouseY<253) then begin
      if MouseX<62 then Scale:=Limit(Scale shr 1,1,16)
      else if MouseX<75 then Scale:=Limit(Scale*2,1,16)
      else if MouseX<88 then ResetView
      else if MouseX<171 then Dec(OriginY,32)
      else if MouseX<184 then Inc(OriginY,32)
      else if MouseX<197 then Dec(OriginX,32) else Inc(OriginX,32)
    end;
    Exit
  end;
  if Clicked then begin
    if (MouseX>=MenuX[MenuID]) and (MouseX<=MenuX[MenuID]+92) and (MouseY<=326)
      then Choose((326-MouseY) div 17) else Action:=Idle;
    Exit
  end;
  case K of
    128: Row:=Limit(Row-1,0,MenuRows[MenuID]-1);
    129: Row:=Limit(Row+1,0,MenuRows[MenuID]-1);
    13: Choose(Row)
  else
    for I:=0 to MenuRows[MenuID]-1 do
      if K=Ord(HotKeys[MenuID][I]) then begin Choose(I); Break end
  end
end;

procedure Files;
var Req: TCopyRequest;
begin
  if not FileKey(KeyCode) then Exit;
  if Action=ReadAs then OpenDrawing(@Entry)
  else if Action=PlotAs then ExportPlot(@Entry)
  else if Action=SaveMacro then ExportMacro(@Entry)
  else if Action=LoadMacro then ImportMacro(@Entry)
  else if Action=WriteAs then begin
    Req.Source:=@Entry;
    if BIO.CopyOp(cmStat,0,@Req)=0 then begin Pending:=WriteAs; Action:=Confirm; Exit end;
    SaveDrawing(@Entry)
  end;
  Action:=Menu
end;

procedure DraftPoint(const P:TPoint);
var U,V: TPoint;
    J,ID,D: Integer;
begin
  if Action=Editing then begin
    if Selected<0 then begin
      ID:=Pick(P);
      if ID<0 then begin Notice:='No object here'; Exit end;
      if Tool=0 then begin DeleteObject(ID); Exit end;
      Selected:=ID; MovePointer(LeftEdge+100,BottomEdge+100);
      PanX:=100; PanY:=100; Notice:='Destination'; Exit
    end;
    Transform(Selected,Pt(100,100),P,Tool=2);
    Selected:=-1; Notice:=nil; Exit
  end;
  if StrokeCount=High(Points) then begin Notice:='Too many vertices'; Exit end;
  Points[StrokeCount]:=P; Inc(StrokeCount);
  if Action=Dimension then begin
    if StrokeCount<3 then Exit;
    U:=Points[0]; V:=Points[1];
    if Tool=0 then begin U.Y:=P.Y; V.Y:=P.Y; D:=Abs(U.X-V.X) end
    else begin U.X:=P.X; V.X:=P.X; D:=Abs(U.Y-V.Y) end;
    AddLine(Points[0],U); AddLine(Points[1],V); AddLine(U,V);
    J:=High(Buffer); Buffer[J]:=#0;
    repeat Dec(J); Buffer[J]:=Chr(Ord('0')+D-(D div 10)*10); D:=D div 10 until D=0;
    AddText(Pt((U.X+V.X) div 2,(U.Y+V.Y) div 2),@Buffer[J]);
    StrokeCount:=0; Exit
  end;
  case Tool of
    0: if StrokeCount=2 then AddLine(Points[0],P) else Exit;
    1: if StrokeCount=2 then Curve(False) else Exit;
    2: if StrokeCount=3 then Curve(True) else Exit;
    3: Exit;
    4: if StrokeCount=2 then begin
         Points[2]:=P; Points[1]:=Pt(P.X,Points[0].Y);
         Points[3]:=Pt(Points[0].X,P.Y); Points[4]:=Points[0];
         Polyline(5)
       end else Exit;
    5: begin Action:=TextInput; InputSize:=0; Buffer[0]:=#0 end;
    6: if StrokeCount=2 then begin
         U:=Points[0]; V:=P;
         J:=U.Y;
         while (J<=V.Y) and (J-U.Y<512*Steps) do begin
           AddLine(Pt(U.X,J),Pt(V.X,J)); Inc(J,Steps)
         end
       end else Exit
  end;
  StrokeCount:=0
end;

procedure Draft;
begin
  case KeyCode of
    128: Inc(PanY);
    129: Dec(PanY);
    130: Inc(PanX);
    131: Dec(PanX);
    8: if StrokeCount>0 then Dec(StrokeCount)
  end;
  PanX:=Limit(PanX,-16000,16000); PanY:=Limit(PanY,-16000,16000);
  if (KeyCode=13) or Clicked then DraftPoint(AtCursor)
end;

procedure Typed;
begin
  case KeyCode of
    8,136: if InputSize>0 then Dec(InputSize);
    32..126: if InputSize<High(Buffer) then begin Buffer[InputSize]:=Chr(KeyCode); Inc(InputSize) end;
    13: begin
      case Action of
        TextInput: begin AddText(Points[0],@Buffer); Action:=Picture end;
        NewLayer: begin AddLayer; Action:=Menu end;
        NewModelName: begin
          SetName(Entry,@Buffer); Extension:='.bdf';
          if CompleteName then begin NewModel; SetName(Path,@Entry) end;
          Action:=Menu
        end
      end;
      InputSize:=0
    end
  end;
  Buffer[InputSize]:=#0
end;

begin
  NewModel;
  OpenDesktop;
  Action:=Idle; Notice:=nil;
  Grid:=True; GridSnap:=False; Steps:=10; Ink:=Green; LineStyle:=0;
  StrokeCount:=0; Finish:=False;
  if tskArgs.WordCount>0 then begin
    SetName(Entry,tskArgs.WordAt(0));
    Extension:='.bdf';
    if CompleteName then OpenDrawing(@Entry)
  end;
  repeat
    Drawing;
    if not Input then Break;
    if Action in [Picture,Dimension,Editing] then begin
      Inc(PanX,EventDX); Inc(PanY,EventDY)
    end;
    if KeyCode=27 then begin
      if (Action=Picture) and (Tool=3) and (StrokeCount>=2) then Polyline(StrokeCount);
      if Action<>Idle then Cancel
    end else case Action of
      Idle,Menu: SelectMenu;
      Picture,Dimension,Editing: Draft;
      TextInput,NewLayer,NewModelName: Typed;
      WriteAs,ReadAs,PlotAs,SaveMacro,LoadMacro: Files;
      Confirm: begin
        if KeyCode in [Ord('y'),Ord('Y'),13] then
          case Pending of
            WriteAs: SaveDrawing(@Entry);
            NewModelName: NewModel;
            Idle: begin
              if Tool=4 then SaveDrawing(@Path);
              Finish:=(Tool=5) or not Changed
            end
          end;
        if KeyCode<>0 then Action:=Menu
      end;
      Options: begin
        if KeyCode in [48..57] then Ink:=KeyCode-48
        else if KeyCode in [97..102] then Ink:=KeyCode-87
        else if Clicked and (MouseX>=52) and (MouseX<420) then Ink:=(MouseX-52) div 23;
        if Clicked or (KeyCode<>0) then Cancel
      end
    end
  until Finish
end;

begin
  Run
end.
