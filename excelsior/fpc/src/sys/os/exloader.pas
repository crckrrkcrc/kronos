unit ExLoader;
{$mode objfpc}{$H+}{$B-}
interface

uses SysUtils, osKernel, osLoader, ExKernel, ExKronos, ExFiles, ExUsers, ExTskEnv, ExTskArgs, ExStdIO, ExCode;

type
  ELoadError = osLoader.ELoadError;
  ETaskHalt = class(ECommandError)
    Code: Integer;
    constructor Create(Status: Integer);
  end;
  TTaskInfo = record
    Id,Parent,StackBytes,CodeBytes,OpenFiles,ExitCode,Cause: Integer;
    Completed,CommandBreak,Halted: Boolean;
    User: TUserCode;
    Tty: Boolean;
    Name,State,Failure,Info,Chain: string;
    Elapsed: QWord;
  end;
  PTaskInfo = ^TTaskInfo;
  TTaskList = array of TTaskInfo;
  TExTask = class;
  TProgramRegistry = specialize TNativeRegistry<TExTask>;
  TModuleProc = TProgramRegistry.TModuleProc;
  TModuleDef = TProgramRegistry.TModuleDef;
  TGlobalSlot = osLoader.TGlobalSlot;
  PGlobalSlot = osLoader.PGlobalSlot;
  IModuleData = osLoader.IModuleData;

  TExLoader = class(TProgramRegistry)
  private
    FUser: TUserCode;
    FVolume: IExVolume;
  public
    property User: TUserCode read FUser write FUser;
    property Volume: IExVolume read FVolume write FVolume;
    procedure Start(K: TExKernel; const Name: string; Arg: TExWord = 0;
                    HaltSignal: TExSignal = nil; const Tokens: TStringArray = nil);
  end;

  TExTask = class(TCommandTask, IExWork, INativeWork)
  private
    FStackWords,FBreakMask: Integer;
    FProcess: TExProcess;
    FEvents: array[1..7] of TExSignal;
    FPrograms: TExLoader;
    FCode,FLoaded: TCodeGraph;
    FChild,FBackground,FBreakHeld,FCommandBreak,FHalted: Boolean;
    FHaltCode: Integer;
    FJobSignal,FDetachSignal: TExSignal;
    FSessionClosing: Boolean;
    FJobs: array of record
      Work: IExWork;
      Child: TExTask;
      Name: string;
    end;
    FHistory: TTaskList;
    FTerminal: Boolean;
    FEnv: TExEnvironment;
    FArgs: TExArguments;
    FIO: TExStdIO;
    FFiles: TExFiles;
    FKernel: TExKernel;
    FArg: TExWord;
    FImage: TProgramRegistry.TImage;
    function CommandDescriptor: TCommandTask;
    function Snapshot: TTaskInfo;
    procedure Remember(Child: TExTask);
    procedure Prepare(Registry: TExLoader; Parent: TExTask; const Name: string;
                      const Tokens: TStringArray; const Redirect: TRedirect);
    procedure Execute(K: TExKernel);
    function BindTask(K: TKernel; t: task_ptr): string;
    procedure UnbindTask;
  protected
    procedure CancelProcess; override;
    procedure NotifyTask(No: Integer); override;
  public
    function Slot(const Name: string; Index: Integer): PGlobalSlot;
    destructor Destroy; override;
    function RootTask: TExTask;
    function Descendant(Number: Integer): TExTask;
    function CreateTask(Caller: TExTask; const Name,Aliases,Params: string; Stack: Integer;
                        out Child: TExTask): IExWork;
    function StartTask: Cardinal;
    function TaskEvent(No: Integer): TExSignal;
    function HasModule(const Name: string; Search: Boolean): Boolean;
    function TaskMemory: Integer;
    procedure LoadCode(const Name: string; Overrides: TExEnvironment; Quiet: Boolean = False);
    procedure RunSession(Code: TUserCode; const Tokens: TStringArray);
    procedure RunChild(const Name: string; const Tokens: TStringArray; const Redirect: TRedirect;
                       Overrides: TExEnvironment = nil; Background: Boolean = False; Info: PTaskInfo = nil);
    function Tasks: TTaskList;
    function History(Number: Integer): string;
    function JobList: TStringArray;
    procedure StopJob(Number: Integer; Reap: Boolean);
    procedure WaitJob(Number: Integer = -1);
    function HasJob(Number: Integer): Boolean;
    procedure HoldBreak(Enabled: Boolean);
    procedure BreakKey(Key: Byte);
    procedure BecomeIndependent;
    procedure StopIndependent;
    property BreakMask: Integer read FBreakMask write FBreakMask;
    property Background: Boolean read FBackground;
    property Env: TExEnvironment read FEnv;
    property Args: TExArguments read FArgs;
    property IO: TExStdIO read FIO;
    property Files: TExFiles read FFiles;
    property Kernel: TExKernel read FKernel;
    property Arg: TExWord read FArg;
  end;

