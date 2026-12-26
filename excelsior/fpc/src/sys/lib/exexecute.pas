unit ExExecute;
{$mode objfpc}{$H+}{$B-}
interface
uses ExValues, ExLoader, ExTskEnv;

type
  TExecute = class
  private
    Owner: TExTask;
    LastTask,LastError,Cause: Integer;
    Done: Boolean;
    Note,Chain: string;
    Lists: array of TExEnvironment;
    procedure Fail(Code: Integer; const Detail: string);
    procedure ChangeEnv(const A: array of ICell);
    procedure Run(const A: array of ICell);
    procedure Control(const A: array of ICell);
    procedure Edit(const Name: string; const A: array of ICell);
    function Valid(H: Integer): Boolean;
  public
    constructor Create(T: TExTask);
    destructor Destroy; override;
    class function Supports(const Name: string): Boolean; static;
    function Lookup(const Name: string): ICell;
    procedure Call(const Name: string; const A: array of ICell);
  end;

implementation
uses SysUtils, ExShellLib, ExStdIO, ExDefErrors, ExUsers;

constructor TExecute.Create(T: TExTask);
begin
  inherited Create;
  Owner := T;
  LastTask := -1;
  Done := True;
  SetLength(Lists,1);
end;

destructor TExecute.Destroy;
var L: TExEnvironment;
begin
  for L in Lists do L.Free;
  inherited;
end;

class function TExecute.Supports(const Name: string): Boolean;
begin
  case Name of
    'Execute.done','Execute.error','Execute.cause','Execute.task','Execute.note',
    'Execute.chain','Execute.mask','Execute.awake','Execute.break','Execute.abort',
    'Execute.cfi','Execute.continue','Execute._stop','Execute._kill','Execute._wait',
    'Execute.ENV','Execute.null','Execute.new','Execute.append','Execute.fappend',
    'Execute.dispose','Execute.change_env','Execute.run_task','Execute.task_controll',
    'Execute.hold_break','Execute.break_mask','Shell.hold_break': Result := True;
  else Result := False end;
end;

function TExecute.Lookup(const Name: string): ICell;
begin
  case Name of
    'Execute.done': Exit(Bool(Done));
    'Execute.error': Exit(Num(LastError));
    'Execute.task': Exit(Num(LastTask));
    'Execute.note': Exit(TextValue(Note));
    'Execute.chain': Exit(TextValue(Chain));
    'Execute.null','Execute._stop': Exit(Num(0));
    'Execute._kill': Exit(Num(1));
    'Execute._wait': Exit(Num(2));
  end;
  Result := Scalar('BITSET');
  case Name of
    'Execute.mask': Result.V.N := Owner.BreakMask;
    'Execute.cause': Result.V.N := Cause;
    'Execute.awake': Result.V.N := 1;
    'Execute.break': Result.V.N := 2;
    'Execute.abort': Result.V.N := 4;
    'Execute.cfi': Result.V.N := 8;
    'Execute.continue': Result.V.N := Low(Integer);
  else raise EMxFault.Create('Unknown Execute value '+Name) end;
end;

procedure TExecute.Fail(Code: Integer; const Detail: string);
begin
  Done := False;
  LastError := Code;
  Note := Copy(Detail,1,127);
end;

procedure TExecute.ChangeEnv(const A: array of ICell);
var T: TExTask; Id: Integer; Key,Value,Old: string; Code: Cardinal;
begin
  Id := A[0].V.N;
  if Id<0 then T := Owner else T := Owner.RootTask.Descendant(Id);
  if T=nil then begin Fail(K_no_entry,'['+IntToStr(Id)+']'); Exit end;
  if (T.Files.User<>Owner.Files.User) and not SuperUser(Owner.Files.User) then
  begin Fail(K_su_only,'['+IntToStr(Id)+']'); Exit end;
  Key := A[1].V.AsText;
  Value := A[2].V.AsText;
  if (Key='') or (Pos('=',Key)>0) then Fail(K_bad_name,'"'+Key+'"')
  else if Key='CD' then begin
    Code := T.Files.ChDir(Value);
    if Code=K_ok then T.Env.Put(Key,T.Files.Cwd)
    else Fail(Code,'"'+Value+'"');
  end else if Value<>'' then T.Env.Put(Key,Value,A[3].V.Truth)
  else if T.Env.GetData(Key,Old) then T.Env.Remove(Key)
  else Fail(K_no_entry,'"'+Key+'"');
end;

