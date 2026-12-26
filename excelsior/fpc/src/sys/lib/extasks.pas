unit ExTasks;
{$mode objfpc}{$H+}{$B-}
interface
uses ExValues, ExThreads, ExLoader, ExKernel;

type
  TExTasks = class
  private
    Owner: TExTask;
    Error,LastError: Cardinal;
    Note: string;
    Handles: array of record
      Target: TExTask;
      Ref: IExWork;
      Leases: Integer;
    end;
    Leases: array of record
      Handle,Number: Integer;
    end;
    function Add(T: TExTask): Integer;
    procedure DispatchTask(Group: TExThreads; const Name: string; const A: array of ICell);
  public
    constructor Create(T: TExTask);
    class function Supports(const Name: string): Boolean; static;
    function Lookup(const Name: string): ICell;
    procedure Call(Group: TExThreads; const Name: string; const A: array of ICell);
  end;

implementation
uses SysUtils, ExDefErrors, ExTaskEnv, ExTskEnv, ExUsers, ExStdIO;

class function TExTasks.Supports(const Name: string): Boolean;
begin
  case Name of
    'Tasks.TASK','Tasks.done','Tasks.error','Tasks.note','Tasks.self','Tasks.task0',
    'Tasks.null','Tasks.stop','Tasks.kill','Tasks.ipr','Tasks.a_status','Tasks.a_mem',
    'Tasks.a_user','Tasks.a_id','Tasks.a_ipr','Tasks.a_res','Tasks.chpaths',
    'Tasks.create','Tasks.run','Tasks.load_codes','Tasks.open','Tasks.close',
    'Tasks.caller','Tasks.signal','Tasks.get_signal','Tasks.free_signal','Tasks.son',
    'Tasks.brother','Tasks.papa','Tasks.get_attr','Tasks.set_attr','Tasks.history',
    'Tasks.lookup_module','Tasks.find','Tasks.put_env','Tasks.put_str','Tasks.get_str',
    'Tasks.get_env','Tasks.env_entry','Tasks.del_env','Tasks.xole',
    'defTasks.new','defTasks.loaded','defTasks.loaderr','defTasks.ready',
    'defTasks.running','defTasks.stopped','defTasks.killed','defTasks.start',
    'defTasks.stop','defTasks.kill','defTasks.ipr','defTasks.suspend','defTasks.resume':
      Result := True;
  else Result := False end;
end;

function TExTasks.Add(T: TExTask): Integer;
begin
  Result := Length(Handles);
  SetLength(Handles,Result+1);
  Handles[Result].Target := T;
  Handles[Result].Ref := T;
end;

constructor TExTasks.Create(T: TExTask);
begin
  inherited Create;
  Owner := T;
  SetLength(Handles,1);
  Add(T);
  Add(T.RootTask);
end;

function TExTasks.Lookup(const Name: string): ICell;
begin
  case Name of
    'Tasks.done': Result := Bool(Error=K_ok);
    'Tasks.error': Result := Num(LastError);
    'Tasks.note': Result := TextValue(Note);
    'Tasks.self': Result := Num(1);
    'Tasks.task0': Result := Num(2);
    'Tasks.null','Tasks.a_status','defTasks.start': Result := Num(0);
    'Tasks.stop','Tasks.a_mem','defTasks.stop','defTasks.new': Result := Num(1);
    'Tasks.kill','Tasks.a_user','defTasks.kill','defTasks.loaded': Result := Num(2);
    'Tasks.ipr','Tasks.a_id','defTasks.ipr','defTasks.loaderr': Result := Num(3);
    'Tasks.a_ipr','defTasks.ready','defTasks.suspend': Result := Num(4);
    'Tasks.a_res','defTasks.running','defTasks.resume': Result := Num(5);
    'defTasks.stopped': Result := Num(6);
    'defTasks.killed': Result := Num(7);
  else raise EMxFault.Create('Unknown task value '+Name) end;
end;

procedure TExTasks.Call(Group: TExThreads; const Name: string; const A: array of ICell);
begin
  Error := K_ok;
  if (Name='Tasks.create') or (Name='Tasks.chpaths') then Note := '';
  try DispatchTask(Group,Name,A)
  except
    on E: ECommandError do
    begin
      Error := K_no_entry;
      if Name='Tasks.create' then Note := Copy(E.Message,1,79);
    end;
    on E: ELoadError do
    begin
      Error := K_no_entry;
      if Name='Tasks.create' then Note := Copy(E.Message,1,79);
    end;
  end;
  if Error<>K_ok then LastError := Error;
end;

procedure TExTasks.DispatchTask(Group: TExThreads; const Name: string; const A: array of ICell);
var H,N,S,V: Integer;
    T,Child: TExTask;
    Hold: IExWork;
    Options: TExEnvironment;