function GlobalSlot(const Name: string; Index: Integer): PGlobalSlot;

implementation
uses ExContext, ExDefErrors;


function CurrentTask: TExTask;
begin
  Result := TExTask(CurrentCommand);
end;

function TExTask.Slot(const Name: string; Index: Integer): PGlobalSlot;
begin
  if FImage=nil then raise ELoadError.Create('Module absent from task: '+Name);
  Result := FImage.Slot(Name,Index);
end;

function GlobalSlot(const Name: string; Index: Integer): PGlobalSlot;
begin
  if CurrentTask = nil then raise ELoadError.Create('No native module context');
  Result := CurrentTask.Slot(Name, Index);
end;

{$I exloadtasks.inc}

destructor TExTask.Destroy;
var I: Integer;
begin
  for I := Low(FEvents) to High(FEvents) do
    if (FEvents[I]<>nil) and not FKernel.Closing then FKernel.RemoveSignal(FEvents[I]);
  FIO.Free;
  FCode.Free;
  FLoaded.Free;
  FArgs.Free;
  FEnv.Free;
  FImage.Free;
  FPrograms.Free;
  FFiles.Free;
  inherited Destroy;
end;

procedure TExTask.Prepare(Registry: TExLoader; Parent: TExTask; const Name: string;
                          const Tokens: TStringArray; const Redirect: TRedirect);
begin
  FBreakMask := 5;
  if FCode = nil then FImage := Registry.Link(Name);
  { Keep the registry snapshot valid even after the original loader is freed. }
  FPrograms := TExLoader.Create;
  FPrograms.CopyRegistry(Registry);
  FPrograms.FVolume := Registry.FVolume;
  FChild := Parent <> nil;
  if FChild then
  begin
    FKernel := Parent.Kernel;
    FFiles := Parent.Files.Fork;
    FEnv := TExEnvironment.Create(Parent.Env);
    FEnv.Put('FATHER',IntToStr(Parent.Id));
  end
  else
  begin
    FFiles := TExFiles.Create(Registry.FVolume,Registry.FUser);
    FEnv := TExEnvironment.Create;
    FEnv.Put('USER',IntToStr(UserId(FFiles.User)));
  end;
  FEnv.Put('NAME',Name,True);
  FEnv.Put('TASK',IntToStr(Id));
  FEnv.Put('CD',FFiles.Cwd);
  FEnv.Put('ARGS',string.Join(' ',Tokens),True);
  FEnv.Put('STDIN',Redirect.Input);
  FEnv.Put('STDOUT',Redirect.Output);
  FArgs := TExArguments.Create(FEnv,Tokens);
  FIO := TExStdIO.Create(FFiles,Redirect);
  SetParent(Parent);
end;

procedure TExTask.RunSession(Code: TUserCode; const Tokens: TStringArray);
var Child: TExTask;
    Work: IExWork;
    Name: string;
