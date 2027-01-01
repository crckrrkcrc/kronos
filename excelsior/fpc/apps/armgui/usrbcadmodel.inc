{ bcFile.m, version 102. Keep the serialized records as the model, so
  an edit only rewrites the selected object. Each list has a count followed
  by variable-sized objects, in the order of bcDef.d. }
const
  MaxWords=24576;
  MaxObjects=2048;
  MaxLayers=24;
  Lines=0; Circles=1; Arcs=2; Ellipses=3; Polylines=4; Texts=5; Surfaces=6; Groups=7;
type
  TRealValue=record
    case Boolean of
      True:(Value: Single);
      False:(Bits: Cardinal)
  end;
  TModel=array[0..MaxWords-1] of Integer;
  TPoint=record X,Y: Integer end;
  TPart=record
    Start,Finish,Owner: Integer;
    Kind,Layer: Byte
  end;
  TLayer=record
    Name: Integer;
    Lists: array[0..7] of Integer
  end;
var
  Data,Backup: TModel;
  Used,Count,LayerCount,Active,Selected: Integer;
  Objects: array[0..MaxObjects-1] of TPart;
  Layers: array[0..MaxLayers-1] of TLayer;
  Visible: array[0..MaxLayers-1] of Boolean;
  Path: TFileName;
  Notice: PAnsiChar;
  OriginX,OriginY,Scale,LineStyle,Ink: Integer;
  Changed: Boolean;

function AsWord(V: Single): LongInt; inline;
var R: TRealValue;
begin
  R.Value:=V; Result:=R.Bits
end;

function Float(I: Integer): Single; inline;
var R: TRealValue;
begin
  R.Bits:=I;
  { Ignore corrupt and non-finite world coordinates before conversion. }
  if (R.Bits and $7FFFFFFF)>$49800000 then Exit(0);
  Result:=R.Value
end;

function Nearest(V: Single): Integer;
var R: TRealValue;
begin
  if V<0 then R.Value:=V-0.5 else R.Value:=V+0.5;
  Result:=TruncBits(R.Bits)
end;

function Pt(X,Y: Integer): TPoint; inline;
begin
  Result.X:=X; Result.Y:=Y
end;

function PointAt(I: Integer): TPoint;
begin
  Result.X:=Nearest(Float(Data[I]));
  Result.Y:=Nearest(Float(Data[I+1]))
end;

procedure SetPoint(I: Integer; const P: TPoint);
begin
  Data[I]:=AsWord(P.X); Data[I+1]:=AsWord(P.Y); Data[I+2]:=0
end;

function ScanModel: Boolean;
var Offset,Layer,I,N: Integer;

  function Advance(Words: Integer): Boolean;
  begin
    if Cardinal(Words)>Cardinal(Used-Offset) then Exit(False);
    Inc(Offset,Words); Result:=True
  end;

  function ArrayData(Stride: Integer): Boolean;
  var K: Integer;
  begin
    if not Advance(1) then Exit(False);
    K:=Data[Offset-1];
    if Cardinal(K)>MaxWords then Exit(False);
    Result:=Advance(K*Stride)
  end;

  function Paths: Boolean;
  var J,L: Integer;
  begin
    if not Advance(1) then Exit(False);
    L:=Data[Offset-1];
    if Cardinal(L)>MaxWords then Exit(False);
    for J:=1 to L do if not ArrayData(3) then Exit(False);
    Result:=True
  end;

  function ParseLists(Owner: Integer): Boolean;
  var Kind,J,K,ID: Integer;
  begin
    for Kind:=0 to Groups-Ord(Owner>=0) do begin
      if Owner<0 then Layers[Layer].Lists[Kind]:=Offset;
      if not Advance(1) then Exit(False);
      K:=Data[Offset-1];
      if Cardinal(K)>MaxObjects then Exit(False);
      for J:=0 to K-1 do begin
        if Count=MaxObjects then Exit(False);
        ID:=Count; Inc(Count);
        Objects[ID].Start:=Offset;
        Objects[ID].Kind:=Kind;
        Objects[ID].Owner:=Owner;
        Objects[ID].Layer:=Layer;
        case Kind of
          Lines: if not (Advance(6) and ArrayData(6) and Advance(2)) then Exit(False);
          Circles: if not (Advance(4) and Paths and Advance(2)) then Exit(False);
          Arcs: if not (Advance(9) and Paths and Advance(2)) then Exit(False);
          Ellipses: if not (Advance(6) and Paths and Advance(2)) then Exit(False);
          Polylines: if not (ArrayData(3) and Paths and Advance(3)) then Exit(False);
          Texts: if not (ArrayData(1) and ArrayData(6) and Advance(8)) then Exit(False);
          Surfaces: Exit(False);
          Groups: if not ParseLists(ID) then Exit(False)
        end;
        Objects[ID].Finish:=Offset
      end
    end;
    Result:=True
  end;

