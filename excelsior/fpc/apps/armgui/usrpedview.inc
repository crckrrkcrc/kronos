{ The old board editor uses 48 coordinate units per 1.25 mm. On the
  Labtam, one vertical pixel spans two horizontal pixel widths. }
function Divide(A,B: Integer): Integer;
var U: Cardinal;
begin
  U:=Cardinal(A);
  if A<0 then U:=0-U;
  case B of
    1: Result:=U;
    2: Result:=U shr 1;
    3: Result:=U div 3;
    6: Result:=U div 6;
    12: Result:=U div 12;
    24: Result:=U div 24;
    48: Result:=U div 48;
    96: Result:=U div 96;
  else Bad; Result:=0 end;
  if A<0 then Result:=-Result
end;

function PX(X: Integer): Integer;
begin
  Result:=Width div 2+Divide(X-WindowX,Steps[Zoom])
end;

function PY(Y: Integer): Integer;
begin
  Result:=Height div 2-1-Divide(Y-WindowY,Steps[Zoom]*2)
end;

procedure Stroke(A,B,C,D,Ink: Integer);
var U,V,DX,DY,Error,T: Integer;
begin
  if ((A<0) and (C<0)) or ((B<Border) and (D<Border)) or
     ((A>=Width) and (C>=Width)) or ((B>=Height) and (D>=Height)) then Exit;
  DX:=Abs(C-A); DY:=-Abs(D-B); Error:=DX+DY;
  if A<C then U:=1 else U:=-1;
  if B<D then V:=1 else V:=-1;
  repeat
    if (Cardinal(A)<Width) and (Cardinal(B-Border)<Height-Border) then
      Screen.Pixels[B,A]:=Screen.Pixels[B,A] or Ink;
    if (A=C) and (B=D) then Break;
    T:=Error*2;
    if T>=DY then begin Inc(Error,DY); Inc(A,U) end;
    if T<=DX then begin Inc(Error,DX); Inc(B,V) end
  until False
end;

procedure Outline(X,Y,Wd,Ht,Ink: Integer);
var A,B,C,D: Integer;
begin
  A:=PX(X); B:=PY(Y); C:=PX(X+Wd); D:=PY(Y+Ht);
  Stroke(A,B,C,B,Ink); Stroke(C,B,C,D,Ink);
  Stroke(C,D,A,D,Ink); Stroke(A,D,A,B,Ink)
end;

procedure DrawChips;
var I,J,T,X,Y,R,H,SizeX,SizeY: Integer;
begin
  {$ifdef PED_PCB}
  for I:=0 to ChipCount-1 do begin
    J:=Chips[I]; T:=PCBType(P[J+5]);
    X:=P[J+6]; Y:=P[J+7]; R:=P[J+8];
    SizeX:=P[T+6]; SizeY:=P[T+7];
  {$else}
  for I:=0 to SignalCount-1 do begin
    J:=ListItem(Root+1,I);
    if (J<0) or (ModelTag(J)<>ChipTag) then Continue;
    J:=Obj[J]; T:=ObjectOf(W[J+1],TypeTag);
    X:=W[J+4]; Y:=W[J+5]; R:=W[J+6];
    SizeX:=W[T+5]; SizeY:=W[T+6];
  {$endif}
    if (Cardinal(SizeX)>65535) or (Cardinal(SizeY)>65535) or
       (Cardinal(X+65535)>131070) or (Cardinal(Y+65535)>131070) then Continue;
    case R and 3 of
      1: begin H:=SizeX; SizeX:=-SizeY; SizeY:=H end;
      2: begin SizeX:=-SizeX; SizeY:=-SizeY end;
      3: begin H:=SizeX; SizeX:=SizeY; SizeY:=-H end
    end;
    Outline(X,Y,SizeX,SizeY,2)
  end
end;

procedure FieldAt(X,Y: Integer; S: PAnsiChar);
var LabelText: TLabel16;
begin
  CopyName(@LabelText,S); PrintAt(X,Y,3,@LabelText)
end;

