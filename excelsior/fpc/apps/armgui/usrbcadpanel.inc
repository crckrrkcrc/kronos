{ The bCad family uses pmWnd coordinates with a lower left origin. }
const
  W=480; H=360;
  Black=0; Blue=1; Green=2; Cyan=3; Red=4; Magenta=5; Brown=6; Silver=7;
  Grey=8; Sky=9; Lime=10; Turquoise=11; Scarlet=12; Pink=13; Yellow=14; White=15;
  Colours: TGuiPalette=(
    $FF000000,$FF000055,$FF005500,$FF005555,$FFAA0000,$FFAA00AA,$FFAA5500,$FFAAAAAA,
    $FF555555,$FF5555FF,$FF55FF55,$FF55FFFF,$FFFF5555,$FFFF55FF,$FFFFFF55,$FFFFFFFF);
  Letters: array[0..3335] of Byte=({$I ../../src/sys/graph/font6x14.inc});
type
  TDisplay=record
    Palette: TGuiPalette;
    Pixels: array[0..H-1,0..W-1] of Byte
  end;
var
  Screen: TDisplay;
  MouseX,MouseY,Buttons,KeyCode,EventDX,EventDY: Integer;
  Clicked,Released: Boolean;

function Limit(I,A,B: Integer): Integer; inline;
begin
  if I<A then Exit(A);
  if I>B then Exit(B);
  Result:=I
end;

procedure OpenDesktop;
begin
  Terminal.Gui(guiGame,W,H,nil);
  Screen.Palette:=Colours;
  MouseX:=W div 2; MouseY:=H div 2-1;
  Buttons:=0; KeyCode:=0
end;

procedure MovePointer(X,Y: Integer);
begin
  MouseX:=Limit(X,0,W-1); MouseY:=Limit(Y,0,H-1);
  Terminal.Gui(guiWarp,MouseX,MouseY,nil)
end;

function Input: Boolean;
var E: TGuiInput;
begin
  repeat
    if Terminal.Gui(guiPoll,40,0,@E)<0 then Exit(False)
  until (E.Key<>0) or (E.DX<>0) or (E.DY<>0) or (Buttons<>E.Buttons);
  EventDX:=E.DX; EventDY:=E.DY;
  MouseX:=Limit(MouseX+E.DX,0,W-1); MouseY:=Limit(MouseY+E.DY,0,H-1);
  Clicked:=(Buttons=0) and (E.Buttons<>0);
  Released:=(Buttons<>0) and (E.Buttons=0);
  Buttons:=E.Buttons; KeyCode:=E.Key;
  Result:=KeyCode>=0
end;

procedure Pixel(X,Y,C: Integer); inline;
begin
  if (Cardinal(X)<W) and (Cardinal(Y)<H) then Screen.Pixels[H-1-Y,X]:=C
end;

procedure Bar(X,Y,U,V,C: Integer);
var I,J: Integer;
begin
  if X<0 then X:=0;
  if U>=W then U:=W-1;
  if Y<0 then Y:=0;
  if V>=H then V:=H-1;
  if X>U then Exit;
  for J:=Y to V do for I:=X to U do Screen.Pixels[H-1-J,I]:=C
end;

procedure Frame(X,Y,U,V,C: Integer);
begin
  Bar(X,Y,U,Y,C); Bar(X,V,U,V,C);
  Bar(X,Y,X,V,C); Bar(U,Y,U,V,C)
end;

procedure Bevel(X,Y,U,V: Integer);
begin
  Bar(X,Y,U,V,Silver);
  Bar(X,Y,X,V,White); Bar(X,V,U,V,White);
  Bar(U,Y,U,V,Black); Bar(X,Y,U,Y,Black)
end;

procedure Stroke(X,Y,U,V,C: Integer);
var DX,DY,SX,SY,E,E2: Integer;
begin
  DX:=Abs(U-X); DY:=-Abs(V-Y);
  if X<U then SX:=1 else SX:=-1;
  if Y<V then SY:=1 else SY:=-1;
  E:=DX+DY;
  repeat
    Pixel(X,Y,C);
    if (X=U) and (Y=V) then Break;
    E2:=E*2;
    if E2>=DY then begin Inc(E,DY); Inc(X,SX) end;
    if E2<=DX then begin Inc(E,DX); Inc(Y,SY) end
  until False
end;

procedure Ring(X,Y,R,C: Integer);
var I,J,D: Integer;
begin
  if R<0 then Exit;
  I:=R; J:=0; D:=1-R;
  while I>=J do begin
    Pixel(X+I,Y+J,C); Pixel(X-I,Y+J,C); Pixel(X+I,Y-J,C); Pixel(X-I,Y-J,C);
    Pixel(X+J,Y+I,C); Pixel(X-J,Y+I,C); Pixel(X+J,Y-I,C); Pixel(X-J,Y-I,C);
    Inc(J);
    if D<0 then Inc(D,2*J+1) else begin Dec(I); Inc(D,2*(J-I)+1) end
  end
end;

{ Embedded 6x14.fnt is a packed, fixed-pitch font. }
procedure Caption(X,Y,C: Integer; S: PAnsiChar; Scale: Integer=1);
var N,I,J,A,B,Bit,First,Left,Bottom,DX,DY: Integer;
begin
  while (S^<>#0) and (X<W) do begin
    N:=Ord(S^); Inc(S);
    DX:=Letters[40+N]; DY:=Letters[296+N];
    Bottom:=ShortInt(Letters[552+N]); Left:=ShortInt(Letters[808+N]);
    First:=PLongInt(@Letters[1064+4*N])^;
    if First>=0 then
      for J:=0 to DY-1 do for I:=0 to DX-1 do begin
        Bit:=First+(DY-1-J)*DX+I;
        if Odd(Letters[2088+(Bit shr 3)] shr (Bit and 7)) then begin
          A:=X+(Left+I)*Scale; B:=Y+(Bottom+J)*Scale;
          if Scale=1 then Pixel(A,B,C)
          else Bar(A,B,A+Scale-1,B+Scale-1,C)
        end
      end;
    Inc(X,6*Scale)
  end
end;

procedure Present;
var I,J: Integer;
begin
  for J:=0 to 13 do
    for I:=0 to J div 2 do
      if (I=0) or (I=J div 2) or (J=13) then Pixel(MouseX+I,MouseY-J,Black)
      else Pixel(MouseX+I,MouseY-J,Red);
  Terminal.Gui(guiIndexedFrame,W,H,@Screen)
end;
