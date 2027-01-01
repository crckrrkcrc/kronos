{ bcDraft and bcTool. Retain the three-dimensional definition, including
  the separate, sampled paths used when displaying arcs and circles. }
procedure Polyline(N: Integer);
var P,J: Integer;
begin
  if (N<2) or (N>Length(Points)) then Exit;
  P:=AllocateObject(Polylines,5+3*N);
  if P<0 then Exit;
  Data[P]:=N;
  for J:=0 to N-1 do SetPoint(P+1+J*3,Points[J]);
  Inc(P,1+3*N);
  Data[P]:=0; Data[P+1]:=0; Data[P+2]:=LineStyle; Data[P+3]:=Ink;
  Reindex
end;

function Root(Value: Single): Single;
var J: Integer;
begin
  if Value<=0 then Exit(0);
  Result:=Value;
  for J:=1 to 25 do Result:=(Result+Value/Result)*0.5
end;

function Distance(const A,B: TPoint): Single;
var U,V: Single;
begin
  U:=A.X-B.X; V:=A.Y-B.Y;
  Result:=Root(U*U+V*V)
end;

procedure Curve(Arc: Boolean);
const
  Samples=128;
var P,N,J,K,Start: Integer;
    X,Y,U,V,Radius,DX,DY,EX,EY,D,M,R,C,S: Single;
    A,B,F: TPoint;

  { Evaluate each half of a circular arc through its angular midpoint.
    The perpendicular selects the required side of a diameter. }
  procedure Half(P,Q: TPoint; First,Last,Direction: Integer);
  var Mid: Integer;
      L,Ht,Len: Single;
      Center: TPoint;
  begin
    if Last-First<=1 then Exit;
    Mid:=(First+Last) shr 1;
    L:=P.X+Q.X-2*X; Ht:=P.Y+Q.Y-2*Y;
    if (L*L+Ht*Ht<0.25) or (Direction*((P.X-X)*(Q.Y-Y)-(P.Y-Y)*(Q.X-X))<0) then begin
      L:=Direction*(Q.Y-P.Y); Ht:=Direction*(P.X-Q.X)
    end;
    Len:=Root(L*L+Ht*Ht);
    if Len<0.01 then Center:=P
    else Center:=Pt(Nearest(X+Radius*L/Len),Nearest(Y+Radius*Ht/Len));
    SetPoint(Start+3*Mid,Center);
    Half(P,Center,First,Mid,Direction); Half(Center,Q,Mid,Last,Direction)
  end;

begin
  A:=Points[0]; B:=Points[1];
  if Arc then begin
    F:=Points[2]; DX:=B.X-A.X; DY:=B.Y-A.Y; EX:=F.X-A.X; EY:=F.Y-A.Y;
    D:=2*(DX*EY-DY*EX);
    if D=0 then begin Notice:='Collinear points'; Exit end;
    M:=DX*DX+DY*DY; R:=EX*EX+EY*EY;
    X:=A.X+(M*EY-R*DY)/D; Y:=A.Y+(R*DX-M*EX)/D;
    if (Abs(X)>10000) or (Abs(Y)>10000) then begin Notice:='Radius too large'; Exit end;
    Radius:=Distance(Pt(Nearest(X),Nearest(Y)),A)
  end else begin
    X:=A.X; Y:=A.Y; Radius:=Distance(A,B)
  end;
  if Radius<0.1 then Exit;
  if Arc then P:=AllocateObject(Arcs,11+3*(Samples+1)+2)
  else P:=AllocateObject(Circles,6+3*(Samples+1)+2);
  if P<0 then Exit;
  if Arc then begin
    SetPoint(P,A); SetPoint(P+3,F); SetPoint(P+6,B); Start:=P+11
  end else begin SetPoint(P,A); Data[P+3]:=AsWord(Radius); Start:=P+6 end;
  Data[Start-2]:=1; Data[Start-1]:=Samples+1;
  if Arc then begin
    SetPoint(Start,A); SetPoint(Start+3*Samples,B); SetPoint(Start+3*(Samples div 2),F);
    if D>0 then K:=-1 else K:=1;
    Half(A,F,0,Samples div 2,K); Half(F,B,Samples div 2,Samples,K)
  end else begin
    U:=Radius; V:=0;
    for J:=0 to Samples do begin
      N:=Start+3*J;
      Data[N]:=AsWord(X+U); Data[N+1]:=AsWord(Y+V); Data[N+2]:=0;
      C:=U*0.998795456-V*0.049067674;
      S:=U*0.049067674+V*0.998795456;
      U:=C; V:=S
    end;
    for J:=0 to 2 do Data[Start+3*Samples+J]:=Data[Start+J]
  end;
  Data[Start+3*(Samples+1)]:=LineStyle;
  Data[Start+3*(Samples+1)+1]:=Ink;
  Reindex
end;