procedure Status;
var Col: Integer;

  procedure WordAtCursor(S: PAnsiChar);
  begin
    PrintAt(Col,Border-12,3,S);
    while S^<>#0 do begin Inc(Col,10); Inc(S) end
  end;

  procedure Number(V,N: Integer; Zeros: Boolean);
  var Buf: array[0..11] of AnsiChar; J: Integer;
  begin
    Buf[N]:=#0;
    for J:=N-1 downto 0 do begin
      if (V=0) and (J<N-1) and not Zeros then Buf[J]:=' '
      else Buf[J]:=Chr(48+V-V div 10*10);
      V:=V div 10
    end;
    WordAtCursor(@Buf)
  end;

  procedure Milli(V: Integer);
  var D: Integer;
  begin
    D:=Abs(V)*625 div 24;
    Number(D div 1000,3,False); WordAtCursor('.');
    Number(D-D div 1000*1000,3,True)
  end;

begin
  Col:=0;
  if Layer=0 then WordAtCursor('Cursor:   solder ') else WordAtCursor('Cursor: component');
  Milli(CursorX); WordAtCursor(' '); Milli(CursorY);
  WordAtCursor(' ('); Number(Abs(CursorX),5,False); WordAtCursor(' ');
  Number(Abs(CursorY),5,False); WordAtCursor(') ');
  if Selected<0 then WordAtCursor('...') else begin
    FieldAt(Col,Border-12,SignalName(Selected)); Inc(Col,160)
  end;
  if Fixed then WordAtCursor(' fixed');
  if not Check then WordAtCursor(' check OFF')
end;

procedure PaintBoard;
var I,J,N,A,B,T,Ink,R: Integer; S: TStroke;
begin
  Box(0,0,Width-1,Height-1,0);
  DrawChips;
  for I:=0 to SignalCount-1 do begin
    N:=SignalAt(I); if N<0 then Continue;
    for J:=0 to TrackSize(N)-1 do begin
      ReadStroke(N,J,S);
      Ink:=S.Layers and 3; if Ink=0 then Continue;
      A:=PX(S.X1); B:=PY(S.Y1);
      R:=Divide(S.Radius,Steps[Zoom]*2);
      if R>10 then R:=10;
      for T:=-R to R do Stroke(A,B+T,PX(S.X2),PY(S.Y2)+T,Ink)
    end
  end;
  Outline(0,0,BoardWidth,BoardHeight,3);
  A:=PX(CursorX); B:=PY(CursorY);
  Stroke(A-10,B,A+10,B,3); Stroke(A,B-5,A,B+5,3);
  if InRoute then Stroke(PX(LastX),PY(LastY),A,B,3);
  Status;
  Present
end;

function Locate(out Index: Integer): Integer;
var I,J,N,DX,DY,Q: Integer; S: TStroke;
begin
  Result:=-1; Index:=-1;
  for I:=0 to SignalCount-1 do begin
    N:=SignalAt(I); if N<0 then Continue;
    for J:=0 to TrackSize(N)-1 do begin
      ReadStroke(N,J,S);
      if (S.Layers and (1 shl Layer))=0 then Continue;
      if (CursorX<S.X1-S.Radius) or (CursorX>S.X2+S.Radius) then Continue;
      if (CursorY<S.Y1-S.Radius) and (CursorY<S.Y2-S.Radius) then Continue;
      if (CursorY>S.Y1+S.Radius) and (CursorY>S.Y2+S.Radius) then Continue;
      DX:=S.X2-S.X1; DY:=S.Y2-S.Y1;
      Q:=Abs((CursorX-S.X1)*DY-(CursorY-S.Y1)*DX);
      if Q<=S.Radius*(Abs(DX)+Abs(DY)) then begin Index:=J; Exit(N) end
    end
  end
end;

procedure StartRoute;
var J: Integer;
begin
  Selected:=Locate(J);
  if Selected<0 then begin
    {$ifdef PED_PCB}
    if NetCount>0 then Selected:=Nets[0];
    {$else}
    Selected:=NewSignal(Root,'');
    {$endif}
  end;
  InRoute:=Selected>=0;
  LastX:=CursorX; LastY:=CursorY
end;

