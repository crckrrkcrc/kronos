program UsrVe;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmGui, Terminal, ExArmCopy, StdIO, tskArgs, BIO, UsrFileIO;
{$I usrpcbfile.inc}
{$I usrlabtam.inc}

procedure Run;
{$define GUIBoard}
{$I usrpcbmodel.inc}
{$I usrpcbnodes.inc}
const
  Parent=1; Child=2; Following=3; Previous=4; Lines=5;
  LowX=6; LowY=7; HighX=8; HighY=9;
var
  Panel: TPanel;
  Path: TBoardPath;
  Board,Root,Current,X,Y,Step,Zoom,West,South,AnchorX,AnchorY,Mode,Key,I,Id: Integer;
  Gold: Boolean;

function Picture(A: Integer): Integer;
begin
  Result:=ObjectOf(A,PictureTag)
end;

function NewPicture(Up: Integer; Name: PAnsiChar): Integer;
var A,Head,Last: Integer;
begin
  Result:=AddNode(PictureTag,Name);
  A:=Obj[Result];
  W[A+Parent]:=Up; W[A+Child]:=-1; W[A+Lines]:=-1;
  W[A+Following]:=Result; W[A+Previous]:=Result;
  if Up<0 then Exit;
  Head:=W[Picture(Up)+Child];
  if Head<0 then W[Picture(Up)+Child]:=Result
  else begin
    Last:=W[Picture(Head)+Previous];
    W[A+Previous]:=Last; W[A+Following]:=Head;
    W[Picture(Head)+Previous]:=Result;
    W[Picture(Last)+Following]:=Result
  end
end;

procedure Origin(A: Integer; out U,V: Integer);
var Depth,B: Integer;
begin
  U:=0; V:=0; Depth:=0;
  while A>=0 do begin
    Inc(Depth); if Depth>Nodes then Bad;
    B:=Picture(A);
    Inc(U,W[B+LowX]); Inc(V,W[B+LowY]); A:=W[B+Parent]
  end
end;

procedure AppendLine(X1,Y1,X2,Y2: Integer);
var A,T,H,N,P,J,DX,DY,Left,Bottom,Right,Top,B,First,Count: Integer;
begin
  A:=Picture(Current);
  Origin(W[A+Parent],DX,DY);
  Dec(X1,DX); Dec(X2,DX); Dec(Y1,DY); Dec(Y2,DY);
  if X1<X2 then begin Left:=X1; Right:=X2 end
  else begin Left:=X2; Right:=X1 end;
  if Y1<Y2 then begin Bottom:=Y1; Top:=Y2 end
  else begin Bottom:=Y2; Top:=Y1 end;
  T:=W[A+Lines];
  if T<0 then begin
    T:=AddNode(TrackTag,nil); W[A+Lines]:=T;
    H:=Obj[T]; W[H+1]:=4; W[H+2]:=0;
    W[A+LowX]:=Left; W[A+LowY]:=Bottom;
    W[A+HighX]:=Right; W[A+HighY]:=Top
  end;
  H:=ObjectOf(T,TrackTag);
  N:=W[H+2];
  if N>=W[H+1] then begin
    P:=ReserveWords(3+6*(N+1));
    for J:=0 to 2+3*N do W[P+J]:=W[H+J];
    H:=P; Obj[T]:=H; W[H+1]:=2*(N+1)
  end;
  if Left>W[A+LowX] then Left:=W[A+LowX];
  if Bottom>W[A+LowY] then Bottom:=W[A+LowY];
  DX:=W[A+LowX]-Left; DY:=W[A+LowY]-Bottom;
  if (DX<>0) or (DY<>0) then begin
    First:=W[A+Child]; B:=First; Count:=0;
    if First>=0 then repeat
      Inc(Count); if Count>Nodes then Bad;
      P:=Picture(B);
      Inc(W[P+LowX],DX); Inc(W[P+HighX],DX);
      Inc(W[P+LowY],DY); Inc(W[P+HighY],DY);
      B:=W[P+Following]
    until B=First;
    for J:=0 to N-1 do begin
      P:=H+3+3*J;
      Inc(W[P],DX+DY shl 16); Inc(W[P+1],DX+DY shl 16)
    end
  end;
  W[A+LowX]:=Left; W[A+LowY]:=Bottom;
  if Right>W[A+HighX] then W[A+HighX]:=Right;
  if Top>W[A+HighY] then W[A+HighY]:=Top;
  P:=H+3+3*N;
  W[P]:=(X1-Left) and $FFFF or ((Y1-Bottom) shl 16);
  W[P+1]:=(X2-Left) and $FFFF or ((Y2-Bottom) shl 16);
  W[P+2]:=1; Inc(W[H+2])
