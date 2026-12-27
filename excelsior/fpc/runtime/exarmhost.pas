unit ExArmHost;
{$mode objfpc}{$H+}
interface

procedure RunArmCommand(Context: TObject; Entry: Pointer);

implementation
uses Classes, SysUtils, ExArmApi, ExLoader, ExFiles, ExFileTypes, ExFsWalk,
     ExUsers, ExCommand, ExStdIO, ExMxLs;

type
  PInvocation = ^TInvocation;
  TInvocation = record
    Task: TExTask;
    Arguments: array of PAnsiChar;
    Value: string;
    Environment: TStringArray;
    Directory: TDirectory;
    Order: TList;
    Pending: UTF8String;
    Detailed: Boolean;
    Protection: string;
    UserName, GroupName: UTF8String;
  end;

function GetEnv(C: Pointer; Key: PAnsiChar; out Data: PAnsiChar; out Count: LongInt): LongBool; cdecl;
begin
  with PInvocation(C)^ do
  begin
    Result := Task.Env.Get(Key,Value);
    UniqueString(Value);
    Data := PAnsiChar(Value);
    Count := Length(Value);
  end;
end;

function EnvAt(C: Pointer; Index: LongInt; out Data: PAnsiChar; out Count: LongInt): LongBool; cdecl;
begin
  with PInvocation(C)^ do
  begin
    if Environment = nil then Environment := Task.Env.Entries;
    Result := (Index >= 0) and (Index < Length(Environment));
    if not Result then Exit;
    Data := PAnsiChar(Environment[Index]);
    Count := Length(Environment[Index]);
  end;
end;

procedure WriteOutput(C: Pointer; Data: PAnsiChar; Count: LongInt); cdecl;
var S: UTF8String;
begin
  if Count = -1 then S := Data
  else SetString(S,Data,Count);
  with PInvocation(C)^ do
  begin
    Pending := Pending + S;
    if ((Pending <> '') and (Pending[Length(Pending)] = #10)) or (Length(Pending) >= 4096) then
    begin
      Task.IO.Write(Pending);
      Pending := '';
    end;
  end;
end;

procedure WriteNumber(C: Pointer; Value: Cardinal); cdecl;
begin
  PInvocation(C)^.Pending := PInvocation(C)^.Pending + IntToStr(Value);
end;

procedure Fail(C: Pointer; Message, Detail: PAnsiChar); cdecl;
begin
  raise ECommandError.Create(string(Message) + string(Detail));
end;

function OpenDir(C: Pointer; Path: PAnsiChar; All,Dirs,FilesOnly,LongForm: LongBool): LongInt; cdecl;
var Handle: TExHandle;
    I: Integer;
begin
  with PInvocation(C)^ do
  begin
    if Order = nil then Order := TList.Create else Order.Clear;
    Check(Task.Files.OpenDir(Path,Handle),Path);
    try
      Check(Task.Files.ReadDir(Handle,Directory),Path);
    finally
      Task.Files.Close(Handle);
    end;
    for I := 0 to High(Directory) do
    begin
      if Directory[I].Hidden and not All then Continue;
      if Dirs and (Directory[I].Kind <> nkDirectory) then Continue;
      if FilesOnly and (Directory[I].Kind = nkDirectory) then Continue;
      Order.Add(@Directory[I]);
    end;
    Detailed := LongForm;
    Order.Sort(@CompareNodes);
    Result := Order.Count;
  end;
end;

procedure ReadDir(C: Pointer; Index: LongInt; Names: LongBool; out Node: TArmNode); cdecl;
var Item: PNode;
    Owner: TUserCode;
begin
  with PInvocation(C)^ do
  begin
    Item := Order[Index];
    Node.Name := PAnsiChar(Item^.Name);
    Node.UserName := nil;
    Node.GroupName := nil;
    Node.Rights := nil;
    if Detailed then
    begin
      Protection := Rights(Item^.Protection);
      Node.Rights := PAnsiChar(Protection);
    end;
    Owner := Item^.Protection shr 16;
    Node.UserId := UserId(Owner);
    Node.GroupId := GroupId(Owner);
    if Names then
    begin
      UserName := Accounts.UserName(Node.UserId);
      GroupName := Accounts.GroupName(Node.GroupId);
      Node.UserName := PAnsiChar(UserName);
      Node.GroupName := PAnsiChar(GroupName);
    end;
    Node.Size := Item^.Size;
    Node.Directory := Item^.Kind = nkDirectory;
    Node.Hidden := Item^.Hidden;
  end;
end;

procedure YieldTask(C: Pointer); cdecl;
begin
  PInvocation(C)^.Task.Kernel.Delay(0);
end;

procedure ListMx(C: Pointer); cdecl;
begin
  ExMxLs.Run(PInvocation(C)^.Task);
end;

procedure RunArmCommand(Context: TObject; Entry: Pointer);
var Call: TInvocation;
    Api: TArmApi;
    I: Integer;
    Path: UTF8String;
begin
  Call.Task := Context as TExTask;
  Call.Order := nil;
  Path := Call.Task.Files.Cwd;
  Api.Context := @Call;
  Api.Argc := Length(Call.Task.Args.Raw);
  SetLength(Call.Arguments,Api.Argc);
  for I := 0 to Api.Argc-1 do Call.Arguments[I] := PAnsiChar(Call.Task.Args.Raw[I]);
  Api.Argv := PPAnsiChar(Call.Arguments);
  Api.Cwd := PAnsiChar(Path);
  Api.GetEnv := @GetEnv;
  Api.EnvAt := @EnvAt;
  Api.Write := @WriteOutput;
  Api.WriteNumber := @WriteNumber;
  Api.Fail := @Fail;
  Api.OpenDir := @OpenDir;
  Api.ReadDir := @ReadDir;
  Api.Yield := @YieldTask;
  Api.ListMx := @ListMx;
  try
    TArmMain(Entry)(Api);
    if Call.Pending <> '' then Call.Task.IO.Write(Call.Pending);
  finally
    Call.Order.Free;
  end;
end;
end.
