var LastCommandId: Integer;

constructor TCommandTask.Create;
begin
  inherited Create;
  FId := InterlockedIncrement(LastCommandId);
  FCreated := GetTickCount64;
  FStatus := task_ready;
end;

procedure TCommandTask.UnlinkParent;
var i: Integer;
begin
  if FParent=nil then Exit;
  for i := 0 to High(FParent.FChildren) do
    if FParent.FChildren[i]=Self then begin
      Delete(FParent.FChildren,i,1);
      Break;
    end;
  FParent := nil;
end;

procedure TCommandTask.SetParent(Parent: TCommandTask);
begin
  if FParent=Parent then Exit;
  UnlinkParent;
  FParent := Parent;
  if Parent<>nil then Insert(Self,Parent.FChildren,Length(Parent.FChildren));
end;

destructor TCommandTask.Destroy;
var child: TCommandTask;
begin
  UnlinkParent;
  for child in FChildren do child.FParent := nil;
  if FReserved<>nil then begin
    if not FStarted or (FStatus=stopped) then
      FNativeKernel.send(FReserved.inp[sig_kill]^);
    FNativeKernel.close(FReserved);
  end;
  inherited Destroy;
end;

function TCommandTask.RootDescriptor: TCommandTask;
begin
  Result := Self;
  while Result.FParent<>nil do Result := Result.FParent;
end;

function TCommandTask.FindDescriptor(Number: Integer): TCommandTask;
var child: TCommandTask;
begin
  if Id=Number then Exit(Self);
  for child in FChildren do begin
    Result := child.FindDescriptor(Number);
    if Result<>nil then Exit;
  end;
  Result := nil;
end;

function TCommandTask.Relative(const Name: string): Integer;
var I: Integer;
begin
  Result := -1;
  case Name of
    'Tasks.papa': if FParent<>nil then Result := FParent.Id;
    'Tasks.son': if Length(FChildren)>0 then Result := FChildren[0].Id;
    'Tasks.brother': if FParent<>nil then
      for I := 1 to High(FParent.FChildren) do
        if FParent.FChildren[I-1]=Self then Exit(FParent.FChildren[I].Id);
  end;
end;

function TCommandTask.ReserveTask(K: TKernel): Integer;
begin
  FManaged := True;
  if (FParent=nil) or FParent.FDone then Exit(ill_desc);
  if K=nil then Exit(ok);
  if FParent.FNativeTask=nil then Exit(ill_desc);
  Result := K.create_task(FReserved,FParent.FNativeTask);
  if Result<>ok then Exit;
  FNativeKernel := K;
  FNativeTask := FReserved;
  FId := FReserved.id;
end;

function TCommandTask.AcquireNative(K: TKernel; out T: task_ptr): Integer;
var father: task_ptr;
begin
  T := nil;
  if FStatus<>task_ready then Exit(ill_desc);
  if FReserved<>nil then begin
    if (K<>FNativeKernel) or (FReserved.status<>task_new) then Exit(ill_desc);
    T := FReserved;
    K.reopen(T);
    Exit(ok);
  end;
  father := K.self_task;
  if (FParent<>nil) and (FParent.FNativeTask<>nil) then father := FParent.FNativeTask;
  Result := K.create_task(T,father);
end;

procedure TCommandTask.BindDescriptor(T: task_ptr);
begin
  FNativeTask := T;
  FId := T.id;
  T.ipr := FIndependent;
end;

procedure TCommandTask.UnbindDescriptor;
begin
  FNativeTask := FReserved;
end;

procedure TCommandTask.SetIndependent(Value: Boolean);
begin
  FIndependent := Value;
  if FNativeTask<>nil then FNativeTask.ipr := Value;
end;

procedure TCommandTask.MarkStarted;
begin
  FStarted := True;
  FStatus := running;
end;

procedure TCommandTask.SetResult(Code: Integer);
begin
  FResult := Code;
  if FNativeTask<>nil then FNativeTask.res := Code;
end;

procedure TCommandTask.RecordFailure(E: Exception);
var p: process;
begin
  FCause := ProcessCause(E);
  if FCause=K_halt then Exit;
  FFailure := E.Message;
  if FFailure='' then FFailure := E.ClassName;
  if (FNativeTask=nil) or (FNativeTask.main=nil) then Exit;
  p := FNativeTask.main;
  p.RecordException(E);
  FCause := p.pp.T;
end;

function TCommandTask.TaskStatus: Integer;
begin
  Result := FStatus;
end;

procedure TCommandTask.CompleteTask(Closing: Boolean);
var i: Integer; children: array of TCommandTask;
begin
  if FDone then Exit;
  FFinished := GetTickCount64;
  FDone := True;
  if Closing then Exit;
  { Cancellation can yield. A sibling may finish and drop its last open
    descriptor in the meantime, so pin the list for the entire traversal. }
  children := Copy(FChildren);
  for i := 0 to High(children) do children[i]._AddRef;
  try
    for i := High(children) downto 0 do
      if children[i].FManaged and not children[i].Independent then
        children[i].ControlTask(sig_kill);
  finally
    for i := 0 to High(children) do children[i]._Release;
  end;
  if FStopped then FCause := K_break
  else if FCause=0 then FCause := K_halt;
  if FStopped or (FFailure<>'') then begin
    SetResult(-1);
    FStatus := stopped;
  end else FStatus := killed;
  if (FStatus=stopped) and (FNativeTask<>nil) and (FNativeTask.main<>nil) then begin
    FNativeTask.main.pp.T := FCause;
    { Shell jobs have no Tasks.kill owner. Keep their cause in the shell
      history and let the kernel collect the process on exit. }
    if not FManaged then FNativeTask.main.halt := FNativeTask.inp[sig_kill];
  end;
  if FStatus=stopped then NotifyTask(sig_stop) else NotifyTask(sig_kill);
end;

function TCommandTask.ControlTask(No: Integer): Cardinal;
begin
  if not FManaged then Exit(inv_op);
  Result := ok;
  case No of
    sig_stop,sig_kill: begin
      if not FDone then begin
        FStopped := True;
        { Cancellation can complete before the command's first slice. }
        if (FNativeTask<>nil) and (FNativeTask.main<>nil) then
          FNativeTask.main.pp.T := K_break;
        CancelProcess;
        if not FDone then CompleteTask(False);
      end;
      if (No=sig_kill) and (FStatus<>killed) then begin
        FStatus := killed;
        if FReserved<>nil then FNativeKernel.send(FReserved.inp[sig_kill]^);
        NotifyTask(sig_kill);
      end;
    end;
    sig_ipr: Independent := True;
  else Result := inv_op end;
end;