begin
  if (CurrentTask <> Self) or FChild or (FFiles.User <> 0) or
     not FEnv.Get('NAME',Name) or (Name <> 'login') then
    raise ELoadError.Create('Only the login task may start a session');
  Child := TExTask.Create;
  Work := Child;
  { No environment, paths or file handles inherited from the login task. }
  FPrograms.User := Code;
  Child.Prepare(FPrograms,nil,'shell',Tokens,Default(TRedirect));
  Child.FChild := True;
  Child.SetParent(Self);
  Child.Env.Put('FATHER',IntToStr(Id));
  FKernel.SpawnAndWait(Work);
  Remember(Child);
  if Child.FFailure <> '' then raise ECommandError.Create(Child.FFailure);
end;

procedure TExTask.LoadCode(const Name: string; Overrides: TExEnvironment; Quiet: Boolean);
var Graph: TCodeGraph;
    Line: string;
begin
  Graph := TCodeGraph.Create(FFiles,FEnv,Overrides,FLoaded);
  try
    Graph.Resolve(Name,False,True);
    if not Quiet then for Line in Graph.Report do FIO.WriteLn(Line);
    FLoaded.Free;
    FLoaded := Graph;
    Graph := nil;
  finally
    Graph.Free;
  end;
end;

procedure TExTask.RunChild(const Name: string; const Tokens: TStringArray;
                           const Redirect: TRedirect; Overrides: TExEnvironment;
                           Background: Boolean; Info: PTaskInfo);
var Child: TExTask;
    Work: IExWork;
    Entry,Key,Value: string;
    I: Integer;
begin
  if CurrentTask <> Self then raise ELoadError.Create('No calling task');
  Child := TExTask.Create;
  Work := Child;
  Child.FCode := TCodeGraph.Create(FFiles,FEnv,Overrides,FLoaded);
  if not Child.FCode.Resolve(Name,FPrograms.Find(Name) >= 0) then FreeAndNil(Child.FCode);
  Child.Prepare(FPrograms,Self,Name,Tokens,Redirect);
  if Overrides <> nil then
    for Entry in Overrides.Entries do
    begin
      Key := Copy(Entry,1,Pos('=',Entry)-1);
      Overrides.Get(Key,Value);
      Child.Env.Put(Key,Value,Overrides.IsPrivate(Key));
    end;
  if FJobSignal=nil then FJobSignal := FKernel.NewSignal;
  if not Background then
  begin
    if Length(FJobs)<64 then Child.FDetachSignal := FJobSignal;
    FKernel.SpawnAndWait(Work);
    if not Child.Independent then
    begin
      Remember(Child);
      if Info<>nil then begin
        Info^ := FHistory[High(FHistory)];
        Child.Env.Get('CHAIN',Info^.Chain);
        FEnv.Put('SON',IntToStr(Child.Id),True);
      end;
      if Child.FFailure<>'' then raise ECommandError.Create(Child.FFailure);
      Exit;
    end;
  end;
  Child.FBackground := True;
  I := Length(FJobs);
  if I >= 64 then raise ECommandError.Create('too many background tasks, use wait');
  SetLength(FJobs,I+1);
  FJobs[I].Work := Work;
  FJobs[I].Child := Child;
  FJobs[I].Name := Name;
  try
    if Background then FKernel.SpawnWork(Work,FJobSignal);
  except
    SetLength(FJobs,I);
    raise;
  end;
  if Info<>nil then Info^ := Child.Snapshot;
  FEnv.Put('SON',IntToStr(Child.Id),True);
end;

procedure TExTask.BecomeIndependent;
begin
  if FSessionClosing then
  begin
    FStopped := True;
    raise ECommandError.Create('Session closed during startup');
  end;
  if not FBackground then
  begin
    if FDetachSignal=nil then raise ECommandError.Create('Cannot detach this task');
    FIO.DetachInput;
    FBackground := True;
    Independent := True;
    FKernel.ReleaseCaller(FDetachSignal);
    FDetachSignal := nil;
  end
  else Independent := True;
end;

procedure TExTask.StopIndependent;
var I: Integer;
begin
  for I := 0 to High(FJobs) do
  begin
    FJobs[I].Child.FSessionClosing := True;
    if FJobs[I].Child.Independent then StopJob(FJobs[I].Child.Id,False);
  end;
end;

