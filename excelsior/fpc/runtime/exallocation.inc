  function ResizeGuest(var Area: TGuestHeap; Operation: Integer; Collect: Boolean): Integer;
  var Dest,Prev,OldCount,Count,HighAddr,Len,Width,Next,K: Integer;
      Bytes: Int64;
  begin
    Result := K_bad_parm;
    HighAddr := 0; Len := 0; OldCount := 0; Prev := GuestNil;
    if Operation=3 then begin
      Width := Pop; Len := Pop; HighAddr := Addr(Pop); Dest := Addr(Pop);
      if (Width<1) or (Len<0) or (Mem[HighAddr]< -1) then Exit;
      Prev := Mem[Dest];
      Bytes := (Int64(Mem[HighAddr])+1)*Width;
      if Bytes>Int64(Length(Mem))*4 then Exit;
      OldCount := (Bytes+3) div 4;
      { MX NEW initializes HIGH to -1. The pointer slot may still contain stack data. }
      if OldCount=0 then Prev:=GuestNil;
      Bytes := Int64(Len)*Width;
      if Bytes>Int64(Length(Mem))*4 then Exit(K_no_memory);
      Count := (Bytes+3) div 4;
    end else begin
      Count := Pop; Dest := Addr(Pop);
      if Count<0 then Exit;
      if Operation=2 then begin
        Prev := Mem[Dest]; OldCount := Count; Count := 0;
        if Prev=GuestNil then Exit(K_ok);
      end;
    end;
    if (Prev<>GuestNil) and not Area.Valid(Prev,OldCount) then Exit;
    if (Prev=GuestNil) and (OldCount<>0) then Exit;
    if Count=OldCount then Next := Prev
    else begin
      Next := GuestNil;
      if Count>0 then begin
        Next := Area.Obtain(Heap,MainStack,Count,OldCount);
        if (Next=0) and Collect and not Collecting then begin
          Collecting := True;
          try
            for K := 0 to High(Collectors) do
              if Collectors[K]<>GuestNil then begin
                GuestCallback(Collectors[K],0,1);
                if Finished then Exit(K_no_memory);
                Pop;
              end;
          finally Collecting := False end;
          if (Prev<>GuestNil) and not Area.Valid(Prev,OldCount) then Exit;
          Next := Area.Obtain(Heap,MainStack,Count,OldCount);
        end;
        if Next=0 then begin
          if Operation=1 then Mem[Dest] := GuestNil;
          Exit(K_no_memory);
        end;
        FillDWord(Mem[Next],Count,0);
        if OldCount>0 then begin
          if OldCount>Count then OldCount := Count;
          CopyWords(Next,Prev,OldCount);
        end;
      end;
      if Prev<>GuestNil then Area.Release(Prev);
    end;
    Mem[Dest] := Next;
    if HighAddr<>0 then Mem[HighAddr] := Len-1;
    Result := K_ok;
  end;

  {$ifdef EX_RPI_BARE}
  {$I exlegacyfinal.inc}
  procedure LegacyTaskService(Op,A,B: Integer);
  var Err: Integer;
  begin
    case Op of
      ioObtainWords,ioReleaseWords: begin
        if Current<>854 then Trap('invalid heap service');
        { ResizeGuest consumes the destination and size from the MX stack. }
        Push(A); Push(B);
        Err := ResizeGuest(UserArea,1+Ord(Op=ioReleaseWords),False);
        if Err<>K_ok then Trap('@cdsHeap allocation '+IntToStr(Err));
      end;
      ioRegisterFinal: begin
        if Current<>856 then Trap('invalid finalizer service');
        RegisterLegacyFinal(A);
      end;
      ioWaitSignal: begin
        if Current<>851 then Trap('invalid scheduler service');
        if A<>Mem[Global(2)] then Trap('unknown legacy signal');
        Task.Kernel.Delay(1);
      end;
    else Trap('invalid legacy task service') end;
  end;
  {$endif}

  procedure NativeHeap;
  var N,Err,Token,K,UsedAddr,FreeAddr,TotalAddr: Integer;
  begin
    N := NativeEntry; Err := K_ok;
    case N of
      0: begin
        Mem[Global(3)] := K_ok;
        Push(0);
      end;
      1..6: begin
        Err := ResizeGuest(UserArea,1+(N-1) mod 3,True);
        if Finished then Exit;
        if (N<=3) and (Err<>K_ok) then Trap('HALT '+IntToStr(Err));
      end;
      7: begin UserArea.Credit := Pop; if UserArea.Credit<2 then UserArea.Credit := 2 end;
      8: UserArea.Limit := Pop;
      9,10: begin
        Token := Pop; K := 0;
        if N=9 then begin
          while (K<=High(Collectors)) and (Collectors[K]<>GuestNil) do Inc(K);
          if K>High(Collectors) then begin
            for K := 0 to High(Collectors)-1 do Collectors[K] := Collectors[K+1];
            K := High(Collectors);
          end;
          Collectors[K] := Token;
        end else begin
          while (K<=High(Collectors)) and (Collectors[K]<>Token) do Inc(K);
          if K<=High(Collectors) then begin
            while K<High(Collectors) do begin Collectors[K] := Collectors[K+1]; Inc(K) end;
            Collectors[High(Collectors)] := GuestNil;
          end;
        end;
      end;
      11: begin
        UsedAddr := Addr(Pop); FreeAddr := Addr(Pop); TotalAddr := Addr(Pop);
        Mem[TotalAddr] := UserArea.Reserved;
        Mem[FreeAddr] := UserArea.Reserved-UserArea.Used;
        Mem[UsedAddr] := UserArea.Used;
      end;
    else Trap('Heap private procedure') end;
    Mem[Global(2)] := Ord(Err=K_ok);
    if Err<>K_ok then Mem[Global(3)] := Err;
    Mem[Global(4)] := UserArea.Limit;
    Mem[Global(5)] := UserArea.Credit;
    ReturnFrame;
  end;

  procedure StoreEnvData(var Err: Integer; At: Integer; const Bytes: RawByteString);
  var V: Integer;
  begin
    Addr(At); Addr(Int64(At)+1);
    if Bytes='' then V := GuestNil
    else begin
      V := TaskArea.Obtain(Heap,MainStack,(Length(Bytes)+3) div 4,0);
      if V=0 then begin Err := K_no_memory; V := GuestNil end
      else System.Move(Bytes[1],Mem[V],Length(Bytes));
    end;
    Mem[At] := V;
    if V=GuestNil then Mem[At+1] := -1 else Mem[At+1] := Length(Bytes)-1;
  end;

  procedure NativeEnv;
  var N,W,Dest,KeyAddr,FlagAddr,Index,Last,Err: Integer;
      Key,Data: string;
      Priv,OK: Boolean;
  begin
    N := NativeEntry; Err := K_ok;
    case N of
      0: begin Mem[Global(2)] := Task.Id; Mem[Global(4)] := K_ok; Push(0) end;
      1..3: begin
        FlagAddr := 0; KeyAddr := 0;
        if N<>1 then FlagAddr := Addr(Pop);
        Dest := Addr(Pop);
        if N=3 then KeyAddr := Addr(Pop);
        if N<>1 then Pop; { the task environment is read synchronously }
        if N=3 then begin
          Index := Pop;
          OK := Task.Env.Entry(Index,Key,Data,Priv);
          if OK then StoreEnvData(Err,KeyAddr,EncodePath(Key)+#0) else StoreEnvData(Err,KeyAddr,'');
        end else begin
          Key := DecodePath(PopText);
          Priv := Task.Env.IsPrivate(Key);
          if N=1 then begin
            OK := Task.Env.Get(Key,Data);
            {$ifdef EX_HOSTED_APPS}
            if not OK and (Key='TTY') and (EntryName='fschk') then begin
              Data:='/dev/tty0'; OK:=True
            end;
            {$endif}
            if OK then Data := EncodePath(Data)+#0;
          end else OK := Task.Env.GetData(Key,Data);
        end;
        if not OK then begin Err := K_no_entry; Data := '' end;
        if FlagAddr<>0 then Mem[FlagAddr] := Ord(Priv);
        StoreEnvData(Err,Dest,Data);
      end;
      4,5: begin
        Priv := Pop<>0;
        if N=4 then Data := DecodePath(PopText)
        else begin
          Last := Pop; W := Pop;
          if Last< -1 then Trap('environment length');
          if Last>=0 then begin
            Addr(W); Addr(Int64(W)+Last);
            SetString(Data,PAnsiChar(@Mem[W]),(Last+1)*4);
          end;
        end;
        Key := DecodePath(PopText);
        if (Key='') or (Pos('=',Key)>0) then Err := K_bad_name
        else if N=4 then Task.Env.Put(Key,Data,Priv)
        else Task.Env.PutData(Key,Data,Priv);
      end;
      6: begin
        W := Pop;
        if Length(Finals)>=Length(Mem) then Trap('finalizer count');
        SetLength(Finals,Length(Finals)+1);
        Finals[High(Finals)] := W;
      end;
      7: Push(Ord(Task.Background));
      8: Task.BecomeIndependent;
      9: begin GuestExitCode := Pop; Finished := True; Exit end;
      10..12: Err := ResizeGuest(TaskArea,N-9,False);
    else Trap('tskEnv private procedure') end;
    Mem[Global(3)] := Ord(Err=K_ok);
    if Err<>K_ok then Mem[Global(4)] := Err;
    ReturnFrame;
  end;

  procedure FinishGuest;
  var Token: Integer;
  begin
    while Length(Finals)>0 do begin
      Token := Finals[High(Finals)];
      SetLength(Finals,High(Finals));
      Finished := False;
      GuestCallback(Token,0,0);
    end;
    if GuestExitCode<>0 then Trap('HALT '+IntToStr(GuestExitCode));
  end;
