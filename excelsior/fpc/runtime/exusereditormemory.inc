procedure Run62(var PC: Integer; const D: TDirectContext);
const
  PageReady = 10000;
  TextReady = 10001;
  CopyReady = 10002;
  Refreshed = 10003;
  AreaReady = 10004;
  Released = 10005;
  GuestNil = $7FFFFF80;
  MaxLine = 16383;
  Buffer = 28;
  Directory = 92;
  PageWords = 128;
  FreeLists = 14;
  PoolCursor = 15;
  PoolLeft = 16;
  FirstPool = 17;
  NextPool = 18;
  PoolWords = 1024;
  MaxWords = 64;
type
  PRequest = ^TRequest;
  TRequest = record
    Block,Op,Line,Count,Target,Index,After,Token: Integer;
    Text: array[0..63] of Integer;
  end;
const
  RequestWords = SizeOf(TRequest) div 4;
var
  Cur,Last,Pages,Base,N,W,Bound,Count,I,Row,Ptr,Len,Dest,Value,Link: Integer;
  R: PRequest;

  function Block(Address,Words: Integer): Integer;
  begin
    if (Address<=0) or (Words<1) or (Address>D.Limit-Words) then D.Trap(2);
    Result := Address;
  end;

  { Each directory page holds 64 pairs. The low byte of the second word
    is the length and its high 24 bits are the line attributes. Run63
    reads these same pairs after flushing adr through size?. }
  function Slot(Line: Integer): Integer;
  var Page: Integer;
  begin
    if (Line<0) or (Line>MaxLine) then D.Trap(2);
    Page := Block(D.MX[D.Global(Directory+Line div 64)],PageWords);
    Result := Page+2*(Line and 63);
  end;

  function Size(Line: Integer): Integer;
  begin
    if Line>Last then Exit(0);
    Result := D.MX[Slot(Line)+1] and 255;
  end;

  function Address(Line: Integer): Integer;
  begin
    if Size(Line)=0 then Exit(D.Global(Buffer));
    Result := Block(D.MX[Slot(Line)],Size(Line) div 4+1);
  end;

  procedure Sync;
  begin
    D.MX[D.Global(2)] := Cur;
    D.MX[D.Global(3)] := Last;
  end;

  { With no live rows, reuse whole chunks even if the next file has
    different line lengths. Each chunk ends with a link to the next. }
  procedure ResetPools;
  var Head,K: Integer;
  begin
    if Pages=0 then Exit;
    Head := Block(D.MX[D.Global(FreeLists)],MaxWords);
    for K := 0 to MaxWords-1 do D.MX[Head+K] := 0;
    D.MX[D.Global(PoolLeft)] := 0;
    D.MX[D.Global(NextPool)] := D.MX[D.Global(FirstPool)];
  end;

  procedure TrimTail;
  begin
    while (Last>=0) and (D.MX[Slot(Last)+1]=0) do Dec(Last);
    if Last<0 then ResetPools;
  end;

  procedure Flush;
  var L,K,Dest: Integer;
  begin
    L := D.MX[D.Global(11)];
    if L<0 then Exit;
    D.MX[D.Global(11)] := -1;
    Dest := Address(L);
    if L=Last then TrimTail;
    for K := 0 to Size(L)-1 do D.WriteByte(Dest,K,D.ReadByte(D.Global(Buffer),K));
  end;

  procedure Heap(Entry,Words,Resume: Integer);
  begin
    Sync;
    D.ResultWord(Base);
    D.ResultWord(Words);
    PC := Resume;
    D.Invoke(4,Entry);
  end;

  procedure Obtain(Words,Resume: Integer);
  begin
    R^.Block := GuestNil;
    Heap(4,Words,Resume);
  end;

  function Allocated(Words: Integer): Integer;
  begin
    Result := R^.Block;
    if Result=GuestNil then D.TrapValue(0,128);
    Block(Result,Words);
    if (Result<D.Reserve(0)) and (Result>D.Frame-Words) then D.Trap(2);
  end;

  { Appending a file should visit Heap only once per chunk. Keep exact-size
    free lists after the first directory page. Freed text doubles as the
    link to the next block, so a live row has no extra header. }
  function FreeHead(Words: Integer): Integer;
  begin
    if (Words<1) or (Words>MaxWords) then D.Trap(2);
    Result := Block(D.MX[D.Global(FreeLists)],MaxWords)+Words-1;
  end;

  procedure Recycle(P,Words: Integer);
  var Head: Integer;
  begin
    Head := FreeHead(Words);
    D.MX[Block(P,Words)] := D.MX[Head];
    D.MX[Head] := P;
  end;

  function TakeText(Words,Resume: Integer): Integer;
  var Head,Available: Integer;
  begin
    Head := FreeHead(Words);
    Result := D.MX[Head];
    if Result<>0 then begin
      D.MX[Head] := D.MX[Block(Result,Words)];
      Exit;
    end;
    Available := D.MX[D.Global(PoolLeft)];
    if (Available<0) or (Available>PoolWords) then D.Trap(2);
    if Available<Words then begin
      if Available>0 then begin
        Recycle(D.MX[D.Global(PoolCursor)],Available);
        D.MX[D.Global(PoolLeft)] := 0;
      end;
      Result := D.MX[D.Global(NextPool)];
      if Result=0 then begin
        Obtain(PoolWords+1,Resume);
        Exit(0);
      end;
      D.MX[D.Global(PoolCursor)] := Block(Result,PoolWords+1);
      D.MX[D.Global(NextPool)] := D.MX[Result+PoolWords];
      Available := PoolWords;
    end;
    Result := Block(D.MX[D.Global(PoolCursor)],Available);
    D.MX[D.Global(PoolCursor)] := Result+Words;
    D.MX[D.Global(PoolLeft)] := Available-Words;
  end;

  procedure Refresh(Resume: Integer);
  begin
    Sync;
    D.Store(R^.Token);
    PC := Resume;
    D.IndirectCall();
  end;

  procedure Clear(Line: Integer);
  var P: Integer;
  begin
    P := Slot(Line);
    D.MX[P] := 0;
    D.MX[P+1] := 0;
  end;

  procedure CopyRow(ToLine,FromLine: Integer);
  var A,B: Integer;
  begin
    A := Slot(ToLine);
    B := Slot(FromLine);
    D.MX[A] := D.MX[B];
    D.MX[A+1] := D.MX[B+1];
  end;

  procedure Search;
  var L,C,Rect,Pattern,Length,I,J,K,Column,Limit,LengthOfLine,Text: Integer;
  begin
    Limit := D.Argument();
    Pattern := D.Argument();
    if Limit>1048576 then D.Trap(2);
    Rect := D.Argument();
    C := D.Check(D.Argument());
    L := D.Check(D.Argument());
    Length := 0;
    while (Length<=Limit) and (Length<=255) and (D.ReadByte(Pattern,Length)<>0) do Inc(Length);
    if (Length>0) and (Length<=255) and (D.MX[D.Global(7)]>=0) then begin
      I := D.MX[L];
      Column := D.MX[C];
      if Column<0 then Column := 0;
      if I<D.MX[D.Global(7)] then begin
        I := D.MX[D.Global(7)];
        Column := D.MX[D.Global(8)];
      end;
      while (I<=Last) and (I<=D.MX[D.Global(9)]) do begin
        LengthOfLine := Size(I);
        if Column<0 then Column := 0;
        Text := Address(I);
        for J := Column to LengthOfLine-Length do begin
          K := 0;
          while (K<Length) and (D.ReadByte(Text,J+K)=D.ReadByte(Pattern,K)) do Inc(K);
          if (K=Length) and (((Rect=0) and (I<D.MX[D.Global(9)])) or
             (J<=D.MX[D.Global(10)])) then begin
            D.MX[L] := I;
            D.MX[C] := J;
            D.ResultWord(1);
            Exit;
          end;
        end;
        if Rect<>0 then Column := D.MX[D.Global(8)] else Column := 0;
        Inc(I);
      end;
    end;
    D.ResultWord(0);
  end;

  { A delete callback observes the shifted prefix while last still has its
    old value. Continue at the next row after the callback returns. }
  function DeleteRows: Boolean;
  var I,Start,Amount,FromLine,Words,CopyTo,J: Integer;
      Visible: Boolean;
  begin
    Result := False;
    Start := R^.Line;
    Amount := R^.Count;
    I := R^.Index;
    if (Start<0) or (Start>MaxLine) or (Amount<0) or (Amount>MaxLine+1)
       or (I<Start) or (I>MaxLine+1) then D.Trap(2);
    if Amount>Last-Start+1 then D.Trap(2);
    while I<=Last do begin
      FromLine := I+Amount;
      if Amount>0 then begin
        CopyTo := 0;
        { The callback can edit a source row as well as its shifted copy.
          Duplicate just the overlap visible when the callback runs. }
        Visible := (R^.Token<>GuestNil) and (I-Start<=R^.After) and
                   (FromLine-Start>R^.After) and (R^.After<=Last-Amount-Start);
        if Visible and (Size(FromLine)>0) then begin
          Words := Size(FromLine) div 4+1;
          CopyTo := TakeText(Words,CopyReady);
          if CopyTo=0 then begin
            R^.Index := I;
            Exit(True);
          end;
          for J := 0 to Words-1 do D.MX[CopyTo+J] := D.MX[Address(FromLine)+J];
        end;
        if Size(I)>0 then Recycle(Address(I),Size(I) div 4+1);
        if FromLine>Last then Clear(I)
        else begin
          CopyRow(I,FromLine);
          if CopyTo<>0 then D.MX[Slot(I)] := CopyTo
          else if not Visible then Clear(FromLine);
        end;
      end;
      if (FromLine<=Last) and (I-Start=R^.After) and (R^.Token<>GuestNil) then begin
        R^.Index := I+1;
        Refresh(Refreshed);
        Exit(True);
      end;
      Inc(I);
    end;
    Dec(Last,Amount);
    if Last<0 then ResetPools;
    if (Last-Start<R^.After) and (R^.Token<>GuestNil) then begin
      Refresh(Released);
      Exit(True);
    end;
  end;

  function Extend: Boolean;
  var Line,I,P,SizeNow,Words,Old: Integer;
  begin
    Result := False;
    Line := R^.Line;
    if (Line<0) or (Line>MaxLine) or (R^.Count<0) or
       (R^.Count>MaxLine+1) then D.Trap(2);
    if Pages<=Line div 64 then begin
      if Pages=0 then Obtain(PageWords+MaxWords,PageReady)
      else Obtain(PageWords,PageReady);
      Exit(True);
    end;
    if R^.Op=11 then begin
      if (R^.Count>MaxLine-Last) or (Cur>Last) then D.Trap(2);
      for I := Last downto Cur do CopyRow(I+R^.Count,I);
      for I := Cur to Cur+R^.Count-1 do Clear(I);
      Inc(Last,R^.Count);
      Exit;
    end;
    if (R^.Op<>6) and (R^.Op<>7) then D.Trap(2);
    if R^.Count>255 then D.Trap(2);
    P := Slot(Line);
    SizeNow := Size(Line);
    Words := R^.Count div 4+1;
    if (R^.Count>0) and ((SizeNow=0) or (SizeNow div 4<>R^.Count div 4)) then begin
      Ptr := TakeText(Words,TextReady);
      if Ptr=0 then Exit(True);
    end else if R^.Count>0 then Ptr := Address(Line)
    else Ptr := 0;
    Old := D.MX[P];
    if R^.Count>0 then begin
      for I := 0 to R^.Count-1 do D.WriteByte(Ptr,I,D.ReadByte(Base+RequestWords-64,I));
      D.WriteByte(Ptr,R^.Count,0);
    end;
    D.MX[P] := Ptr;
    D.MX[P+1] := (D.MX[P+1] and -256) or R^.Count;
    if Line>Last then Last := Line;
    if (SizeNow>0) and (Old<>Ptr) then Recycle(Old,SizeNow div 4+1);
    if R^.Op=7 then Cur := Line
    else if (Line=Last) and (R^.Count=0) then TrimTail;
    if R^.Op=7 then D.ResultWord(0);
  end;

