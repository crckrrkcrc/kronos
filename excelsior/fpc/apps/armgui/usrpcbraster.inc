{ Render a strip at a time. Pixel coordinates and hatching refer to the
  original PED window, so they do not depend on strip boundaries. }
procedure Span(X,Y,U: Integer);
var Pattern,Mask: Cardinal; K,Last: Integer;
begin
  if (Y<Bottom) or (Y>=Top) then Exit;
  if X>U then SwapInt(X,U);
  if X<0 then X:=0;
  if U>=Width then U:=Width-1;
  if X>U then Exit;
  {$ifdef PED_CDS}
  Pattern:=$FFFFFFFF;
  {$else}
  case Plane of
    0: if Odd(Y-Origin) then Pattern:=$55555555 else Exit;
    1: case (Y-Origin) and 3 of
         0: Pattern:=$11111111;
         2: Pattern:=$44444444
       else Pattern:=$AAAAAAAA end
  else Pattern:=$FFFFFFFF end;
  {$endif}
  K:=(Y-Bottom)*Stride+(X shr 5);
  Last:=(Y-Bottom)*Stride+(U shr 5);
  Mask:=Pattern and (Cardinal($FFFFFFFF) shl (X and 31));
  while K<Last do begin
    Raster[K]:=Raster[K] or Mask;
    Inc(K); Mask:=Pattern
  end;
  Raster[K]:=Raster[K] or (Mask and (Cardinal($FFFFFFFF) shr (31-(U and 31))))
end;

procedure Disc(X,Y,R: Integer);
var A,B,E: Integer;
begin
  A:=R; B:=0; E:=R shr 1;
  Span(X-A,Y,X+A);
  repeat
    Inc(E,B); Inc(B);
    if E>=A then begin
      if (A<>B) and (B-1<>A-1) then begin
        Span(X-B+1,Y+A,X+B-1);
        Span(X-B+1,Y-A,X+B-1)
      end;
      Dec(E,A); Dec(A)
    end;
    Span(X-A,Y+B,X+A); Span(X-A,Y-B,X+A)
  until B>=A
end;

{ The old TRF primitive advances a Bresenham edge to the next scanline.
  For an outward edge it returns the last pixel before the carry. }
procedure Triangle(X0,Y0,X1,Y1,X2,Y2: Integer);
type
  TEdge=record X,Y,Err,U,V,DX,DY,Step,Stop: Integer; Before: Boolean end;
var A,B: TEdge; Cut: Integer;
  procedure Init(var E: TEdge; X,Y,U,V: Integer; Left: Boolean);
  begin
    E.X:=X; E.Y:=Y; E.U:=X; E.V:=Y; E.Stop:=U;
    E.DX:=Abs(U-X); E.DY:=V-Y;
    if U<X then E.Step:=-1 else E.Step:=1;
    E.Before:=(U<X)=Left;
    if E.DX>=E.DY then E.Err:=E.DX shr 1 else E.Err:=E.DY shr 1
  end;
  procedure Advance(var E: TEdge);
  var Carry: Boolean;
  begin
    with E do begin
      U:=X; V:=Y;
      if DX>=DY then begin
        repeat
          U:=X; V:=Y;
          Inc(Err,DY); Inc(X,Step);
          Carry:=Err>=DX;
          if Carry then begin Dec(Err,DX); Inc(Y) end
        until Carry or (X=Stop);
        if Before and Carry then Exit
      end else begin
        Inc(Err,DX); Inc(Y);
        if Err>=DY then begin Dec(Err,DY); Inc(X,Step) end;
        if Before then Exit
      end;
      U:=X; V:=Y
    end
  end;
begin
  if Y1<Y0 then begin SwapInt(X0,X1); SwapInt(Y0,Y1) end;
  if Y2<Y0 then begin SwapInt(X0,X2); SwapInt(Y0,Y2) end;
  if (X1-X0)*(Y2-Y0)>(X2-X0)*(Y1-Y0) then begin
    SwapInt(X1,X2); SwapInt(Y1,Y2)
  end;
  Cut:=Y1;
  if Y2<Cut then Cut:=Y2;
  Init(A,X0,Y0,X1,Y1,True); Init(B,X0,Y0,X2,Y2,False);
  repeat
    if A.Step<0 then Advance(A);
    if B.Step>0 then Advance(B);
    Span(A.U,A.V,B.U);
    if A.V=Cut then Break;
    if A.Step>0 then Advance(A);
    if B.Step<0 then Advance(B)
  until False;
  if Y1=Y2 then Exit;
  if Cut=Y1 then begin
    Cut:=Y2; Init(A,X1,Y1,X2,Y2,True);
    if A.Step<0 then Advance(A)
  end else begin
    Cut:=Y1; Init(B,X2,Y2,X1,Y1,False);
    if B.Step>0 then Advance(B)
  end;
  repeat
    Advance(A); Advance(B);
    Span(A.U,A.V,B.U)
  until A.V=Cut
end;

