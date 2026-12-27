uses {$ifdef EX_RPI_BARE}ExBareTLS, ExTerminal,{$else}Threads, GlobalConfig, Platform,{$endif} ExRpiTimer;

function ContextSlot(Owner: PtrUInt): PPointer; inline;
begin
  {$ifdef EX_RPI_BARE}
  Result := @CurrentTLS;
  {$else}
  Result := @PThreadEntry(Owner)^.TlsPointer;
  {$endif}
end;

{ AAPCS callee-saved registers. The first entry receives Self in r0. }
procedure SwitchContext(Saved, Next: Pointer; Slot: PPointer); assembler; nostackframe;
asm
  stmia r0!, {r4-r11,sp,lr}
  fmrx r3, fpscr
  str r3, [r0], #4
  ldr r3, [r2]
  str r3, [r0], #4
  fstmiad r0!, {d8-d15}
  ldmia r1!, {r4-r11,sp,lr}
  ldr r3, [r1], #4
  fmxr fpscr, r3
  ldr r3, [r1], #4
  str r3, [r2]
  fldmiad r1!, {d8-d15}
  mov r0, r4
  bx lr
end;

constructor TExContext.Create(Body: TThreadMethod; StackWords: Integer);
begin
  inherited Create;
  FOwner := ThreadGetCurrent;
  FBody := Body;
  FSize := ProcessStackBytes;
  if StackWords > ProcessStackBytes div 4 then
  begin
    { Reserve space for the guard page, allocator header and alignment. }
    if SizeUInt(StackWords) > (High(SizeInt)-7) div 4 then
      raise ERangeError.Create('Process stack too large');
    FSize := (SizeUInt(StackWords)*4+7) and not SizeUInt(7);
  end;
  {$ifdef EX_RPI_BARE}
  FStack := GetMem(FSize);
  if FStack<>nil then Inc(FStack,FSize);
  {$else}
  if THREAD_STACK_GUARD_ENABLED and (FSize > High(SizeUInt)-MEMORY_PAGE_SIZE) then
    raise ERangeError.Create('Process stack too large');
  FStack := ThreadAllocateStack(FSize);
  {$endif}
  if FStack = nil then raise EOutOfMemory.Create('Process stack');
  FProcess.TLS := AllocMem(ThreadVarBlockSize);
  if FProcess.TLS = nil then raise EOutOfMemory.Create('Process TLS');
  FProcess.SP := PtrUInt(FStack);
  FProcess.LR := PtrUInt(@TExContext.Execute);
  FProcess.Registers[4] := PtrUInt(Self);
end;

destructor TExContext.Destroy;
begin
  Terminate;
  if FStarted and not FDone then RunSlice;
  FreeMem(FProcess.TLS);
  if FStack <> nil then
    {$ifdef EX_RPI_BARE}FreeMem(FStack-FSize);{$else}ThreadReleaseStack(FStack,FSize);{$endif}
  inherited Destroy;
end;

procedure TExContext.Terminate;
begin
  FTerminated := True;
end;

procedure TExContext.RunBody;
begin
  try
    StackBottom := FStack-FSize;
    StackLength := FSize;
    {$ifdef EX_RPI_BARE}
    ExTerminal.OpenTerminal;
    {$else}
    TextIOOpen(Input,@TextIOWriteChar,@TextIOReadChar,fmInput,nil);
    TextIOOpen(Output,@TextIOWriteChar,@TextIOReadChar,fmOutput,nil);
    TextIOOpen(ErrOutput,@TextIOWriteChar,@TextIOReadChar,fmOutput,nil);
    TextIOOpen(StdOut,@TextIOWriteChar,@TextIOReadChar,fmOutput,nil);
    TextIOOpen(StdErr,@TextIOWriteChar,@TextIOReadChar,fmOutput,nil);
    {$endif}
    InOutRes := 0;
    FBody();
  except
    on EContextClosed do ;
    on E: Exception do FError := E.ClassName + ': ' + E.Message;
    else FError := 'Unhandled process failure';
  end;
end;

procedure TExContext.Execute;
begin
  InitThread(FSize);
  RunBody;
  DoneThread;
  FDone := True;
  SwitchContext(@FProcess,@FHost,ContextSlot(FOwner));
end;

procedure TExContext.RunSlice;
var Window: TComputeWindow;
begin
  if FDone then Exit;
  if FRunning or (ThreadGetCurrent <> FOwner) then
    raise Exception.Create('Invalid process caller');
  if FTerminated and not FStarted then
  begin
    FDone := True;
    Exit;
  end;
  FStarted := True;
  FRunning := True;
  Window.FallbackClock := FallbackClock;
  Window.Id := FOwner;
  Window.LowSP := PtrUInt(FStack)-FSize+8192;
  Window.HighSP := PtrUInt(FStack)-64;
  Window.TLS := FProcess.TLS;
  Window.State := @FPreemptState;
  {$ifdef EX_RPI_BARE}
  Window.TextStart := FTextStart;
  Window.TextEnd := FTextEnd;
  {$endif}
  if FTerminated then Window.Id := 0;
  ExchangeWindow(Window);
  try
    SwitchContext(@FHost,@FProcess,ContextSlot(FOwner));
  finally
    ExchangeWindow(Window);
    {$ifdef EX_RPI_BARE}
    FTextStart := Window.TextStart;
    FTextEnd := Window.TextEnd;
    {$endif}
    FRunning := False;
  end;
end;

procedure TExContext.YieldToHost;
begin
  if not FRunning or (ThreadGetCurrent <> FOwner) or
     (ContextSlot(FOwner)^ <> FProcess.TLS) then
    raise Exception.Create('Invalid process yield');
  if FTerminated then raise EContextClosed.Create('Process stopped');
  SwitchContext(@FProcess,@FHost,ContextSlot(FOwner));
  if FTerminated then raise EContextClosed.Create('Process stopped');
end;