end;

procedure Vector(X1,Y1,X2,Y2,Colour: Integer; Invert: Boolean=False);
var DX,DY,SX,SY,E,E2: Integer;
begin
  if (X1<-1000000) or (X1>1000000) or (X2<-1000000) or (X2>1000000)
    or (Y1<-1000000) or (Y1>1000000) or (Y2<-1000000) or (Y2>1000000) then Bad;
  X1:=(X1-West)*Zoom div 4; X2:=(X2-West)*Zoom div 4;
  Y1:=(Y1-South)*Zoom div 8; Y2:=(Y2-South)*Zoom div 8;
  DX:=Abs(X2-X1); DY:=-Abs(Y2-Y1); E:=DX+DY;
  if X1<X2 then SX:=1 else SX:=-1;
  if Y1<Y2 then SY:=1 else SY:=-1;
  repeat
    if (Cardinal(X1)<Width) and (Cardinal(Y1)<Height-48) then
      if Invert then Panel.Pixels[Height-1-Y1,X1]:=Panel.Pixels[Height-1-Y1,X1] xor Colour
      else Panel.Pixels[Height-1-Y1,X1]:=Colour;
    if (X1=X2) and (Y1=Y2) then Break;
    E2:=E*2;
    if E2>=DY then begin Inc(E,DY); Inc(X1,SX) end;
    if E2<=DX then begin Inc(E,DX); Inc(Y1,SY) end
  until False
end;

procedure Refresh;
var Remaining,U,V,Radius,I: Integer;
  procedure Draw(A,Level,Ink: Integer);
  var B,P,J,First,C,D,XX,YY: Integer;
  begin
    Dec(Remaining); if (Level>128) or (Remaining<0) then Bad;
    B:=Picture(A); Origin(A,XX,YY);
    if A=Current then Ink:=3;
    if W[B+Lines]>=0 then begin
      P:=ObjectOf(W[B+Lines],TrackTag);
      for J:=0 to W[P+2]-1 do begin
        C:=W[P+3+J*3]; D:=W[P+4+J*3];
        if W[P+5+J*3]<>0 then
          Vector(XX+(C and $FFFF),YY+(C shr 16),XX+(D and $FFFF),YY+(D shr 16),Ink)
      end
    end;
    if A=Current then Ink:=2;
    First:=W[B+Child]; C:=First;
    if First>=0 then repeat
      Draw(C,Level+1,Ink); C:=W[Picture(C)+Following]
    until C=First
  end;
begin
  ClearPanel(Panel); Remaining:=Nodes;
  Draw(Root,0,1);
  Vector(0,0,2399,0,3); Vector(2399,0,2399,1799,3);
  Vector(2399,1799,0,1799,3); Vector(0,1799,0,0,3);
  if Mode<>0 then Vector(AnchorX,AnchorY,X,Y,3,True);
  U:=(X-West)*Zoom div 4; V:=(Y-South)*Zoom div 8;
  Radius:=5+Mode*3;
  for I:=-Radius to Radius do begin
    if (Cardinal(U+I)<Width) and (Cardinal(V)<Height-48) then
      Panel.Pixels[Height-1-V,U+I]:=Panel.Pixels[Height-1-V,U+I] xor 3;
    if (I<>0) and (Cardinal(V+I)<Height-48) and (Cardinal(U)<Width) then
      Panel.Pixels[Height-1-V-I,U]:=Panel.Pixels[Height-1-V-I,U] xor 3
  end;
  Terminal.Gui(guiIndexedFrame,Width,Height,@Panel)