function TExTask.Snapshot: TTaskInfo;
begin
  Result := Default(TTaskInfo);
  Result.Id := Id;
  Result.Completed := FDone;
  Result.CommandBreak := FCommandBreak;
  Result.Halted := FHalted;
  if FHalted then Result.ExitCode := FHaltCode else Result.ExitCode := ExitCode;
  Result.Cause := Cause;
  Result.User := FFiles.User;
  Result.Tty := FTerminal;
  Result.OpenFiles := FFiles.OpenCount;
  FEnv.Get('NAME',Result.Name);
  FEnv.Get('INFO',Result.Info);
  if FParent<>nil then Result.Parent := FParent.Id;
  if FCode <> nil then Result.CodeBytes := FCode.Bytes;
  if FLoaded <> nil then Inc(Result.CodeBytes,FLoaded.Bytes);
  if FDone then Result.Elapsed := FFinished-FCreated
  else
  begin
    Result.Elapsed := GetTickCount64-FCreated;
    Result.StackBytes := ProcessStackBytes;
  end;
  Result.Failure := FFailure;
  if FStopped then Result.State := 'stopped'
  else if FFailure <> '' then Result.State := 'failed'
  else if FDone then Result.State := 'done'
  else Result.State := 'running';
end;

function TExTask.Tasks: TTaskList;
var I: Integer;
begin
  Result := nil;
  SetLength(Result,Length(FJobs)+1);
  Result[0] := Snapshot;
  for I := 0 to High(FJobs) do
  begin
    Result[I+1] := FJobs[I].Child.Snapshot;
    if Result[I+1].State = 'running' then Result[I+1].State := FKernel.WorkState(FJobs[I].Work);
  end;
end;

procedure TExTask.Remember(Child: TExTask);
begin
  if Length(FHistory) = 32 then Delete(FHistory,0,1);
  SetLength(FHistory,Length(FHistory)+1);
  FHistory[High(FHistory)] := Child.Snapshot;
end;

function TExTask.History(Number: Integer): string;
var T: TTaskInfo;
  function Describe(const Item: TTaskInfo): string;
  begin
    Result := Format('#TASK %d %s %s parent=%d elapsed=%dms code=%d',
      [Item.Id,Item.Name,Item.State,Item.Parent,Item.Elapsed,Item.CodeBytes]);
    if Item.Completed then Result += Format(' res=%d cause=%2.2x',[Item.ExitCode,Item.Cause]);
    if Item.Failure <> '' then Result += ' '+Item.Failure;
  end;
begin
  for T in Tasks do if T.Id = Number then Exit(Describe(T));
  for T in FHistory do if T.Id = Number then Exit(Describe(T));
  raise ECommandError.Create('unknown task: '+IntToStr(Number));
end;

function TExTask.JobList: TStringArray;
var I: Integer;
begin
  Result := nil;
  SetLength(Result,Length(FJobs));
  for I := 0 to High(FJobs) do
  begin
    Result[I] := IntToStr(FJobs[I].Child.Id)+' '+FJobs[I].Name;
    if FJobs[I].Child.FStopped then Result[I] += ' stopped'
    else if FJobs[I].Child.FDone then Result[I] += ' done'
    else Result[I] += ' running';
  end;
end;

function TExTask.HasJob(Number: Integer): Boolean;
var I: Integer;
begin
  for I:=0 to High(FJobs) do if FJobs[I].Child.Id=Number then Exit(True);
  Result := False;
end;

procedure TExTask.HoldBreak(Enabled: Boolean);
begin
  FBreakHeld := Enabled;
end;

procedure TExTask.BreakKey(Key: Byte);
var Listener: TExTask; Bit: Integer;
begin
  { TT2ANSI.normal dispatches 003c, 025c and 030c as break events 0..2. }
  case Key of
    3: Bit := 1;
    21: Bit := 2;
    24: Bit := 4;
  else Exit end;
  if FBackground or (FParent=nil) then Exit;
  Listener := TExTask(FParent);
  if not Listener.FBreakHeld or (Listener.FBreakMask and Bit=0) then Exit;
  if Bit=4 then BecomeIndependent
  else begin
    FCommandBreak := Bit=2;
    FStopped := True;
    raise ECommandError.Create('User break');
  end;
