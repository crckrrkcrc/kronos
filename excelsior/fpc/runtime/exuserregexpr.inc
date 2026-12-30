procedure Run64(var PC: Integer; const D: TDirectContext);
const
  Allocated = 1000;
  Released = 1001;
  GuestNil = $7FFFFF80;
  NoMemory = $80;
  BadParam = $84;
  MaxString = 1048576;
  MaxDepth = 64;
  MaxCells = 16*1024*1024;
  Literal = 0;
  SingleChar = 1;
  Repeated = 2;
  Both = 3;
  Either = 4;
  Negate = 5;
  Group = 6;
type
  TCaptures = array[0..9] of record
    Offset,Count: Integer;
  end;
  PExpr = ^TExpr;
  TExpr = record
    Next,Id,Nodes,Bytes,Root: Integer;
    Captures: TCaptures;
  end;
  PNode = ^TNode;
  TNode = record
    Kind,Slot,Left,Right: Integer;
    Chars: array[0..7] of Cardinal;
  end;
  PRequest = ^TRequest;
  TRequest = record
    Block,Dest,Id,Len,Nodes,Bytes: Integer;
  end;
const
  HeaderWords = SizeOf(TExpr) div 4;
  NodeWords = SizeOf(TNode) div 4;
  RequestWords = SizeOf(TRequest) div 4;
