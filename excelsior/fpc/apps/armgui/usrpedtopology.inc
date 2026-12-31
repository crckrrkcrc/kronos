{ ModelMisc and pedTopology. A board track is a three-word expanded box.
  Radius occupies the top twelve bits. Bit 1 restores the slope. }
const
  Clearance=8;
  Overlap=2;
type
  TLineSeg=record X1,Y1,X2,Y2,Radius,Mask: Integer end;

function NetTrack(Net: Integer): Integer;
var Id: Integer;
begin
  Id:=W[ObjectOf(Net,SignalTag)+4];
  if Id=-1 then Exit(-1);
  Result:=ObjectOf(Id,TrackTag)
end;

function SegmentCount(Track: Integer): Integer;
begin
  if Track<0 then Exit(0);
  Result:=W[Track+2]
end;

procedure LineAt(Track,I: Integer; out S: TLineSeg);
var Pos,First,Last,Flags,T: Integer;
begin
  if Cardinal(I)>=Cardinal(SegmentCount(Track)) then Bad;
  Pos:=Track+3+I*3;
  First:=W[Pos]; Last:=W[Pos+1]; Flags:=W[Pos+2];
  S.Radius:=Cardinal(Flags) shr 20;
  S.Mask:=(Flags shr 12) and 255;
  S.X1:=(First and $FFFF)-$8000+S.Radius;
  S.X2:=(Last and $FFFF)-$8000-S.Radius;
  S.Y1:=(Cardinal(First) shr 16)-$8000+S.Radius;
  S.Y2:=(Cardinal(Last) shr 16)-$8000-S.Radius;
  if (Flags and 2)=0 then begin T:=S.Y1; S.Y1:=S.Y2; S.Y2:=T end
end;

function MinI(A,B: Integer): Integer;
begin if A<B then Result:=A else Result:=B end;

function MaxI(A,B: Integer): Integer;
begin if A>B then Result:=A else Result:=B end;

function Cross(const A: TLineSeg; X,Y: Integer): Int64;
begin
  Result:=Int64(A.X2-A.X1)*(Y-A.Y1)-Int64(A.Y2-A.Y1)*(X-A.X1)
end;

{ Test the squared perpendicular distance without rounding or division.
  The coarse coordinate box check rejects far-off points before squaring
  a cross product. A projected distance can only be smaller than R if
  |cross| <= R*(|dx|+|dy|). }
function Near(const A: TLineSeg; X,Y,R: Integer): Boolean;
var DX,DY: Integer;
    T,D,L: Int64;
begin
  DX:=A.X2-A.X1; DY:=A.Y2-A.Y1;
  T:=Int64(DX)*(X-A.X1)+Int64(DY)*(Y-A.Y1);
  L:=Int64(DX)*DX+Int64(DY)*DY;
  if (T<=0) or (T>=L) then begin
    if T<=0 then begin DX:=X-A.X1; DY:=Y-A.Y1 end
    else begin DX:=X-A.X2; DY:=Y-A.Y2 end;
    Exit((Int64(DX)*DX+Int64(DY)*DY)<R*R)
  end;
  D:=Cross(A,X,Y);
  if D<0 then D:=-D;
  if D>Int64(Abs(R))*(Abs(DX)+Abs(DY)) then Exit(False);
  Result:=D*D<L*(R*R)
end;

function Contacts(const A,B: TLineSeg; Margin: Integer): Boolean;
var D: Integer;
begin
  D:=A.Radius+B.Radius+Margin;
  if (MaxI(A.X1,A.X2)+D<=MinI(B.X1,B.X2)) or
     (MaxI(B.X1,B.X2)+D<=MinI(A.X1,A.X2)) or
     (MaxI(A.Y1,A.Y2)+D<=MinI(B.Y1,B.Y2)) or
     (MaxI(B.Y1,B.Y2)+D<=MinI(A.Y1,A.Y2)) then Exit(False);
  Result:=(((Cross(A,B.X1,B.Y1)>=0)<>(Cross(A,B.X2,B.Y2)>=0)) and
           ((Cross(B,A.X1,A.Y1)>=0)<>(Cross(B,A.X2,A.Y2)>=0))) or
          Near(A,B.X1,B.Y1,D) or Near(A,B.X2,B.Y2,D) or
          Near(B,A.X1,A.Y1,D) or Near(B,A.X2,A.Y2,D)
end;

{ A path-compressed disjoint set replaces the original O(n) per-union
  relabelling. The parent array is also used to choose unrouted pairs. }
var Parent: array[0..MaxModelWords div 3] of SmallInt;

function Group(I: Integer): Integer;
begin
  while Parent[I]<>I do begin
    Parent[I]:=Parent[Parent[I]];
    I:=Parent[I]
  end;
  Result:=I
end;

function Areas(Track: Integer): Integer;
var I,J,N,A,B: Integer;
    U,V: TLineSeg;
begin
  N:=SegmentCount(Track);
  if N>Length(Parent) then Limit;
  Result:=N;
  for I:=0 to N-1 do Parent[I]:=I;
  for I:=0 to N-2 do begin
    LineAt(Track,I,U);
    for J:=I+1 to N-1 do begin
      A:=Group(I); B:=Group(J);
      if A=B then Continue;
      LineAt(Track,J,V);
      if ((U.Mask and V.Mask)<>0) and Contacts(U,V,-Overlap) then begin
        Parent[A]:=B; Dec(Result)
      end
    end
  end
end;

function Crossed(Net: Integer; const Line: TLineSeg; Layer: Integer): Integer;
var I,J,Id,Track,Root: Integer;
    B: TLineSeg;
begin
  if (W[ObjectOf(Net,SignalTag)+6] and 2)<>0 then Exit(-1);
  Root:=Obj[0];
  for I:=0 to W[Root+1]-1 do begin
    Id:=ListItem(Root+1,I);
    if (Id<0) or (Id=Net) or (ModelTag(Id)<>SignalTag) or
       ((W[Obj[Id]+6] and 2)<>0) then Continue;
    Track:=NetTrack(Id);
    for J:=0 to SegmentCount(Track)-1 do begin
      LineAt(Track,J,B);
      if ((Layer and B.Mask)<>0) and Contacts(Line,B,Clearance) then Exit(Id)
    end
  end;
  Result:=-1
end;