begin
  if PC=EditorMemoryEntry[0] then begin
    D.WriteWord(D.Global(2),0);
    D.WriteWord(D.Global(3),-1);
    D.WriteWord(D.Global(7),-1);
    D.WriteWord(D.Global(11),-1);
    D.WriteWord(D.Global(12),GuestNil);
    D.WriteWord(D.Global(13),0);
    D.WriteWord(D.Global(PoolLeft),0);
    D.WriteWord(D.Global(FirstPool),0);
    D.WriteWord(D.Global(NextPool),0);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  Cur := D.ReadWord(D.Global(2));
  Last := D.ReadWord(D.Global(3));
  Pages := D.ReadWord(D.Global(13));
  if (Cur<0) or (Cur>MaxLine) or (Last< -1) or (Last>MaxLine) or
     (Pages<0) or (Pages>256) or (D.Frame<=0) or
     (D.Frame>D.Limit-4-RequestWords) then D.Trap(2);
  Base := D.Frame+4;
  R := PRequest(@D.MX[Base]);
  if PC>=PageReady then begin
    if (PC>Released) or (D.Reserve(0)<>Base+RequestWords) then D.Trap(2);
    case PC of
      PageReady: begin
        if Pages>=256 then D.Trap(2);
        if Pages=0 then begin
          Ptr := Allocated(PageWords+MaxWords);
          D.MX[D.Global(FreeLists)] := Ptr+PageWords;
          for I := 0 to MaxWords-1 do D.MX[Ptr+PageWords+I] := 0;
        end else Ptr := Allocated(PageWords);
        for I := 0 to PageWords-1 do D.MX[Ptr+I] := 0;
        D.MX[D.Global(Directory+Pages)] := Ptr;
        Inc(Pages);
        D.MX[D.Global(13)] := Pages;
        if Extend then Exit;
      end;
      TextReady,CopyReady: begin
        Ptr := Allocated(PoolWords+1);
        D.MX[Ptr+PoolWords] := D.MX[D.Global(FirstPool)];
        D.MX[D.Global(FirstPool)] := Ptr;
        D.MX[D.Global(PoolCursor)] := Ptr;
        D.MX[D.Global(PoolLeft)] := PoolWords;
        if PC=TextReady then begin
          if Extend then Exit;
        end else if DeleteRows then Exit;
      end;
      Refreshed: begin
        Flush;
        if DeleteRows then Exit;
      end;
      AreaReady: begin
        if (R^.Count<=0) or (R^.Count>D.Limit-2) then D.Trap(2);
        Ptr := Allocated(R^.Count+2);
        D.MX[Ptr] := D.MX[D.Global(12)];
        D.MX[Ptr+1] := R^.Count;
        D.MX[D.Global(12)] := Ptr;
        D.WriteWord(R^.Target,Ptr+2);
      end;
    end;
  end else begin
    N := 1;
    while (N<=14) and (PC<>EditorMemoryEntry[N]) do Inc(N);
    if N>14 then D.Trap(1);
    Flush;
    case N of
      1: begin
        Value := D.Argument() and $FFFFFF;
        if Cur<=Last then begin
          Row := Slot(Cur)+1;
          D.MX[Row] := D.MX[Row] or (LongInt(Cardinal(Value) shl 8));
        end;
      end;
      2: if Cur<=Last then D.ResultWord(Cardinal(D.MX[Slot(Cur)+1]) shr 8)
         else D.ResultWord(0);
      3: D.ResultWord(MaxLine);
      4: begin
        Cur := D.Argument();
        if Cur<0 then Cur := 0;
        if Cur>MaxLine then Cur := MaxLine;
      end;
      5: D.ResultWord(Size(Cur));
      6,7: begin
        Count := D.Argument();
        Bound := D.Argument();
        W := D.Argument();
        if Count<0 then D.Trap(2);
        if Count>255 then Count := 255;
        if Bound<Count-1 then D.Trap(2);
        if (N=7) and (Last=MaxLine) then D.ResultWord(1)
        else if (N=7) or (Count>0) or (Cur<=Last) then begin
          if D.Reserve(RequestWords)<>Base then D.Trap(2);
          R^.Op := N;
          R^.Count := Count;
          if N=7 then R^.Line := Last+1 else R^.Line := Cur;
          for I := 0 to Count-1 do D.WriteByte(Base+RequestWords-64,I,D.ReadByte(W,I));
          if Extend then Exit;
        end;
      end;
      8,9: begin
        Len := Size(Cur);
        Ptr := Address(Cur);
        if N=8 then begin
          Dest := D.Check(D.Argument());
          Bound := D.Argument();
          W := D.Argument();
        end else begin
          W := D.Global(Buffer);
          Bound := 255;
          D.MX[D.Global(11)] := Cur;
          D.ResultWord(W);
        end;
        if Bound>=0 then begin
          Count := Len;
          if Count>Bound then Count := Bound;
          for I := 0 to Count-1 do D.WriteByte(W,I,D.ReadByte(Ptr,I));
          D.WriteByte(W,Count,0);
        end;
        if N=8 then D.WriteWord(Dest,Len);
      end;
      10: begin
        if D.Reserve(RequestWords)<>Base then D.Trap(2);
        R^.Token := D.Argument();
        R^.After := D.Argument();
        Count := D.Argument();
        if Count<0 then Count := 0;
        if Cur>Last then begin
          if (R^.After>0) and (R^.Token<>GuestNil) then begin
            Refresh(Released);
            Exit;
          end;
        end else begin
          if Count>Last-Cur+1 then Count := Last-Cur+1;
          R^.Line := Cur;
          R^.Index := Cur;
          R^.Count := Count;
          if DeleteRows then Exit;
        end;
      end;
      11: begin
        Count := D.Argument();
        if (Cur<=Last) and (Count>0) then begin
          if Count>MaxLine-Last then D.Trap(2);
          if D.Reserve(RequestWords)<>Base then D.Trap(2);
          R^.Line := Last+Count;
          R^.Op := N;
          R^.Count := Count;
          if Extend then Exit;
        end;
      end;
      12: for I := 10 downto 7 do D.MX[D.Global(I)] := D.Argument();
      13: Search;
      14: begin
        Count := D.Argument();
        W := D.Check(D.Argument());
        if D.Reserve(RequestWords)<>Base then D.Trap(2);
        if Count>0 then begin
          if Count>D.Limit-2 then D.Trap(2);
          R^.Count := Count;
          R^.Target := W;
          Obtain(Count+2,AreaReady);
          Exit;
        end;
        if (Count=0) or (Count=Low(Integer)) then D.TrapValue(0,72);
        Link := D.Global(12);
        for I := 1 to D.Limit div 3 do begin
          Ptr := D.MX[Link];
          if Ptr=GuestNil then Break;
          Block(Ptr,2);
          if Ptr+2=D.MX[W] then begin
            if (D.MX[Ptr+1]<>-Count) or (-Count>D.Limit-2) then D.TrapValue(0,72);
            D.MX[Link] := D.MX[Ptr];
            D.MX[W] := GuestNil;
            R^.Block := Ptr;
            Heap(2,2-Count,Released);
            Exit;
          end;
          Link := Ptr;
        end;
        D.TrapValue(0,72);
      end;
    end;
  end;
  Sync;
  D.ReturnFrame();
end;