function TExecute.Valid(H: Integer): Boolean;
begin Result := (H>0) and (H<=High(Lists)) and (Lists[H]<>nil) end;

procedure TExecute.Edit(const Name: string; const A: array of ICell);
var H: Integer; S,Key,Value: string; Priv: Boolean;
begin
  if Name='Execute.new' then begin A[0].V.N := 0; Exit end;
  H := A[0].V.N;
  if (H<>0) and not Valid(H) then begin Fail(K_bad_parm,''); Exit end;
  if Name='Execute.dispose' then begin
    if H<>0 then FreeAndNil(Lists[H]);
    A[0].V.N := 0;
    Exit;
  end;
  S := A[1].V.AsText;
  if Name='Execute.append' then begin
    Key := S; Value := A[2].V.AsText; Priv := A[3].V.Truth;
  end else begin
    if (A[2].V.N<0) or (A[4].V.N<0) then begin Fail(K_bad_parm,''); Exit end;
    Key := Copy(S,Int64(A[2].V.N)+1,A[3].V.N);
    Value := Copy(S,Int64(A[4].V.N)+1,A[5].V.N);
    Priv := A[6].V.Truth;
  end;
  if (Key='') or (Pos('=',Key)>0) then begin Fail(K_bad_name,Key); Exit end;
  if H=0 then begin
    H := Length(Lists);
    SetLength(Lists,H+1);
    Lists[H] := TExEnvironment.Create;
    A[0].V.N := H;
  end;
  Lists[H].Put(Key,Value,Priv);
end;

procedure TExecute.Run(const A: array of ICell);
var H: Integer; Options: TExEnvironment; Redirect: TRedirect;
    Args: TStringArray; Info: TTaskInfo; Alias,Cmd: string;
begin
  H := A[1].V.N;
  if (H<>0) and not Valid(H) then begin Fail(K_bad_parm,''); Exit end;
  Cmd := A[0].V.AsText;
  Alias := A[2].V.AsText;
  Options := TExEnvironment.Create(Lists[H],True);
  try
    if Alias<>'' then Options.Put('ALIAS',Alias,True);
    Args := SplitCommand(A[3].V.AsText,Redirect);
    if (Redirect.Input<>'') or (Redirect.Output<>'') then begin Fail(K_bad_parm,Cmd); Exit end;
    Info := Default(TTaskInfo);
    try
      Owner.RunChild(Cmd,Args,Redirect,Options,not A[4].V.Truth,@Info);
    except
      on E: ELoadError do begin Fail(K_no_entry,E.Message); Exit end;
      on E: ECommandError do if not Info.Completed then begin Fail(K_no_entry,E.Message); Exit end;
    end;
    LastTask := Info.Id; Cause := 0; Chain := '';
    if not Info.Completed then Cause := 1
    else if Info.Halted or (Info.Cause=K_break) then begin
      if Info.Halted then LastError := Info.ExitCode else LastError := K_break;
      Cause := 2;
      if Info.CommandBreak then Cause := Cause or 8;
    end else if Info.Failure<>'' then begin
      LastError := Info.Cause;
      Cause := 4;
    end else if Info.Chain<>'' then begin Chain := Info.Chain; Cause := Low(Integer) end;
  finally Options.Free end;
end;

procedure TExecute.Control(const A: array of ICell);
var Op,I,Id: Integer;
begin
  Op := A[0].V.N;
  if not (Op in [0..2]) then begin Fail(K_bad_parm,''); Exit end;
  for I := 0 to A[1].V.Count-1 do begin
    Id := A[1].V.Item(I).V.N;
    if (Id<0) or not Owner.HasJob(Id) then Continue;
    try
      if Op=2 then Owner.WaitJob(Id) else Owner.StopJob(Id,Op=1);
    except
      on E: ECommandError do begin Fail(K_inv_op,'['+IntToStr(Id)+']'); Exit end;
    end;
  end;
end;

procedure TExecute.Call(const Name: string; const A: array of ICell);
begin
  Done := True; Note := '';
  case Name of
    'Shell.hold_break','Execute.hold_break': Owner.HoldBreak(A[0].V.Truth);
    'Execute.break_mask': Owner.BreakMask := A[0].V.N;
    'Execute.change_env': ChangeEnv(A);
    'Execute.new','Execute.dispose','Execute.append','Execute.fappend': Edit(Name,A);
    'Execute.run_task': Run(A);
    'Execute.task_controll': Control(A);
  else raise EMxFault.Create('Unknown Execute procedure '+Name) end;
end;
end.