procedure AddText(const P: TPoint; Value: PAnsiChar);
var N,L,J,Start: Integer;
begin
  L:=TextSize(Value);
  if L=0 then Exit;
  N:=(L+4) shr 2;
  Start:=AllocateObject(Texts,N+10);
  if Start<0 then Exit;
  Data[Start]:=N;
  for J:=0 to N-1 do Data[Start+1+J]:=0;
  for J:=0 to L-1 do PByte(@Data[Start+1])[J]:=Ord(Value[J]);
  Inc(Start,N+1);
  Data[Start]:=0; SetPoint(Start+1,P);
  Data[Start+4]:=AsWord(5); Data[Start+5]:=AsWord(8);
  Data[Start+6]:=0; Data[Start+7]:=0; Data[Start+8]:=Ink;
  Reindex
end;

function Pick(const P: TPoint): Integer;
var I,J,M,CountPoints: Integer;
    Best: Single;

  procedure Test(const A,B: TPoint);
  var DX,DY,PX,PY,T,Size,D: Single;
  begin
    DX:=B.X-A.X; DY:=B.Y-A.Y; PX:=P.X-A.X; PY:=P.Y-A.Y;
    Size:=DX*DX+DY*DY;
    if Size<>0 then begin
      T:=(PX*DX+PY*DY)/Size;
      if T<0 then T:=0 else if T>1 then T:=1;
      PX:=PX-DX*T; PY:=PY-DY*T
    end;
    D:=PX*PX+PY*PY;
    if D<Best then begin
      Best:=D; Result:=I;
      if Objects[I].Owner>=0 then Result:=Objects[I].Owner
    end
  end;

begin
  Result:=-1; Best:=49;
  for I:=0 to Count-1 do if Objects[I].Layer=Active then begin
    M:=Objects[I].Start;
    case Objects[I].Kind of
      Lines: Test(PointAt(M),PointAt(M+3));
      Circles: begin
        if Abs(Distance(P,PointAt(M))-Float(Data[M+3]))<6 then Exit(I)
      end;
      Arcs: begin Test(PointAt(M),PointAt(M+3)); Test(PointAt(M+3),PointAt(M+6)) end;
      Polylines: begin
        CountPoints:=Data[M];
        for J:=1 to CountPoints-1 do begin
          Test(PointAt(M+1),PointAt(M+4)); Inc(M,3)
        end
      end;
      Texts: begin Inc(M,Data[M]+1+6*Data[M+1+Data[M]]);
                   Test(PointAt(M+1),PointAt(M+1)) end
    end
  end
end;

procedure Transform(ID: Integer; const Base,Target: TPoint; CopyObject: Boolean);
var First,Last,K,I,Pos: Integer;

  procedure ChangePoint(Index: Integer);
  var D: TPoint; U,V: Single;
  begin
    D:=PointAt(Index);
    case Tool of
      3: D.Y:=2*Base.Y-D.Y;
      4: begin U:=D.X-Base.X; V:=D.Y-Base.Y;
           D.X:=Base.X-Nearest(V); D.Y:=Base.Y+Nearest(U)
         end;
      else begin Inc(D.X,Target.X-Base.X); Inc(D.Y,Target.Y-Base.Y) end
    end;
    SetPoint(Index,D)
  end;

begin
  if (ID<0) or (ID>=Count) then Exit;
  First:=Objects[ID].Start; Last:=Objects[ID].Finish;
  K:=Objects[ID].Kind;
  if (K<>Lines) and (K<>Polylines) and (K<>Texts) then begin
    Notice:='Select a line, text or polyline'; Exit
  end;
  if CopyObject then begin
    for I:=First to Last-1 do Backup[I-First]:=Data[I];
    Pos:=AllocateObject(K,Last-First);
    if Pos<0 then Exit;
    for I:=0 to Last-First-1 do Data[Pos+I]:=Backup[I];
    First:=Pos
  end;
  case K of
    Lines: begin
      ChangePoint(First); ChangePoint(First+3);
      for I:=0 to 2*Data[First+6]-1 do ChangePoint(First+7+I*3)
    end;
    Polylines: begin
      for I:=0 to Data[First]-1 do ChangePoint(First+1+I*3);
      Data[First+1+Data[First]*3]:=0;
      if not Splice(First+2+Data[First]*3,Last-Objects[ID].Start-5-3*Data[First],0) then Exit
    end;
    Texts: begin
      Inc(First,Data[First]+1);
      ChangePoint(First+1+Data[First]*6);
      for I:=0 to Data[First]*2-1 do ChangePoint(First+1+I*3)
    end
  end;
  Changed:=True; Reindex
end;

procedure AddLayer;
var J,N: Integer;
begin
  if LayerCount=MaxLayers then begin Notice:='Too many layers'; Exit end;
  if not Splice(Used,0,12) then Exit;
  N:=Used-12;
  for J:=0 to 11 do Data[N+J]:=0;
  for J:=0 to Limit(InputSize,0,15)-1 do PByte(@Data[N])[J]:=Ord(Buffer[J]);
  Active:=LayerCount; Inc(Data[Data[0]+1]); Visible[Active]:=True;
  Reindex
end;
