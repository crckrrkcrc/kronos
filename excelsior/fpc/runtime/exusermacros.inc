procedure Run61(var PC: Integer; const D: TDirectContext);
const
  Allocated = 1000;
  Released = 1001;
  ContinueGet = 1002;
  GuestNil = $7FFFFF80;
  Header = 2;
  MaxDepth = 33;
type
  { The MX image already reserves 1712 extra words after global 16.
    Keep the tables and the playback stack local to this task. }
  TState = record
    Banks: array[0..767] of Integer;
    Frames: array[0..MaxDepth-1] of record
      Block,Offset: Integer;
    end;
    Depth,Count: Integer;  { negative Count means recording is off }
    Sequence: array[0..254] of Byte;
  end;
  TRequest = record
    Block,Index,Dest,Size: Integer;
  end;
const
  StateWords = (SizeOf(TState)+3) div 4;
  RequestWords = SizeOf(TRequest) div 4;
var
  State: ^TState;
  Request: ^TRequest;
  N,I,Top,Index,Dest,SizeAddr,Size,Base,Count: Integer;
  Pending: Boolean;

  function Cell(Bank: Integer): Integer;
  var Key: Integer;
  begin
    Key := D.Argument();
    if (Key<0) or (Key>255) then D.Trap(2);
    Result := Bank*256+Key;
  end;

  function Words(Bytes: Integer): Integer;
  begin
    if (Bytes<=0) or (Bytes>D.Limit*4) then D.Trap(2);
    Result := Header+2*((Bytes+3) div 4);
  end;

  function LengthOf(Block: Integer): Integer;
  begin
    if Block=GuestNil then Exit(0);
    if (Block<=0) or (Block>D.Limit-Header) then D.Trap(2);
    Result := D.MX[Block+1];
    if (Block>D.Limit-Words(Result)) or (D.MX[Block]<=0) or
       (D.MX[Block]>MaxDepth+1) then D.Trap(2);
  end;

  procedure HeapCall(Entry,Space,Resume: Integer);
  begin
    D.ResultWord(Top);
    D.ResultWord(Space);
    PC := Resume;
    Pending := True;
    D.Invoke(2,Entry);
  end;

  { A bank and each playback frame hold one reference. Replacing a
    definition while it is playing must leave its old bytes available. }
  function Drop(Block,Resume: Integer): Boolean;
  var Len: Integer;
  begin
    Result := False;
    if Block=GuestNil then Exit;
    Len := LengthOf(Block);
    Dec(D.MX[Block]);
    if D.MX[Block]<>0 then Exit;
    if Top>=D.Limit then D.Trap(2);
    if D.Reserve(0)=Top then D.Reserve(1);
    D.MX[Top] := Block;
    HeapCall(2,Words(Len),Resume);
    Result := True;
  end;

  procedure Publish;
  var Previous: Integer;
  begin
    Previous := State^.Banks[Index];
    State^.Banks[Index] := Base;
    if Dest=0 then State^.Count := -1
    else if Base=GuestNil then D.WriteWord(Dest,GuestNil)
    else D.WriteWord(Dest,Base+Header);
    Drop(Previous,Released);
  end;

  procedure BeginDefinition;
  var I,Trim,Space: Integer;
  begin
    Size := D.Argument();
    if N<=6 then begin
      Trim := Size;
      Index := Cell(N-5);
      if (Count<0) or (Trim<0) then D.Trap(2);
      if Trim>=Count then Size := 0 else Size := Count-Trim;
      Dest := 0;
    end else begin
      Dest := D.Check(D.Argument());
      if Dest=0 then D.Trap(2);
      Index := Cell(N-11);
    end;
    if Size<=0 then begin
      Base := GuestNil;
      Publish;
      Exit;
    end;
    { Keep a private copy across Heap collection callbacks. }
    Space := RequestWords;
    if Dest=0 then Inc(Space,(Size+3) div 4);
    if (Words(Size)>D.Limit) or (Top>D.Limit-Space) or
       (D.Reserve(Space)<>Top) then D.Trap(2);
    Request := @D.MX[Top];
    Request^.Block := GuestNil;
    Request^.Index := Index;
    Request^.Dest := Dest;
    Request^.Size := Size;
    if Dest=0 then
      for I := 0 to Size-1 do PByte(@D.MX[Top+RequestWords])[I] := State^.Sequence[I];
    HeapCall(4,Words(Size),Allocated);
  end;

  procedure FinishDefinition;
  var I,Space,EndPos: Integer;
  begin
    EndPos := D.Reserve(0);
    if (EndPos<Top+RequestWords) or (EndPos>D.Limit) then D.Trap(2);
    Request := @D.MX[Top];
    Index := Request^.Index;
    Dest := Request^.Dest;
    Size := Request^.Size;
    Base := Request^.Block;
    if (Index<0) or (Index>High(State^.Banks)) then D.Trap(2);
    Space := RequestWords;
    if Dest=0 then begin
      if (Size<=0) or (Size>255) then D.Trap(2);
      Inc(Space,(Size+3) div 4);
    end else D.Check(Dest);
    if EndPos<>Top+Space then D.Trap(2);
    if Base=GuestNil then D.TrapValue(0,128);
    if (Base<=0) or (Base>D.Limit-Words(Size)) or
       ((Base<EndPos) and (Base>D.Frame-Words(Size))) then D.Trap(2);
    D.MX[Base] := 1;
    D.MX[Base+1] := Size;
    for I := 0 to Words(Size)-Header-1 do D.MX[Base+Header+I] := 0;
    if Dest=0 then
      for I := 0 to Size-1 do PByte(@D.MX[Base+Header])[I] := PByte(@D.MX[Top+RequestWords])[I];
    Publish;
  end;

  procedure Play(Bank: Integer);
  var Slot,Previous,J,Payload: Integer;
  begin
    Base := State^.Banks[Cell(Bank)];
    if Base<>GuestNil then begin
      { Refresh the shared playback image only at Play. The address
        returned by NewMacro refers to the first, writable copy. }
      Payload := (LengthOf(Base)+3) div 4;
      for J := 0 to Payload-1 do
        D.MX[Base+Header+Payload+J] := D.MX[Base+Header+J];
      if (State^.Depth=MaxDepth) and (State^.Frames[MaxDepth-1].Block=Base) then begin
        State^.Frames[MaxDepth-1].Offset := 0;
        Exit;
      end;
      if D.MX[Base]>MaxDepth then D.Trap(2);
      Inc(D.MX[Base]);
    end;
    Previous := GuestNil;
    if State^.Depth<MaxDepth then Inc(State^.Depth)
    else Previous := State^.Frames[MaxDepth-1].Block;
    Slot := State^.Depth-1;
    State^.Frames[Slot].Block := Base;
    State^.Frames[Slot].Offset := 0;
    Drop(Previous,Released);
  end;

  procedure ReadMacro(Peek: Boolean);
  var Slot,Offset: Integer;
  begin
    while State^.Depth>0 do begin
      Slot := State^.Depth-1;
      Base := State^.Frames[Slot].Block;
      Offset := State^.Frames[Slot].Offset;
      Size := LengthOf(Base);
      if (Offset<0) or (Offset>Size) then D.Trap(2);
      if Offset<Size then begin
        D.ResultWord(PByte(@D.MX[Base+Header+(Size+3) div 4])[Offset]);
        if not Peek then Inc(State^.Frames[Slot].Offset);
        Exit;
      end;
      if Peek then Break;
      Dec(State^.Depth);
      if Drop(Base,ContinueGet) then Exit;
    end;
    D.ResultWord(0);
  end;