function ProjectedRadius(R,D,H: Integer): Integer;
var L,U,N: Integer; Area: QWord;
begin
  L:=0; U:=R+1;
  Area:=QWord(R*R)*Cardinal(D);
  while U-L>1 do begin
    N:=(L+U) shr 1;
    if QWord(N*N)*Cardinal(H)<=Area then L:=N else U:=N
  end;
  Result:=L
end;

{$ifdef PED_CDS}
{ The CDS bitmap is densely packed. Its second pass bridges alternating
  pixels of the first layer, including the row immediately above a strip. }
procedure Hatch(X,Y,U,V,R,RX,RY: Integer);
var I,J,L,H: Integer;
  function FloorRatio(A,B: Integer): Integer;
  var Bit,Rest: Integer;
  begin
    Rest:=Abs(A); Result:=0; Bit:=1;
    while B<=Rest shr 1 do begin B:=B shl 1; Bit:=Bit shl 1 end;
    while Bit>0 do begin
      if Rest>=B then begin Dec(Rest,B); Inc(Result,Bit) end;
      Bit:=Bit shr 1; B:=B shr 1
    end;
    if A<0 then begin Result:=-Result; if Rest<>0 then Dec(Result) end
  end;
  function Chord(D: Integer): Integer;
  var A,B,M: Integer;
  begin
    A:=0; B:=R+1;
    while B-A>1 do begin
      M:=(A+B) shr 1;
      if M*M+D*D<=R*R then A:=M else B:=M
    end;
    Result:=A
  end;
  function Marked(A,B: Integer): Boolean;
  begin
    if not Odd(A) or not Odd(B) or (A<0) or (A>=Width) or (B>=Height) then Exit(False);
    Result:=Odd(Raster[(B-Bottom)*Stride+(A shr 5)] shr (A and 31))
  end;
  procedure LeftRight;
  begin
    if Y=V then begin
      L:=X; H:=U;
      if L>H then SwapInt(L,H);
      Dec(L,Chord(J-Y)); Inc(H,Chord(J-Y));
      Exit
    end;
    if J<=Y+RY then L:=X-Chord(J-Y)
    else if J>=V+RY then L:=U-Chord(J-V)
    else L:=X-RX+FloorRatio((J-Y-RY)*(U-X),V-Y);
    if J<=Y-RY then H:=X+Chord(J-Y)
    else if J>=V-RY then H:=U+Chord(J-V)
    else H:=X+RX+FloorRatio((J-Y+RY)*(U-X),V-Y)
  end;
begin
  for J:=Y-R to V+R do begin
    if (J<Bottom) or (J>=Top+1-Plane) then Continue;
    LeftRight;
    if L<0 then L:=0;
    if H>=Width then H:=Width-1;
    if Plane=0 then begin
      if Odd(J) then for I:=L to H do if Odd(I) then
        Raster[(J-Bottom)*Stride+(I shr 5)]:=Raster[(J-Bottom)*Stride+(I shr 5)] or (Cardinal(1) shl (I and 31))
    end else
      for I:=L to H do
        if ((I+J) and 3=1) or (I and 3=(J+1) and 3) or
           Marked(I+1,J+1) or Marked(I,J+1) then begin
          Raster[(J-Bottom)*Stride+(I shr 5)]:=Raster[(J-Bottom)*Stride+(I shr 5)] or (Cardinal(1) shl (I and 31))
        end
  end
end;
{$endif}

procedure Copper(S: TTrace);
var X,Y,U,V,DX,DY,R,RX,RY: Integer;
begin
  if S.Y2<S.Y1 then begin SwapInt(S.Y1,S.Y2); SwapInt(S.X1,S.X2) end;
  {$ifdef PED_CDS}
  X:=S.X1 div 4; Y:=S.Y1 div 4; U:=S.X2 div 4; V:=S.Y2 div 4;
  {$else}
  X:=(S.X1+2) div 4; Y:=(S.Y1+2) div 4;
  U:=(S.X2+2) div 4; V:=(S.Y2+2) div 4;
  {$endif}
  R:=(S.Radius+2) div 4;
  if (Y-R>=Top) or (V+R<Bottom) then Exit;
  if S.X1=S.X2 then begin RY:=0; RX:=R end
  else if S.Y1=S.Y2 then begin RX:=0; RY:=R end
  else begin
    DX:=Abs(S.X2-S.X1); DY:=S.Y2-S.Y1;
    if (DX>32767) or (DY>32767) then Bad;
    DX:=DX*DX; DY:=DY*DY;
    RX:=(ProjectedRadius(S.Radius,DY,DX+DY)+2) div 4;
    RY:=(ProjectedRadius(S.Radius,DX,DX+DY)+2) div 4
  end;
  if U<=X then RY:=-RY;
  {$ifdef PED_CDS}
  Hatch(X,Y,U,V,R,RX,RY)
  {$else}
  Disc(X,Y,R); Disc(U,V,R);
  Triangle(U-RX,V+RY,U+RX,V-RY,X-RX,Y+RY);
  Triangle(X+RX,Y-RY,U+RX,V-RY,X-RX,Y+RY)
  {$endif}
end;
