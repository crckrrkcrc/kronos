  procedure InstallReaction(R: Integer);
  var Index: Integer;
  begin
    Index:=High(Reactions);
    R:=Addr(R); Addr(Int64(R)+10);
    if Index>=1023 then Trap('reaction stack overflow');
    if Index<0 then Mem[R]:=GuestNil else Mem[R]:=Reactions[Index].Address;
    SetLength(Reactions,Index+2);
    with Reactions[Index+1] do begin
      Address:=R; ModuleID:=Current; Frame:=L; Top:=S; Resume:=PC; SavedMask:=Mask; SavedDepth:=CallbackDepth;
      SetLength(Values,SP);
      if SP>0 then System.Move(Stack[0],Values[0],SP*4)
    end;
    Push(0)
  end;

  procedure RemoveReaction(R: Integer);
  var Index: Integer;
  begin
    Index:=High(Reactions);
    if Index<0 then Trap('unhandled model exception');
    if Reactions[Index].Address<>R then Trap('reaction order');
    SetLength(Reactions,Index)
  end;

  procedure RaiseReaction(Reason: Integer);
  var Index: Integer;
  begin
    Index:=High(Reactions);
    if Index<0 then Trap('unhandled model exception');
    with Reactions[Index] do begin
      if (Top>S) or (Top<Floor) then Trap('expired reaction');
      SwitchTo(ModuleID); L:=Frame; S:=Top; PC:=Resume; Mask:=SavedMask; CallbackDepth:=SavedDepth;
      SP:=Length(Values);
      if SP>0 then System.Move(Values[0],Stack[0],SP*4);
    end;
    Push(Reason);
    SetLength(Reactions,Index)
  end;
