program UsrCnv;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, StdIO, tskArgs, BIO, UsrFileIO;

{$I usrpcbfile.inc}

procedure Run;
{$define ConvertPCB}
{$I usrpcbmodel.inc}
{$I usrpcb.inc}
var
  Stem: PAnsiChar;
  Path: TBoardPath;
  Root,I,J,Id,Place,Pos,Base: Integer;
  { Index of the first PCB word belonging to each converted object. }
  RecordAt: TNodeMap;

  function Space(N: Integer): Integer;
  var I: Integer;
  begin
    if (N<0) or (N>Length(P)-Used) then Limit;
    Result:=Used; Inc(Used,N);
    for I:=Result to Used-1 do P[I]:=0
  end;

  procedure Report(Prefix: PAnsiChar; A: Integer);
  begin
    Text(Prefix); Field(NodeName(A),15); Text(#13)
  end;

  procedure LabelAt(Offset,A: Integer);
  var I: Integer;
  begin
    { Labels in the archived files have arbitrary bytes after the NUL.
      Retain these when copying an existing object record. }
    for I:=0 to 3 do P[Offset+I]:=W[Obj[A]+11+I]
  end;

  procedure ConvertType(A: Integer);
  var B,PinCount,I,Pin,Offset: Integer;
  begin
    Report('typ: ',A);
    B:=ObjectOf(A,TypeTag);
    PinCount:=0;
    for I:=0 to W[B+3]-1 do begin
      Pin:=ListItem(B+3,I);
      if Pin=-1 then Continue;
      Offset:=ObjectOf(Pin,PadTag);
      if Cardinal(W[Offset+2])>=256 then Bad;
      if W[Offset+2]>=PinCount then PinCount:=W[Offset+2]+1
    end;
    Offset:=Space(11+4*PinCount);
    RecordAt[A]:=Offset;
    P[Offset]:=10+PinCount*5;
    LabelAt(Offset+1,A); P[Offset+5]:=A;
    P[Offset+6]:=W[B+5]; P[Offset+7]:=W[B+6]; P[Offset+10]:=PinCount;
    for I:=0 to W[B+3]-1 do begin
      Pin:=ListItem(B+3,I);
      if Pin=-1 then Continue;
      Pin:=Obj[Pin];
      Place:=Offset+11+4*W[Pin+2];
      P[Place]:=W[Pin+4]; P[Place+1]:=W[Pin+5]; P[Place+2]:=W[Pin+6]
    end;
    Inc(P[9])
  end;

  procedure ConvertChip(A: Integer);
  var B,T,C,N,J: Integer;
  begin
    Report('chp: ',A);
    B:=ObjectOf(A,ChipTag);
    T:=W[B+1];
    ObjectOf(T,TypeTag);
    if RecordAt[T]=0 then Bad;
    N:=P[RecordAt[T]+10];
    C:=Space(10+N);
    RecordAt[A]:=C;
    P[C]:=9+3*N;
    LabelAt(C+1,A); P[C+5]:=T;
    P[C+6]:=W[B+4]; P[C+7]:=W[B+5]; P[C+8]:=W[B+6];
    P[C+9]:=N;
    for J:=0 to N-1 do P[C+10+J]:=-1;
    Inc(P[ChipBase+1])
  end;

  procedure ConvertSignal(A: Integer);
  var B,C,S,Track,N,J,K,Pin: Integer;
  begin
    Report('sig: ',A);
    B:=ObjectOf(A,SignalTag);
    Track:=W[B+4]; N:=0;
    if Track>=0 then begin
      Track:=ObjectOf(Track,TrackTag);
      N:=W[Track+1]
    end;
    S:=Space(9+3*N);
    RecordAt[A]:=S;
    LabelAt(S,A);
    { Model.d power/fantom/fixed become pedModel.d fixed/fantom/power. }
    P[S+4]:=((W[B+6] and 1) shl 2) or (W[B+6] and 2) or ((W[B+6] and 4) shr 2);
    P[S+5]:=A; P[S+8]:=N;
    for J:=0 to N*3-1 do P[S+9+J]:=W[Track+3+J];
    for J:=0 to W[B+1]-1 do begin
      K:=ListItem(B+1,J);
      if K=-1 then Continue;
      Pin:=ObjectOf(K,PinTag);
      ObjectOf(W[Pin+3],ChipTag);
      C:=RecordAt[W[Pin+3]];
      if (C=0) or (Cardinal(W[Pin+1])>=Cardinal(P[C+9])) then Bad;
      P[C+10+W[Pin+1]]:=A
    end;
    Inc(P[NetBase+1])
  end;

begin
  if tskArgs.WordCount=0 then begin Text('usage: cnv model'); Exit end;
  Stem:=tskArgs.WordAt(0);
  Nodes:=0; UsedWords:=0;
  PathOf(Stem,'.mdl',Path);
  LoadModel(@Path,22); Root:=Obj[0];
  for I:=0 to Nodes-1 do RecordAt[I]:=0;
  Used:=0; Space(10); P[0]:=PCBHeader; LabelCopy(PCBName(1),Stem);
  P[5]:=W[Root+5]; P[6]:=W[Root+6]; P[7]:=3; P[8]:=PCBTypes;
  for I:=0 to W[Root+1]-1 do begin
    Id:=ListItem(Root+1,I);
    if (Id<>-1) and (ModelTag(Id)=TypeTag) then ConvertType(Id)
  end;
  { pedModel writes signals before chips, although cnv builds chips first.
    Keep the pin slots pending until all signals have been assigned. }
  ChipBase:=Space(2); P[ChipBase]:=PCBChips;
  for I:=0 to W[Root+1]-1 do begin
    Id:=ListItem(Root+1,I);
    if (Id<>-1) and (ModelTag(Id)=ChipTag) then ConvertChip(Id)
  end;
  NetBase:=Space(2); P[NetBase]:=PCBNets;
  for I:=0 to W[Root+1]-1 do begin
    Id:=ListItem(Root+1,I);
    if (Id<>-1) and (ModelTag(Id)=SignalTag) then ConvertSignal(Id)
  end;
  Base:=ChipBase+2;
  for I:=0 to P[ChipBase+1]-1 do begin
    for J:=0 to P[Base+9]-1 do begin
      Id:=P[Base+10+J];
      if Id=-1 then begin
        Id:=-Used;
        Pos:=Space(9); LabelCopy(PCBName(Pos),'.....'); P[Pos+5]:=Id;
        Inc(P[NetBase+1]); P[Base+10+J]:=Id
      end else Pos:=RecordAt[Id];
      Inc(P[Pos+6])
    end;
    Inc(Base,10+P[Base+9])
  end;
  RotatePCB(ChipBase,NetBase,Used);
  PathOf(Stem,'.pcb',Path);
  PCBSave(@Path)
end;

begin
  Run
end.
