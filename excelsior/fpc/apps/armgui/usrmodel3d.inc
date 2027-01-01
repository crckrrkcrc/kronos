{ def31dg.OBJECT is an array of little-endian 32-bit words. Its pointer
  fields are nil on disk. The polygon descriptor stores capacity, not count. }
const
  MaxFaces=3072;
  MaxTops=3072;
  Scale3D=1024;
type
  TVector=array[0..2] of Single;
  TPoint3=array[0..3] of LongInt;
  TPolygon=record
    Colour,Intensity: LongInt;
    Normal: TVector;
    Corner,Link: array[0..2] of LongInt;
    Kind,Next,Ref: LongInt
  end;
  TVertexInfo=record Value,Head:LongInt end;
  TModelHeader=record
    NullName,NameHigh,Scale: LongInt;
    Box,Centre: TPoint3;
    Faces,Tops: LongInt;
    Descriptor: array[0..4,0..1] of LongInt;
  end;
  TMesh=record
    H: TModelHeader;
    Title: array[0..15] of AnsiChar;
    Face: array[0..MaxFaces-1] of TPolygon;
    Point: array[0..MaxTops-1] of TPoint3;
    Info: array[0..MaxTops-1] of TVertexInfo;
    Normal: array[0..MaxTops-1] of TVector
  end;
  TFloat32=record case Boolean of
    True:(Number:Single);
    False:(Bits:Cardinal)
  end;

function VecLength(const V:TVector):Single;
begin
  Result:=Sqrt(V[0]*V[0]+V[1]*V[1]+V[2]*V[2])
end;

function ZeroVector(const V:TVector):Boolean;
begin
  Result:=(V[0]=0) and (V[1]=0) and (V[2]=0)
end;

procedure MakeNormals(var M:TMesh);
var I,J,T,Index:Integer;
    V,U,Sum:TVector;
    L:Single;
begin
  for I:=0 to M.H.Faces-1 do with M.Face[I] do begin
    if (Corner[0]=Corner[1]) and (Corner[0]=Corner[2]) then begin
      Normal[2]:=1; Continue
    end;
    for J:=0 to 2 do begin
      V[J]:=Single(M.Point[Corner[1],J] div Scale3D)-Single(M.Point[Corner[0],J] div Scale3D);
      U[J]:=Single(M.Point[Corner[2],J] div Scale3D)-Single(M.Point[Corner[0],J] div Scale3D)
    end;
    if ZeroVector(V) then Normal:=U
    else if ZeroVector(U) then Normal:=V
    else begin
      Normal[0]:=V[1]*U[2]-V[2]*U[1];
      Normal[1]:=V[2]*U[0]-V[0]*U[2];
      Normal[2]:=V[0]*U[1]-V[1]*U[0]
    end
  end;
  for I:=0 to M.H.Tops-1 do begin
    for J:=0 to 2 do Sum[J]:=0;
    L:=0; Index:=M.Info[I].Head;
    while Index<>-1 do begin
      T:=Index shr 2;
      for J:=0 to 2 do V[J]:=Sum[J]+M.Face[T].Normal[J];
      if VecLength(V)>=L then Sum:=V
      else for J:=0 to 2 do Sum[J]:=Sum[J]-M.Face[T].Normal[J];
      L:=VecLength(Sum);
      Index:=M.Face[T].Link[Index and 3]
    end;
    if L>0 then for J:=0 to 2 do M.Normal[I,J]:=Sum[J]/L
    else begin M.Normal[I,0]:=0; M.Normal[I,1]:=0; M.Normal[I,2]:=1 end
  end
end;
