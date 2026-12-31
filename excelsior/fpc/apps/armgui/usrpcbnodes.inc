{ Mutable ModelIO lists retain NIL slots. Repeated insertions grow in
  16-slot blocks so Lget continues to work for sparse pin numbering. }


function AddNode(Tag: Integer; Name: PAnsiChar): Integer;
var A,N,I: Integer;
begin
  if Nodes=Length(Obj) then Limit;
  Result:=Nodes; Inc(Nodes);
  if Tag=PinTag then N:=5 else N:=15;
  A:=ReserveWords(N); Obj[Result]:=A;
  for I:=0 to N-1 do W[A+I]:=0;
  W[A]:=Result shl 8 or Tag;
  if Name<>nil then LabelCopy(NodeName(Result),Name);
  case Tag of
    TypeTag: begin
      W[A+2]:=ReserveWords(1); W[W[A+2]]:=0;
      W[A+4]:=W[A+2]
    end;
    ChipTag: begin
      W[A+1]:=-1; W[A+3]:=ReserveWords(1); W[W[A+3]]:=0
    end;
    SignalTag: begin
      W[A+2]:=ReserveWords(1); W[W[A+2]]:=0;
      W[A+3]:=-1; W[A+4]:=-1; W[A+5]:=-1
    end;
    PinTag: begin W[A+2]:=-1; W[A+3]:=-1 end
  end
end;

procedure SetItem(Offset,Index,Id: Integer);
var Size,Old,NewSize,J,Entries: Integer;
begin
  if Cardinal(Index)>=65536 then Bad;
  Size:=W[Offset]; Old:=W[Offset+1];
  if Index>=Size then begin
    NewSize:=(Index+16) and not 15;
    Entries:=ReserveWords(NewSize+1);
    W[Entries]:=NewSize;
    for J:=1 to Size do W[Entries+J]:=W[Old+J];
    for J:=Size+1 to NewSize do W[Entries+J]:=-1;
    W[Offset]:=NewSize; W[Offset+1]:=Entries
  end;
  W[W[Offset+1]+1+Index]:=Id
end;

procedure AddItem(Offs,Id: Integer);
var J: Integer;
begin
  J:=0;
  while (J<W[Offs]) and (ListItem(Offs,J)>=0) do Inc(J);
  SetItem(Offs,J,Id)
end;

procedure DropItem(Offs,Id: Integer);
var J: Integer;
begin
  for J:=0 to W[Offs]-1 do if ListItem(Offs,J)=Id then SetItem(Offs,J,-1)
end;
