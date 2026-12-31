{ Legacy chain writes direct chip-to-signal links in the pin arrays.
  Rebuild the inverse pin count after each edit before publishing. }
procedure BoardName;
var I: Integer; Short: TIdent;
begin
  {$ifdef PCB_EXTENSION}
  I:=0;
  while (I<15) and (Stem[I]>#32) and (Stem[I]<>'.') do begin
    Short[I]:=Stem[I]; Inc(I)
  end;
  Short[I]:=#0;
  PathOf(@Short,'.pcb',Path)
  {$else}
  PathOf(Stem,'',Path)
  {$endif}
end;

procedure BlankBoard(Name: PAnsiChar);
var I: Integer;
begin
  Used:=14;
  for I:=0 to Used-1 do P[I]:=0;
  P[0]:=PCBHeader; LabelCopy(PCBName(1),Name);
  P[8]:=PCBTypes; P[10]:=PCBNets; P[12]:=PCBChips;
  PCBIndex
end;

procedure LoadBoard;
begin
  BoardName;
  PCBLoad(@Path)
end;

procedure SaveBoard;
begin
  BoardName;
  PCBSave(@Path)
end;

procedure SetDimensions(X,Y: Integer);
begin
  P[5]:=X; P[6]:=Y
end;

procedure SetLocation(Id,X,Y,Rotation,Cost: Integer);
begin
  if X>=0 then P[Id+6]:=X;
  if Y>=0 then P[Id+7]:=Y;
  if Rotation>=0 then P[Id+8]:=Rotation
end;

function NetNumber: Integer;
var I: Integer;
begin
  Result:=0;
  for I:=0 to NetCount-1 do if P[Nets[I]+5]>=Result then begin
    if P[Nets[I]+5]=High(Integer) then Limit;
    Result:=P[Nets[I]+5]+1
  end
end;

function MakeNet(Name: PAnsiChar): Integer;
var Id: Integer;
begin
  if NetCount=Length(Nets) then Limit;
  Id:=NetNumber;
  Result:=ChipBase;
  Gap(ChipBase,0,9); Inc(ChipBase,9);
  LabelCopy(PCBName(Result),Name);
  P[Result+5]:=Id;
  Nets[NetCount]:=Result; Inc(NetCount); P[NetBase+1]:=NetCount
end;

function FindNet(Name: PAnsiChar): Integer;
var I: Integer;
begin
  for I:=0 to NetCount-1 do if SameName(PCBName(Nets[I]),Name) then Exit(Nets[I]);
  Result:=MakeNet(Name);
  for I:=0 to ChipCount-1 do Inc(Chips[I],9);
  Text(' ***  Created new signal: '); Field(Name); NL;
  Header:=False
end;

procedure ConnectPin(Id,PinNo,Net: Integer);
var C,N,Old: Integer;
begin
  C:=Chips[Id];
  if Cardinal(PinNo)>=Cardinal(P[C+9]) then ChainError('Illegal pin no.');
  Old:=PCBNet(P[C+10+PinNo]);
  if Old=Net then Exit;
  P[C+10+PinNo]:=P[Net+5];
  Inc(P[Net+6]);
  if P[Old+6]<=0 then Bad;
  Dec(P[Old+6]);
  if (P[Old+6]=0) and SameName(PCBName(Old),'.....') then begin
    N:=9+3*P[Old+8];
    Gap(Old,N,0); Dec(P[NetBase+1]);
    PCBIndex
  end
end;

function ImportType(Name: PAnsiChar): Integer;
var Buf: array[0..7167] of Integer;
    N,I,J,A,K,EndType,TypeId,Count: Integer;
    FileName: TBoardPath;
begin
  Text('Chip type '); Field(Name);
  InputLine(' not found in model, enter file name: ',FileName); NL;
  if FileName[0]=#0 then PathOf(Name,'',FileName);
  N:=ReadWords(@FileName,@Buf,Length(Buf));
  if (N<10) or (Buf[0]<>PCBHeader) or (Buf[8]<>PCBTypes) or
     (Cardinal(Buf[9])>MaxPCBTypes) then Bad;
  A:=10;
  for I:=0 to Buf[9]-1 do begin
    if A>N-11 then Bad;
    Count:=Buf[A+10];
    if (Cardinal(Count)>256) or (Buf[A]<>10+Count*5) then Bad;
    EndType:=A+11;
    for J:=0 to Count-1 do begin
      if EndType>N-4 then Bad;
      K:=Buf[EndType+3];
      if Cardinal(K)>Cardinal((N-EndType-4) div 3) then Bad;
      Inc(EndType,4+K*3)
    end;
    if SameName(PAnsiChar(@Buf[A+1]),Name) then begin
      if TypeCount>=Length(Types) then Limit;
      TypeId:=1;
      for J:=0 to TypeCount-1 do if P[Types[J]+5]>=TypeId then begin
        if P[Types[J]+5]=High(Integer) then Limit;
        TypeId:=P[Types[J]+5]+1
      end;
      Result:=NetBase;
      Gap(NetBase,0,EndType-A);
      for K:=A to EndType-1 do P[Result+K-A]:=Buf[K];
      P[Result+5]:=TypeId; Inc(P[9]);
      PCBIndex;
      Exit
    end;
    A:=EndType
  end;
  ChainError('Chip type not found.');
  Result:=0
end;

function FindChip(Name,Kind: PAnsiChar): Integer;
var I,T,C,Start,N: Integer;
begin
  for I:=0 to ChipCount-1 do if SameName(PCBName(Chips[I]+1),Name) then Exit(I);
  if Kind^=#0 then ChainError('Chip type must be defined.');
  T:=-1;
  for I:=0 to TypeCount-1 do
    if SameName(PCBName(Types[I]+1),Kind) then T:=Types[I];
  if T<0 then T:=ImportType(Kind);
  if ChipCount>=Length(Chips) then Limit;
  N:=P[T+10]; Start:=NetCount;
  for I:=0 to N-1 do MakeNet('.....');
  for I:=0 to ChipCount-1 do Inc(Chips[I],N*9);
  C:=Used; Gap(Used,0,10+N);
  P[C]:=9+3*N; LabelCopy(PCBName(C+1),Name);
  P[C+5]:=P[T+5]; P[C+9]:=N;
  for I:=0 to N-1 do begin
    P[C+10+I]:=P[Nets[Start+I]+5];
    P[Nets[Start+I]+6]:=1
  end;
  Result:=ChipCount; Chips[Result]:=C; Inc(ChipCount); P[ChipBase+1]:=ChipCount;
  Text(' ***  Created new chip: '); Field(Name); NL;
  Header:=False
end;

procedure ShowBoard;
var I,J,T,C,Net: Integer;
begin
  for I:=0 to ChipCount-1 do begin
    C:=Chips[I];
    Field(PCBName(C+1),15);
    T:=PCBType(P[C+5]);
    Text(' - '); Field(PCBName(T+1),15,True);
    Text(' : '); Digits(P[C+6]); Text(' '); Digits(P[C+7]); Text(' ');
    Digits(P[C+8]); Text(' = 0'#10);
    for J:=0 to P[C+9]-1 do begin
      if (J>0) and (J and 3=0) then NL;
      Net:=PCBNet(P[C+10+J]);
      Digits(J+1,3); Text('-'); Field(PCBName(Net),15,True)
    end;
    if P[C+9]>0 then NL;
    Text(';'#10)
  end;
  Text('$'#10)
end;

procedure ShowNets;
var I,J,K,N,C,Column: Integer;
begin
  for I:=0 to NetCount-1 do begin
    N:=Nets[I]; Field(PCBName(N)); NL;
    Column:=0;
    for J:=0 to ChipCount-1 do begin
      C:=Chips[J];
      for K:=0 to P[C+9]-1 do begin
        if P[C+10+K]<>P[N+5] then Continue;
        if Column=3 then begin NL; Column:=0 end;
        if Column=0 then Text('        ');
        Digits(K+1,4); Text(' '); Field(PCBName(C+1),14,True);
        Inc(Column)
      end
    end;
    if Column>0 then NL;
    Text('--------------------------------------------------------------------'#10)
  end
end;
