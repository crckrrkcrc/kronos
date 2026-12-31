procedure Frame;
var Y: Integer;
begin
  Span(0,0,Width-1);
  {$ifdef PED_CDS}
  Span(0,Height-1,Width-1);
  {$else}
  Span(0,Height-2,Width-1);
  {$endif}
  for Y:=Bottom to Top-1 do begin
    Span(0,Y,0); Span(Width-1,Y,Width-1)
  end
end;

procedure DrawChip(Id: Integer);
var C,T,I,P,E,Pin,X,Y,X0,Y0,Across,Down,Angle,J,R,Col,A,B: Integer;
    Name: PAnsiChar;
  procedure Point(U,V: Integer);
  begin
    Rotate(U,V,Angle);
    Inc(U,X0); Inc(V,Y0);
    if (U>=0) and (U<Width) and (V>=Bottom) and (V<Top) then
      Raster[(V-Bottom)*Stride+(U shr 5)]:=Raster[(V-Bottom)*Stride+(U shr 5)] or (Cardinal(1) shl (U and 31))
  end;
  procedure Box(X,Y,U,V: Integer);
  var N: Integer;
  begin
    for N:=X to U do begin Point(N,Y); Point(N,V) end;
    for N:=Y to V do begin Point(X,N); Point(U,N) end
  end;
begin
  C:=ObjectOf(Id,ChipTag); T:=ObjectOf(W[C+1],TypeTag);
  X0:=W[C+4] div 4; Y0:=W[C+5] div 4; Angle:=W[C+6] and 3;
  Across:=W[T+5] div 4; Down:=W[T+6] div 4;
  if (Across<0) or (Down<0) or (Across>32768) or (Down>32768) then Bad;
  {$ifndef PED_CDS}
  if Bottom=0 then begin Field(NodeName(Id)); Text(#13) end;
  {$endif}
  Box(0,0,Across,Down);
  for I:=0 to W[C+2]-1 do begin
    P:=ListItem(C+2,I);
    if P=-1 then Continue;
    Pin:=ObjectOf(P,PinTag);
    E:=ObjectOf(ListItem(T+3,W[Pin+1]),PadTag);
    X:=W[E+4] div 4; Y:=W[E+5] div 4;
    Box(X-8,Y-8,X+8,Y+8);
    if W[Pin+1]=0 then for J:=-8 to 8 do begin Point(X+J,Y+J); Point(X+J,Y-J) end
  end;
  Name:=NodeName(Id);
  for I:=0 to 15 do begin
    if Name[I]=#0 then Break;
    for R:=0 to 11 do for Col:=0 to 7 do
      if Odd(Font[Ord(Name[I]),R] shr Col) then
        for A:=0 to 1 do for B:=0 to 1 do Point(10+20*I+2*Col+A,10+(11-R)*2+B)
  end
end;

{$ifdef PED_CDS}
{ CDS connects the first marked pin to one pin per disconnected copper
  island. Compute components from the traces, keeping the model immutable. }
procedure DrawConnections(Id: Integer);
var Parent: array[0..MaxModelWords div 3] of Word;
    F,B,I,J,N,P,Q,X,Y,Ext,Chip,StartX,StartY,First: Integer;
    S,T: TTrace;
  function Component(K: Integer): Integer;
  begin
    while Parent[K]<>K do begin
      Parent[K]:=Parent[Parent[K]];
      K:=Parent[K]
    end;
    Result:=K
  end;
  function Near(const A: TTrace; X,Y,R: Integer): Boolean;
  var DX,DY,U,V,L,H: Int64;
  begin
    DX:=A.X2-A.X1; DY:=A.Y2-A.Y1;
    U:=X-A.X1; V:=Y-A.Y1;
    L:=DX*DX+DY*DY;
    H:=U*DX+V*DY;
    if H<=0 then Exit(U*U+V*V<R*R);
    if H>=L then begin Dec(U,DX); Dec(V,DY); Exit(U*U+V*V<R*R) end;
    H:=Abs(DX*V-DY*U);
    if H>2147483647 then Exit(False);
    Result:=H*H<L*(R*R)
  end;
  function Side(const A: TTrace; X,Y: Integer): Boolean;
  begin
    Result:=Int64(A.X2-A.X1)*(Y-A.Y1)>=Int64(A.Y2-A.Y1)*(X-A.X1)
  end;
  function Touching(const A,B: TTrace): Boolean;
  var R: Integer;
  begin
    R:=A.Radius+B.Radius-2;
    if (A.Layers and B.Layers=0) or
       (A.X1-A.Radius>=B.X2+B.Radius) or (B.X1-B.Radius>=A.X2+A.Radius) or
       (A.Y1-A.Radius>=B.Y2+B.Radius) or (B.Y1-B.Radius>=A.Y2+A.Radius) then Exit(False);
    Result:=((Side(A,B.X1,B.Y1)<>Side(A,B.X2,B.Y2)) and
             (Side(B,A.X1,A.Y1)<>Side(B,A.X2,A.Y2))) or
      Near(A,B.X1,B.Y1,R) or Near(A,B.X2,B.Y2,R) or
      Near(B,A.X1,A.Y1,R) or Near(B,A.X2,A.Y2,R)
  end;
  procedure Vector(A,B,U,V: Integer);
  var DX,DY,D,Error,Step: Integer;
  begin
    DX:=Abs(U-A); DY:=Abs(V-B);
    Error:=DX-DY;
    for Step:=0 to DX+DY do begin
      Span(A,B,A+1); Span(A,B+1,A);
      if (A=U) and (B=V) then Break;
      D:=2*Error;
      if D> -DY then begin Dec(Error,DY); if A<U then Inc(A) else Dec(A) end;
      if D<DX then begin Inc(Error,DX); if B<V then Inc(B) else Dec(B) end
    end
  end;
begin
  F:=ObjectOf(Id,SignalTag)+1;
  B:=TrackOf(Id); N:=0;
  if (B<>0) and (W[F+5] and 4=0) then N:=W[B+2];
  if N>Length(Parent) then Bad;
  for I:=0 to N-1 do Parent[I]:=I;
  for I:=0 to N-1 do begin
    DecodeSegment(B+3+I*3,S);
    for J:=I+1 to N-1 do begin
      P:=Component(I); Q:=Component(J);
      if P=Q then Continue;
      DecodeSegment(B+3+J*3,T);
      if Touching(S,T) then Parent[P]:=Q
    end
  end;
  First:=-1;
  for I:=0 to W[F]-1 do begin
    P:=ListItem(F,I);
    if P=-1 then Continue;
    PinLocation(P,X,Y,Ext,Chip);
    if (Abs(X)>131071) or (Abs(Y)>131071) then Bad;
    Span(X div 4-10,Y div 4,X div 4+10);
    for J:=Y div 4-10 to Y div 4+10 do Span(X div 4,J,X div 4);
    for J:=0 to N-1 do begin
      DecodeSegment(B+3+J*3,S);
      if not Near(S,X,Y,S.Radius) then Continue;
      Q:=Component(J);
      if First<0 then begin
        First:=Q; StartX:=X div 4; StartY:=Y div 4
      end else if Q<>First then begin
        Vector(StartX,StartY,X div 4,Y div 4);
        Parent[Q]:=First
      end;
      Break
    end
  end
end;
{$endif}
