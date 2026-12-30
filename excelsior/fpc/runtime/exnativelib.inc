  {$ifndef EX_RPI_BARE}
  procedure NativeDefinition;
  begin
    if NativeEntry<>0 then Trap('definition entry');
    Push(0);
    ReturnFrame;
  end;
  {$endif}

  procedure NativeStatistics;
  begin
    case NativeEntry of
      0: Push(0);
      1: GetStatistic;
    else Trap('Statistics procedure') end;
    ReturnFrame;
  end;

  {$ifndef EX_RPI_BARE}
  procedure NativeDebug;
  var Last,Source: Integer;
  begin
    case NativeEntry of
      0: Push(0);
      1: begin
        { deBug.print has an empty body. Its VAL format is still read by
          the caller boundary, unlike the open array of arguments. }
        Pop; Pop;
        Last := Pop;
        Source := Pop;
        Addr(Source);
        Addr(Int64(Source)+Last div 4);
        ExDebug.print([],[]);
      end;
    else Trap('deBug procedure') end;
    ReturnFrame;
  end;
  {$endif}

  procedure NativeMyEditor;
  var Hooks: ExMyEditor.TCallbacks;
      Index,Entry: Integer;
      Leave: Boolean;
      FileName: array of AnsiChar;
    procedure ReadName;
    var Text: RawByteString;
    begin
      Text := PopText;
      SetLength(FileName,Length(Text)+1);
      if Length(Text)>0 then System.Move(Text[1],FileName[0],Length(Text));
      FileName[High(FileName)] := #0;
    end;
    function Token(N: Integer): Integer;
    begin
      Result := (N shl 24) or (Current+1);
    end;
  begin
    Entry := NativeEntry;
    case Entry of
      0: begin
        { Guest slots may subsequently be replaced by the active editor.
          Never expose a host procedure pointer in guest memory. }
        for Index := 2 to 17 do Mem[Global(Index)] := Token(5);
        {$ifdef EX_STATIC_UNITS}
        if (KernelIndex>=0) and ((EntryName='turbohi') or (EntryName='turbo2x')) then
          for Index:=2 to 17 do if Index in [2,3,4,6,16,17] then
            Mem[Global(Index)]:=Token(32+Index);
        {$endif}
        Mem[Global(18)] := Token(3);
        Mem[Global(19)] := Token(2);
        Mem[Global(20)] := Token(4);
        Mem[Global(21)] := Token(1);
        Push(0);
      end;
      1..4: begin
        ExMyEditor.Init(Hooks);
        case Entry of
          1: Hooks.f_start();
          2: begin
            Leave := Pop<>0;
            ReadName;
            Push(Ord(Hooks.f_onwrite(FileName,Leave)));
          end;
          3: begin ReadName; Push(Ord(Hooks.f_onread(FileName))) end;
          4: Push(Ord(Hooks.f_onbreak()));
        end;
      end;
      5: Trap('TRAP 81');
    else Trap('myEditor procedure') end;
    ReturnFrame;
  end;

  {$ifndef EX_RPI_BARE}
  procedure NativeRealMath;
  type TFloatWord = record
    case Boolean of
      False: (Bits: LongInt);
      True: (Value: Single);
    end;
  var N,Last,Source,Lo,Hi: Integer;
      X,Y,R: TFloatWord;
      Values: array of Single;
  begin
    N := NativeEntry;
    if N=0 then Push(0)
    else if N=1 then begin
      Last := Pop;
      Source := Pop;
      Hi := Addr(Pop);
      Lo := Addr(Pop);
      if Last>=0 then begin
        Addr(Source);
        Addr(Int64(Source)+Last);
        SetLength(Values,Last+1);
        System.Move(Mem[Source],Values[0],Length(Values)*SizeOf(Single));
      end;
      ExRealMath.Ext(X.Value,Y.Value,Values);
      Mem[Lo] := X.Bits;
      Mem[Hi] := Y.Bits;
    end else begin
      if N in [10,11,17,20] then Y.Bits := Pop;
      X.Bits := Pop;
      try
        case N of
          2: R.Value := ExRealMath.Sqrt(X.Value);
          3: R.Value := ExRealMath.Sin(X.Value);
          4: R.Value := ExRealMath.Cos(X.Value);
          5: R.Value := ExRealMath.Tg(X.Value);
          6: R.Value := ExRealMath.Ctg(X.Value);
          7: R.Value := ExRealMath.ArcTg(X.Value);
          8: R.Value := ExRealMath.ArcSin(X.Value);
          9: R.Value := ExRealMath.ArcCos(X.Value);
          10: R.Value := ExRealMath.Max(X.Value,Y.Value);
          11: R.Value := ExRealMath.Min(X.Value,Y.Value);
          12: R.Value := ExRealMath.RTod(X.Value);
          13: R.Value := ExRealMath.DTor(X.Value);
          14: R.Bits := ExRealMath.Round(X.Value);
          15: R.Value := ExRealMath.Exp2(X.Value);
          16: R.Value := ExRealMath.Exp(X.Value);
          17: R.Value := ExRealMath.Pow(X.Value,Y.Value);
          18: R.Value := ExRealMath.Ln(X.Value);
          19: R.Value := ExRealMath.Lg(X.Value);
          20: R.Value := ExRealMath.Log(X.Value,Y.Value);
        else Trap('realMath private procedure') end;
      except
        on E: EMathError do
          case N of
            2,15: Trap('TRAP 66');
            18..20: Trap('TRAP 79');
          else Trap('realMath '+E.Message) end;
        on E: ERangeError do Trap('realMath '+E.Message);
      end;
      Push(R.Bits);
    end;
    ReturnFrame;
  end;
  {$endif}