end;

procedure TExTask.StopJob(Number: Integer; Reap: Boolean);
var I: Integer;
    Child: TExTask;
begin
  for I := 0 to High(FJobs) do
  begin
    Child := FJobs[I].Child;
    if Child.Id <> Number then Continue;
    if not Child.FDone and not Child.FStopped then
    begin
      { Before the first slice Execute sees FStopped and skips initialization. }
      if Child.FStarted then
        try
          FKernel.InterruptWork(FJobs[I].Work);
        except
          on E: EKernelError do raise ECommandError.Create(E.Message);
        end;
      Child.FStopped := True;
    end;
    if Reap then WaitJob(Number);
    Exit;
  end;
  raise ECommandError.Create('unknown task: '+IntToStr(Number));
end;

procedure TExTask.WaitJob(Number: Integer);
var I: Integer;
    Failure: string;
    Found: Boolean;
begin
  Found := False;
  Failure := '';
  I := 0;
  while I < Length(FJobs) do
  begin
    if (Number <> -1) and (Number <> FJobs[I].Child.Id) then
    begin
      Inc(I);
      Continue;
    end;
    { Any child can wake us. Keep its interface alive until its result is read. }
    Found := True;
    while not FJobs[I].Child.FDone do FJobSignal.Wait;
    if Failure = '' then Failure := FJobs[I].Child.FFailure;
    Remember(FJobs[I].Child);
    Delete(FJobs,I,1);
    if Number <> -1 then Break;
  end;
  if (Length(FJobs) = 0) and (FJobSignal <> nil) then
    while FJobSignal.Pending > 0 do FJobSignal.Wait;
  if (Number <> -1) and not Found then
    raise ECommandError.Create('unknown task: '+IntToStr(Number));
  if Failure <> '' then raise ECommandError.Create(Failure);
end;

procedure TExTask.UnbindTask;
begin
  FEnv.Detach;
  UnbindDescriptor;
end;

function TExTask.BindTask(K: TKernel; t: task_ptr): string;
begin
  BindDescriptor(t);
  t.user := FFiles.User;
  FEnv.Put('TASK',IntToStr(Id));
  if FParent<>nil then FEnv.Put('FATHER',IntToStr(FParent.Id));
  FEnv.Get('NAME',Result);
  FEnv.Attach(K,t);
end;

procedure TExTask.Execute(K: TExKernel);
begin
  FKernel := K;
  MarkStarted;
  try
    try
      if FStopped then Exit;
      FIO.Open(K,not FBackground);
      FTerminal := ((FIO.Input <> nil) and FIO.Input.IsTty) or
                   ((FIO.Output <> nil) and FIO.Output.IsTty);
      if FCode <> nil then FCode.Execute(Self) else FImage.Run(Self);
      FIO.Commit;
    except
      on E: Exception do
      begin
        if not FChild then raise;
        if FStopped then Exit;
        if E is ETaskHalt then begin
          FHalted := True;
          FHaltCode := ETaskHalt(E).Code;
        end;
        if FManaged and FHalted then
        begin
          SetResult(ETaskHalt(E).Code);
          Exit;
        end;
        RecordFailure(E);
      end;
    end;
  finally
    if FChild then FreeAndNil(FIO);
    FProcess := nil;
    {$ifdef EX_RPI_BARE}
    if FCode<>nil then FCode.ReleaseUserSpace;
    {$endif}
    CompleteTask(FKernel.Closing);
  end;
end;

procedure TExLoader.Start(K: TExKernel; const Name: string; Arg: TExWord;
                          HaltSignal: TExSignal; const Tokens: TStringArray);
var Task: TExTask;
    Work: IExWork;
begin
  if K = nil then raise ELoadError.Create('No scheduler');
  Task := TExTask.Create;
  Work := Task;
  Task.FArg := Arg;
  Task.Prepare(Self,nil,Name,Tokens,Default(TRedirect));
  K.SpawnWork(Work, HaltSignal);
end;

end.
