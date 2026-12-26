{ load.m must change the shell's own cache. Run with a new argument list
  but keep the caller's task and its access rights. }
procedure LoadCommand(T: TExTask; const Tokens: TStringArray; Overrides: TExEnvironment);
var H: TLoadImports;
    Params: TExArguments;
    Env: TExEnvironment;
    S,Aliases: string;
    Status: Integer;
begin
  Env := TExEnvironment.Create;
  Params := nil;
  H := nil;
  try
    Params := TExArguments.Create(Env,Tokens);
    H := TLoadImports.Create(T,Params);
    H.Options := Env;
    { Explicit ALIAS is captured before the original NEW(s) clears s. }
    if Overrides<>nil then
    begin
      if Overrides.Get('BIN',S) then Env.Put('BIN',S);
      Overrides.Get('ALIAS',Aliases);
    end;
    if Params.Value('ALIAS',S) then Aliases := Aliases+' '+S;
    if Aliases<>'' then Env.Put('ALIAS',Aliases);
    Status := ExProgramLoad.Run(H);
    if Status<>0 then raise ECommandError.CreateFmt('load: HALT %d',[Status]);
  finally
    H.Free;
    Params.Free;
    Env.Free;
  end;
end;

function TLoadImports.Lookup(const Name: string): ICell;
begin
  case Name of
    'Tasks.task0': Result := Num(Task.Id);
    'Tasks.done': Result := Bool(Error=K_ok);
    'Tasks.error': Result := Num(Error);
    'Tasks.note': Result := TextValue(Path);
  else Result := inherited Lookup(Name) end;
end;

function TLoadImports.NewValue(const Name: string): ICell;
begin
  if Name='Tasks.TASK' then Exit(Scalar(Name));
  Result := inherited NewValue(Name);
end;

function TLoadImports.Call(const Name: string; const Args: array of ICell): ICell;
begin
  Result := nil;
  case Name of
    'Tasks.open': begin
      if Args[2].V.N<>Task.Id then Error := K_no_entry
      else begin Args[0].V.N := Task.Id; Error := K_ok end;
    end;
    'Tasks.load_codes': begin
      if Args[0].V.N<>Task.Id then raise ECommandError.Create('load: foreign task');
      Path := Args[1].V.AsText;
      Task.LoadCode(Path,Options);
      Error := K_ok;
    end;
  else Result := inherited Call(Name,Args) end;
end;
