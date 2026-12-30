  procedure NativeTime;
  var N: Integer;
  begin
    N := NativeEntry;
    if N=0 then Push(0) else TimeCall(N,L);
    ReturnFrame;
  end;

  {$ifndef EX_RPI_BARE}
  procedure NativeStrings;
  var N,Dest,Last,Posn,Count,Source,Limit,Done,Value,Arg,MaxArg,Offset: Integer;
      Dst,Src,Pattern: TMxString;
      Text,Fmt: RawByteString;
      OK: Boolean;
      Ch: AnsiChar;
      Num: Cardinal;
      RealValue: Single;
    procedure Buffer(var Data: TMxString; W,Bound: Integer);
    begin
      if Bound<0 then begin Data := nil; Exit end;
      ByteIndex(W,Bound);
      SetLength(Data,Bound+1);
      System.Move(Mem[W],Data[0],Length(Data));
    end;
    procedure ReadSourceBuffer;
    begin
      Limit := Pop; Source := Pop;
      Buffer(Src,Source,Limit);
    end;
    procedure Destination(Spilled: Boolean);
    begin
      if Spilled then begin Dest := Mem[Addr(L-1)]; Last := Mem[Addr(L-2)] end
      else begin Last := Pop; Dest := Pop end;
      Buffer(Dst,Dest,Last);
    end;
    procedure Save;
    begin
      if Length(Dst)>0 then System.Move(Dst[0],Mem[Dest],Length(Dst));
    end;
  begin
    N := NativeEntry;
    case N of
      0: Push(0);
      1: begin ReadSourceBuffer; Push(ExStrings.Len(Src)) end;
      2,3: begin
        ReadSourceBuffer; Destination(False);
        if N=2 then ExStrings.App(Dst,Src) else ExStrings.Copy(Dst,Src);
        Save;
      end;
      4..6: begin
        MaxArg := Pop; Arg := Pop; Fmt := PopText;
        if N=6 then Posn := Addr(Pop);
        Destination(True);
        Text := Formatted(Fmt,Arg,MaxArg,True);
        if N=6 then Offset := Mem[Posn]
        else if N=5 then Offset := ExStrings.Len(Dst) else Offset := 0;
        if Offset<0 then Trap('image offset');
        if Offset<=Last then begin
          Count := Length(Text);
          if Count>Last-Offset then Count := Last-Offset;
          if Count>0 then System.Move(Text[1],Dst[Offset],Count);
          Inc(Offset,Count); Dst[Offset] := #0;
          Save;
          if N=6 then Mem[Posn] := Offset;
        end;
      end;
      7,8: begin
        Count := Pop; Posn := Pop; Destination(False);
        if N=7 then ExStrings.Delete(Dst,Posn,Count)
        else ExStrings.Insert(Dst,Posn,Count);
        Save;
      end;
      9..11: begin
        Count := Pop; Posn := Pop; ReadSourceBuffer; Destination(True);
        case N of
          9: ExStrings.Sub_Str(Dst,Src,Posn,Count);
          10: ExStrings.Sub_Arr(Dst,Src,Posn,Count);
          11: ExStrings.Replace(Dst,Src,Posn,Count);
        end;
        Save;
      end;
      12,13: begin
        Ch := Chr(Pop); Posn := Addr(Pop); ReadSourceBuffer;
        if N=12 then ExStrings.Skip(Src,Mem[Posn],Ch)
        else ExStrings.Search(Src,Mem[Posn],Ch);
      end;
      14: begin
        Done := Addr(Pop); ReadSourceBuffer; Pattern := Src;
        Posn := Addr(Pop); Destination(True);
        ExStrings.Scan(Dst,Mem[Posn],Pattern,OK);
        Mem[Done] := Ord(OK);
      end;
      15,16: begin
        Done := Addr(Pop); Posn := Addr(Pop); ReadSourceBuffer; Value := Addr(Pop);
        if N=15 then begin
          Num := Cardinal(Mem[Value]);
          ExStrings.IScan(Num,Src,Mem[Posn],OK);
          Mem[Value] := LongInt(Num);
        end else begin
          System.Move(Mem[Value],RealValue,4);
          ExStrings.RScan(RealValue,Src,Mem[Posn],OK);
          System.Move(RealValue,Mem[Value],4);
        end;
        Mem[Done] := Ord(OK);
      end;
      17: begin
        Count := Pop; Posn := Pop; ReadSourceBuffer; Offset := Pop; Destination(True);
        if (Posn<0) or (Offset<0) then Trap('move offset');
        if (Count>0) and (Posn<=Limit) and (Offset<=Last) then begin
          if Count>Limit-Posn+1 then Count := Limit-Posn+1;
          if Count>Last-Offset+1 then Count := Last-Offset+1;
          ExLowLevel.ForwardBytes(Mem,ByteIndex(Dest,Offset),ByteIndex(Source,Posn),Count);
        end;
      end;
    else Trap('Strings private procedure') end;
    ReturnFrame;
  end;
  {$endif}

  procedure RunBlock; forward;
  procedure NativeScreen; forward;
  procedure NativeHeap; forward;
  type TCADAction = (cadMove, cadInsert, cadDelete, cadRadius, cadDiameter);
  procedure NativeCAD(Action: TCADAction); forward;
  {$I exlabtam.inc}
  procedure HostedKernel; forward;
  function ImportsAPI: TImports; forward;
  procedure HostedPedMouse;
  var N: Integer;
  begin
    N:=NativeEntry;
    case N of
      0: begin Mem[Global(2)]:=1; Push(0) end;
      1: begin
        LegacyMouse(1);
        Push(Ord(not LegacyEvent))
      end;
      2,3: LegacyMouse(N);
      4,5: begin
        repeat
          LegacyMouse(4);
          if Finished then Exit;
          if not LegacyEvent then ExCheckpoint
        until LegacyEvent;
        if N=5 then begin Push(LegacyKey); LegacyEvent:=False end
      end
    else Trap('private pedMouse entry') end;
    ReturnFrame
  end;

  procedure DispatchBlock;
  begin
    if Current=KernelIndex then HostedKernel else
    if (KernelIndex>=0) and (M.Name='Heap') then NativeHeap else
    if (KernelIndex>=0) and (M.Name='LabtamVDU') then HostedLabtam else
    if (KernelIndex>=0) and (M.Name='pedMouse') then HostedPedMouse else
    if ((EntryName='bcad') or (KernelIndex>=0)) and (M.Name='Screen') then NativeScreen else RunBlock;
  end;

  { A guest writer can itself format data. Use the saved frame as the
    return boundary and keep nested calls within a shared execution budget. }
  procedure GuestCallback(Token,ArgCount,Results: Integer);
  var Frame,OldS,OldSP,OldStart,OldDepth: Integer;
  begin
    Frame := L; OldSP := SP-ArgCount; OldS := S; OldStart := Start;
    if CallbackDepth>=32 then Trap('callback nesting');
    OldDepth := CallbackDepth;
    Inc(CallbackDepth);
    Invoke((Token and $FFFFFF)-1,Cardinal(Token) shr 24);
    while (L<>Frame) and not Finished do begin
      Inc(CallbackSteps);
      if CallbackSteps>40000000 then Trap('callback instruction limit');
      if CallbackSteps mod 1024=0 then ExCheckpoint;
      Start := PC;
      DispatchBlock;
    end;
    { A reaction may already have restored the caller depth. }
    CallbackDepth := OldDepth;
    Start := OldStart;
    if not Finished and ((SP<>OldSP+Results) or (S<>OldS)) then Trap('callback stack');
  end;

  {$ifndef EX_RPI_BARE}
  procedure NativeFormats;
  var Text,Fmt: RawByteString;
      Last,Arg,Writer,Param,Dest,OldS,Offset,Count: Integer;
  begin
    case NativeEntry of
      0: Push(0);
      1: begin
        Last := Pop; Arg := Pop; Fmt := PopText; Writer := Pop;
        Param := Mem[Addr(L-1)];
        Text := Formatted(Fmt,Arg,Last,True);
        OldS := S;
        Dest := Reserve(33);
        Offset := 0;
        while Offset<Length(Text) do begin
          Count := Length(Text)-Offset;
          if Count>128 then Count := 128;
          System.Move(Text[Offset+1],Mem[Dest],Count);
          PByte(@Mem[Dest])[Count] := 0;
          Push(Param); Push(Dest); Push(Count); Push(0); Push(Count);
          GuestCallback(Writer,5,0);
          if Finished then Exit;
          Inc(Offset,Count);
        end;
        S := OldS;
      end;
    else Trap('Formats private procedure') end;
    ReturnFrame;
  end;
  procedure NativeArgs;
  var N,K: Integer;
  begin
    N := NativeEntry;
    if N=0 then Push(0) else ArgsCall(N,L);
    if N in [0,1,2,6,7] then begin
      Words := Allocate(Length(Task.Args.Words)*2);
      for K := 0 to High(Task.Args.Words) do
        PutString(Words+K*2,EncodePath(Task.Args.Words[K]));
      Mem[Global(2)] := Words;
      Mem[Global(3)] := High(Task.Args.Words);
    end;
    ReturnFrame;
  end;

  procedure NativeRegExpr;
  var N,Id,W,Offset,Dest,Last,Err: Integer;
      Text,Model: RawByteString;
      OK: Boolean;
    function Checked(Index: Integer): Integer;
    begin
      if (Index<=0) or (Index>Length(Patterns)) or not Patterns[Index-1].Live then
        Trap('TRAP 79');
      Result := Index-1;
    end;
  begin
    N := NativeEntry;
    if N in [0,1,3,4,5,6] then Mem[Global(3)] := 1;
    case N of
      0: begin
        Mem[Global(2)] := GuestNil;
        Mem[Global(4)] := 0; Mem[Global(5)] := 0;
        Push(0);
      end;
      1: begin
        W := Addr(Pop); Text := PopText;
        if Length(Patterns)>=Length(Mem) then Trap('expression table full');
        Id := Length(Patterns);
        SetLength(Patterns,Id+1);
        OK := Patterns[Id].Expr.Compile(Text,Err);
        Patterns[Id].Live := OK;
        if OK then Mem[W] := Id+1
        else begin
          Mem[W] := GuestNil; Mem[Global(3)] := 0;
          Mem[Global(4)] := Err; Mem[Global(5)] := K_bad_parm;
        end;
      end;
      2: begin Id := Checked(Pop); Push(Ord(Patterns[Id].Expr.Constant)) end;
      3: begin
        Offset := Pop; Text := PopText; Id := Checked(Pop);
        Push(Ord(Patterns[Id].Expr.Match(Text,Offset)));
      end;
      4,5: begin
        Offset := Pop; Id := Checked(Pop);
        if (Offset<0) or (Offset>9) then Trap('capture index');
        with Patterns[Id].Expr.Captures[Offset] do
          if N=4 then Push(Count) else Push(Offset);
      end;
      6: begin
        Last := Pop; Dest := Pop; Model := PopText;
        Id := Checked(Mem[Addr(L-3)]);
        W := Mem[Addr(L-2)];
        if (W< -1) or (W>1048576) then Trap('substitution length');
        if W<0 then Text := '' else Text := TextAt(Mem[Addr(L-1)],W+1);
        PutText(Dest,Last,Patterns[Id].Expr.Substitute(Text,Model));
      end;
      7: begin
        W := Addr(Pop);
        if Mem[W]<>GuestNil then begin
          Id := Checked(Mem[W]);
          Patterns[Id].Expr.Dispose;
          Patterns[Id].Live := False; Mem[W] := GuestNil;
        end;
      end;
    else Trap('regExpr private procedure') end;
    ReturnFrame;
  end;
  {$endif}

  {$ifndef EX_RPI_BARE}
  procedure NativeSorts;
  var N,Context,Count,CompareToken,SwapToken,Bound,K,X,Y: Integer;
      Left,Right: RawByteString;
    function Compare(I,J: Integer): Integer;
    begin
      if Finished then Exit(0);
      if (I<0) or (I>=Count) or (J<0) or (J>=Count) then Trap('sort comparator');
      if N<=2 then begin
        Push(Context); Push(I); Push(J);
        GuestCallback(CompareToken,3,1);
      end else begin
        Push(Mem[Context+I]); Push(Mem[Context+J]);
        GuestCallback(CompareToken,2,1);
      end;
      if Finished then Exit(0);
      Result := Pop;
    end;
    procedure Exchange(I,J: Integer);
    var Temp: Integer;
    begin
      if Finished then Exit;
      if N<=2 then begin
        Push(Context); Push(I); Push(J);
        GuestCallback(SwapToken,3,0);
      end else begin
        Temp := Mem[Context+I]; Mem[Context+I] := Mem[Context+J]; Mem[Context+J] := Temp;
      end;
    end;
    function Rank(Code: Integer): Integer;
    var I: Integer;
    begin
      Result := Code;
      if N=5 then Exit;
      if (N=7) and (Code>=97) and (Code<=122) then Dec(Result,32);
      { The two KOI8-R alphabets are constants in the original Sorts pool. }
      if Code>=192 then
        for I := 0 to 31 do begin
          if M.Data[64+8+I]=Code then begin
            if N=7 then Exit(192+I) else Exit(224+I);
          end;
          if M.Data[64+44+I]=Code then Exit(192+I);
        end;
    end;
  begin
    N := NativeEntry;
    case N of
      0: Push(0);
      1..4: begin
        if N<=2 then SwapToken := Pop;
        CompareToken := Pop;
        Count := Pop;
        if N>2 then Bound := Pop;
        Context := Pop;
        if (Count<0) or (Count>Length(Mem)) then Trap('sort length');
        if (N>2) and (Count>0) then begin
          if Count-1>Bound then Trap('sort bound');
          Addr(Context); Addr(Int64(Context)+Count-1);
        end;
        ExSorts.SortIndices(Count,N in [2,4],@Compare,@Exchange);
        if Finished then Exit;
      end;
      5..7: begin
        Right := PopText; Left := PopText;
        K := 1;
        repeat
          if K>Length(Left) then X := 0 else X := Rank(Ord(Left[K]));
          if K>Length(Right) then Y := 0 else Y := Rank(Ord(Right[K]));
          Inc(K);
        until (X=0) or (X<>Y);
        Push(X-Y);
      end;
    else Trap('Sorts private procedure') end;
    ReturnFrame;
  end;
  procedure NativeFsWalk;
  var N,Id,Dest,Last,W,Posn: Integer;
      FilesOnly,Found: Boolean;
      Value: RawByteString;
      Mode: TExBits;
      Code: Cardinal;
  begin
    N := NativeEntry;
    Code := K_ok;
    case N of
      0: begin Mem[Global(2)] := GuestNil; Push(0) end;
      1: begin
        FilesOnly := Pop<>0; Value := PopText; Dest := Addr(Pop);
        Id := 0;
        while (Id<Length(Walks)) and Walks[Id].Live do Inc(Id);
        if Id>=Length(Mem) then Trap('walk table full');
        if Id=Length(Walks) then SetLength(Walks,Id+1);
        Code := Walks[Id].Cursor.Start(Value,FilesOnly,Posn);
        Walks[Id].Live := Code=K_ok;
        Walks[Id].InDir := False;
        Mem[Global(3)] := Posn;
        if Code=K_ok then Mem[Dest] := Id+1 else Mem[Dest] := GuestNil;
      end;
      2..4: Trap('HALT 100h'); { as in fsWalk.m }
      5..16: begin
        if N=9 then W := Addr(Pop);
        if N in [7..10,12,13] then begin Last := Pop; Dest := Pop end;
        if N=10 then Value := PopText;
        if N in [14,16] then W := Addr(Pop);
        if N=16 then Id := Mem[W] else Id := Pop;
        if (Id<=0) or (Id>Length(Walks)) or not Walks[Id-1].Live then Trap('TRAP 79');
        if (N in [5,15,16]) and (Walks[Id-1].Handle<>nil) then begin
          ImportsAPI.Call('BIO.close',[Walks[Id-1].Handle]);
          Walks[Id-1].Handle := nil;
        end;
        with Walks[Id-1] do case N of
          5: begin InDir := Cursor.Advance(Task.Files,Code); Push(Ord(InDir)) end;
          6: if InDir then begin
            if Handle=nil then begin
              Handle := Num(-1);
              ImportsAPI.Call('BIO.open',[Handle,TextValue(DecodePath(Cursor.Path)),TextValue('r')]);
            end;
            if Handle.V.N<0 then Push(GuestNil) else Push(Handle.V.N);
          end else Push(GuestNil);
          7: PutText(Dest,Last,Cursor.Path);
          8: PutText(Dest,Last,ExtractFileName(Cursor.Path));
          9: begin
            Found := Cursor.Next(Value,Mode);
            if Found then begin PutText(Dest,Last,Value); Mem[W] := Integer(Mode) end;
            Push(Ord(Found));
          end;
          10: PutText(Dest,Last,Cursor.Substitute(Value));
          11: Cursor.RestartDir;
          12: PutText(Dest,Last,JoinPath(Cursor.Path,Cursor.EntryName));
          13: PutText(Dest,Last,Cursor.EntryName);
          14: Mem[W] := Integer(Cursor.EntryMode);
          15: begin Cursor.RestartWalk; InDir := False end;
          16: begin Cursor := Default(TWalkTree); Live := False; Mem[W] := GuestNil end;
        end;
      end;
    else Trap('fsWalk entry') end;
    Mem[Global(4)] := Ord(Code=K_ok);
    Mem[Global(5)] := Integer(Code);
    ReturnFrame;
  end;
  {$else}
  {$I exwalkservices.inc}
  {$endif}