procedure Route(Via: Boolean);
var S: TStroke; Drill,Hit,J: Integer;
begin
  if not InRoute then Exit;
  if (CursorX<>LastX) or (CursorY<>LastY) then begin
    if Check then begin
      Hit:=Locate(J);
      if (Hit>=0) and (Hit<>Selected) then Exit
    end;
    S.X1:=LastX; S.Y1:=LastY; S.X2:=CursorX; S.Y2:=CursorY;
    S.Radius:=Tool; S.Layers:=1 shl Layer;
    S.Lock:=Ord(Fixed); InsertStroke(Selected,S,0);
    LastX:=CursorX; LastY:=CursorY
  end;
  if Via then begin
    S.X1:=CursorX; S.Y1:=CursorY; S.X2:=CursorX; S.Y2:=CursorY;
    S.Radius:=PinTool; S.Layers:=3; S.Lock:=Ord(Fixed);
    Drill:=PinTool div 2; InsertStroke(Selected,S,Drill); Layer:=1-Layer
  end
end;

procedure Editor;
var K,J,N,DX,DY: Integer;
begin
  InRoute:=False;
  repeat
    PaintBoard; K:=Input;
    if K<0 then Exit;
    DX:=0; DY:=0;
    case K of
      128,56: DY:=Speed;
      129,50: DY:=-Speed;
      130,54: DX:=Speed;
      131,52: DX:=-Speed;
      55: begin DX:=-Speed; DY:=Speed end;
      57: begin DX:=Speed; DY:=Speed end;
      51: begin DX:=Speed; DY:=-Speed end;
      49: begin DX:=-Speed; DY:=-Speed end;
      132: if not InRoute then Layer:=1;
      133: if not InRoute then Layer:=0;
      136,127: begin
        InRoute:=False; N:=Locate(J); if N>=0 then EraseStroke(N,J)
      end;
      137: if InRoute then Route(True) else StartRoute;
      13: Route(False);
      10,27: InRoute:=False;
      43,61: if Speed<480 then Speed:=Speed*2;
      45: if Speed>1 then Speed:=Speed div 2;
      42: begin Speed:=48; CursorX:=(CursorX+24) div 48*48; CursorY:=(CursorY+24) div 48*48 end;
      Ord('c'): Check:=not Check;
      Ord('f'): Selected:=Locate(J);
      Ord('k'): if (Selected>=0) and (Input=Ord('y')) then
        while TrackSize(Selected)>0 do EraseStroke(Selected,TrackSize(Selected)-1);
      Ord('n'): if ReadLine('Signal name:',Line,True) then begin
        for J:=0 to SignalCount-1 do begin
          N:=SignalAt(J);
          if (N>=0) and Matches(SignalName(N),@Line) then begin Selected:=N; Break end
        end
      end;
      Ord('t'): begin
        if ReadLine('Track tool:',Line,True) and (Line[0] in ['1'..'9']) then Tool:=Ord(Line[0])-48;
        if ReadLine('Pin tool:',Line,True) and (Line[0] in ['1'..'9']) then PinTool:=Ord(Line[0])-48
      end;
      Ord('e'): Exit;
      Ord('u'): Fixed:=not Fixed;
      Ord('z'),Ord('x'): begin
        if (K=Ord('z')) and (Zoom<High(Steps)) then Inc(Zoom);
        if (K=Ord('x')) and (Zoom>0) then Dec(Zoom);
        WindowX:=CursorX; WindowY:=CursorY
      end;
      Ord('h'): begin
        Box(0,0,Width-1,Border+36,0);
        PrintAt(0,0,3,'Insert   start trace   Return   add segment    Esc   finish');
        PrintAt(0,12,3,'Delete   remove trace  PgUp/PgDn   layer      z/x   zoom');
        PrintAt(0,24,3,'n   net   f   look up    t   tools    e   return');
        Present; Input
      end;
      {$ifdef PED_EARLY}
      256,257: begin
        CursorX:=WindowX+(MouseX-Width div 2)*Steps[Zoom];
        CursorY:=WindowY+(Height div 2-MouseY)*2*Steps[Zoom];
        if K=256 then
          if Buttons and 2<>0 then InRoute:=False
          else if InRoute then Route(False) else StartRoute
      end;
      {$endif}
    end;
    Inc(CursorX,DX); Inc(CursorY,DY);
    if CursorX< -32000 then CursorX:=-32000 else if CursorX>32000 then CursorX:=32000;
    if CursorY< -32000 then CursorY:=-32000 else if CursorY>32000 then CursorY:=32000;
    if Abs(PX(CursorX)-Width div 2)>Width div 2-75 then WindowX:=CursorX;
    if Abs(PY(CursorY)-Height div 2)>Height div 2-30-Border then WindowY:=CursorY
  until Quit
end;
