{ A tool runs in the caller's task. Bind services to the command chosen
  before entering USR, never to a name or task pointer supplied by the image. }
procedure RunShellTool(Task: TExTask; Space: TUserSpace; Entry: Pointer; const Name: string;
                       const Args: TStringArray; Overrides: TExEnvironment; const LastError: string);
const
  TicksPerSecond = 1000 div TickMilliseconds;
  MaxDelay = High(LongInt) div TicksPerSecond;
var Allowed: set of Byte;
    Op,Service: Cardinal;
    Value,Reply,I: LongInt;
    Address,Cursor,Limit: PtrUInt;
    Jobs: TStringArray;
    List: TTaskList;
    WithUsers: Boolean;
    Heap: TToolHeap;
    Request: TToolMount;
    Dir,Device,LabelText: string;
    Env: TExEnvironment;
    Params: TExArguments;
    Options: TToolLoad;

  procedure Reject;
  begin
    raise ECommandError.Create('user fault: unknown shell service')
  end;

  function Export(const S: string): PAnsiChar;
  begin
    Result := PutText(Cursor,Limit,S)
  end;

  procedure ReturnLine(const S: string);
  begin
    CheckWords(Space,Address,SizeOf(Pointer));
    PPAnsiChar(Address)^ := Export(S)
  end;

  procedure Describe(const Item: TTaskInfo);
  var Row: TToolTask;
      U,G: string;
  begin
    CheckWords(Space,Address,SizeOf(Row));
    Row.Id := Item.Id;
    Row.Parent := Item.Parent;
    Row.StackBytes := Item.StackBytes;
    Row.CodeBytes := Item.CodeBytes;
    Row.OpenFiles := Item.OpenFiles;
    Row.Mine := UserId(Item.User)=UserId(Task.Files.User);
    Row.Privileged := SuperUser(Item.User);
    Row.Tty := Item.Tty;
    Row.Name := Export(Item.Name);
    Row.State := Export(Item.State);
    Row.Info := Export(Item.Info);
    Row.Elapsed := Export(IntToStr(Item.Elapsed));
    if WithUsers then begin
      U := IntToStr(UserId(Item.User));
      G := IntToStr(GroupId(Item.User));
      try
        U := Accounts.UserName(UserId(Item.User));
        G := Accounts.GroupName(GroupId(Item.User))
      except
        on ECommandError do ; { images without PASS.WD use numeric codes }
      end
    end;
    Row.UserName := Export(U);
    Row.GroupName := Export(G);
    System.Move(Row,Pointer(Address)^,SizeOf(Row))
  end;

  procedure LoadOptions;
  var S,Aliases: string;
  begin
    { Keep BIN and ALIAS local to this invocation. The caller owns the cache. }
    Env := TExEnvironment.Create;
    Params := TExArguments.Create(Env,Args);
    if Overrides<>nil then begin
      if Overrides.Get('BIN',S) then Env.Put('BIN',S);
      Overrides.Get('ALIAS',Aliases)
    end;
    if Params.Value('ALIAS',S) then Aliases := Aliases+' '+S;
    if Aliases<>'' then Env.Put('ALIAS',Aliases);
    Options.Count := Length(Params.Words);
    Options.Help := Params.Flag('-','h');
    if not Params.Number('FATHER',Options.Father) then Options.Father := 0
  end;

begin
  case Name of
    'version': Allowed := [];
    'delay': Allowed := [shInteger,shMaxDelay,shDelay];
    'mem': Allowed := [shHeap];
    'his': Allowed := [shInteger,shHistory,shLastError];
    'ps': Allowed := [shInteger,shTaskId,shJob,shTasks,shTask,shTaskById];
    'wait': Allowed := [shInteger,shWait];
    'stop': Allowed := [shInteger,shStop];
    'kill': Allowed := [shInteger,shKill];
    'mount': Allowed := [shMount];
    'unmount': Allowed := [shUnmount];
    'load': Allowed := [shTaskId,shLoadOptions,shLoadCode];
  else Reject end;
  Env := nil;
  Params := nil;
  WithUsers := False;
  try
    StartShellArm(Space,Entry,Args);
    repeat
      Service := Space.Next;
      if Service=0 then Break;
      if Service<>SysShell then Reject;
      if ShellOutput(Task,Space) then Continue;
      Op := Space.R[0];
      if (Op>High(Byte)) or not (Op in Allowed) then Reject;
      Value := LongInt(Space.R[1]);
      Address := Space.R[2];
      Cursor := Space.DataBase+ArgLimit;
      Limit := Space.DataBase+ValueLimit;
      Reply := 0;
      case Op of
        shInteger: begin
          if (Value<0) or (Value>=Length(Args)) then InvalidBuffer;
          Reply := StrToIntDef(Args[Value],-1)
        end;
        shMaxDelay: Reply := MaxDelay;
        shDelay: begin
          if (Value<0) or (Value>MaxDelay) then InvalidBuffer;
          Task.Kernel.Delay(Value*TicksPerSecond)
        end;
        shHeap: begin
          CheckWords(Space,Address,SizeOf(Heap));
          with GetFPCHeapStatus do begin
            Heap.Total := CurrHeapSize;
            Heap.Free := CurrHeapFree;
            Heap.Busy := CurrHeapUsed
          end;
          System.Move(Heap,Pointer(Address)^,SizeOf(Heap))
        end;
        shHistory: ReturnLine(Task.History(Value));
        shLastError: ReturnLine(LastError);
        shWait: Task.WaitJob(Value);
        shStop,shKill: Task.StopJob(Value,Op=shKill);
        shTaskId: Reply := Task.Id;
        shJob: begin
          if Jobs=nil then Jobs := Task.JobList;
          if (Value>=0) and (Value<Length(Jobs)) then begin
            ReturnLine(Jobs[Value]);
            Reply := 1
          end
        end;
        shTasks: begin
          List := Task.Tasks;
          WithUsers := Value<>0;
          Reply := Length(List)
        end;
        shTask: begin
          if (Value<0) or (Value>=Length(List)) then InvalidBuffer;
          Describe(List[Value])
        end;
        shTaskById: begin
          for I:=0 to High(List) do
            if List[I].Id=Value then begin
              Describe(List[I]);
              Reply := 1;
              Break
            end
        end;
        shMount: begin
          CheckWords(Space,Address,SizeOf(Request));
          System.Move(Pointer(Address)^,Request,SizeOf(Request));
          Dir := ReadText(Space,PtrUInt(Request.Dir));
          Device := ReadText(Space,PtrUInt(Request.Device));
          Check(Task.Files.Mount(Dir,Device,Value<>0,LabelText),Dir);
          Request.LabelText := Export(LabelText);
          System.Move(Request,Pointer(Address)^,SizeOf(Request))
        end;
        shUnmount: begin
          Dir := ReadText(Space,Address);
          Check(Task.Files.Unmount(Dir),Dir)
        end;
        shLoadOptions: begin
          CheckWords(Space,Address,SizeOf(Options));
          if Params=nil then LoadOptions;
          System.Move(Options,Pointer(Address)^,SizeOf(Options))
        end;
        shLoadCode: begin
          if (Params=nil) or (Value<0) or (Value>=Length(Params.Words)) then InvalidBuffer;
          if (Options.Father>0) and (Options.Father<>Task.Id) then
            raise ECommandError.Create('load: foreign task');
          Task.LoadCode(Params.Words[Value],Env)
        end;
      else Reject end;
      Space.R[0] := Cardinal(Reply)
    until False
  finally
    Params.Free;
    Env.Free
  end
end;
