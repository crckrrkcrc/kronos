{ The first view in bcBase.new_view is a 160 by 100 window at (50,240).
  The drawing plane starts inside its frame, over the scroll buttons. }
const
  LeftEdge=52; RightEdge=207; BottomEdge=253; TopEdge=345;
  MenuX: array[0..7] of Integer=(65,117,148,181,218,276,342,381);
  MenuNames: array[0..6] of PAnsiChar=('Picture','Edit','View','Files','Settings','Dimension','Model');
  MenuRows: array[0..6] of Integer=(8,9,7,7,6,6,5);
  Items: array[0..6,0..8] of PAnsiChar=(
    ('Line','Circle','Arca3','Pline','Box','Text','Hatch','Refresh',nil),
    ('Delete','Shift','Copy','Mirror','Turn','Refresh','edit Pline','make Group','remake grOup'),
    ('zoom Window','zoom All','zoom Dynamix','Scale','Center screen','New view','Unzoom views',nil,nil),
    ('Write','Read','Save macros','Load macros','Exit','Quit','Plot in file',nil,nil),
    ('Color','Type line','Step','Grid','Layer','Language',nil,nil,nil),
    ('Horizontal','Vertical','Radius','Diameter','Angle','Other',nil,nil,nil),
    ('new Model','Read model','Write model','write All','Dispose model',nil,nil,nil,nil));
  HotKeys: array[0..6] of PAnsiChar=('lcapbthr','dscmtrpgo','wadscnu','wrmleqp','ctsgle','hvrdao','mrwad');
type
  TAction=(Idle,Menu,Picture,Editing,WriteAs,ReadAs,Confirm,Options,Dimension,
           TextInput,NewLayer,NewModelName,PlotAs,SaveMacro,LoadMacro,Coordinates);
var
  Action: TAction;
  MenuID,Row,Tool,PanX,PanY,Steps,StrokeCount,InputSize: Integer;
  Points: array[0..511] of TPoint;
  Buffer: array[0..127] of AnsiChar;
  Grid,GridSnap: Boolean;

function ToPanel(const P:TPoint): TPoint;
begin
  Result:=Pt(LeftEdge+(P.X-OriginX)*Scale,BottomEdge+(P.Y-OriginY)*Scale)
end;

function Snap(V: Integer): Integer;
begin
  if GridSnap then Result:=Nearest(V/Steps)*Steps else Result:=V
end;

function AtCursor:TPoint;
begin
  if Action in [Picture,Dimension,Editing] then
    Exit(Pt(Snap(Nearest(PanX/Scale)+OriginX),Snap(Nearest(PanY/Scale)+OriginY)));
  Result:=Pt(Snap(Nearest((MouseX-LeftEdge)/Scale)+OriginX),
             Snap(Nearest((MouseY-BottomEdge)/Scale)+OriginY))
end;

procedure DrawSegment(const A,B: TPoint; C: Integer);
var P,Q: TPoint;
    DeltaX,DeltaY: Integer;
    T0,T1: Single;

  function Edge(P,Q: Integer): Boolean;
  var T: Single;
  begin
    if P=0 then Exit(Q>=0);
    T:=Q/P;
    if P<0 then begin
      if T>T1 then Exit(False);
      if T>T0 then T0:=T
    end else begin
      if T<T0 then Exit(False);
      if T<T1 then T1:=T
    end;
    Result:=True
  end;

begin
  P:=ToPanel(A); Q:=ToPanel(B);
  DeltaX:=Q.X-P.X; DeltaY:=Q.Y-P.Y;
  T0:=0; T1:=1;
  if Edge(-DeltaX,P.X-LeftEdge) and Edge(DeltaX,RightEdge-P.X)
     and Edge(-DeltaY,P.Y-BottomEdge) and Edge(DeltaY,TopEdge-P.Y) then
    Stroke(P.X+Nearest(DeltaX*T0),P.Y+Nearest(DeltaY*T0),
           P.X+Nearest(DeltaX*T1),P.Y+Nearest(DeltaY*T1),C)
end;

procedure DrawPath(P,N,InkID: Integer);
var J: Integer;
begin
  for J:=1 to N-1 do begin
    DrawSegment(PointAt(P),PointAt(P+3),InkID); Inc(P,3)
  end
end;

procedure DrawObject(ID: Integer);
var Start,Pos,Color,I,J,N,Kind: Integer;
    Center: TPoint;
