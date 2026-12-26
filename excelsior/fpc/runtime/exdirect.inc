  function DirectPool: Integer;
  begin Result := Pools[Current] end;

  function DirectToken(Index,Number: Integer): Integer;
  var K: Integer;
  begin
    if Index=0 then K := Current else K := Target(Index);
    if (K<0) or (K>=Length(Modules)) or (Number>=Modules[K].Procs) then
      Trap('invalid procedure token');
    Result := (Number shl 24) or ProcedureBase(K);
  end;

  procedure DirectRelease(Count: Integer);
  begin
    if (Count<0) or (Count>S-Floor) then Trap('stack bounds');
    Dec(S,Count);
  end;

  procedure SaveValues;
  var Count: Integer;
  begin
    Count := SP;
    while SP>0 do Store(Pop);
    Store(Count);
  end;

  procedure RestoreValues(Value: Integer);
  var Count: Integer;
  begin
    Count := Take;
    if (Count<0) or (Count>=Length(Stack)) then Trap('invalid expression stack');
    while Count>0 do begin Push(Take); Dec(Count) end;
    Push(Value);
  end;

  procedure DirectCompare(A,B: Integer; out Left,Right: Integer);
  var N: Integer;
  begin
    N := 0;
    repeat
      Left := ComparisonByte(A,N);
      Right := ComparisonByte(B,N);
      Inc(N);
      if N>1048576 then Trap('string too long');
    until (Left=0) or (Left<>Right);
  end;

  procedure DirectIdle;
  begin
    if Mask=0 then Finished := True else Task.Kernel.Delay(1);
  end;

  procedure DirectResetPorts;
  begin FillChar(Ports[0],Length(Ports)*SizeOf(Integer),0) end;

  { Count branches that stay inside Pascal just like dispatcher entries.
    Never hold a reference to a suspended worker's frame across a switch. }
  procedure DirectStep(Location: Integer);
  begin
    if CallbackDepth<>0 then begin
      Inc(CallbackSteps);
      if CallbackSteps>40000000 then Trap('callback instruction limit');
      if CallbackSteps mod 1024=0 then ExCheckpoint;
    end else begin
      Inc(LocalSteps);
      if LocalSteps+Steps>StepLimit then Trap('instruction limit');
      if (LocalSteps+Steps) mod 1024=0 then ExCheckpoint;
    end;
    Start := Location;
    PC := Location;
  end;

  procedure BindDirect;
  begin
    LocalSteps := 0;
    Direct.Words := @Mem[0]; Direct.Bytes := @Mem[0];
    Direct.Interrupt := @Interrupt;
    Direct.WritePort := @WritePort;
    Direct.Ports := @Ports[0]; Direct.Frame := @L; Direct.Mask := @Mask;
    Direct.ProcessBase := @ProcessBase; Direct.Finished := @Finished;
    Direct.Check := @Addr; Direct.Global := @Global; Direct.Target := @Target;
    Direct.Reserve := @Reserve; Direct.Release := @DirectRelease;
    Direct.ByteIndex := @ByteIndex; Direct.ExternalAddress := @ExternalAddress;
    Direct.ExternalWord := @ExternalWord; Direct.Token := @DirectToken;
    Direct.Pool := @DirectPool; Direct.Argument := @Pop; Direct.Take := @Take;
    Direct.ResultWord := @Push; Direct.Store := @Store;
    Direct.RestoreValues := @RestoreValues; Direct.SaveValues := @SaveValues;
    Direct.Step := @DirectStep; Direct.Graphics := @Graphics; Direct.Trap := @Trap;
    Direct.Enter := @Enter; Direct.Invoke := @Invoke; Direct.CopyWords := @CopyWords;
    Direct.ForwardWords := @ForwardWords; Direct.CompareText := @DirectCompare;
    Direct.ReturnFrame := @ReturnFrame; Direct.IndirectCall := @IndirectCall;
    Direct.TransferProcess := @TransferProcess; Direct.Idle := @DirectIdle;
    Direct.StaticDisk := @StaticDisk; Direct.TestResetByte := @TestResetByte;
    Direct.BitField := @BitField; Direct.BoxesIntersect := @BoxesIntersect;
    Direct.ResetPorts := @DirectResetPorts; Direct.BitTransfer := @BitTransfer;
  end;
