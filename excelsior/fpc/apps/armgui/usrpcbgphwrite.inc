{ CA[L]AY type 4 uses 8-byte names, padded with spaces. Drawing records
  identify their routing tool by table number and their layer by bit index. }
procedure RecordOut(Kind: Byte);
var I,N: Integer;
begin
  N:=RecordSize(Kind);
  Rec[0]:=N shr 1; Rec[1]:=Kind;
  for I:=0 to N-1 do EmitByte(Rec[I]);
  Clear
end;

function Near(X,Y,A,B,R: Integer): Boolean;
begin
  if (Abs(X-A)>R) or (Abs(Y-B)>R) then Exit(False);
  Result:=(X-A)*(X-A)+(Y-B)*(Y-B)<R*R
end;

function TrackTool(Half: Integer): Integer;
var I,Best,D: Integer;
begin
  Best:=MaxInt; Result:=-1;
  for I:=0 to 15 do if Tracks[I]>0 then begin
    D:=Abs(Tracks[I]-2*Half);
    if D<Best then begin Best:=D; Result:=I end
  end;
  if Result=-1 then StdIO.Fail('Нет подходящей технологии проводников...')
end;

function ViaTool(const S: TTrace): Integer;
var I,Best,D: Integer;
begin
  Best:=MaxInt; Result:=-1;
  for I:=0 to 15 do if Drill[I]=S.Drill then begin
    D:=Abs(Outer[ToolType[I]]-2*S.Radius);
    if D<Best then begin Best:=D; Result:=I end
  end;
  if Result=-1 then StdIO.Fail('Нет подходящей технологии переходных отверстий...')
end;

procedure CollectTech;
var J,Net,A,I,K: Integer; S: TTrace;
begin
  for J:=0 to W[Board+1]-1 do begin
    Net:=RootItem(J);
    if (Net<0) or (ModelTag(Net)<>SignalTag) then Continue;
    A:=TrackOf(Net);
    if A=0 then Continue;
    for I:=0 to W[A+2]-1 do begin
      DecodeSegment(A+3+I*3,S);
      K:=0;
      if S.Drill=0 then begin
        while (K<16) and (Tracks[K]<>0) and (Tracks[K]<>2*S.Radius) do Inc(K);
        if K=16 then StdIO.Fail('Too many track widths');
        Tracks[K]:=2*S.Radius
      end else begin
        while (K<16) and (Outer[K]<>0) and
              ((Outer[K]<>2*S.Radius) or (Drill[K]<>S.Drill)) do Inc(K);
        if (K=16) or (S.Drill>15) then StdIO.Fail('Unsupported drill table');
        Outer[K]:=2*S.Radius; Inner[K]:=Outer[K];
        ToolType[K]:=K; Drill[K]:=S.Drill
      end
    end
  end
end;

procedure WriteHeaders;
var I: Integer;
begin
  Clear;
  Put16(2,1); Put16(4,1); Put16(6,8+((Layers-1) shl 13));
  Put16(12,W[Board+5]); Put16(14,W[Board+6]);
  Put16(16,W[Board+5]); Put16(18,W[Board+6]);
  RecordOut($26);
  Put16(2,Routing); Put16(4,GridX); Put16(6,GridY);
  Put16(8,DrillGrid); Put16(10,Clearance);
  RecordOut($30);
  for I:=0 to 15 do begin
    Put16(2+2*I,Tracks[I]);
    Rec[34+2*I]:=Byte(MoveX[I]); Rec[35+2*I]:=Byte(MoveY[I])
  end;
  RecordOut($31);
  for I:=0 to 15 do begin Put16(2+2*I,Outer[I]); Put16(34+2*I,Inner[I]) end;
  Put16(66,Resist); RecordOut($32);
  for I:=0 to 15 do begin
    Rec[2+I]:=ToolType[I]+Drill[I]*16;
    Rec[18+2*I]:=Byte(OffX[I]); Rec[19+2*I]:=Byte(OffY[I])
  end;
  RecordOut($33);
  SetName(2,'(c) Kron'); SetName(10,'os'); RecordOut($34)
end;

function PinTool(Pin,X,Y: Integer): Integer;
var A,Net,I,J,K,Best,D: Integer; S: TTrace;
begin
  Net:=W[TagPos(Pin,PinTag)+2];
  A:=TrackOf(Net);
  if A<>0 then for I:=0 to W[A+2]-1 do begin
    DecodeSegment(A+3+I*3,S);
    if (S.X1<>S.X2) or (S.Y1<>S.Y2) or (S.Drill=0) or
       not Near(S.X1,S.Y1,X,Y,S.Radius) then Continue;
    Best:=MaxInt; K:=0;
    for J:=0 to 15 do begin
      D:=Abs(Outer[J]-2*S.Radius);
      if D<Best then begin K:=J; Best:=D end
    end;
    if S.Drill>15 then Limit;
    Exit(K or S.Drill shl 4)
  end;
  Text('Нет метализации под пин '); Field(NodeName(W[Obj[Pin]+3]));
  Text(' '); Number(W[Obj[Pin]+1]+1); NL; BIO.CopyOp(cmStop,1,nil);
  Result:=0
end;

procedure OutputPin(Id: Integer);
var X,Y,Ext,Chip,N: Integer;
begin
  PinLocation(Id,X,Y,Ext,Chip);
  Rec[2]:=PinTool(Id,X,Y);
  Rec[3]:=3; Rec[5]:=255;
  if W[Ext+6]=0 then Rec[4]:=1 else Rec[4]:=TrackTool(W[Ext+6]);
  Put16(6,X); Put16(8,Y);
  SetName(10,NodeName(W[Obj[Id]+3]));
  N:=W[Obj[Id]+1];
  if Cardinal(N)>=255 then Limit;
  Rec[18]:=N+1;
  RecordOut($24)
