{ Mouse and bitmap primitives for the 480 x 360 CDS and 800 x 300 Labtam
  editors. Keep the document in guest memory. Clip the logical lower-left
  coordinates before converting to top-down scan lines. }
const
  {$ifdef CDS_PANEL}
  Width=480; Height=360;
  Palette:TGuiPalette=(
    $FF000000,$FF444444,$FF888888,$FFCCCCCC,
    $FFCC0000,$FFCC4488,$FFCC0088,$FFCC00CC,
    $FF00CC00,$FF88CC88,$FF00CC88,$FF00CCCC,
    $FFCCCC00,$FFCC8844,$FF8888CC,$FF8844CC);
  {$else}
  Width=800; Height=300;
  Palette:TGuiPalette=(
    $FF101820,$FFE7C480,$FF619B9D,$FFFFFFFF,
    0,0,0,0,0,0,0,0,0,0,0,0);
  {$endif}
type
  TFrame=record
    Colours:TGuiPalette;
    Pixels:array[0..Height-1,0..Width-1] of Byte
  end;

procedure Dot(var Frame:TFrame; X,Y,Colour:Integer); inline;
begin
  if (Cardinal(X)<Width) and (Cardinal(Y)<Height) then
    Frame.Pixels[Height-1-Y,X]:=Colour
end;

procedure Box(var Frame:TFrame; X,Y,W,H,Colour:Integer);
var I,J: Integer;
begin
  if X<0 then begin Inc(W,X); X:=0 end;
  if Y<0 then begin Inc(H,Y); Y:=0 end;
  if X+W>Width then W:=Width-X;
  if Y+H>Height then H:=Height-Y;
  for J:=Y to Y+H-1 do
    for I:=X to X+W-1 do Frame.Pixels[Height-1-J,I]:=Colour
end;

procedure Border(var Frame:TFrame; X,Y,W,H,Colour:Integer);
begin
  Box(Frame,X,Y,W,1,Colour); Box(Frame,X,Y+H-1,W,1,Colour);
  Box(Frame,X,Y,1,H,Colour); Box(Frame,X+W-1,Y,1,H,Colour)
end;

procedure Caption(var Frame:TFrame; X,Y,Colour:Integer; S:PAnsiChar);
{ Five rows, three columns for compact menu captions. }
const
  Alphabet=' ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-+./:=[]';
  Bits: array[1..45] of Word=(
    0,$2BEA,$3AEB,$7247,$3B6B,$72CF,$12CF,$7B47,$5BED,$7497,$3B24,
    $5AED,$7249,$5BFD,$5BFB,$7B6F,$13EF,$7F6F,$5AEF,$79CF,$2497,
    $7B6D,$2B6D,$5FED,$5AAD,$24AD,$72A7,
    $7B6F,$749A,$72A7,$79A7,$49ED,$79CF,$7BCF,$24A7,$7BEF,$79EF,
    $01C0,$05D0,$2000,$12A4,$0410,$0E38,$624B,$6926);
var R,C,I,V:Integer;
    Ch:AnsiChar;
begin
  while S^<>#0 do begin
    Ch:=S^;
    if Ch in ['a'..'z'] then Dec(Ch,32);
    I:=1;
    while (I<Length(Alphabet)) and (Alphabet[I]<>Ch) do Inc(I);
    if Alphabet[I]=Ch then begin
      V:=Bits[I];
      for R:=0 to 4 do
        for C:=0 to 2 do begin
          if Odd(V) then Dot(Frame,X+C,Y+4-R,Colour);
          V:=V shr 1
        end
    end;
    Inc(X,5); Inc(S)
  end
end;

procedure ShowNumber(var Frame:TFrame; X,Y,N:Integer);
var S:array[0..10] of AnsiChar;
    I,Q:Integer;
begin
  I:=High(S); S[I]:=#0;
  repeat
    Q:=N div 10; Dec(I);
    S[I]:=Chr(Ord('0')+N-Q*10); N:=Q
  until N=0;
  Caption(Frame,X,Y,3,@S[I])
end;

procedure OpenDesktop(var Frame:TFrame);
begin
  { The font editor has already loaded a relative path. Keep its directory
    for subsequent saves, including when started by its .cod path. }
  {$if defined(CDS_PANEL) and not defined(FONT_EDITOR)}
  Terminal.Gui(guiGameResources,tilesCds,0,nil);
  {$else}
  Terminal.Gui(guiGame,Width,Height,nil);
  {$endif}
  Frame.Colours:=Palette
end;

procedure Publish(var Frame:TFrame; X,Y:Integer);
var A,B:Integer;
begin
  for B:=0 to 10 do
    for A:=0 to B div 2 do
      if (A=0) or (A=B div 2) or (B=10) then begin
        Dot(Frame,X+A,Y-B,0); Dot(Frame,X+A+1,Y-B,3)
      end;
  Terminal.Gui(guiIndexedFrame,Width,Height,@Frame)
end;

function Input(var X,Y:Integer; out E:TGuiInput):Boolean;
begin
  if Terminal.Gui(guiPoll,40,0,@E)<0 then Exit(False);
  Inc(X,E.DX); Dec(Y,E.DY);
  if X<0 then X:=0 else if X>=Width then X:=Width-1;
  if Y<0 then Y:=0 else if Y>=Height then Y:=Height-1;
  Result:=(E.Key<>-1) and (E.Key<>27)
end;
