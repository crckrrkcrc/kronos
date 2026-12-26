constructor ETaskHalt.Create(Status: Integer);
begin
  if Cardinal(Status)=K_write_pro then
    inherited CreateFmt('HALT %d (volume is write-protected)',[Status])
  else
    inherited CreateFmt('HALT %d',[Status]);
  Code := Status;
end;

function TExTask.RootTask: TExTask;
begin
  Result := TExTask(RootDescriptor);
end;

function TExTask.Descendant(Number: Integer): TExTask;
begin
  Result := TExTask(FindDescriptor(Number));
end;

function TExTask.CommandDescriptor: TCommandTask;
begin
  Result := Self;
end;

function TExTask.HasModule(const Name: string; Search: Boolean): Boolean;
var Graph: TCodeGraph;
begin
  if (FImage<>nil) and FImage.HasModule(Name) then Exit(True);
  if ((FLoaded<>nil) and (FLoaded.Find(Name)>=0)) or
     ((FCode<>nil) and (FCode.Find(Name)>=0)) then Exit(True);
  if not Search then Exit(False);
  if FPrograms.Find(Name)>=0 then Exit(True);
  Graph := TCodeGraph.Create(FFiles,FEnv,nil,FLoaded);
  try Result := Graph.Resolve(Name,False) finally Graph.Free end;
end;

function TExTask.CreateTask(Caller: TExTask; const Name,Aliases,Params: string; Stack: Integer;
                            out Child: TExTask): IExWork;
var Options: TExEnvironment; code: Integer;
begin
  Child := TExTask.Create;
  Result := Child;
  Options := TExEnvironment.Create;
  try
    Options.Put('ALIAS',Aliases);
    Child.FCode := TCodeGraph.Create(Caller.Files,Caller.Env,Options,FLoaded);
    if not Child.FCode.Resolve(Name,FPrograms.Find(Name)>=0) then FreeAndNil(Child.FCode);
    Child.Prepare(FPrograms,Caller,Name,nil,Default(TRedirect));
    if Caller<>Self then
    begin
      Child.SetParent(Self);
      Child.Env.Put('FATHER',IntToStr(Id));
    end;
    code := Child.ReserveTask(FKernel.NativeKernel);
    if code<>ok then raise ELoadError.CreateFmt('Cannot create task (%d)',[code]);
    Child.Env.Put('TASK',IntToStr(Child.Id));
    Child.FKernel := FKernel;
    Child.FStackWords := Stack;
    Child.Env.Put('NAME',Name,True);
    Child.Env.Put('ARGS',Params,True);
  finally Options.Free end;
end;

function TExTask.StartTask: Cardinal;
var Params: string;
    Parsed: TExArguments;
begin
  if TaskStatus<>task_ready then Exit(K_ill_desc);
  FEnv.Get('ARGS',Params);
  FArgs.ScanString(Params,False,True,True,'','');
  Parsed := TExArguments.Create(FEnv,FArgs.Words);
  FArgs.Free;
  FArgs := Parsed;
  FProcess := FKernel.StartThread(Self,nil,FStackWords);
  MarkStarted;
  Result := K_ok;
end;

function TExTask.TaskMemory: Integer;
var Info: TTaskInfo;
begin
  Info := Snapshot;
  Result := (Info.StackBytes+Info.CodeBytes+3) div 4;
  if not FDone and (FStackWords>Info.StackBytes div 4) then
    Inc(Result,FStackWords-Info.StackBytes div 4);
end;

function TExTask.TaskEvent(No: Integer): TExSignal;
begin
  if FEvents[No]=nil then
  begin
    FEvents[No] := FKernel.NewSignal(0);
    if ((No=sig_stop) and FDone and (FStopped or (FFailure<>''))) or
       ((No=sig_kill) and (TaskStatus=killed)) then NotifyTask(No);
  end;
  Result := FEvents[No];
end;

procedure TExTask.NotifyTask(No: Integer);
begin
  if (FEvents[No]<>nil) and not FKernel.Closing then
    FEvents[No].Send(High(Integer)-FEvents[No].Pending);
end;

procedure TExTask.CancelProcess;
begin
  if FProcess<>nil then FKernel.CancelThread(FProcess);
end;
