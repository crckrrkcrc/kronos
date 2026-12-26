function LocalBounds(const B: TBrush): TBox;
begin
  Result.X := -B.ZX; Result.Y := -B.ZY;
  Result.W := B.Map.W; Result.H := B.Map.H;
  Result := Cross(Result,B.Clip);
end;

procedure TBrush.Tile(Region: TBox; W,H: Integer; const Bits: ICell);
var R: TBox; X,Y,Stride,P,Q: Integer;
begin
  if (W<=0) or (H<=0) then Exit;
  R := Cross(Region,LocalBounds(Self));
  Stride := (W-1) div 32+1;
  if Bits<>nil then H := Min(H,Bits.V.Count div Stride);
  if H=0 then Exit;
  for Y := R.Y to R.Y+R.H-1 do
    for X := R.X to R.X+R.W-1 do
      if Bits=nil then begin
        if ((X-Region.X) mod W=0) and ((Y-Region.Y) mod H=0) then Dot(X,Y,Color);
      end else begin
        P := X mod W; if P<0 then Inc(P,W);
        Q := Y mod H; if Q<0 then Inc(Q,H);
        if Odd(Cardinal(Bits.V.Item(Q*Stride+P div 32).V.N) shr (P mod 32)) then Dot(X,Y,Color)
        else Dot(X,Y,0);
      end;
end;

procedure TBrush.Blit(X,Y: Integer; const Src: TBrush; Region: TBox);
var R,D: TBox; I,J,S,T,Layers,V: Integer; Pixels: TBytes;
    Dest: array[0..7] of Integer;
begin
  R := Cross(Region,LocalBounds(Src));
  D := R; Inc(D.X,X-Region.X); Inc(D.Y,Y-Region.Y);
  D := Cross(D,LocalBounds(Self));
  if D.W=0 then Exit;
  S := Src.Mask and Src.Color and Src.Map.Mask;
  T := Mask and Color and Map.Mask;
  Layers := 0;
  for I := 0 to 7 do begin
    Dest[I] := 0;
    if Odd(S shr I) then begin
      Dest[I] := T and (-T);
      Layers := Layers or Dest[I]; Dec(T,Dest[I]);
    end;
  end;
  if Layers=0 then Exit;
  if Int64(D.W)*D.H>16777216 then raise EMxFault.Create('Blit bounds');
  { Snapshot before writing, including when two descriptors alias a plane. }
  SetLength(Pixels,D.W*D.H);
  for J := 0 to D.H-1 do
    for I := 0 to D.W-1 do
      Pixels[J*D.W+I] := Src.Map.Pixel(D.X+I-X+Region.X+Src.ZX,D.Y+J-Y+Region.Y+Src.ZY);
  for J := 0 to D.H-1 do
    for I := 0 to D.W-1 do begin
      V := 0;
      for S := 0 to 7 do if Odd(Pixels[J*D.W+I] shr S) then V := V or Dest[S];
      Map.Paint(D.X+I+ZX,D.Y+J+ZY,Layers,V,Mode);
    end;
end;

procedure TBrush.RoundShape(XC,YC,R: Integer; Filled,Arc: Boolean; AX,AY,BX,BY: Integer);
var X,Y,D,U,V: Integer;
  procedure Plot(I,J: Integer);
  var L,M: Boolean;
  begin
    if Arc then begin
      L := Int64(AX)*J>=Int64(AY)*I;
      M := Int64(I)*BY>=Int64(J)*BX;
      if Int64(AX)*BY>Int64(AY)*BX then begin if not (L and M) then Exit end
      else if not (L or M) then Exit;
    end;
    Dot(XC+I,YC+J,Color);
  end;
  procedure Reflect(I,J: Integer);
  begin
    Plot(I,J);
    if (I<>0) or not Arc then Plot(-I,J);
    if (J<>0) or not Arc then begin
      Plot(I,-J);
      if (I<>0) or not Arc then Plot(-I,-J);
    end;
  end;
  procedure Rows(I,J: Integer);
  begin
    Line(XC-I,YC+J,XC+I,YC+J);
    if J<>0 then Line(XC-I,YC-J,XC+I,YC-J);
  end;