var
  N,Head,Serial,Link,Base,Count,Bytes,Top,Index,Address,Limit,Start: Integer;
  Expr: PExpr;
  Data: PByte;
  Input: PByte;
  Request: PRequest;

  function Space(Words: Integer): Integer;
  begin
    if (Words<0) or (Words>D.Limit) then D.Trap(2);
    Result := D.Reserve(Words);
    if (Result<=0) or (Result>D.Limit-Words) then D.Trap(2);
  end;

  function ReadText(W,Last: Integer; out Size: Integer): PByte;
  begin
    Size := 0;
    if Last<0 then Exit(nil);
    if (Last>MaxString) or (W<=0) or (W>=D.Limit) then D.Trap(2);
    if Last>=(D.Limit-W)*4 then Last := (D.Limit-W)*4-1;
    Result := PByte(@D.MX[W]);
    while (Size<=Last) and (Result[Size]<>0) do Inc(Size);
    if Size>MaxString then D.Trap(2);
  end;

  function ArgumentText(out Size: Integer): PByte;
  var Last: Integer;
  begin
    Last := D.Argument();
    Result := ReadText(D.Argument(),Last,Size);
  end;

  function BlockWords: Integer;
  begin
    if (Count<=0) or (Count>MaxString) or (Bytes<0) or
       (Bytes>MaxString) then D.Trap(2);
    Result := HeaderWords+Count*NodeWords+(Bytes+3) div 4;
  end;

  function Node(Id: Integer): PNode;
  begin
    if (Id<0) or (Id>=Count) then D.Trap(2);
    Result := PNode(@D.MX[Base+HeaderWords+Id*NodeWords]);
  end;

  { Handles are sequence numbers. Heap addresses may be reused after
    dispose, so the address itself cannot stand in for a live handle. }
  procedure Find(Id: Integer);
  var Previous,I: Integer;
  begin
    Link := Head;
    Previous := D.MX[Serial];
    if (Id<=0) or (Id>Previous) then D.TrapValue(0,79);
    for I := 1 to D.Limit div HeaderWords do begin
      Base := D.MX[Link];
      if Base=GuestNil then Break;
      if (Base<=0) or (Base>D.Limit-HeaderWords) then D.Trap(2);
      Expr := PExpr(@D.MX[Base]);
      if (Expr^.Id<=0) or (Expr^.Id>Previous) then D.Trap(2);
      if Expr^.Id=Id then begin
        Count := Expr^.Nodes;
        Bytes := Expr^.Bytes;
        if Base>D.Limit-BlockWords then D.Trap(2);
        Data := PByte(@D.MX[Base+HeaderWords+Count*NodeWords]);
        Exit;
      end;
      Previous := Expr^.Id-1;
      Link := Base;
    end;
    D.TrapValue(0,79);
  end;

  { First pass sizes one Heap allocation. The second pass writes the same
    tree, with indices relative to the block and decoded literal bytes
    after the nodes. An invalid expression never enters the live list. }
  function Parse(Pattern: PByte; Size: Integer; out ErrorPos: Integer): Integer;
  var Posn,Used,Written: Integer;
      Failed: Boolean;
      Scratch: TNode;

    function Peek: AnsiChar;
    begin
      if (Posn>=Size) or Failed then Exit(#0);
      Result := AnsiChar(Pattern[Posn]);
    end;

    function Add(Kind: Integer): Integer;
    var Item: PNode;
    begin
      Result := Used;
      if Base=0 then Item := @Scratch else Item := Node(Used);
      Inc(Used);
      Item^.Kind := Kind;
      Item^.Slot := -1;
      Item^.Left := -1;
      Item^.Right := -1;
    end;

    procedure Capture(Id: Integer);
    begin
      if Peek<>'$' then Exit;
      Inc(Posn);
      if not (Peek in ['0'..'9']) then begin Failed := True; Exit end;
      if Base<>0 then Node(Id)^.Slot := Ord(Peek)-48;
      Inc(Posn);
    end;

    function ReadChar: Integer;
    var I: Integer;
    begin
      Result := Ord(Peek);
      Inc(Posn);
      if Result<>92 then Exit;
      Result := Ord(Peek);
      if Result=0 then begin Failed := True; Exit end;
      Inc(Posn);
      case Result of
        110: Result := 30;
        108: Result := 10;
        114: Result := 13;
        101: Result := 27;
        103: Result := 7;
        48..55: begin
          Dec(Result,48);
          for I := 1 to 2 do begin
            if not (Peek in ['0'..'7']) then begin Failed := True; Exit end;
            Result := Result*8+Ord(Peek)-48;
            Inc(Posn);
          end;
          Result := Result and 255;
        end;
      end;
    end;

    function ReadSet: Integer;
    var Closing: AnsiChar;
        Invert: Boolean;
        A,B,I: Integer;
        Item: PNode;
    begin
      if Peek='[' then begin Closing := ']'; Result := Add(SingleChar) end
      else begin Closing := '}'; Result := Add(Repeated) end;
      if Base<>0 then Item := Node(Result) else Item := @Scratch;
      for I := 0 to 7 do Item^.Chars[I] := 0;
      Inc(Posn);
      Invert := Peek='^';
      if Invert then Inc(Posn);
      if Peek=Closing then begin Failed := True; Exit end;
      while Peek<>Closing do begin
        if Peek=#0 then begin Failed := True; Exit end;
        A := ReadChar;
        if Failed then Exit;
        B := A;
        if (Peek='-') and (Posn+1<Size) and (Pattern[Posn+1]<>Ord(Closing)) then begin
          Inc(Posn);
          B := ReadChar;
          if Failed then Exit;
          if B<A then begin Dec(Posn); Failed := True; Exit end;
        end;
        for I := A to B do
          Item^.Chars[I shr 5] := Item^.Chars[I shr 5] or (Cardinal(1) shl (I and 31));
      end;
      Inc(Posn);
      if Invert then
        for I := 0 to 7 do Item^.Chars[I] := not Item^.Chars[I];
    end;

    function Factor(Level,Depth: Integer): Integer;
    var Id,Child,Last,I,First,Value: Integer;
        Op: AnsiChar;
    begin
      Result := -1;
      if Depth>MaxDepth then begin Failed := True; Exit end;
      if Level<2 then begin
        Result := Factor(Level+1,Depth);
        if Level=0 then Op := '|' else Op := '&';
        if Peek=Op then begin
          Inc(Posn);
          if Level=0 then Id := Add(Either) else Id := Add(Both);
          if Base<>0 then Node(Id)^.Left := Result;
          Child := Factor(Level,Depth+1);
          if Base<>0 then Node(Id)^.Right := Child;
          Result := Id;
        end;
        Exit;
      end;
      if Peek in ['^','('] then begin
        Op := Peek;
        Inc(Posn);
        if Op='^' then begin Result := Add(Negate); Child := Factor(2,Depth+1) end
        else begin Result := Add(Group); Child := Factor(0,Depth+1) end;
        if Failed then Exit;
        if Base<>0 then Node(Result)^.Left := Child;
        if Op='(' then begin
          if Peek<>')' then begin Failed := True; Exit end;
          Inc(Posn);
          Capture(Result);
        end else if Base<>0 then begin
          Node(Result)^.Slot := Node(Child)^.Slot;
          Node(Child)^.Slot := -1;
        end;
        Exit;
      end;
      Last := -1;
      while not (Peek in [#0,'(',')','|','&','^']) do begin
        case Peek of
          '*','?': begin
            if Peek='*' then Id := Add(Repeated) else Id := Add(SingleChar);
            if Base<>0 then
              for I := 0 to 7 do Node(Id)^.Chars[I] := High(Cardinal);
            Inc(Posn);
          end;
          '[','{': Id := ReadSet;
          '$',']': begin Failed := True; Exit end;
        else
          Id := Add(Literal);
          First := Written;
          while not (Peek in [#0,'(',')','|','&','^','*','?','[',']','{','$']) do begin
            Value := ReadChar;
            if Failed then Exit;
            if Base<>0 then begin
              if Written>=Bytes then D.Trap(2);
              Data[Written] := Value;
            end;
            Inc(Written);
          end;
          if Base<>0 then begin
            Node(Id)^.Left := First;
            Node(Id)^.Chars[0] := Written-First;
          end;
        end;
        if Failed then Exit;
        Capture(Id);
        if Last<0 then Result := Id
        else if Base<>0 then Node(Last)^.Right := Id;
        Last := Id;
      end;
      if Result<0 then Failed := True;
    end;

  begin
    Posn := 0;
    Used := 0;
    Written := 0;
    Failed := False;
    Result := Factor(0,0);
    ErrorPos := Posn;
    if Failed or (Posn<>Size) then Exit(-1);
    if Base=0 then begin
      Count := Used;
      Bytes := Written;
    end else if (Used<>Count) or (Written<>Bytes) then D.Trap(2);
  end;

  procedure Fail(Dest,Position,Error: Integer);
  begin
    D.WriteWord(Dest,GuestNil);
    D.WriteWord(D.Global(3),0);
    D.WriteWord(D.Global(4),Position);
    D.WriteWord(D.Global(5),Error);
  end;

  { Heap owns the compiled image. The calling MX frame holds a private
    copy of the input while Heap can run collection callbacks. }
  procedure CompilePattern;
  var Pattern,Saved: PByte;
      Size,Dest,Id,ErrorPos,I,Words: Integer;
  begin
    Dest := D.Check(D.Argument());
    Pattern := ArgumentText(Size);
    Id := D.MX[Serial];
    if (Id<0) or (Id>=D.Limit) then D.Trap(2);
    Inc(Id);
    D.MX[Serial] := Id;
    Base := 0;
    if Parse(Pattern,Size,ErrorPos)<0 then begin
      Fail(Dest,ErrorPos,BadParam);
      Exit;
    end;
    Words := BlockWords;
    if Words>D.Limit then begin
      Fail(Dest,0,NoMemory);
      Exit;
    end;
    if Space(RequestWords+(Size+3) div 4)<>Top then D.Trap(2);
    Request := PRequest(@D.MX[Top]);
    Request^.Block := GuestNil;
    Request^.Dest := Dest;
    Request^.Id := Id;
    Request^.Len := Size;
    Request^.Nodes := Count;
    Request^.Bytes := Bytes;
    Saved := PByte(@D.MX[Top+RequestWords]);
    for I := 0 to Size-1 do Saved[I] := Pattern[I];
    D.ResultWord(Top);
    D.ResultWord(Words);
    PC := Allocated;
    D.Invoke(1,4);
  end;

  procedure FinishCompile;
  var Size,Root,Dest,EndPos,ErrorPos,I,Words: Integer;
      Saved: PByte;
  begin
    EndPos := D.Reserve(0);
    if (EndPos<Top+RequestWords) or (EndPos>D.Limit) then D.Trap(2);
    Request := PRequest(@D.MX[Top]);
    Dest := D.Check(Request^.Dest);
    Size := Request^.Len;
    if (Size<0) or (Size>MaxString) or (EndPos<>Top+RequestWords+(Size+3) div 4) or
       (Request^.Id<=0) or (Request^.Id>D.MX[Serial]) then D.Trap(2);
    Base := Request^.Block;
    if Base=GuestNil then begin
      Fail(Dest,0,NoMemory);
      Exit;
    end;
    Count := Request^.Nodes;
    Bytes := Request^.Bytes;
    { A worker thread's stack may lie above the heap. Reject overlap
      with the active frame and its saved request in either layout. }
    Words := BlockWords;
    if (Base<=0) or (Base>D.Limit-Words) or
       ((Base<EndPos) and (Base>D.Frame-Words)) then D.Trap(2);
    Expr := PExpr(@D.MX[Base]);
    Data := PByte(@D.MX[Base+HeaderWords+Count*NodeWords]);
    Saved := PByte(@D.MX[Top+RequestWords]);
    Root := Parse(Saved,Size,ErrorPos);
    if Root<0 then D.Trap(2);
    Expr^.Id := Request^.Id;
    Expr^.Root := Root;
    Expr^.Nodes := Count;
    Expr^.Bytes := Bytes;
    for I := 0 to 9 do begin
      Expr^.Captures[I].Offset := 0;
      Expr^.Captures[I].Count := 0;
    end;
    { A Heap collector may have published newer handles during allocation. }
    Link := Head;
    I := 0;
    while D.MX[Link]<>GuestNil do begin
      Inc(I);
      if (I>D.Limit div HeaderWords) or (D.MX[Link]<=0) or
         (D.MX[Link]>D.Limit-HeaderWords) then D.Trap(2);
      if D.MX[D.MX[Link]+1]<Expr^.Id then Break;
      Link := D.MX[Link];
    end;
    Expr^.Next := D.MX[Link];
    D.MX[Link] := Base;
    D.WriteWord(Dest,Expr^.Id);
    D.WriteWord(D.Global(3),1);
  end;

  function IsConstant: Boolean;
  var I,Id: Integer;
      Item: PNode;
  begin
    Id := Expr^.Root;
    for I := 0 to MaxDepth do begin
      Item := Node(Id);
      if Item^.Kind<>Group then Exit((Item^.Kind=Literal) and (Item^.Right<0));
      Id := Item^.Left;
    end;
    D.Trap(2);
    Result := False;
  end;

  function Includes(Item: PNode; C: Byte): Boolean;
  begin
    Result := (Item^.Chars[C shr 5] and (Cardinal(1) shl (C and 31)))<>0;
  end;

  function EqualAt(Item: PNode; Posn: Integer): Boolean;
  var I,Length: Integer;
  begin
    if Item^.Chars[0]>Cardinal(Bytes) then D.Trap(2);
    Length := Integer(Item^.Chars[0]);
    if (Item^.Left<0) or (Item^.Left>Bytes-Length) then D.Trap(2);
    if Length>Limit-Posn then Exit(False);
    for I := 0 to Length-1 do
      if Data[Item^.Left+I]<>Input[Posn+I] then Exit(False);
    Result := True;
  end;

  procedure Remember(var Captures: TCaptures; Slot,Posn,Size: Integer);
  begin
    if Slot<0 then Exit;
    if Slot>9 then D.Trap(2);
    Captures[Slot].Offset := Posn;
    Captures[Slot].Count := Size;
  end;

  { Suffix rows use one bit per input position. }
  function Sequence(First: Integer; var Captures: TCaptures): Boolean;
  var Reconstruct: Boolean;
      Last,Repeats,Width,Words,At,Row,Stride,Rows,Origin,I,J,From: Integer;
      Item: PNode;
      Bits: PCardinal;

    function Possible(Bit: Integer): Boolean;
    begin
      Result := (Bits[Bit shr 5] and (Cardinal(1) shl (Bit and 31)))<>0;
    end;

    procedure Mark(Bit: Integer; Value: Boolean);
    var Mask: Cardinal;
    begin
      Mask := Cardinal(1) shl (Bit and 31);
      if Value then Bits[Bit shr 5] := Bits[Bit shr 5] or Mask
      else Bits[Bit shr 5] := Bits[Bit shr 5] and not Mask;
    end;

    { KMP reports overlapping occurrences in increasing order. When a
      start bit is overwritten, all remaining end bits lie to its right. }
    procedure Literals(Token: PNode; BaseRow: Integer);
    var M,K,P,Table,Offset: Integer;
        Prefix: PInteger;
    begin
      if Token^.Chars[0]>Cardinal(Bytes) then D.Trap(2);
      M := Token^.Chars[0];
      Offset := Token^.Left;
      if (M<=0) or (Offset<0) or (Offset>Bytes-M) then D.Trap(2);
      if (M<=8) or (M>=Width) then begin
        for P := 0 to Width-1 do
          Mark(BaseRow+P,(P+M<Width) and Possible(BaseRow+P+M) and EqualAt(Token,Origin+P));
        Exit;
      end;
      Table := Space(M);
      Prefix := PInteger(@D.MX[Table]);
      Prefix[0] := 0;
      K := 0;
      for P := 1 to M-1 do begin
        while (K>0) and (Data[Offset+K]<>Data[Offset+P]) do K := Prefix[K-1];
        if Data[Offset+K]=Data[Offset+P] then Inc(K);
        Prefix[P] := K;
      end;
      K := 0;
      for P := 0 to Width-2 do begin
        while (K>0) and (Data[Offset+K]<>Input[Origin+P]) do K := Prefix[K-1];
        if Data[Offset+K]=Input[Origin+P] then Inc(K);
        if P+1>=M then Mark(BaseRow+P+1-M,(K=M) and Possible(BaseRow+P+1));
        if K=M then K := Prefix[M-1];
      end;
      for P := Width-M to Width-1 do Mark(BaseRow+P,False);
      D.Release(M);
    end;

    procedure Suffix(Lo,Hi,Row: Integer);
    var Id,I: Integer;
        Item: PNode;
    begin
      for Id := Hi downto Lo do begin
        Item := Node(Id);
        case Item^.Kind of
          Literal: Literals(Item,Row);
          SingleChar: begin
            for I := 0 to Width-2 do
              Mark(Row+I,Possible(Row+I+1) and Includes(Item,Input[Origin+I]));
            Mark(Row+Width-1,False);
          end;
          Repeated:
            for I := Width-1 downto 0 do
              Mark(Row+I,Possible(Row+I) or ((I+1<Width) and Possible(Row+I+1) and
                   Includes(Item,Input[Origin+I])));
        end;
      end;
    end;

    { Recompute a midpoint suffix for each split. The right boundary
      of each interval stays intact until both halves have been traced. }
    procedure Trace(Lo,Hi,Row: Integer);
    var Mid,Next,I,Before: Integer;
        Atom: PNode;
    begin
      if Lo<Hi then begin
        Mid := (Lo+Hi) shr 1;
        Next := Row+Stride;
        for I := 0 to (Stride shr 5)-1 do
          Bits[(Next shr 5)+I] := Bits[(Row shr 5)+I];
        Suffix(Mid+1,Hi,Next);
        Trace(Lo,Mid,Next);
        Trace(Mid+1,Hi,Row);
        Exit;
      end;
      Atom := Node(Lo);
      Before := J;
      case Atom^.Kind of
        Literal: Inc(J,Atom^.Chars[0]);
        SingleChar: Inc(J);
        Repeated: while (J<Limit) and not Possible(Row+J-Origin) do Inc(J);
      end;
      Remember(Captures,Atom^.Slot,Before,J-Before);
    end;

  begin
    Result := False;
    Width := Limit-Start+1;
    Last := First;
    Repeats := 0;
    Reconstruct := False;
    repeat
      Item := Node(Last);
      if (Item^.Kind<Literal) or (Item^.Kind>Repeated) then D.Trap(2);
      if Item^.Kind=Repeated then Inc(Repeats);
      if (Repeats>0) and (Item^.Slot>=0) then Reconstruct := True;
      if Item^.Right<0 then Break;
      Inc(Last);
      if Item^.Right<>Last then D.Trap(2);
    until False;
    if Int64(Last-First+2)*Width>MaxCells then Exit;
    J := Start;
    { Match the fixed prefix once before building rows for the suffix. }
    while First<=Last do begin
      Item := Node(First);
      From := J;
      case Item^.Kind of
        Literal: begin
          if not EqualAt(Item,J) then Exit;
          Inc(J,Item^.Chars[0]);
        end;
        SingleChar: begin
          if (J>=Limit) or not Includes(Item,Input[J]) then Exit;
          Inc(J);
        end;
        Repeated: Break;
      end;
      Remember(Captures,Item^.Slot,From,J-From);
      Inc(First);
    end;
    if First>Last then Exit(J=Limit);
    Width := Limit-J+1;
    Origin := J;
    Stride := (Width+31) and not 31;
    Rows := 1;
    if Reconstruct then begin
      I := Last-First;
      while I>0 do begin Inc(Rows); I := I shr 1 end;
    end;
    if Reconstruct and (Rows=1) then Inc(Rows);
    Words := (Stride shr 5)*Rows;
    At := Space(Words);
    Bits := PCardinal(@D.MX[At]);
    for I := 0 to Words-1 do Bits[I] := 0;
    Mark(Width-1,True);

    if Reconstruct then Row := Stride else Row := 0;
    if Row<>0 then Mark(Row+Width-1,True);
    Suffix(First,Last,Row);
    Result := Possible(Row);
    if Result and Reconstruct then Trace(First,Last,0);
    D.Release(Words);
  end;

  function Match: Boolean;
  var Visits: Integer;
      Captures: TCaptures;

    function Test(Id,Depth: Integer): Boolean;
    var Saved: TCaptures;
        Item: PNode;
    begin
      if (Depth>MaxDepth*3+2) or (Visits>=Count) then D.Trap(2);
      Inc(Visits);
      Item := Node(Id);
      Saved := Captures;
      case Item^.Kind of
        Either,Both: begin
          Result := Test(Item^.Left,Depth+1);
          if Result=(Item^.Kind=Both) then Result := Test(Item^.Right,Depth+1);
        end;
        Negate: begin
          Result := not Test(Item^.Left,Depth+1);
          Captures := Saved;
        end;
        Group: Result := Test(Item^.Left,Depth+1);
        Literal,SingleChar,Repeated: Result := Sequence(Id,Captures);
      else D.Trap(2); Exit(False) end;
      if not Result then Captures := Saved
      else if Item^.Kind>=Both then Remember(Captures,Item^.Slot,Start,Limit-Start);
    end;

  var I: Integer;
  begin
    for I := 0 to 9 do begin
      Captures[I].Offset := 0;
      Captures[I].Count := 0;
    end;
    Visits := 0;
    Result := (Start>=0) and (Start<=Limit) and Test(Expr^.Root,0);
    Expr^.Captures := Captures;
  end;

  procedure Substitute;
  var Last,Dest,HighText,Size,ModelSize,Used,I,Scratch,Capacity: Integer;
      Model,Source,OutBuf,Target: PByte;

    function Expand(Buffer: PByte): Integer;
    var Posn,Slot,Offset,Len,I: Integer;
        Ch: Byte;
    begin
      Result := 0;
      Posn := 0;
      while (Posn<ModelSize) and (Result<Last) do begin
        Ch := Model[Posn];
        Inc(Posn);
        if (Ch=36) and (Posn<ModelSize) and
           (Model[Posn]>=48) and (Model[Posn]<=57) then begin
          Slot := Model[Posn]-48;
          Inc(Posn);
          Offset := Expr^.Captures[Slot].Offset;
          Len := Expr^.Captures[Slot].Count;
          if (Offset<0) or (Len<0) then D.Trap(2);
          if Offset>Size then Len := 0
          else if Len>Size-Offset then Len := Size-Offset;
          if Len>Last-Result then Len := Last-Result;
          if Len>Capacity-Result then D.Trap(2);
          if Buffer<>nil then
            for I := 0 to Len-1 do Buffer[Result+I] := Source[Offset+I];
          Inc(Result,Len);
        end else begin
          if (Ch=92) and (Posn<ModelSize) and (Model[Posn]=36) then begin
            Ch := 36;
            Inc(Posn);
          end;
          if Result>=Capacity then D.Trap(2);
          if Buffer<>nil then Buffer[Result] := Ch;
          Inc(Result);
        end;
      end;
    end;

  begin
    Last := D.Argument();
    Dest := D.Argument();
    Model := ArgumentText(ModelSize);
    if D.Frame<3 then D.Trap(2);
    Find(D.MX[D.Frame-3]);
    HighText := D.MX[D.Frame-2];
    if HighText< -1 then D.Trap(2);
    Source := ReadText(D.MX[D.Frame-1],HighText,Size);
    if Last<0 then Exit;
    if (Dest<=0) or (Dest>=D.Limit) then D.Trap(2);
    Capacity := (D.Limit-Dest)*4-1;
    if Last<Capacity then Capacity := Last;
    { The destination may be the source or the model. Delay the first
      store to the destination until all needed captures are expanded. }
    Used := Expand(nil);
    Scratch := Space((Used+3) div 4);
    OutBuf := PByte(@D.MX[Scratch]);
    Capacity := Used;
    if Expand(OutBuf)<>Used then D.Trap(2);
    Target := PByte(@D.MX[Dest]);
    if Dest>Scratch then
      for I := Used-1 downto 0 do Target[I] := OutBuf[I]
    else
      for I := 0 to Used-1 do Target[I] := OutBuf[I];
    Target[Used] := 0;
  end;

begin
  Head := D.Global(6);
  Serial := D.Global(7);
  if PC=RegExprEntry[0] then begin
    D.WriteWord(D.Global(2),GuestNil);
    D.WriteWord(D.Global(3),1);
    D.WriteWord(D.Global(4),0);
    D.WriteWord(D.Global(5),0);
    D.MX[Head] := GuestNil;
    D.MX[Serial] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  if (D.Frame<=0) or (D.Frame>D.Limit-4) then D.Trap(2);
  Top := D.Frame+4;
  if PC=Allocated then FinishCompile
  else if PC=Released then begin
    if D.Reserve(0)<>Top+1 then D.Trap(2);
  end else begin
    N := 1;
    while (N<=7) and (RegExprEntry[N]<>PC) do Inc(N);
    if N>7 then D.Trap(1);
    if N in [1,3,4,5,6] then D.WriteWord(D.Global(3),1);
    case N of
      1: begin
        CompilePattern;
        if PC=Allocated then Exit;
      end;
      2: begin Find(D.Argument()); D.ResultWord(Ord(IsConstant)) end;
      3: begin
        Start := D.Argument();
        Input := ArgumentText(Limit);
        Find(D.Argument());
        D.ResultWord(Ord(Match));
      end;
      4,5: begin
        Index := D.Argument();
        Find(D.Argument());
        if (Index<0) or (Index>9) then D.Trap(2);
        if N=4 then D.ResultWord(Expr^.Captures[Index].Count)
        else D.ResultWord(Expr^.Captures[Index].Offset);
      end;
      6: Substitute;
      7: begin
        Address := D.Check(D.Argument());
        if D.MX[Address]<>GuestNil then begin
          Find(D.MX[Address]);
          D.MX[Link] := Expr^.Next;
          D.MX[Address] := GuestNil;
          if Space(1)<>Top then D.Trap(2);
          D.MX[Top] := Base;
          D.ResultWord(Top);
          D.ResultWord(BlockWords);
          PC := Released;
          D.Invoke(1,2);
          Exit;
        end;
      end;
    end;
  end;
  D.ReturnFrame();
end;
