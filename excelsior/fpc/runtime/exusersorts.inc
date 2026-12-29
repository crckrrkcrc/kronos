procedure Run75(var PC: Integer; const D: TDirectContext);
{ Sorts callbacks leave the ARM entry through IndirectCall. Keep the
  continuation state on the caller's MX stack, including pending partitions. }
const
  LeftCompared = 1000;
  RightCompared = 1001;
  PairExchanged = 1002;
  RootExchanged = 1003;
  ChildrenCompared = 1004;
  ParentCompared = 1005;
  ChildExchanged = 1006;
type
  PSortState = ^TSortState;
  TSortState = record
    Kind,Context,Count,CompareToken,SwapToken: Integer;
    Depth,Left,Right,I,J,Pivot: Integer;
    Root,Limit: Integer;
  end;
const
  StateWords = SizeOf(TSortState) div SizeOf(Integer);
var
  State: PSortState;
  Base,N,Bound: Integer;

  function Rank(Code: Integer): Integer;
  var K: Integer;
  begin
    Result := Code;
    if N=5 then Exit;
    if (N=7) and (Code>=97) and (Code<=122) then Exit(Code-32);
    { The original Sorts pool holds the two KOI8-R alphabets. }
    if Code>=192 then
      for K := 0 to 31 do begin
        if D.ReadByte(D.Pool(),8+K)=Code then begin
          if N=7 then Exit(192+K) else Exit(224+K);
        end;
        if D.ReadByte(D.Pool(),44+K)=Code then Exit(192+K);
      end;
  end;

  procedure CompareStrings;
  var A,B,HighA,HighB,K,X,Y: Integer;
    function TextLimit(Address,Upper: Integer): Integer;
    var Index: Integer;
    begin
      if Upper<0 then Exit(-1);
      if (Upper>1048576) or (Address<=0) or (Address>=D.Limit) then D.Trap(2);
      Result := (D.Limit-Address)*4-1;
      if Upper<Result then Result := Upper;
      if Result=1048576 then begin
        for Index := 0 to Result do
          if D.ReadByte(Address,Index)=0 then Exit;
        D.Trap(2);
      end;
    end;
  begin
    HighB := D.Argument();
    B := D.Argument();
    HighA := D.Argument();
    A := D.Argument();
    HighB := TextLimit(B,HighB);
    HighA := TextLimit(A,HighA);
    K := 0;
    repeat
      if K<=HighA then X := Rank(D.ReadByte(A,K)) else X := 0;
      if K<=HighB then Y := Rank(D.ReadByte(B,K)) else Y := 0;
      Inc(K);
    until (X=0) or (X<>Y);
    D.ResultWord(X-Y);
  end;

  procedure CheckIndex(Index: Integer);
  begin
    if (Index<0) or (Index>=State^.Count) then D.Trap(2);
  end;

  procedure Callback(I,J,Resume: Integer);
  begin
    CheckIndex(I);
    CheckIndex(J);
    if (Resume=PairExchanged) or (Resume=RootExchanged) or (Resume=ChildExchanged) then
      D.Store(State^.SwapToken)
    else D.Store(State^.CompareToken);
    if State^.Kind<=2 then begin
      D.ResultWord(State^.Context);
      D.ResultWord(I);
      D.ResultWord(J);
    end else begin
      D.ResultWord(D.ReadWord(State^.Context+I));
      D.ResultWord(D.ReadWord(State^.Context+J));
    end;
    PC := Resume;
    D.IndirectCall();
  end;

  function Exchange(I,J,Resume: Integer): Boolean;
  var Temp: Integer;
  begin
    Result := State^.Kind<=2;
    if Result then begin
      Callback(I,J,Resume);
      Exit;
    end;
    CheckIndex(I);
    CheckIndex(J);
    Temp := D.ReadWord(State^.Context+I);
    D.WriteWord(State^.Context+I,D.ReadWord(State^.Context+J));
    D.WriteWord(State^.Context+J,Temp);
  end;

  procedure QuickSort;
  label StartRange,ScanLeft,ScanRight,Advance;
  begin
    with State^ do begin
      case PC of
        LeftCompared:
          if D.Argument()<0 then begin Inc(I); goto ScanLeft end
          else goto ScanRight;
        RightCompared:
          if D.Argument()<0 then begin Dec(J); goto ScanRight end;
        PairExchanged: goto Advance;
      else goto StartRange end;
      if I<=J then begin
        if I<>J then begin
          if Pivot=I then Pivot:=J else if Pivot=J then Pivot:=I;
          if Exchange(I,J,PairExchanged) then Exit;
        end;
      Advance:
        Inc(I);
        Dec(J);
        if I<=J then goto ScanLeft;
      end;
      { Visit the left partition before the right, even for equal keys. }
      if Left<J then begin
        if I<Right then begin
          D.Store(I);
          D.Store(Right);
          Inc(Depth);
        end;
        Right := J;
      end else if I<Right then Left := I
      else if Depth>0 then begin
        Right := D.Take();
        Left := D.Take();
        Dec(Depth);
      end else begin
        D.ReturnFrame();
        Exit;
      end;
      StartRange:
        if (Left<0) or (Left>=Right) or (Right>=Count) then D.Trap(2);
        I := Left;
        J := Right;
        Pivot := Left+(Right-Left) div 2;
      ScanLeft:
        Callback(I,Pivot,LeftCompared);
        Exit;
      ScanRight:
        Callback(Pivot,J,RightCompared);
        Exit;
    end;
  end;

  procedure HeapSort;
  label Sift,CompareParent,NextRoot;
  begin
    with State^ do begin
      case PC of
        RootExchanged: begin I:=0; goto Sift end;
        ChildrenCompared: begin
          if D.Argument()<0 then Inc(J);
          goto CompareParent;
        end;
        ParentCompared:
          if D.Argument()>=0 then goto NextRoot
          else if Exchange(I,J,ChildExchanged) then Exit;
      else if PC<>ChildExchanged then goto NextRoot end;
      I := J;
      Sift:
      if I<Limit div 2 then begin
        J := 2*I+1;
        if J+1<Limit then begin
          Callback(J,J+1,ChildrenCompared);
          Exit;
        end;
      CompareParent:
        Callback(I,J,ParentCompared);
        Exit;
      end;
      NextRoot:
      if Root>0 then begin
        Dec(Root);
        I := Root;
      end else if Limit>1 then begin
        Dec(Limit);
        I := 0;
        if Exchange(0,Limit,RootExchanged) then Exit;
      end else begin
        D.ReturnFrame();
        Exit;
      end;
      goto Sift;
    end;
  end;

begin
  if (D.Frame<0) or (D.Frame>D.Limit-4-StateWords) then D.Trap(2);
  Base := D.Frame+4;
  State := PSortState(@D.MX[Base]);
  if (PC>=LeftCompared) and (PC<=ChildExchanged) then begin
    with State^ do begin
      if (Kind<1) or (Kind>4) or (Count<2) or (Count>D.Limit) or
         (Depth<0) or (Depth>Count) or (Depth>(D.Limit-Base-StateWords) div 2) or
         (D.Reserve(0)<>Base+StateWords+2*Depth) then D.Trap(2);
      if Kind in [1,3] then begin
        if (PC>PairExchanged) or (Left<0) or (Right>=Count) or
           (Left>=Right) or (I<Left) or (I>Right) or (J<Left) or (J>Right) or
           (Pivot<Left) or (Pivot>Right) then D.Trap(2);
      end else begin
        if (PC<RootExchanged) or (Depth<>0) or (Limit<1) or (Limit>Count) or
           (Root<0) or (Root>Count div 2) or (I<0) or (I>=Limit) or
           (J<0) or (J>=Count) then D.Trap(2);
      end;
    end;
  end else begin
    N := 0;
    while (N<=7) and (SortEntry[N]<>PC) do Inc(N);
    case N of
      0: begin D.ResultWord(0); D.ReturnFrame(); Exit end;
      5..7: begin CompareStrings; D.ReturnFrame(); Exit end;
      1..4: begin
        if D.Reserve(StateWords)<>Base then D.Trap(2);
        State^.Kind := N;
        if N<=2 then State^.SwapToken := D.Argument();
        State^.CompareToken := D.Argument();
        State^.Count := D.Argument();
        if N>2 then Bound := D.Argument();
        State^.Context := D.Argument();
        if (State^.Count<0) or (State^.Count>D.Limit) then D.Trap(2);
        if (N>2) and (State^.Count>0) and (State^.Count-1>Bound) then D.Trap(2);
        if (N>2) and (State^.Count=1) and
           ((State^.Context<=0) or (State^.Context>=D.Limit)) then D.Trap(2);
        if State^.Count<2 then begin D.ReturnFrame(); Exit end;
        State^.Depth := 0;
        State^.Left := 0;
        State^.Right := State^.Count-1;
        State^.Root := State^.Count div 2;
        State^.Limit := State^.Count;
      end;
    else D.Trap(0) end;
  end;
  if (State^.Kind>2) and ((State^.Context<=0) or
      (State^.Context>D.Limit-State^.Count)) then D.Trap(2);
  if State^.Kind in [1,3] then QuickSort else HeapSort;
end;
