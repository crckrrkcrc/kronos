program UsrGc11;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmLegacy, ExArmGui, ExUserMath, Terminal, BIO, UsrFileIO, StdIO, tskArgs;

{$I usrmodel3d.inc}

procedure Run;
const
  Rumbs=16;
  Sines:array[0..15] of Single=(0,0.38268343,0.70710678,0.92387953,1,0.92387953,
    0.70710678,0.38268343,0,-0.38268343,-0.70710678,-0.92387953,-1,-0.92387953,-0.70710678,-0.38268343);
type
  TImageVertex=record X,Y,Z,I:Integer end;
var
  Mesh:TMesh;
  Image:array[0..MaxTops-1] of TImageVertex;
  Depth:array[0..359,0..479] of SmallInt;
  {$I usrbcadpanel.inc}
  {$I usrlegacy.inc}
var
  Name:TFilePath;
  Stem:PAnsiChar;
  Size,Offset,Angle,Tilt,Twist,Axis,Dist,LightX,LightY,Selected:Integer;
  ShowEdges,Browse,SignedLight,Lighting,DisplayNormal:Boolean;

  procedure Invalid;
  begin
    StdIO.Fail('Invalid object file ',@Name)
  end;

  function KronosScale(X,Span:Integer):Integer; forward;
  procedure Recalculate; forward;

  procedure Load;
  var I,J,F,Span:Integer;
      Dummy:array[0..511] of LongInt;

    procedure FetchBlock(Dest:Pointer; Count:Integer);
    var N:Integer;
    begin
      if Count>Size-Offset then Invalid;
      while Count>0 do begin
        N:=Count;
        if N>copyReadChunk then N:=copyReadChunk;
        ReadAt(@Name,Offset,Dest,N);
        Inc(Offset,N); Inc(Dest,N); Dec(Count,N)
      end
    end;

  begin
    WithSuffix(Stem,'.objg1',Name);
    Size:=UsrFileIO.FileSize(@Name); Offset:=0;
    FetchBlock(@Mesh.H,SizeOf(Mesh.H));
    with Mesh.H do begin
      if (NameHigh<0) or (NameHigh>=SizeOf(Dummy)) or
         (Faces<1) or (Faces>MaxFaces) or (Tops<1) or (Tops>MaxTops) then Invalid;
      F:=Descriptor[0,1];
      if (F<Faces-1) or (F>16383) then Invalid;
      for J:=1 to 3 do if Descriptor[J,1]<>Tops-1 then Invalid;
      FetchBlock(@Dummy,(NameHigh+4) and not 3);
      if PByte(@Dummy)[NameHigh]<>0 then Invalid;
      FetchBlock(@Mesh.Face,Faces*SizeOf(TPolygon));
      Inc(Offset,(F+1-Faces)*SizeOf(TPolygon));
      FetchBlock(@Mesh.Point,Tops*SizeOf(TPoint3));
      FetchBlock(@Mesh.Info,Tops*SizeOf(TVertexInfo));
      FetchBlock(@Mesh.Normal,Tops*SizeOf(TVector));
      Span:=0;
      for I:=0 to Tops-1 do for J:=0 to 2 do begin
        if Abs(Int64(Mesh.Point[I,J]))>$3FFFFFFF then Invalid;
        if Abs(Mesh.Point[I,J])>Span then Span:=Abs(Mesh.Point[I,J])
      end;
      if Span=0 then Span:=1;
      for I:=0 to Tops-1 do for J:=0 to 2 do
        Mesh.Point[I,J]:=KronosScale(Mesh.Point[I,J],Span);
      for I:=0 to Faces-1 do for J:=0 to 2 do
        if Cardinal(Mesh.Face[I].Corner[J])>=Cardinal(Tops) then Invalid;
      StdIO.WriteString(Stem); StdIO.WriteString(': polygons='); Number(Faces);
      StdIO.WriteString(' tops='); Number(Tops); StdIO.WriteString(#10)
    end;
    Recalculate
  end;

  function Whole(X:Single):Integer;
  var A:TFloat32;
  begin
    A.Number:=X; Result:=TruncBits(A.Bits)
  end;

  function KronosScale(X,Span:Integer):Integer;
  begin
    Result:=Whole((Single(X)*1024)/Single(Span))
  end;

  procedure Recalculate;
  var I,J,K:Integer;
  begin
    for I:=0 to Mesh.H.Tops-1 do Mesh.Info[I].Head:=-1;
    for I:=Mesh.H.Faces-1 downto 0 do with Mesh.Face[I] do begin
      for J:=2 downto 0 do begin
        K:=Corner[J]; Link[J]:=Mesh.Info[K].Head; Mesh.Info[K].Head:=4*I+J;
        Normal[J]:=0
      end
    end;
    MakeNormals(Mesh)
  end;

  procedure Rotate(var A,B:Single; Direction:Integer);
  var S,C,T:Single;
  begin
    S:=Sines[Direction and 15]; C:=Sines[(Direction+4) and 15];
    T:=A*C+B*S; B:=B*C-A*S; A:=T
  end;

  procedure Project;
  var I:Integer;
      X,Y,Z,T,Level:Single;
      Light:TVector;
  begin
    for I:=0 to Mesh.H.Tops-1 do begin
      X:=Mesh.Point[I,0]; Y:=Mesh.Point[I,1]; Z:=Mesh.Point[I,2];
      Light[0]:=LightX-X; Light[1]:=LightY-Y; Light[2]:=4096-Z;
      Level:=(Light[0]*Mesh.Normal[I,0]+Light[1]*Mesh.Normal[I,1]+Light[2]*Mesh.Normal[I,2])/VecLength(Light);
      if SignedLight then Level:=(1+Level)*0.5 else Level:=Abs(Level);
      case Axis of
        0: begin T:=X; X:=Z; Z:=T end;
        1: begin T:=Y; Y:=Z; Z:=T end
      end;
      Rotate(X,Y,Twist); Rotate(Y,Z,Tilt); Rotate(Z,X,Angle);
      T:=Single(2520)/Single(Dist+Z);
      Image[I].X:=Limit(240+Whole(X*T),-16000,16000);
      Image[I].Y:=Limit(180-Whole(Y*T),-16000,16000);
      Image[I].Z:=Whole(Z);
      Image[I].I:=Limit(Whole(Level*255),0,255)
    end
  end;

  procedure WireFace(Id,Ink:Integer);
  var I,A,B:Integer;
  begin
    for I:=0 to 2 do with Mesh.Face[Id] do begin
      A:=Corner[I]; if I=2 then B:=Corner[0] else B:=Corner[I+1];
      Stroke(Image[A].X,Image[A].Y,Image[B].X,Image[B].Y,Ink)
    end
  end;

  { Interpolate depth and light intensity along the three edges of each
    scan line. The selected layer is the nearest visible fragment. }
  procedure FillFace(Index:Integer);
  type
    TSide=record X,Z,Shade:Single end;
  var
    A,B,C:TImageVertex;
    X,Y,LowRow,HighRow,L,R,Col,ZVal:Integer;
    U,V,Temp:TSide;
    Found:Boolean;
    Dz,Dc,Z,Light,Step:Single;

    procedure Edge(const P,Q:TImageVertex);
    var F:Single;
        Vertex:TSide;
    begin
      if (P.Y=Q.Y) or ((P.Y>Y)=(Q.Y>Y)) then Exit;
      F:=Single(Y-P.Y)/Single(Q.Y-P.Y);
      Vertex.X:=P.X+F*(Q.X-P.X); Vertex.Z:=P.Z+F*(Q.Z-P.Z);
      Vertex.Shade:=P.I+F*(Q.I-P.I);
      if not Found then begin U:=Vertex; Found:=True end
      else V:=Vertex
    end;

  begin
    with Mesh.Face[Index] do begin
      A:=Image[Corner[0]]; B:=Image[Corner[1]]; C:=Image[Corner[2]];
      Col:=Colour and 15
    end;
    if (B.X=C.X) and (B.Y=C.Y) then begin WireFace(Index,Col); Exit end;
    LowRow:=Limit(A.Y,0,H);
    if B.Y<LowRow then LowRow:=Limit(B.Y,0,H);
    if C.Y<LowRow then LowRow:=Limit(C.Y,0,H);
    HighRow:=Limit(A.Y,0,H);
    if B.Y>HighRow then HighRow:=Limit(B.Y,0,H);
    if C.Y>HighRow then HighRow:=Limit(C.Y,0,H);
    for Y:=LowRow to HighRow-1 do begin
      Found:=False;
      Edge(A,B); Edge(B,C); Edge(C,A);
      if not Found then Continue;
      if V.X<U.X then begin Temp:=U; U:=V; V:=Temp end;
      L:=Limit(Whole(U.X),0,W-1); R:=Limit(Whole(V.X),0,W-1);
      if (U.X>W-1) or (V.X<0) then Continue;
      if V.X>U.X then Step:=1/(V.X-U.X) else Step:=0;
      Dz:=(V.Z-U.Z)*Step; Dc:=(V.Shade-U.Shade)*Step;
      Z:=U.Z+(L-U.X)*Dz; Light:=U.Shade+(L-U.X)*Dc;
      for X:=L to R do begin
        ZVal:=Whole(Z);
        if ZVal<Depth[Y,X] then begin
          Depth[Y,X]:=ZVal;
          if Light<80 then Pixel(X,Y,(Col and 7))
          else if Light<180 then Pixel(X,Y,Col)
          else Pixel(X,Y,Col or 8)
        end;
        Z:=Z+Dz; Light:=Light+Dc
      end
    end
  end;

  procedure Render;
  var I,J:Integer;
  begin
    Bar(0,0,W-1,H-1,Black); Frame(0,0,W-1,H-1,White);
    Project;
    if not ShowEdges then begin
      for I:=0 to H-1 do for J:=0 to W-1 do Depth[I,J]:=High(SmallInt);
      for I:=0 to Mesh.H.Faces-1 do FillFace(I)
    end else for I:=0 to Mesh.H.Faces-1 do WireFace(I,Silver);
    if Browse then WireFace(Selected,Sky);
    if DisplayNormal then with Mesh.Face[Selected] do begin
      I:=Corner[0]; J:=Corner[1];
      Stroke(Image[I].X,Image[I].Y,Image[J].X,Image[J].Y,Lime);
      Ring(Image[Corner[2]].X,Image[Corner[2]].Y,3,Scarlet)
    end
  end;

  procedure Info;
  var I:Integer;
  begin
    Number(Selected); WriteString(': [');
    for I:=0 to 2 do begin
      if I<>0 then WriteString(' ');
      Number(Image[Mesh.Face[Selected].Corner[I]].I)
    end;
    WriteString(']'#10)
  end;

  procedure ExportViews(All:Boolean);
  var AngleIndex:Integer;
      Buffer:array[0..511] of Cardinal;
      Used,RowNo,Column,NextX,RingNo,Start,Stop,Count,SaveA,SaveB:Integer;
      OldFrame,FirstRun:Boolean;
      FileName:TFilePath;
    procedure Emit(Value:Cardinal);
    begin
      Buffer[Used]:=Value; Inc(Used);
      if Used=Length(Buffer) then begin
        WriteBlock(@Buffer,SizeOf(Buffer),@FileName); Used:=0
      end
    end;
  begin
    if All then WithSuffix(Stem,'.o3j',FileName) else WithSuffix(Stem,'.pic',FileName);
    CheckIO(Stream(lgCreate,0,PAnsiChar('')),@FileName);
    OldFrame:=ShowEdges; ShowEdges:=False;
    Used:=0; SaveA:=Angle; SaveB:=Tilt;
    if All then begin Start:=-4; Stop:=4 end else begin Start:=0; Stop:=0 end;
    for RingNo:=Start to Stop do begin
      Count:=1;
      if All then begin
        Tilt:=RingNo and 15;
        if Abs(RingNo)<4 then Count:=Rumbs
      end;
      for AngleIndex:=0 to Count-1 do begin
        if All then Angle:=AngleIndex;
        Emit(-(Tilt*256+Angle));
        Render;
        for RowNo:=0 to H-1 do begin
          Column:=0; FirstRun:=True;
          while Column<W do begin
            while (Column<W) and (Screen.Pixels[H-1-RowNo,Column]=0) do Inc(Column);
            if Column=W then Break;
            if Column=0 then Emit($40000000 or RowNo)
            else if FirstRun then Emit($40000000 or RowNo);
            NextX:=Column;
            while (NextX+1<W) and (Screen.Pixels[H-1-RowNo,NextX+1]=Screen.Pixels[H-1-RowNo,Column]) do Inc(NextX);
            Emit(Column or (NextX shl 10) or (Screen.Pixels[H-1-RowNo,Column] shl 20));
            FirstRun:=False; Column:=NextX+1
          end
        end
      end
    end;
    WriteBlock(@Buffer,Used*4,@FileName);
    CheckIO(Stream(lgPublish,0,@FileName),@FileName);
    ShowEdges:=OldFrame; Angle:=SaveA; Tilt:=SaveB
  end;

var K,I,DX,DY:Integer;
begin
  if tskArgs.WordCount=0 then Exit;
  Stem:=tskArgs.WordAt(0);
  Load;
  Selected:=0;
  if tskArgs.ArgumentNumber('tri',I) and (Cardinal(I)<Cardinal(Mesh.H.Faces)) then Selected:=I;
  Axis:=2; Tilt:=0; Angle:=0; Twist:=0; Dist:=15872; LightX:=0; LightY:=0;
  ShowEdges:=True; Browse:=tskArgs.HasFlag('-','t'); SignedLight:=tskArgs.HasFlag('-','n');
  Lighting:=False; DisplayNormal:=False;
  OpenDesktop;
  repeat
    Render; Present;
    if not Input then Break;
    K:=KeyCode;
    if K in [65..90] then Inc(K,32);
    if (K=27) or (K=Ord('q')) then Break;
    if K=0 then begin Inc(Angle,EventDX); Inc(Tilt,EventDY) end;
    case K of
      Ord('x')..Ord('z'): Axis:=K-Ord('x');
      Ord('f'): begin ShowEdges:=False; Lighting:=False end;
      Ord('o'): begin ShowEdges:=True; Lighting:=False end;
      Ord('l'): Lighting:=True;
      Ord('='),Ord('+'): if Dist>4608 then Dec(Dist,1024);
      Ord('-'),Ord('_'): if Dist<30000 then Inc(Dist,1024);
      Ord('<'): Inc(Twist);
      Ord('>'): Dec(Twist);
      Ord('0'): begin Tilt:=0; Angle:=0; Twist:=0; ShowEdges:=True end;
      Ord('t'): Browse:=not Browse;
      Ord('n'): begin
        Browse:=True; Inc(Selected); if Selected>=Mesh.H.Faces then Selected:=0;
        Info
      end;
      Ord('s'): DisplayNormal:=not DisplayNormal;
      Ord('c'): with Mesh.Face[Selected] do begin
        I:=Corner[1]; Corner[1]:=Corner[2]; Corner[2]:=I
      end;
      Ord('w'): Recalculate;
      Ord('g'): begin ExportViews(True); Break end;
      Ord('u'),13: ExportViews(False);
      128..131: begin
        DX:=Ord(K=130)-Ord(K=131); DY:=Ord(K=129)-Ord(K=128);
        if Lighting then begin
          LightX:=Limit(LightX-2048*DX,-32768,32768);
          LightY:=Limit(LightY-2048*DY,-32768,32768)
        end else begin Inc(Angle,DX); Inc(Tilt,DY) end
      end
    end;
    Angle:=Angle and 15; Tilt:=Tilt and 15; Twist:=Twist and 15
  until False
end;

begin
  Run
end.