begin
  I := D.Global(16)+1;
  if (I<=0) or (I>D.Limit-StateWords) then D.Trap(2);
  State := @D.MX[I];
  if PC=MacroEntry[0] then begin
    for I := 0 to High(State^.Banks) do State^.Banks[I] := GuestNil;
    State^.Count := -1;
    State^.Depth := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  if (D.Frame<=0) or (D.Frame>D.Limit-4) then D.Trap(2);
  Top := D.Frame+4;
  Count := State^.Count;
  if (Count< -1) or (Count>255) or (State^.Depth<0) or
     (State^.Depth>MaxDepth) then D.Trap(2);
  Pending := False;
  if PC=Released then begin
    D.ReturnFrame();
    Exit;
  end;
  if PC=Allocated then begin
    FinishDefinition;
    if not Pending then D.ReturnFrame();
    Exit;
  end;
  N := 1;
  while (N<=16) and (MacroEntry[N]<>PC) do Inc(N);
  if PC=ContinueGet then ReadMacro(False)
  else case N of
    1: begin
      if Count>=0 then D.Trap(2);
      State^.Count := 0;
    end;
    2: begin
      I := D.Argument();
      if (Count>=0) and (Count<255) and (State^.Depth=0) then begin
        State^.Sequence[Count] := Byte(I);
        Inc(State^.Count);
      end;
    end;
    3: D.ResultWord(Ord(Count>=0));
    4: D.ResultWord(Ord(State^.Depth<>0));
    5,6,11..13: BeginDefinition;
    7,8: begin
      if State^.Depth=0 then D.TrapValue(0,72);
      ReadMacro(N=8);
    end;
    9: Play(1);
    10: Play(0);
    14..16: begin
      SizeAddr := D.Check(D.Argument());
      Dest := D.Check(D.Argument());
      Index := Cell(N-14);
      Base := State^.Banks[Index];
      Size := LengthOf(Base);
      if Size=0 then D.WriteWord(Dest,GuestNil)
      else D.WriteWord(Dest,Base+Header);
      D.WriteWord(SizeAddr,Size);
    end;
  else D.Trap(1) end;
  if not Pending then D.ReturnFrame();
end;