begin
  if R<1 then begin Dot(XC,YC,Color); Exit end;
  if R>1048576 then raise EMxFault.Create('Circle bounds');
  Dec(AX,XC); Dec(AY,YC); Dec(BX,XC); Dec(BY,YC);
  X := R; Y := 0; D := (R+Ord(not (Filled or Arc))) div 2;
  if Filled then Rows(X,0);
  repeat
    if not Filled then begin
      Reflect(X,Y);
      if (X<>Y) or not Arc then Reflect(Y,X);
    end;
    U := X; V := Y;
    Inc(D,Y); Inc(Y);
    if D>=X then begin Dec(D,X); Dec(X) end;
    if Filled then begin
      Rows(X,Y);
      if (U<>X) and (U<>Y) and (V<>X) then Rows(V,U);
    end;
  until (Y>X) or (Filled and (Y=X));
end;

procedure TBrush.Arc3(X,Y,U,V,P,Q: Integer);
var A,B,C,D,E,F,T: Int64; CX,CY,R: Integer;
begin
  if (X=P) and (Y=Q) then begin Line(X,Y,U,V); Exit end;
  A := X-U; B := X-P; C := Y-V; D := Y-Q;
  T := 2*(A*D-B*C);
  if T=0 then begin Line(X,Y,P,Q); Exit end;
  E := A*(X+U)+C*(Y+V); F := B*(X+P)+D*(Y+Q);
  CX := Floor((E*D-F*C)/T); CY := Floor((A*F-B*E)/T);
  R := Round(Hypot(X-CX,Y-CY));
  if T<0 then RoundShape(CX,CY,R,False,True,P,Q,X,Y)
  else RoundShape(CX,CY,R,False,True,X,Y,P,Q);
end;

procedure TBrush.Ring(XC,YC,R1,R2: Integer);
var X,Y,D,U,V,E: Integer; Hole: Boolean;
  procedure Step(var I,J,K: Integer);
  begin
    if J<I then begin
      if K>=I then begin Dec(K,I); Dec(I) end;
      Inc(J); Inc(K,J);
    end else while I>0 do begin
      if K<I then begin Inc(J); Inc(K,J); Exit end;
      Dec(K,I); Dec(I);
    end;
  end;
  procedure Row(J: Integer);
  begin
    if Hole then begin
      Line(XC-X,J,XC-U-1,J); Line(XC+X,J,XC+U+1,J);
    end else Line(XC-X,J,XC+X,J);
  end;
begin
  if R1>R2 then begin X:=R1; R1:=R2; R2:=X end;
  if (R1=R2) or (R1<0) then begin RoundShape(XC,YC,R2,R1<>R2,False,0,0,0,0); Exit end;
  if R2>1048576 then raise EMxFault.Create('Ring bounds');
  X:=R2; Y:=0; D:=X div 2; U:=R1; V:=0; E:=U div 2;
  Hole:=True; Row(YC);
  repeat
    Step(X,Y,D);
    Hole:=V<R1;
    if Hole then Step(U,V,E);
    Row(YC+Y); Row(YC-Y);
  until (Y>=R2) or (X=0);
end;

procedure TBrush.Ellipse(XC,YC,A,B: Integer; Filled: Boolean);
var X,Y,T: Integer; A2,B2,C0,C1,G,H,D: Int64;
  procedure Row;
  begin
    if Filled then begin
      Line(XC-X,YC+Y,XC+X,YC+Y); Line(XC-X,YC-Y,XC+X,YC-Y);
    end else begin
      Dot(XC+X,YC+Y,Color); Dot(XC-X,YC+Y,Color);
      Dot(XC+X,YC-Y,Color); Dot(XC-X,YC-Y,Color);
    end;
  end;