begin
  Result:=False;
  if (Used<4) or (Data[0]<1) or (Data[0]>Used-2) or (Data[1]<>102) then Exit;
  Offset:=1+Data[0];
  N:=Data[Offset]; Inc(Offset);
  if Cardinal(N-1)>=MaxLayers then Exit;
  LayerCount:=N; Count:=0;
  for I:=0 to N-1 do begin
    Layer:=I; Layers[Layer].Name:=Offset;
    if not (Advance(4) and ParseLists(-1)) then Exit
  end;
  Result:=Offset=Used
end;

procedure ResetView;
begin
  OriginX:=0; OriginY:=0; Scale:=1
end;

procedure NewModel;
var I: Integer;
begin
  Used:=16;
  for I:=0 to Used-1 do Data[I]:=0;
  Data[0]:=2; Data[1]:=102; Data[3]:=1;
  Data[4]:=$61666544; Data[5]:=$00746C75;
  if not ScanModel then StdIO.Fail('Invalid new layer');
  ResetView;
  SetName(Path,'bcad.bdf');
  Active:=0; Selected:=-1; Changed:=False;
  for I:=0 to High(Visible) do Visible[I]:=True
end;

procedure OpenDrawing(Name: PAnsiChar);
var Size,Old,I,Temp: Integer;
begin
  Size:=LoadBuffer(Name,@Backup,SizeOf(Backup));
  if (Size<16) or ((Size and 3)<>0) then begin Notice:='Cannot open drawing'; Exit end;
  Old:=Used;
  for I:=0 to (Size shr 2)-1 do begin
    Temp:=Data[I]; Data[I]:=Backup[I]; Backup[I]:=Temp
  end;
  Used:=Size shr 2;
  if not ScanModel then begin
    for I:=0 to Used-1 do Data[I]:=Backup[I];
    Used:=Old; ScanModel; Notice:='Invalid bCad model'; Exit
  end;
  Changed:=False; SetName(Path,Name);
  ResetView; Active:=0; Selected:=-1;
  for I:=0 to High(Visible) do Visible[I]:=True;
  Notice:='Read'
end;

procedure SaveDrawing(Name: PAnsiChar);
begin
  if WriteBuffer(Name,@Data,Used*4) then begin
    SetName(Path,Name); Changed:=False; Notice:='Saved'
  end else Notice:='Cannot save drawing'
end;

function Splice(Position,OldSize,NewSize: Integer): Boolean;
var I,D: Integer;
begin
  D:=NewSize-OldSize;
  if (Position<0) or (OldSize<0) or (NewSize<0) or (Position>Used-OldSize)
      or (D>MaxWords-Used) then begin Notice:='Drawing too large'; Exit(False) end;
  if D>0 then
    for I:=Used-1 downto Position+OldSize do Data[I+D]:=Data[I]
  else if D<0 then
    for I:=Position+OldSize to Used-1 do Data[I+D]:=Data[I];
  Inc(Used,D); Changed:=True;
  Result:=True
end;

procedure Reindex;
begin
  if not ScanModel then StdIO.Fail('Invalid bCad object');
  Selected:=-1
end;

function AllocateObject(Kind,Size: Integer): Integer;
var I: Integer;
begin
  I:=Layers[Active].Lists[Kind];
  if (Count=MaxObjects) or not Splice(I+1,0,Size) then Exit(-1);
  Inc(Data[I]);
  Result:=I+1
end;

procedure AddLine(const A,B: TPoint);
var P: Integer;
begin
  P:=AllocateObject(Lines,9);
  if P<0 then Exit;
  SetPoint(P,A); SetPoint(P+3,B); Data[P+6]:=0;
  Data[P+7]:=LineStyle; Data[P+8]:=Ink;
  Reindex
end;

