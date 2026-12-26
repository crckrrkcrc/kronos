unit ExTskEnv;
{$mode objfpc}{$H+}
interface
uses SysUtils, osKernel;

type
  TExEnvironment = class
  private
    FKernel: TKernel;
    FTask: task_ptr;
    FNames,FValues: TStringArray;
    FPrivate,FBinary: array of Boolean;
    procedure Snapshot(Source: TExEnvironment; InheritOnly: Boolean);
    procedure Store(const Name,Value: string; PrivateEntry,Binary: Boolean);
    function Find(const Name: string): Integer;
  public
    constructor Create(Parent: TExEnvironment = nil; IncludePrivate: Boolean = False);
    procedure Attach(K: TKernel; T: task_ptr);
    procedure Detach;
    procedure Put(const Name,Value: string; PrivateEntry: Boolean = False);
    procedure PutData(const Name,Data: string; PrivateEntry: Boolean);
    function ReadData(const Name: string; Timeout: Integer; out Data: string;
                      var PrivateEntry: Boolean): Integer;
    function GetData(const Name: string; out Data: string): Boolean;
    function IsPrivate(const Name: string): Boolean;
    procedure Remove(const Name: string);
    function Get(const Name: string; out Value: string): Boolean;
    function Entry(Index: Integer; out Name,Data: string; out PrivateEntry: Boolean): Boolean;
    function Entries: TStringArray;
  end;

implementation

procedure CheckEnv(Code: Integer);
begin
  if Code<>ok then raise EInvalidOp.CreateFmt('osKernel environment error %d',[Code]);
end;

procedure TExEnvironment.Snapshot(Source: TExEnvironment; InheritOnly: Boolean);
var I,Code,TextLen: Integer; Name,Data: RawByteString; Priv,Binary: Boolean;
begin
  I := 0;
  repeat
    Code := Source.FKernel.show_env(Source.FTask,I,-1,Name,Data,Priv,@TextLen);
    if Code=no_entry then Break;
    CheckEnv(Code);
    Inc(I);
    if InheritOnly and Priv then Continue;
    if TextLen>=0 then SetLength(Data,TextLen);
    { Kernel enumeration is newest first. Shell lists oldest first. }
    Insert(string(Name),FNames,0);
    Insert(string(Data),FValues,0);
    Insert(Priv,FPrivate,0);
    Binary := TextLen<0;
    Insert(Binary,FBinary,0);
  until False;
end;

procedure TExEnvironment.Attach(K: TKernel; T: task_ptr);
var I: Integer;
begin
  if (K=nil) or (T=nil) or (FKernel<>nil) then
    raise EInvalidOp.Create('Invalid task environment attachment');
  FKernel := K;
  FTask := T;
  try
    for I := 0 to High(FNames) do Store(FNames[I],FValues[I],FPrivate[I],FBinary[I]);
  except
    FKernel := nil;
    FTask := nil;
    raise;
  end;
  FNames := nil; FValues := nil; FPrivate := nil; FBinary := nil;
end;

procedure TExEnvironment.Detach;
begin
  if FKernel=nil then Exit;
  try
    Snapshot(Self,False);
  finally
    FTask := nil;
    FKernel := nil;
  end;
end;

constructor TExEnvironment.Create(Parent: TExEnvironment; IncludePrivate: Boolean);
var I: Integer;
begin
  inherited Create;
  if Parent = nil then Exit;
  if Parent.FKernel<>nil then begin Snapshot(Parent,not IncludePrivate); Exit end;
  for I := 0 to High(Parent.FNames) do
    if IncludePrivate or not Parent.FPrivate[I] then
      if Parent.FBinary[I] then PutData(Parent.FNames[I],Parent.FValues[I],Parent.FPrivate[I])
      else Put(Parent.FNames[I],Parent.FValues[I],Parent.FPrivate[I]);
end;

function TExEnvironment.Find(const Name: string): Integer;
begin
  for Result := 0 to High(FNames) do
    if FNames[Result] = Name then Exit;
  Result := -1;
end;

function TExEnvironment.IsPrivate(const Name: string): Boolean;
var I: Integer; Data: RawByteString;
begin
  if FKernel<>nil then begin
    I := FKernel.get_env(FTask,-1,Name,Data,Result);
    if I=no_entry then Exit(False);
    CheckEnv(I);
    Exit;
  end;
  I := Find(Name);
  Result := (I >= 0) and FPrivate[I];
end;

procedure TExEnvironment.Put(const Name,Value: string; PrivateEntry: Boolean);
begin
  Store(Name,Value,PrivateEntry,False);
end;