end;

function AtPin(Net: Integer; const S: TTrace): Boolean;
var I,A,Ext,Chip,X,Y: Integer;
begin
  if (S.X1<>S.X2) or (S.Y1<>S.Y2) then Exit(False);
  A:=Obj[Net]+1;
  for I:=0 to W[A]-1 do begin
    if ListItem(A,I)=-1 then Continue;
    PinLocation(ListItem(A,I),X,Y,Ext,Chip);
    if Near(X,Y,S.X1,S.Y1,S.Radius) then Exit(True)
  end;
  Result:=False
end;

procedure TraceOut(Id: Integer; var S: TTrace; var Layer: Integer);
var B,T: Integer;
begin
  if (S.X1<>S.X2) or (S.Y1<>S.Y2) or (S.Drill=0) then begin
    if (S.X1>S.X2) or ((S.X1=S.X2) and (S.Y1>S.Y2)) then begin
      T:=S.X1; S.X1:=S.X2; S.X2:=T;
      T:=S.Y1; S.Y1:=S.Y2; S.Y2:=T
    end;
    for B:=0 to 7 do if S.Layers and (1 shl B)<>0 then begin
      {$ifdef PED_CDS}
      Layer:=B;
      {$endif}
      Rec[2]:=TrackTool(S.Radius); Rec[3]:=Layer+S.Locked*128;
      if (S.X1=S.X2) or (S.Y1=S.Y2) then begin
        if S.X1=S.X2 then begin
          Put16(4,S.X1); Put16(6,S.Y1); Put16(8,S.Y2); RecordOut($22)
        end else begin
          Put16(4,S.Y1); Put16(6,S.X1); Put16(8,S.X2); RecordOut($21)
        end
      end else begin
        Put16(4,S.X1); Put16(6,S.Y1); Put16(8,S.X2); Put16(10,S.Y2);
        RecordOut($27)
      end
    end;
    {$ifndef PED_CDS}
    Layer:=31
    {$endif}
  end;
  if (S.Drill>0) and not AtPin(Id,S) then begin
    Rec[2]:=S.Layers; Rec[3]:=ViaTool(S)+S.Locked*128;
    Put16(4,S.X1); Put16(6,S.Y1);
    RecordOut($23)
  end
end;

procedure GPHRecords;
var I,J,T,A,Id,X,N,B,Slot,Net,Pnt,FreeId,Layer: Integer; S: TTrace;
begin

  Layer:=0;
  WriteHeaders;
  FreeId:=-1;
  for I:=0 to W[Board+1]-1 do begin
    Id:=RootItem(I);
    if (Id>=0) and (ModelTag(Id)=SignalTag) and MatchesName(NodeName(Id),'..free..') then FreeId:=Id
  end;
  for I:=0 to W[Board+1]-1 do begin
    Id:=RootItem(I);
    if (Id=-1) or (ModelTag(Id)<>ChipTag) then Continue;
    B:=Obj[Id]; T:=TagPos(W[B+1],TypeTag);
    SetName(2,NodeName(Id)); SetName(10,NodeName(W[B+1]));
    Rec[18]:=W[B+6]; Put16(20,W[B+4]); Put16(22,W[B+5]);
    Put16(24,W[T+5]); Put16(26,W[T+6]);
    RecordOut($04);
    for J:=0 to W[T+3]-1 do begin
      Pnt:=ListItem(T+3,J);
      if Pnt=-1 then Continue;
      N:=W[TagPos(Pnt,PadTag)+2];
      if (N<W[B+2]) and (N>=0) and (ListItem(B+2,N)<>-1) then Continue;
      if FreeId=-1 then Bad;
      Text('create free pin in chip '); Field(NodeName(Id)); NL;
      Pnt:=AddNode(PinTag,nil); W[Obj[Pnt]+1]:=N;
      W[Obj[Pnt]+2]:=FreeId; W[Obj[Pnt]+3]:=Id;
      SetItem(B+2,N,Pnt)
    end;
    for J:=0 to W[B+2]-1 do begin
      Pnt:=ListItem(B+2,J);
      if Pnt=-1 then Continue;
      Net:=W[TagPos(Pnt,PinTag)+2];
      if (Net=-1) or (Net=FreeId) then OutputPin(Pnt)
    end
  end;
  for I:=0 to W[Board+1]-1 do begin
    Id:=RootItem(I);
    if (Id=-1) or (ModelTag(Id)<>SignalTag) or (Id=FreeId) then Continue;
    A:=Obj[Id]; SetName(4,NodeName(Id)); RecordOut($20);
    for J:=0 to W[A+1]-1 do begin
      Slot:=ListItem(A+1,J);
      if Slot<>-1 then OutputPin(Slot)
    end;
    X:=TrackOf(Id);
    if X=0 then Continue;
    for J:=0 to W[X+2]-1 do begin
      DecodeSegment(X+3+J*3,S); TraceOut(Id,S,Layer)
    end
  end;
  EmitWord(0); EmitWord(0)
end;

procedure ExportGPH;
begin
  Layers:=PromptNumber('Количество слоев: ',1,7);
  if not Flag('t') then CollectTech;
  PathOf(Stem,'.gph',Path);
  BeginFile(@Path,-1); GPHRecords;
  BeginFile(@Path,ByteCount); GPHRecords;
  EndFile
end;
