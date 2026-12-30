procedure Run63(var PC: Integer; const D: TDirectContext);
const
  Flushed = 10000;
  Resized = 10001;
  Positioned = 10002;
  Written = 10003;
  Restored = 10004;
  Trimmed = 10005;
  GuestNil = $7FFFFF80;
  MaxLine = 16383;
type
  PLayout = ^TLayout;
  TLayout = record
    Mode,Par,L0,C0,L1,C1,LineVar,ColVar,Used,EndColumn,Next,Index: Integer;
    Shift,FinalRow,First,Size: Integer;
    Joined: array[0..511] of Cardinal;
    Output: array[0..63] of Integer;
  end;
  TRow = record
    Address,Len: Integer;
  end;
const
  LayoutWords = SizeOf(TLayout) div 4;
  OutputOffset = LayoutWords-64;
var
  Base,Top,Last,Diff,Buffer: Integer;
  S: PLayout;

  { Run62 owns the directory. Reading the input in place keeps the cursor
    stable and avoids a guest call for every byte of the paragraph. }
  function Row(Line: Integer): TRow;
  var Page,Slot: Integer;
  begin
    Result.Len := 0;
    Result.Address := 0;
    if Line>Last then Exit;
    if (Line<0) or (Line>MaxLine) then D.Trap(2);
    Page := D.ExternalWord(1,92+Line div 64);
    if (Page<=0) or (Page>D.Limit-128) then D.Trap(2);
    Slot := Page+2*(Line and 63);
    Result.Len := D.MX[Slot+1] and 255;
    Result.Address := D.MX[Slot];
    if (Result.Len>0) and ((Result.Address<=0) or
       (Result.Address>D.Limit-Result.Len div 4-1)) then D.Trap(2);
  end;

  procedure Centre;
  var Text: TRow;
      I,J,W,Width,Margin,P: Integer;
  begin
    Text := Row(S^.L0);
    I := 0;
    J := Text.Len-1;
    while (I<Text.Len) and (D.ReadByte(Text.Address,I)=32) do Inc(I);
    while (J>=0) and (D.ReadByte(Text.Address,J)=32) do Dec(J);
    W := J-I+1;
    Width := S^.C1-S^.C0+1;
    if (W<0) or (W>Width) then Exit;
    Margin := S^.C0+(Width-W) div 2;
    P := Buffer;
    S^.Size := Margin+W;
    S^.Used := 1;
    for J := 0 to Margin-1 do D.WriteByte(P,J,32);
    for J := 0 to W-1 do D.WriteByte(P,Margin+J,D.ReadByte(Text.Address,I+J));
  end;

  { Store a source position (14-bit row and 8-bit column) and the number
    of bytes before justification (8 bits). No paragraph-sized text copy. }
  procedure Plan;
  var
    Previous,Current: Byte;
    Margin,Width,Words,Used,L,I,NextColumn,WordSize: Integer;
    Text,Next: TRow;
    FirstByte,WordStart,FirstPart,SecondStart: Integer;

    function Letter(C: Byte): Boolean;
    begin
      Result := (C>=$C0) or ((C>=97) and (C<=122));
    end;

    procedure Flush(FinalRow: Boolean);
    begin
      if Words=0 then Exit;
      if (S^.Used>MaxLine) or (D.Reserve(1)<>Top) then D.Trap(2);
      D.MX[Top] := FirstByte or (Used shl 22);
      Inc(Top);
      Inc(S^.Used);
      if FinalRow then begin
        S^.FinalRow := 1;
        S^.EndColumn := Margin+Used;
      end;
      Margin := S^.C0;
      Width := S^.C1-Margin+1;
      Words := 0;
      Used := 0;
    end;

    procedure AppendWord;
    var Posn,Amount: Integer;
    begin
      if (Words>0) and (Used+1+WordSize>Width) and (WordSize<=Width) then Flush(False);
      if Words>0 then Inc(Used);
      Posn := 0;
      while Posn<WordSize do begin
        Amount := Width-Used;
        if Amount>WordSize-Posn then Amount := WordSize-Posn;
        if Used=0 then begin
          if Posn<FirstPart then FirstByte := (L shl 8)+WordStart+Posn
          else FirstByte := ((L+1) shl 8)+SecondStart+Posn-FirstPart;
        end;
        Inc(Posn,Amount);
        Inc(Used,Amount);
        Inc(Words);
        if Used=Width then Flush(False);
      end;
    end;

  begin
    for I := 0 to High(S^.Joined) do S^.Joined[I] := 0;
    S^.FinalRow := 0;
    Previous := 0;
    Margin := S^.Par;
    Width := S^.C1-Margin+1;
    Words := 0;
    Used := 0;
    NextColumn := 0;
    for L := S^.L0 to S^.L1 do begin
      Text := Row(L);
      I := NextColumn;
      NextColumn := 0;
      while I<Text.Len do begin
        while (I<Text.Len) and (D.ReadByte(Text.Address,I)=32) do Inc(I);
        if I>=Text.Len then Break;
        WordStart := I;
        Current := 0;
        WordSize := 0;
        while (I<Text.Len) and (D.ReadByte(Text.Address,I)<>32) do begin
          Previous := Current;
          Current := D.ReadByte(Text.Address,I);
          Inc(WordSize);
          Inc(I);
        end;
        while (I<Text.Len) and (D.ReadByte(Text.Address,I)=32) do Inc(I);
        FirstPart := WordSize;
        SecondStart := 0;
        if (I=Text.Len) and (WordSize>2) and (Current=45)
           and Letter(Previous) and (L<S^.L1) then begin
          Next := Row(L+1);
          while (NextColumn<Next.Len) and (D.ReadByte(Next.Address,NextColumn)=32) do Inc(NextColumn);
          if (NextColumn<Next.Len) and Letter(D.ReadByte(Next.Address,NextColumn)) then begin
            S^.Joined[L shr 5] := S^.Joined[L shr 5] or (Cardinal(1) shl (L and 31));
            SecondStart := NextColumn;
            Dec(WordSize);
            FirstPart := WordSize;
            while (NextColumn<Next.Len) and (D.ReadByte(Next.Address,NextColumn)<>32) do begin
              Inc(WordSize);
              Inc(NextColumn);
            end;
          end;
        end;
        AppendWord;
      end;
    end;
    Flush(True);
  end;

  function TargetLine(N: Integer): Integer;
  begin
    Result := S^.L0+N;
    if Diff<0 then Dec(Result,Diff);
  end;

  function SourceLine(N: Integer): Integer;
  begin
    if (N<0) or (N>=S^.Used) then D.Trap(2);
    Result := ((D.MX[Base+LayoutWords+N] shr 8) and MaxLine)+S^.Shift;
    if Result>S^.L1+S^.Shift then D.Trap(2);
  end;

  { Rebuild just the requested row. At each joined line ending the planner
    has removed one hyphen and the intervening whitespace. }
  procedure Render(N: Integer);
  var Text: TRow;
      Content: array[0..254] of Byte;
      K,L,I,Count,Margin,Gaps,Pad,Spacing,Extra,Dest,Gap: Integer;
      Joined: Boolean;
  begin
    L := SourceLine(N);
    I := D.MX[Base+LayoutWords+N] and 255;
    Count := D.MX[Base+LayoutWords+N] shr 22;
    if N=0 then Margin := S^.Par else Margin := S^.C0;
    if (Count<1) or (Count>S^.C1-Margin+1) then D.Trap(2);
    K := 0;
    Gaps := 0;
    while K<Count do begin
      if L>S^.L1+S^.Shift then D.Trap(2);
      Text := Row(L);
      Joined := (S^.Joined[(L-S^.Shift) shr 5] and
                 (Cardinal(1) shl ((L-S^.Shift) and 31)))<>0;
      if Joined then begin
        while (Text.Len>0) and (D.ReadByte(Text.Address,Text.Len-1)=32) do Dec(Text.Len);
        if Text.Len=0 then D.Trap(2);
        Dec(Text.Len);
      end;
      while (I<Text.Len) and (K<Count) do begin
        while (I<Text.Len) and (D.ReadByte(Text.Address,I)=32) do Inc(I);
        while (I<Text.Len) and (K<Count) and (D.ReadByte(Text.Address,I)<>32) do begin
          Content[K] := D.ReadByte(Text.Address,I);
          Inc(K);
          Inc(I);
        end;
        if (K<Count) and ((I<Text.Len) or not Joined) and (K>0) and
           (Content[K-1]<>32) then begin
          Content[K] := 32;
          Inc(K);
          Inc(Gaps);
        end;
      end;
      Inc(L);
      I := 0;
    end;
    Extra := S^.C1-Margin+1-Count;
    if (N=S^.Used-1) and (S^.FinalRow<>0) then Extra := 0;
    Spacing := 0;
    if Gaps>0 then
      while Extra>=Gaps do begin Dec(Extra,Gaps); Inc(Spacing) end;
    for K := 0 to Margin-1 do D.WriteByte(Buffer,K,32);
    Dest := Margin;
    Gap := 0;
    for K := 0 to Count-1 do begin
      D.WriteByte(Buffer,Dest,Content[K]);
      Inc(Dest);
      if Content[K]=32 then begin
        Pad := Spacing+Ord(Gap<Extra);
        while Pad>0 do begin
          D.WriteByte(Buffer,Dest,32);
          Inc(Dest);
          Dec(Pad);
        end;
        Inc(Gap);
      end;
    end;
    if (N=S^.Used-1) and (S^.FinalRow<>0) then S^.EndColumn := Dest;
    S^.Size := Dest;
  end;

  procedure Jump(Line,Resume: Integer);
  begin
    D.ResultWord(Line);
    PC := Resume;
    D.Invoke(1,4);
  end;