end;

procedure Centre;
begin
  West:=1598; South:=1004; I:=Zoom;
  while I>1 do begin West:=West shr 1; South:=South shr 1; I:=I shr 1 end;
  West:=X-West; South:=Y-South
end;

procedure Monitor;
var A,B: Integer;
begin
  Panel.Palette:=LabColours;
  X:=0; Y:=0; Step:=10; Zoom:=8; West:=0; South:=0; Mode:=0;
  repeat
    Refresh;
    Key:=ReadKey(-1); Gold:=Key=Ord('g');
    if Gold then Key:=ReadKey(-1);
    if Key<0 then Exit;
    if Key=27 then Key:=10;
    if Key=Ord('=') then Key:=Ord('+');
    A:=Picture(Current);
    case Key of
      128: Inc(Y,Step);
      129: Dec(Y,Step);
      130: Inc(X,Step);
      131: Dec(X,Step);
      9: if Step=10 then Step:=1 else begin
        Step:=10; X:=(X+5) div 10*10; Y:=(Y+5) div 10*10
      end;
      Ord('c'): Centre;
      Ord('+'): if Zoom<64 then begin Zoom:=Zoom*2; Centre end;
      Ord('-'): if Zoom>1 then begin Zoom:=Zoom div 2; Centre end;
      10,13: if Mode=1 then begin
        AppendLine(AnchorX,AnchorY,X,Y); AnchorX:=X; AnchorY:=Y;
        if Key=10 then Mode:=0
      end else if (Mode=2) and (Key=10) then begin
        Inc(W[A+LowX],X-AnchorX); Inc(W[A+HighX],X-AnchorX);
        Inc(W[A+LowY],Y-AnchorY); Inc(W[A+HighY],Y-AnchorY);
        Mode:=0
      end;
    else if Mode=0 then case Key of
      137: begin Mode:=1; AnchorX:=X; AnchorY:=Y end;
      136: begin Mode:=2; Origin(Current,X,Y); AnchorX:=X; AnchorY:=Y end;
      132: if Gold and (W[A+Parent]>=0) then begin
        B:=Picture(W[A+Parent]); W[B+Child]:=Current; Current:=W[A+Parent]
      end;
      133: if Gold and (W[A+Child]>=0) then Current:=W[A+Child];
      Ord(']'): Current:=W[A+Following];
      Ord('['): Current:=W[A+Previous];
      Ord('*'): Current:=NewPicture(Current,nil);
      Ord('q'): Exit;
      Ord('s'): begin WriteModel(@Path,False,False); Exit end
    end end
  until False
end;

begin
  if (tskArgs.WordCount=0) or tskArgs.HasFlag('-','h') then begin
    Text(' ve [ filename  ] [-n]'#10); Exit
  end;
  Terminal.Gui(guiGameResources,tilesVector,0,nil);
  Nodes:=0; UsedWords:=0;
  PathOf(tskArgs.WordAt(0),'',Path);
  Root:=-1;
  if tskArgs.HasFlag('-','n') then begin
    Board:=AddNode(TypeTag,tskArgs.WordAt(0));
    Root:=NewPicture(-1,tskArgs.WordAt(0));
    AddItem(Obj[Board]+1,Root)
  end else begin
    Board:=LoadModel(@Path,22);
    for I:=0 to W[Obj[Board]+1]-1 do begin
      Id:=ListItem(Obj[Board]+1,I);
      if (Id<0) or (ModelTag(Id)<>PictureTag) then Continue;
      Field(NodeName(Id)); Text(' ? ');
      Key:=BIO.CopyOp(cmReadKey,1,nil);
      if Key=Ord('y') then Root:=Id;
      if Key<0 then Exit;
      StdIO.WriteString(PAnsiChar(@Key),1); Text(#10)
    end;
    if Root<0 then Exit
  end;
  Current:=Root;
  Monitor
end;

begin
  Run
end.