begin
  Start:=Objects[ID].Start; Kind:=Objects[ID].Kind;
  if (Kind=Groups) or not Visible[Objects[ID].Layer] then Exit;
  Color:=Data[Objects[ID].Finish-1] and 15;
  if (ID=Selected) or ((Selected>=0) and (Objects[ID].Owner=Selected)) then Color:=Yellow;
  case Kind of
    Lines: begin
      if Data[Start+6]=0 then DrawSegment(PointAt(Start),PointAt(Start+3),Color);
      Pos:=Start+7;
      for J:=1 to Data[Start+6] do begin
        DrawSegment(PointAt(Pos),PointAt(Pos+3),Color); Inc(Pos,6)
      end
    end;
    Circles,Arcs,Ellipses,Polylines: begin
      case Kind of
        Circles: Pos:=Start+4;
        Arcs: Pos:=Start+9;
        Ellipses: Pos:=Start+6;
        else Pos:=Start+1+Data[Start]*3
      end;
      if Data[Pos]=0 then begin
        if Kind=Polylines then DrawPath(Start+1,Data[Start],Color)
        else if Kind=Circles then begin
          Center:=ToPanel(PointAt(Start)); N:=Nearest(Float(Data[Start+3])*Scale);
          if Cardinal(N)<W then Ring(Center.X,Center.Y,N,Color)
        end
      end;
      N:=Data[Pos]; Inc(Pos);
      for I:=1 to N do begin
        J:=Data[Pos]; Inc(Pos);
        DrawPath(Pos,J,Color); Inc(Pos,J*3)
      end
    end;
    Texts: begin
      Pos:=Start+1+Data[Start];
      if Data[Pos]=0 then begin
        Center:=ToPanel(PointAt(Pos+1));
        for I:=1 to Data[Start]*4 do begin
          if PByte(@Data[Start+1])[I-1]=0 then Break;
          Buffer[0]:=Chr(PByte(@Data[Start+1])[I-1]); Buffer[1]:=#0;
          Caption(Center.X,Center.Y,Color,@Buffer);
          Inc(Center.X,6);
          if Center.X>RightEdge then Break
        end
      end;
      N:=Data[Pos]; Inc(Pos);
      for I:=1 to N do begin
        DrawSegment(PointAt(Pos),PointAt(Pos+3),Color); Inc(Pos,6)
      end
    end
  end
end;

function FloorVal(V: Single): Integer;
var R: TRealValue;
begin
  R.Value:=V; Result:=TruncBits(R.Bits)
end;

function GridOffset(V: Integer): Integer;
var D: Cardinal;
begin
  D:=Abs(V);
  Result:=D-Cardinal(Steps)*(FloorVal(D/Steps));
  if (V>0) and (Result<>0) then Result:=Steps-Result
end;

procedure Drawing;
var I,J,X,Y: Integer;
    P: TPoint;
    Title: TFileName;
begin
  for Y:=0 to H-1 do for X:=0 to W-1 do Screen.Pixels[Y,X]:=Blue*Ord(Odd(X+Y));
  Caption(120,115,Cyan,'bCAD',12);
  Caption(360,216,Cyan,'TM',2);
  Caption(24,340,Cyan,'base CAD system 1991');
  Bevel(50,240,209,339);
  Bar(52,328,207,338,Black); Caption(117,327,Silver,@Path);
  Bar(LeftEdge,BottomEdge,RightEdge,TopEdge,Black);
  if Grid then begin
    I:=LeftEdge+GridOffset(OriginX)*Scale;
    while I<=RightEdge do begin
      J:=BottomEdge+GridOffset(OriginY)*Scale;
      while J<=TopEdge do begin Pixel(I,J,Grey); Inc(J,Steps*Scale) end;
      Inc(I,Steps*Scale)
    end
  end;
  for I:=0 to Count-1 do DrawObject(I);
  for I:=1 to StrokeCount-1 do DrawSegment(Points[I-1],Points[I],Turquoise);
  if StrokeCount>0 then DrawSegment(Points[StrokeCount-1],AtCursor,Silver);
  if Action in [Picture,Editing,Dimension] then begin
    P:=ToPanel(AtCursor);
    Stroke(P.X-4,P.Y,P.X+4,P.Y,White); Stroke(P.X,P.Y-4,P.X,P.Y+4,White)
  end;
  Caption(53,240,Black,'- + *            <> ^ v');
  for I:=0 to 6 do begin
    Bevel(MenuX[I],343,MenuX[I+1]-1,358);
    Caption(MenuX[I]+6,344,Black,MenuNames[I])
  end;
  if Action=Menu then begin
    X:=MenuX[MenuID];
    Bevel(X,326,X+92,342); Caption(X+6,326,Black,MenuNames[MenuID]);
    for I:=0 to MenuRows[MenuID]-1 do begin
      Y:=310-I*17; Bevel(X,Y,X+92,Y+16);
      if I=Row then Bar(X+1,Y+1,X+91,Y+15,White);
      Caption(X+5,Y+1,Black,Items[MenuID,I])
    end
  end;
  if Action in [WriteAs,ReadAs,PlotAs,SaveMacro,LoadMacro] then begin
    if Action in [ReadAs,LoadMacro] then FileList('Read') else FileList('Write')
  end;
  if Action in [Picture,Editing,Dimension] then Caption(2,2,White,Items[MenuID,Tool]);
  if Action in [TextInput,Coordinates,NewLayer,NewModelName] then begin
    Bar(0,0,W-1,15,Black); Caption(4,1,White,@Buffer)
  end else if Action=Confirm then begin
    Bevel(162,171,312,202); Caption(169,178,Black,'Confirm?  Y / N')
  end else if Action=Options then begin
    for I:=0 to 15 do begin
      Bar(52+23*I,178,73+23*I,200,I);
      if Ink=I then Frame(52+23*I,178,73+23*I,200,White)
    end;
    SetName(Title,'Color 0-F, Esc returns');
    Caption(52,207,White,@Title)
  end;
  if Notice<>nil then Caption(224,26,White,Notice);
  Present
end;