begin
  case Name of
    'Tasks.caller': begin A[0].V.N := Owner.Id; Exit end;
    'Tasks.chpaths': Exit; { Graph creation reads the current BIN every time. }
    'Tasks.open','Tasks.create','Tasks.get_signal','Tasks.free_signal': H := A[1].V.N;
  else H := A[0].V.N end;
  if (Name='Tasks.open') or (Name='Tasks.create') then A[0].V.N := 0;
  case Name of
    'Tasks.papa','Tasks.son','Tasks.brother': A[1].V.N := -1;
    'Tasks.env_entry': begin A[3].V.Resize(0); A[4].V.Resize(0) end;
  end;
  if (H<=0) or (H>High(Handles)) or (Handles[H].Target=nil) then
  begin Error := K_bad_desc; Exit end;
  T := Handles[H].Target;
  if Name='Tasks.close' then
  begin
    if Handles[H].Leases>0 then Error := K_busy
    else
    begin
      if H>2 then
      begin
        Handles[H].Target := nil;
        Handles[H].Ref := nil;
      end;
      A[0].V.N := 0;
    end;
    Exit;
  end;
  if (T.Files.User<>Owner.Files.User) and not SuperUser(Owner.Files.User) then
  begin Error := K_su_only; Exit end;
  case Name of
    'Tasks.create': begin
      N := A[4].V.N;
      if (N<0) or (N>8*1024*1024) then begin Error := K_bad_parm; Exit end;
      Hold := T.CreateTask(Owner,A[2].V.AsText,A[3].V.AsText,A[5].V.AsText,N,Child);
      A[0].V.N := Add(Child);
    end;
    'Tasks.open': begin
      Child := T.Descendant(A[2].V.N);
      if Child=nil then Error := K_no_entry
      else if (Child.Files.User<>Owner.Files.User) and not SuperUser(Owner.Files.User) then
        Error := K_su_only
      else A[0].V.N := Add(Child);
    end;
    'Tasks.run': Error := T.StartTask;
    'Tasks.signal':
      if (A[1].V.N<1) or (A[1].V.N>7) then Error := K_bad_parm
      else if (Owner=T) or (Owner.Descendant(T.Id)=nil) then Error := K_inv_op
      else Error := T.ControlTask(A[1].V.N);
    'Tasks.get_signal','Tasks.free_signal': begin
      N := A[2].V.N;
      if (N<1) or (N>7) then begin Error := K_bad_parm; Exit end;
      if Name='Tasks.get_signal' then
      begin
        S := Group.Borrow(T.TaskEvent(N));
        SetLength(Leases,S+1);
        Leases[S].Handle := H;
        Leases[S].Number := N;
        Inc(Handles[H].Leases);
        A[0].V.N := S;
      end
      else
      begin
        S := A[0].V.N;
        if (S<=0) or (S>High(Leases)) or (Leases[S].Handle<>H) or
           (Leases[S].Number<>N) then begin Error := K_bad_desc; Exit end;
        if not Group.GiveBack(S) then begin Error := K_busy; Exit end;
        Dec(Handles[H].Leases);
        Leases[S].Handle := 0;
        A[0].V.N := 0;
      end;
    end;
    'Tasks.son','Tasks.brother','Tasks.papa': begin
      V := T.Relative(Name);
      A[1].V.N := V;
      if V<0 then Error := K_no_entry;
    end;
    'Tasks.xole': A[1].V.N := T.Id;
    'Tasks.get_attr': begin
      case A[1].V.N of
        0: V := T.TaskStatus;
        1: V := T.TaskMemory;
        2: V := T.Files.User;
        3: V := T.Id;
        4: V := Ord(T.Independent);
        5: V := T.ExitCode;
      else Error := K_inv_op; Exit end;
      A[2].V.N := V;
    end;
    'Tasks.set_attr':
      case A[1].V.N of
        2: if SuperUser(Owner.Files.User) then T.Files.User := TUserCode(A[2].V.N)
           else Error := K_su_only;
        4: T.Independent := A[2].V.Truth;
      else Error := K_inv_op end;
    'Tasks.history': begin
      A[1].V.N := T.Cause;
      A[2].V.Put(TextValue(Copy(T.TaskFailure,1,A[2].V.Count-1)));
    end;
    'Tasks.find','Tasks.lookup_module':
      if not T.HasModule(A[1].V.AsText,Name='Tasks.find') then Error := K_no_entry;
    'Tasks.load_codes': begin
      Options := TExEnvironment.Create;
      try
        Options.Put('ALIAS',A[2].V.AsText);
        T.LoadCode(A[1].V.AsText,Options,True);
      finally Options.Free end;
    end;
  else Error := AccessEnvironment(T.Env,'tskEnv.'+Copy(Name,7,MaxInt),A[1..High(A)]) end;
end;
end.
