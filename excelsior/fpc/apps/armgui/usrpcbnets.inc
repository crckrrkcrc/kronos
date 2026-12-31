{ Connection editor for ModelIO boards. }
var Root: Integer;
{$I usrpcbnodes.inc}
procedure BlankBoard(Name: PAnsiChar);
begin
  Nodes:=0; UsedWords:=0;
  AddNode(TypeTag,Name);
  Root:=Obj[0]
end;

procedure LoadBoard;
begin
  Nodes:=0; UsedWords:=0;
  PathOf(Stem,'.mdl',Path);
  LoadModel(@Path,22);
  Root:=Obj[0]
end;

procedure SaveBoard;
begin
  PathOf(Stem,'.mdl',Path);
  WriteModel(@Path,False)
end;

function FindByName(Tag: Integer; Name: PAnsiChar): Integer;
var I,Id: Integer;
begin
  Result:=-1;
  for I:=0 to W[Root+1]-1 do begin
    Id:=ListItem(Root+1,I);
    if (Id<>-1) and (ModelTag(Id)=Tag) and SameName(Name,NodeName(Id)) then begin
      if Result>=0 then Bad;
      Result:=Id
    end
  end
end;

function FindNet(Name: PAnsiChar): Integer;
begin
  Result:=FindByName(SignalTag,Name);
  if Result>=0 then Exit;
  Result:=AddNode(SignalTag,Name);
  AddItem(Root+1,Result);
  Text(' ***  Created new signal: '); Field(Name); NL;
  Header:=False
end;

procedure ConnectPin(Id,PinNo,Net: Integer);
var A,Pin,Sig,Previous: Integer;
begin
  A:=ObjectOf(Id,ChipTag);
  if PinNo<W[A+2] then Pin:=ListItem(A+2,PinNo) else Pin:=-1;
  if Pin=-1 then begin
    Pin:=AddNode(PinTag,nil);
    W[Obj[Pin]+1]:=PinNo; W[Obj[Pin]+3]:=Id;
    SetItem(A+2,PinNo,Pin); AddItem(Root+1,Pin)
  end;
  A:=ObjectOf(Pin,PinTag);
  if (W[A+1]<>PinNo) or (W[A+3]<>Id) then Bad;
  Previous:=W[A+2];
  if Previous=Net then Exit;
  if Previous<>-1 then DropItem(ObjectOf(Previous,SignalTag)+1,Pin);
  Sig:=ObjectOf(Net,SignalTag);
  AddItem(Sig+1,Pin); W[A+2]:=Net
end;

function FindChip(Name,Kind: PAnsiChar): Integer;
var T,Pos,Pin,Id,I: Integer;
    LibraryName: TBoardPath;
begin
  Id:=FindByName(ChipTag,Name);
  if (Id>=0) and (Kind^=#0) then Exit(Id);
  T:=FindByName(TypeTag,Kind);
  if (T<0) and (Kind^<>#0) then begin
    Text('Chip type '); Field(Kind);
    InputLine(' not found in model, enter file name: ',LibraryName); NL;
    if LibraryName[0]=#0 then PathOf(Kind,'.mdl',LibraryName)
    else begin
      Pos:=0; while LibraryName[Pos]<>#0 do Inc(Pos);
      if (Pos<4) or not Matches(@LibraryName[Pos-4],'.mdl') then begin
        if Pos>High(LibraryName)-4 then Limit;
        LibraryName[Pos]:='.'; LibraryName[Pos+1]:='m'; LibraryName[Pos+2]:='d';
        LibraryName[Pos+3]:='l'; LibraryName[Pos+4]:=#0
      end
    end;
    T:=LoadModel(@LibraryName,22);
    AddItem(Root+1,T); Header:=False
  end;
  if Id>=0 then begin W[Obj[Id]+1]:=T; Exit(Id) end;
  Id:=AddNode(ChipTag,Name); W[Obj[Id]+1]:=T;
  AddItem(Root+1,Id);
  if T>=0 then begin
    Pos:=ObjectOf(T,TypeTag);
    for I:=0 to W[Pos+3]-1 do begin
      Pin:=ListItem(Pos+3,I);
      if Pin=-1 then Continue;
      Pin:=ObjectOf(Pin,PadTag);
      ConnectPin(Id,W[Pin+2],FindNet('..free..'))
    end
  end;
  Text(' ***  Created new chip: '); Field(Name); NL;
  Header:=False;
  Result:=Id
end;

procedure SetDimensions(X,Y: Integer);
begin
  W[Root+5]:=X; W[Root+6]:=Y
end;

procedure SetLocation(Id,X,Y,Rotation,Cost: Integer);
var A: Integer;
begin
  A:=ObjectOf(Id,ChipTag);
  if X>=0 then W[A+4]:=X;
  if Y>=0 then W[A+5]:=Y;
  W[A+6]:=Rotation;
  if Cost>=0 then W[A+10]:=Cost
end;

function Microns(N: Integer): Integer;
begin
  if (N< -85899) or (N>85899) then Bad;
  Result:=N*25000 div 960
end;

procedure ShowBoard;
var I,J,T,A,Pin,Column,Item: Integer;
begin
  Text(': '); Digits(Microns(W[Root+5])); Text(' '); Digits(Microns(W[Root+6])); NL;
  for I:=0 to W[Root+1]-1 do begin
    Item:=ListItem(Root+1,I);
    if (Item=-1) or (ModelTag(Item)<>ChipTag) then Continue;
    A:=Obj[Item];
    Field(NodeName(Item),15);
    T:=W[A+1];
    if T<>-1 then begin
      ObjectOf(T,TypeTag);
      Text(' - '); Field(NodeName(T),15,True)
    end;
    Text(' : '); Digits(Microns(W[A+4])); Text(' '); Digits(Microns(W[A+5]));
    Text(' '); Digits(W[A+6]); Text(' = '); Digits(W[A+10]); NL;
    Column:=0;
    for J:=0 to W[A+2]-1 do begin
      Pin:=ListItem(A+2,J);
      if Pin=-1 then Continue;
      Pin:=ObjectOf(Pin,PinTag);
      if W[Pin+2]=-1 then Continue;
      if Column=4 then begin NL; Column:=0 end;
      Digits(W[Pin+1]+1,3); Text('-');
      ObjectOf(W[Pin+2],SignalTag);
      Field(NodeName(W[Pin+2]),15,True); Inc(Column)
    end;
    if Column>0 then NL;
    Text(';'#10)
  end;
  Text('$'#10)
end;

procedure ShowNets;
var I,J,Id,S,Pin,Column: Integer;
begin
  for I:=0 to W[Root+1]-1 do begin
    Id:=ListItem(Root+1,I);
    if (Id=-1) or (ModelTag(Id)<>SignalTag) then Continue;
    S:=Obj[Id]; Field(NodeName(Id),16,True); Text(' ');
    Column:=0;
    for J:=0 to W[S+1]-1 do begin
      Pin:=ListItem(S+1,J);
      if Pin=-1 then Continue;
      Pin:=ObjectOf(Pin,PinTag);
      if W[Pin+3]=-1 then Continue;
      if Column=4 then begin NL; Text('                 '); Column:=0 end;
      Digits(W[Pin+1]+1,3); Text(' ');
      ObjectOf(W[Pin+3],ChipTag);
      Field(NodeName(W[Pin+3]),8,True); Inc(Column)
    end;
    NL
  end
end;