procedure TExEnvironment.Store(const Name,Value: string; PrivateEntry,Binary: Boolean);
var I: Integer; Words: array of LongInt;
begin
  if (Name = '') or (Pos('=',Name) <> 0) or (Pos(#0,Name) <> 0) then
    raise EArgumentException.Create('Invalid environment name');
  if FKernel<>nil then begin
    if Binary then begin
      if Length(Value) mod 4<>0 then raise EArgumentException.Create('Expected whole words');
      SetLength(Words,Length(Value) div 4);
      if Length(Value)>0 then Move(Value[1],Words[0],Length(Value));
      CheckEnv(FKernel.put_env(FTask,Name,Words,PrivateEntry));
    end else CheckEnv(FKernel.put_str(FTask,Name,Value,PrivateEntry));
    Exit;
  end;
  I := Find(Name);
  if I < 0 then
  begin
    I := Length(FNames);
    SetLength(FNames,I+1);
    SetLength(FValues,I+1);
    SetLength(FPrivate,I+1);
    SetLength(FBinary,I+1);
    FNames[I] := Name;
  end;
  FBinary[I] := Binary;
  FPrivate[I] := PrivateEntry;
  FValues[I] := Value;
end;

procedure TExEnvironment.Remove(const Name: string);
var I: Integer;
begin
  if FKernel<>nil then begin
    I := FKernel.del_env(FTask,Name);
    if I<>no_entry then CheckEnv(I);
    Exit;
  end;
  I := Find(Name);
  if I < 0 then Exit;
  Delete(FNames,I,1);
  Delete(FValues,I,1);
  Delete(FPrivate,I,1);
  Delete(FBinary,I,1);
end;

function TExEnvironment.Get(const Name: string; out Value: string): Boolean;
begin
  Result := GetData(Name,Value);
  if Pos(#0,Value)>0 then SetLength(Value,Pos(#0,Value)-1);
end;

procedure TExEnvironment.PutData(const Name,Data: string; PrivateEntry: Boolean);
begin
  Store(Name,Data,PrivateEntry,True);
end;

function TExEnvironment.GetData(const Name: string; out Data: string): Boolean;
var Code: Integer; Priv: Boolean;
begin
  Code := ReadData(Name,-1,Data,Priv);
  if Code=no_entry then Exit(False);
  CheckEnv(Code);
  Result := True;
end;

function TExEnvironment.ReadData(const Name: string; Timeout: Integer; out Data: string;
                                 var PrivateEntry: Boolean): Integer;
var I,N,Ticks: Integer; Raw: RawByteString;
begin
  Data := '';
  if FKernel<>nil then begin
    if Timeout<0 then Ticks := -1 else Ticks := (Int64(Timeout)+tick-1) div tick;
    Result := FKernel.get_env(FTask,Ticks,Name,Raw,PrivateEntry);
    if Result=ok then Data := Raw;
    Exit;
  end;
  I := Find(Name);
  if I<0 then Exit(no_entry);
  Result := ok;
  PrivateEntry := FPrivate[I];
  Data := FValues[I];
  if not FBinary[I] then
  begin
    N := Length(Data);
    SetLength(Data,(N div 4+1)*4);
    FillChar(Data[N+1],Length(Data)-N,0);
  end;
end;

function TExEnvironment.Entry(Index: Integer; out Name,Data: string;
                              out PrivateEntry: Boolean): Boolean;
var Code: Integer; Key,Raw: RawByteString;
begin
  if (FKernel<>nil) and (Index>=0) then begin
    Code := FKernel.show_env(FTask,Index,-1,Key,Raw,PrivateEntry);
    if Code<>no_entry then CheckEnv(Code) else PrivateEntry := False;
    Name := Key; Data := Raw;
    Exit(Code=ok);
  end;
  { osKernel.new_env prepends new entries and updates existing ones in place. }
  Result := (Index>=0) and (Index<Length(FNames));
  if not Result then
  begin
    Name := '';
    Data := '';
    PrivateEntry := False;
    Exit;
  end;
  Index := High(FNames)-Index;
  Name := FNames[Index];
  GetData(Name,Data);
  PrivateEntry := FPrivate[Index];
end;

function TExEnvironment.Entries: TStringArray;
var I: Integer; Temp: TExEnvironment;
begin
  if FKernel<>nil then begin
    Temp := TExEnvironment.Create;
    try
      Temp.Snapshot(Self,False);
      Exit(Temp.Entries);
    finally Temp.Free end;
  end;
  Result := nil;
  SetLength(Result,Length(FNames));
  for I := 0 to High(FNames) do Result[I] := FNames[I] + '=' + FValues[I];
end;
end.