begin
  if PC=EditorTextEntry[0] then begin
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  if (D.Frame<=0) or (D.Frame>D.Limit-4-LayoutWords) then D.Trap(2);
  Base := D.Frame+4;
  S := PLayout(@D.MX[Base]);
  Buffer := Base+OutputOffset;
  Top := D.Reserve(0);
  if (PC=EditorTextEntry[1]) or (PC=EditorTextEntry[2]) then begin
    if D.Reserve(LayoutWords)<>Base then D.Trap(2);
    if PC=EditorTextEntry[1] then begin
      S^.Mode := 1;
      S^.ColVar := D.Check(D.Argument());
      S^.LineVar := D.Check(D.Argument());
      S^.C1 := D.ReadWord(S^.ColVar);
      S^.L1 := D.ReadWord(S^.LineVar);
      S^.C0 := D.Argument();
      S^.L0 := D.Argument();
      S^.Par := D.Argument();
    end else begin
      S^.Mode := 2;
      S^.C1 := D.Argument();
      S^.C0 := D.Argument();
      S^.L0 := D.ExternalWord(1,2);
      S^.L1 := S^.L0;
      S^.Par := 0;
    end;
    { size? writes back a pending adr even if formatting leaves the line intact. }
    PC := Flushed;
    D.Invoke(1,5);
    Exit;
  end;
  if (Top<Base+LayoutWords) or (Top>D.Limit) or
     (S^.L0<0) or (S^.L1<S^.L0) or (S^.L1>MaxLine) or
     (S^.C0<0) or (S^.Par<0) or (S^.C1<S^.C0) or (S^.C1<S^.Par)
     or (S^.C1>254) or not (S^.Mode in [1,2]) then D.Trap(2);
  if PC=Flushed then begin
    D.Argument();
    Last := D.ExternalWord(1,3);
    if (Last< -1) or (Last>MaxLine) or ((S^.Mode=1) and (S^.L1>Last)) then D.Trap(2);
    S^.Used := 0;
    S^.Index := 0;
    S^.Shift := 0;
    S^.Next := 0;
    S^.First := 0;
    S^.EndColumn := S^.C1;
    if S^.Mode=2 then begin
      Centre;
      if S^.Used=0 then begin D.ReturnFrame(); Exit end;
      PC := Positioned;
    end else begin
      Plan;
      if S^.Used-(S^.L1-S^.L0+1)>MaxLine-Last then D.Trap(2);
      Jump(S^.L0,Resized);
      Exit;
    end;
  end;
  if (S^.Index<0) or (S^.Index>S^.Used) or (S^.Used>MaxLine+1-S^.L0) then D.Trap(2);
  if (S^.Mode=1) and (Top<>Base+LayoutWords+S^.Used) then D.Trap(2);
  Diff := S^.Used-(S^.L1-S^.L0+1);
  case PC of
    Resized: begin
      { An insertion shifts all source rows right. Removal waits until the
        input is consumed. Both operations preserve the hosted attributes. }
      if Diff>0 then begin
        S^.Shift := Diff;
        PC := Written;
        D.ResultWord(Diff);
        D.Invoke(1,11);
        Exit;
      end;
      PC := Written;
    end;
    Positioned: begin
      D.ResultWord(Buffer);
      D.ResultWord(255);
      D.ResultWord(S^.Size);
      PC := Written;
      D.Invoke(1,6);
      Exit;
    end;
    Restored: begin
      if Diff<0 then begin
        D.ResultWord(-Diff);
        D.ResultWord(0);
        D.ResultWord(GuestNil);
        PC := Trimmed;
        D.Invoke(1,10);
        Exit;
      end;
      PC := Trimmed;
    end;
    Written,Trimmed: ;
  else D.Trap(1) end;
  if (PC=Written) and (S^.Mode=1) then begin
    Last := D.ExternalWord(1,3);
    if (Last<0) or (Last>MaxLine) or (S^.Shift<0) or (S^.Shift>MaxLine-S^.L1)
       or (S^.Next<0) or (S^.Next>S^.Used) then D.Trap(2);
    { If writing row i would overwrite the start of row i+1, the latter
      must be written first. Source positions are monotonic, so each such
      run can be written backwards, then work continues at the next run. }
    if S^.First=S^.Next then begin
      if S^.Next=S^.Used then begin
        Jump(S^.L0,Restored);
        Exit;
      end;
      Inc(S^.Next);
      while (S^.Next<S^.Used) and (SourceLine(S^.Next)<=TargetLine(S^.Next-1)) do
        Inc(S^.Next);
      S^.Index := S^.Next-1;
    end;
    if (S^.Index<S^.First) or (S^.Index>=S^.Next) then D.Trap(2);
    Render(S^.Index);
    Jump(TargetLine(S^.Index),Positioned);
    if S^.Index=S^.First then S^.First := S^.Next
    else Dec(S^.Index);
    Exit;
  end;
  if PC=Trimmed then begin
    D.WriteWord(S^.LineVar,S^.L0+S^.Used-1);
    D.WriteWord(S^.ColVar,S^.EndColumn);
  end;
  D.ReturnFrame();
end;
