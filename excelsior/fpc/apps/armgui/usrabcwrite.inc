  { arEntry carries the original bytes. Recover the stamps in the same
    in-order walk. Skip deleted nodes and cap both depth and visit count. }
  procedure Stamps(FileName: PAnsiChar; Expected: Integer; Input: Boolean);
  var
      Page: array[0..4095] of Integer;
      Base,Limit,Size,Stack,Visits,Node,At: Integer;

    function Field(P: Integer): Integer;
    begin
      if Cardinal(P)>=Cardinal(Size) then BadData;
      if (P<Base) or (P>=Limit) then begin
        Base:=P and not High(Page);
        Limit:=Size;
        if Limit-Base>Length(Page) then Limit:=Base+Length(Page);
        ReadAt(FileName,Base*4,@Page,(Limit-Base)*4)
      end;
      Result:=Page[P-Base]
    end;

  begin
    Size:=FileSize(FileName) shr 2;
    Base:=0; Limit:=0; Stack:=0; Visits:=0; Node:=0; At:=0;
    if Cardinal(Expected)>Length(Map) then BadData;
    if Size=0 then begin
      if Expected<>0 then BadData;
      Exit
    end;
    repeat
      if (Cardinal(Node)>Cardinal(Size-7)) or (Size<7) or
         (Stack=Length(Map)) or (Visits>=Size) then BadData;
      Map[Stack].Offset:=Node; Inc(Stack); Inc(Visits);
      Node:=Field(Node);
      if Node<>0 then Continue;
      repeat
        Dec(Stack); Node:=Map[Stack].Offset;
        if Field(Node+5)<>0 then begin
          if At>=Expected then BadData;
          if Input then SourceTimes[At]:=Field(Node+6)
          else Map[At].Stamp:=Field(Node+6);
          Inc(At)
        end;
        Node:=Field(Node+1)
      until (Node<>0) or (Stack=0)
    until Node=0;
    if At<>Expected then BadData
  end;

  procedure Save;
  var Buffer: array[0..16383] of Byte;
      Position,Used,EntryCost,FileBytes: Integer;
      Deleting: Boolean;
      I: Integer;

    procedure Drain;
    begin
      WriteBlock(@Buffer,Used,Path); Used:=0
    end;

    procedure Bytes(Data: PByte; N: Integer);
    begin
      if Used+N>Length(Buffer) then Drain;
      while N>0 do begin Buffer[Used]:=Data^; Inc(Data); Inc(Used); Dec(N) end
    end;

    function Words(Value: PAnsiChar): Integer;
    begin
      Result:=(LengthOf(Value) shr 2)+1
    end;

    { Only the local, balanced layout is recursive. Child links are word
      offsets, with zero used exclusively for missing children. }
    function Layout(L,H: Integer): Integer;
    var Mid: Integer;
    begin
      if L>H then Exit(0);
      Mid:=(L+H) shr 1;
      if not Deleting then Fetch(Mid,Item);
      if not Deleting then Inc(EntryCost,DictionaryEntryCost(LengthOf(@Item.Key),LengthOf(@Item.Value)));
      Result:=Position;
      Map[Mid].Offset:=Position;
      Inc(Position,7+Words(@Item.Key)+Words(@Item.Value));
      Layout(L,Mid-1);
      Layout(Mid+1,H)
    end;

    procedure StringData(S: PAnsiChar);
    var N: Integer;
        Zero: Integer;
    begin
      Zero:=0; N:=LengthOf(S);
      Bytes(PByte(S),N); Bytes(@Zero,4-(N and 3))
    end;

    procedure Emit(L,H: Integer);
    var Mid: Integer;
        Node: TNode;
    begin
      if L>H then Exit;
      Mid:=(L+H) shr 1;
      if not Deleting then Fetch(Mid,Item);
      Node.Left:=0; Node.Right:=0;
      if L<Mid then Node.Left:=Map[(L+Mid-1) shr 1].Offset;
      if H>Mid then Node.Right:=Map[(Mid+1+H) shr 1].Offset;
      Node.KeyAt:=Map[Mid].Offset+7;
      Node.KeyWords:=Words(@Item.Key);
      Node.TextAt:=Node.KeyAt+Node.KeyWords;
      if Deleting then Node.TextWords:=0 else Node.TextWords:=Words(@Item.Value);
      Node.Stamp:=Map[Mid].Stamp;
      Bytes(@Node,SizeOf(Node)); StringData(@Item.Key); StringData(@Item.Value);
      Emit(L,Mid-1);
      Emit(Mid+1,H)
    end;

  begin
    if not Dirty then Exit;
    { dicFile.remove leaves a tombstone at the root of an otherwise empty
      dictionary. Preserve its original strings and modification time. }
    Deleting:=Count=0;
    if Deleting then begin
      for I:=0 to High(Item.Key) do begin
        Item.Key[I]:=Removed.Key[I]; Item.Value[I]:=Removed.Value[I]
      end;
      Map[0].Stamp:=RemovedTime;
      Count:=1
    end;
    Position:=0; Used:=0; EntryCost:=0;
    Layout(0,Count-1);
    FileBytes:=(Position*4+4095) and not 4095;
    if DictionaryIndexCost(FileBytes)+EntryCost>DictionaryBudget then
      StdIO.Fail('dictionary too large',Path);
    CheckIO(Stream(lgCreate,0,PAnsiChar('')),Path);
    CheckIO(Stream(lgReserve,FileBytes),Path);
    Emit(0,Count-1);
    Position:=Position*4;
    while Position and 4095<>0 do begin
      if Used=Length(Buffer) then Drain;
      Buffer[Used]:=0; Inc(Used); Inc(Position)
    end;
    Drain;
    if Deleting then Count:=0;
    CheckIO(Stream(lgPublish,0,PAnsiChar(Path)),Path);
    Dirty:=False
  end;