procedure DeleteObject(ID: Integer);
var Start,N: Integer;
begin
  if (ID<0) or (ID>=Count) then Exit;
  Start:=Objects[ID].Start; N:=Objects[ID].Finish-Start;
  if Splice(Start,N,0) then begin
    Dec(Data[Layers[Objects[ID].Layer].Lists[Objects[ID].Kind]]);
    Reindex
  end
end;

procedure ExportPlot(Name: PAnsiChar);
var J,I,P,N: Integer;
begin
  N:=Data[0]+2;
  for I:=0 to N-1 do Backup[I]:=Data[I];
  Backup[N-1]:=0;
  for I:=0 to LayerCount-1 do if Visible[I] then begin
    Inc(Backup[Data[0]+1]);
    P:=Layers[I].Lists[0];
    if I+1<LayerCount then J:=Layers[I+1].Name else J:=Used;
    while P<J do begin Backup[N]:=Data[P]; Inc(N); Inc(P) end
  end;
  { The last six words of a plot carry the axes, origin and scale. }
  Backup[N]:=0; Backup[N+1]:=1; Backup[N+2]:=2;
  Backup[N+3]:=AsWord(OriginX); Backup[N+4]:=AsWord(OriginY); Backup[N+5]:=AsWord(Scale);
  if WriteBuffer(Name,@Backup,(N+6)*4) then Notice:='Plot saved'
  else Notice:='Plot failed'
end;

procedure ExportMacro(Name: PAnsiChar);
var J,I,K,M,N: Integer;
    A,B: TPoint;
begin
  for I:=0 to 9 do Backup[I]:=0;
  Backup[0]:=2; Backup[1]:=102; N:=10;
  A:=Pt(1000000,1000000); B:=Pt(-1000000,-1000000);
  for K:=0 to Groups do begin
    M:=N; Inc(N); Backup[M]:=0;
    for I:=0 to Count-1 do with Objects[I] do
      if (Layer=Active) and (Owner<0) and (Kind=K) and ((Selected<0) or (I=Selected)) then begin
        if N>MaxWords-(Finish-Start) then begin Notice:='Macro too large'; Exit end;
        Inc(Backup[M]);
        for J:=Start to Finish-1 do begin Backup[N]:=Data[J]; Inc(N) end;
        if Kind=Lines then begin
          for J:=0 to 1 do begin
            A.X:=Limit(A.X,-1000000,PointAt(Start+3*J).X);
            A.Y:=Limit(A.Y,-1000000,PointAt(Start+3*J).Y);
            B.X:=Limit(B.X,PointAt(Start+3*J).X,1000000);
            B.Y:=Limit(B.Y,PointAt(Start+3*J).Y,1000000)
          end
        end
      end
  end;
  if A.X>B.X then begin A:=Pt(0,0); B:=A end;
  Backup[3]:=AsWord(A.X); Backup[4]:=AsWord(A.Y);
  Backup[5]:=AsWord(B.X); Backup[6]:=AsWord(B.Y);
  Backup[7]:=Backup[3]; Backup[8]:=Backup[4];
  if WriteBuffer(Name,@Backup,N*4) then Notice:='Macro saved' else Notice:='Cannot save macro'
end;

procedure ImportMacro(Name: PAnsiChar);
var Size,Offset,Position,N,I: Integer;
begin
  Size:=LoadBuffer(Name,@Backup,SizeOf(Backup));
  if (Size<72) or ((Size and 3)<>0) or (Backup[1]<>102) or
     (Backup[0]<1) or (Backup[0]>(Size shr 2)-16) then begin
    Notice:='Invalid bCad macro'; Exit
  end;
  Offset:=Backup[0]+8; N:=(Size shr 2)-Offset;
  Position:=Layers[Active].Lists[Groups];
  { bcFile writes a final group count after the seven primitive lists. A
    block without nested groups can be inserted as a single group. }
  if (N<8) or (Backup[(Size shr 2)-1]<>0) then begin Notice:='Invalid groups'; Exit end;
  Dec(N);
  if not Splice(Position+1,0,N) then Exit;
  Inc(Data[Position]);
  for I:=0 to N-1 do Data[Position+1+I]:=Backup[Offset+I];
  if not ScanModel then begin
    Splice(Position+1,N,0); Dec(Data[Position]); Reindex;
    Notice:='Invalid macro'; Exit
  end;
  Selected:=-1; Notice:='Macro inserted'
end;