begin
  if (A<0) or (B<0) then begin Dot(XC,YC,Color); Exit end;
  if Max(A,B)>1048576 then raise EMxFault.Create('Ellipse bounds');
  if (A=0) or (B=0) then begin Line(XC-A,YC-B,XC+A,YC+B); Exit end;
  if Filled then Line(XC-A,YC,XC+A,YC)
  else begin Dot(XC,YC+B,Color); Dot(XC,YC-B,Color) end;
  A2:=Int64(A)*A; B2:=Int64(B)*B;
  X:=0; Y:=B; C0:=0; C1:=2*B*A2;
  H:=A2 div 4-B*A2+B2; G:=9*A2 div 4-3*B*A2+B2;
  while G<0 do begin
    Row; T:=Y;
    repeat
      D:=C0;
      if H<0 then Inc(G,C0)
      else begin Dec(Y); Dec(C1,2*A2); Dec(D,C1); Inc(G,D+2*A2) end;
      Inc(C0,2*B2); Inc(H,D); Inc(X);
    until not Filled or (T<>Y) or (G>=0);
    { In ellipse0f the inner loop calls _ellipse once in the second
      octant if G crosses zero without changing Y. }
    if Filled and (T=Y) then Inc(Y);
  end;
  if not Filled then begin Dot(XC+A,YC,Color); Dot(XC-A,YC,Color) end;
  X:=A; T:=Y; Y:=0; H:=B2 div 4-A*B2+2*A2; C0:=0; C1:=2*A*B2;
  while Y<=T do begin
    Row; Inc(H,C0);
    if H>=0 then begin Dec(X); Dec(C1,2*B2); Dec(H,C1) end;
    Inc(C0,2*A2); Inc(Y);
  end;
end;

procedure TBrush.Triangle(X,Y,U,V,P,Q: Integer);
type
  TEdge = record
    X,Y,DX,DY,Step,Limit,Error,NextX,NextY: Integer;
    Before: Boolean;
  end;
var Left,Right: TEdge; MidY: Integer;
  procedure SwapPoints(var A,B,C,D: Integer);
  var T: Integer;
  begin T:=A; A:=C; C:=T; T:=B; B:=D; D:=T end;
  procedure Start(var E: TEdge; A,B,C,D: Integer; IsLeft: Boolean);
  begin
    if (Abs(Int64(C)-A)>1048576) or (Abs(Int64(D)-B)>1048576) then
      raise EMxFault.Create('Triangle bounds');
    E.X:=A; E.Y:=B; E.NextX:=A; E.NextY:=B; E.Limit:=C;
    E.DX:=Abs(C-A); E.DY:=D-B;
    if C<A then E.Step:=-1 else E.Step:=1;
    E.Before:=(C<A)=IsLeft;
    E.Error:=Max(E.DX,E.DY) div 2;
  end;
  procedure Advance(var E: TEdge);
  var Carry: Boolean;
  begin
    repeat
      E.NextX:=E.X; E.NextY:=E.Y;
      if E.DX>=E.DY then begin
        Inc(E.Error,E.DY); Inc(E.X,E.Step);
        Carry:=E.Error>=E.DX;
        if Carry then begin Dec(E.Error,E.DX); Inc(E.Y) end;
      end else begin
        Inc(E.Error,E.DX); Inc(E.Y);
        Carry:=E.Error>=E.DY;
        if Carry then begin Dec(E.Error,E.DY); Inc(E.X,E.Step) end;
      end;
    until (E.DX<E.DY) or Carry or (E.X=E.Limit);
    if not E.Before or ((E.DX>=E.DY) and not Carry) then begin
      E.NextX:=E.X; E.NextY:=E.Y;
    end;
  end;
begin
  if V<Y then SwapPoints(X,Y,U,V);
  if Q<Y then SwapPoints(X,Y,P,Q);
  if (Int64(U)-X)*(Q-Y)>(Int64(P)-X)*(V-Y) then SwapPoints(U,V,P,Q);
  MidY:=Min(V,Q);
  Start(Left,X,Y,U,V,True); Start(Right,X,Y,P,Q,False);
  repeat
    if Left.Before then Advance(Left);
    if Right.Before then Advance(Right);
    Line(Left.NextX,Left.NextY,Right.NextX,Left.NextY);
    if Left.NextY>=MidY then Break;
    if not Left.Before then Advance(Left);
    if not Right.Before then Advance(Right);
  until False;
  if V=Q then Exit;
  if V<Q then begin
    Start(Left,U,V,P,Q,True);
    if Left.Before then Advance(Left);
  end else begin
    Start(Right,P,Q,U,V,False);
    if Right.Before then Advance(Right);
  end;
  repeat
    Advance(Left); Advance(Right);
    Line(Left.NextX,Left.NextY,Right.NextX,Left.NextY);
  until Left.NextY>=Max(V,Q);
end;
