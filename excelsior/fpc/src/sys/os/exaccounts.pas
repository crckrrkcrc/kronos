unit ExAccounts;
{$mode objfpc}{$H+}
interface
uses ExFiles, ExUsers;

type
  TUserRecord = record
    Uid,Gid: Integer;
    Privileged,Done: Boolean;
    Name: UTF8String;
    Password: RawByteString;
  end;
  TAccounts = class
  private
    FNames, FGroups: array[0..127] of UTF8String;
    FCount,FGroupCount: Integer;
    FGroupPriv,FUserPriv,FLocal: array[0..127] of Boolean;
    FSecrets: array[0..127] of string[7];
    FCommands: array[0..127] of RawByteString;
    FVolume: IExVolume;
    FCodes: array[0..127] of TUserCode;
    procedure Parse(const Line: UTF8String);
  public
    constructor Create(const Volume: IExVolume);
    destructor Destroy; override;
    procedure SetUser(Caller: TUserCode; var U: TUserRecord; const Command: RawByteString);
    procedure GetUser(Caller: TUserCode; var U: TUserRecord);
    procedure SetGroup(Caller: TUserCode; var U: TUserRecord);
    procedure GetGroup(var U: TUserRecord);
    procedure GetShell(var U: TUserRecord; var Command: RawByteString);
    procedure FindUser(var U: TUserRecord);
    property GroupCount: Integer read FGroupCount;
    property Count: Integer read FCount;
    function LoginFields(Files: TExFiles; Id: Integer; out Secret,Command: RawByteString): Boolean;
    function TryFind(const Name: UTF8String; out Code: TUserCode): Boolean;
    function Find(const Name: UTF8String): TUserCode;
    function UserName(Id: Integer): UTF8String;
    function GroupName(Id: Integer): UTF8String;
  end;

implementation
uses SysUtils, ExXD, ExDefErrors;

procedure Invalid;
begin
  raise Exception.Create('Invalid /etc/PASS.WD');
end;

procedure TAccounts.Parse(const Line: UTF8String);
var Fields: TStringArray;
    Header, Name: UTF8String;
    I, Id, Group: Integer;
    Priv: Boolean;
begin
  if Line = '' then Exit;
  if not (Line[1] in ['G','U']) then Invalid;
  Header := Trim(Copy(Line,2,Length(Line)));
  if Header = '' then Invalid;
  Priv := Header[1] = '+';
  if Priv then Delete(Header,1,1);
  Fields := string(Header).Split([' ',#9],TStringSplitOptions.ExcludeEmpty);
  if (Length(Fields)<2) or not TryStrToInt(Fields[0],Id) or (Id<0) or (Id>127) then Invalid;
  Name := Fields[1];
  if Line[1] = 'G' then
  begin
    if FGroups[Id] <> '' then Invalid;
    FGroups[Id] := Name;
    FGroupPriv[Id] := Priv;
    Inc(FGroupCount);
    Exit;
  end;
  if (Length(Fields)<>3) or not TryStrToInt(Fields[2],Group) or
     (Group<0) or (Group>127) or (FNames[Id] <> '') then Invalid;
  for I := 0 to 127 do
    if FNames[I] = Name then Invalid;
  Inc(FCount);
  FNames[Id] := Name;
  FUserPriv[Id] := Priv;
  FCodes[Id] := PackUser(Id,Group,Priv);
end;

constructor TAccounts.Create(const Volume: IExVolume);
var Files: TExFiles;
    H: TExHandle;
    Size,N,I,First,Last: Integer;
    Data: TBytes;
begin
  inherited Create;
  FVolume := Volume;
  if Volume=nil then Exit;
  Files := TExFiles.Create(Volume);
  try
    if Files.Open('/etc/PASS.WD',H) <> K_ok then
      raise Exception.Create('Cannot open /etc/PASS.WD');
    if Files.Size(H,Size) <> K_ok then Invalid;
    SetLength(Data,Size);
    N := Size;
    if (Files.Read(H,0,Data,0,N) <> K_ok) or (Size <> N) then Invalid;
    First := 0;
    while First < N do
    begin
      I := First;
      while (I<N) and not (Data[I] in [0,10,13,30]) do Inc(I);
      Last := First;
      { human.m stores the identity before the first quote. Ignore the rest. }
      while (Last<I) and (Data[Last]<>34) do Inc(Last);
      Parse(Trim(DecodeKOI8(Data,First,Last-First)));
      First := I+1;
    end;
  finally
    if Length(Data) > 0 then FillChar(Data[0],Length(Data),0);
    Files.Free;
  end;
end;

destructor TAccounts.Destroy;
begin
  FillChar(FSecrets,SizeOf(FSecrets),0);
  inherited;
end;

procedure TAccounts.SetUser(Caller: TUserCode; var U: TUserRecord; const Command: RawByteString);
var I: Integer;
    Name: UTF8String;
begin
  U.Done := False;
  if not SuperUser(Caller) or not (U.Uid in [0..127]) or not (U.Gid in [0..127]) then Exit;
  Name := Copy(U.Name,1,7);
  if Name='' then Exit;
  for I := 0 to 127 do
    if (I<>U.Uid) and (FNames[I]=Name) then Exit;
  { Users.no_users counts successful assignments, including replacements. }
  Inc(FCount);
  FNames[U.Uid] := Name;
  FCodes[U.Uid] := PackUser(U.Uid,U.Gid,U.Privileged);
  FUserPriv[U.Uid] := U.Privileged;
  FLocal[U.Uid] := True;
  FillChar(FSecrets[U.Uid],SizeOf(FSecrets[U.Uid]),0);
  FSecrets[U.Uid] := Copy(U.Password,1,7);
  I := Pos(#0,Command);
  if I=0 then FCommands[U.Uid] := Command
  else FCommands[U.Uid] := Copy(Command,1,I-1);
  U.Done := True;
end;

procedure TAccounts.SetGroup(Caller: TUserCode; var U: TUserRecord);
begin
  U.Done := False;
  if not SuperUser(Caller) or not (U.Gid in [0..127]) or (U.Name='') then Exit;
  Inc(FGroupCount);
  FGroups[U.Gid] := Copy(U.Name,1,7);
  FGroupPriv[U.Gid] := U.Privileged;
  U.Done := True;
end;

procedure TAccounts.GetGroup(var U: TUserRecord);
begin
  U.Done := (U.Gid in [0..127]) and (FGroups[U.Gid]<>'');
  U.Uid := -1;
  U.Name := '';
  U.Password := '';
  U.Privileged := False;
  if not U.Done then Exit;
  U.Uid := 0;
  U.Name := FGroups[U.Gid];
  U.Privileged := FGroupPriv[U.Gid];
end;

procedure TAccounts.FindUser(var U: TUserRecord);
var Code: TUserCode;
begin
  U.Gid := -1;
  U.Uid := -1;
  U.Done := TryFind(U.Name,Code);
  if U.Done then U.Uid := UserId(Code);
end;

procedure TAccounts.GetUser(Caller: TUserCode; var U: TUserRecord);
var Files: TExFiles;
    Command: RawByteString;
begin
  U.Done := (U.Uid in [0..127]) and (FNames[U.Uid]<>'');
  U.Gid := -1;
  U.Name := '';
  U.Password := '';
  U.Privileged := False;
  if not U.Done then Exit;
  U.Gid := GroupId(FCodes[U.Uid]);
  U.Name := FNames[U.Uid];
  U.Privileged := FUserPriv[U.Uid];
  if not SuperUser(Caller) then U.Password := StringOfChar(#255,7)
  else if FLocal[U.Uid] then U.Password := FSecrets[U.Uid]
  else
  begin
    Files := TExFiles.Create(FVolume);
    try
      U.Done := LoginFields(Files,U.Uid,U.Password,Command);
    finally
      Files.Free;
    end;
  end;
end;

procedure TAccounts.GetShell(var U: TUserRecord; var Command: RawByteString);
var Files: TExFiles;
    Secret: RawByteString;
begin
  U.Done := (U.Uid in [0..127]) and (FNames[U.Uid]<>'');
  if not U.Done then Exit;
  if FLocal[U.Uid] then Command := FCommands[U.Uid]
  else
  begin
    Files := TExFiles.Create(FVolume);
    try
      U.Done := LoginFields(Files,U.Uid,Secret,Command);
    finally
      if Secret<>'' then FillChar(Secret[1],Length(Secret),0);
      Files.Free;
    end;
  end;
end;

{ Read only the selected login fields on demand. Never retain XD passwords
  in the shared directory. Validate the owner as human.m does before loading users. }
function TAccounts.LoginFields(Files: TExFiles; Id: Integer;
                              out Secret,Command: RawByteString): Boolean;
var H: TExHandle;
    Bits: Cardinal;
    Data: TBytes;
    I,N,First,Q,P,Uid,Gid: Integer;
    Fields: TStringArray;
    Header: string;
begin
  Result := False;
  Secret := '';
  Command := '';
  if (Files.User <> 0) or (Id < 0) or (Id > 127) then Exit;
  if FLocal[Id] then
  begin
    Secret := FSecrets[Id];
    Command := FCommands[Id];
    Exit(True);
  end;
  if Files.Open('/etc/PASS.WD',H) <> K_ok then Exit;
  try
    if (Files.Protection(H,Bits) <> K_ok) or ((Bits shr 16) and $7F7F <> 0) then Invalid;
    if (Files.Size(H,N) <> K_ok) or (N <= 0) or (N > 1024*1024) then Invalid;
    SetLength(Data,N);
    if Files.Read(H,0,Data,0,N) <> K_ok then Invalid;
    First := 0;
    while First < N do
    begin
      I := First;
      while (I < N) and not (Data[I] in [0,10,13,30]) do Inc(I);
      Q := First;
      while (Q < I) and (Data[Q] <> 34) do Inc(Q);
      if (Data[First] = Ord('U')) and (Q < I) then
      begin
        Header := Trim(DecodeKOI8(Data,First+1,Q-First-1));
        if (Header <> '') and (Header[1] = '+') then Delete(Header,1,1);
        Fields := Header.Split([' ',#9],TStringSplitOptions.ExcludeEmpty);
        if (Length(Fields) <> 3) or not TryStrToInt(Fields[0],Uid)
           or not TryStrToInt(Fields[2],Gid) then Invalid;
        if Uid = Id then
        begin
          if (Fields[1] <> FNames[Id]) or (Gid <> GroupId(FCodes[Id])) then Invalid;
          Inc(Q);
          P := Q;
          while (P < I) and (Data[P] <> 34) do
          begin
            if Data[P] <= 32 then Invalid;
            Inc(P);
          end;
          if (P = I) or (P-Q > 7) then Invalid;
          Command := Trim(DecodeKOI8(Data,P+1,I-P-1));
          if Command = '' then Invalid;
          SetString(Secret,PAnsiChar(@Data[Q]),P-Q);
          Exit(True);
        end;
      end;
      First := I+1;
    end;
  finally
    if Length(Data) > 0 then FillChar(Data[0],Length(Data),0);
    Files.Close(H);
  end;
end;

function TAccounts.TryFind(const Name: UTF8String; out Code: TUserCode): Boolean;
var I: Integer;
begin
  for I := 0 to 127 do
    if (Name <> '') and (FNames[I] = Name) then
    begin
      Code := FCodes[I];
      Exit(True);
    end;
  Result := False;
end;

function TAccounts.Find(const Name: UTF8String): TUserCode;
begin
  if not TryFind(Name,Result) then raise Exception.Create('Unknown user: ' + Name);
end;

function TAccounts.UserName(Id: Integer): UTF8String;
begin
  Result := FNames[Id];
  if Result = '' then Result := IntToStr(Id);
end;

function TAccounts.GroupName(Id: Integer): UTF8String;
begin
  Result := FGroups[Id];
  if Result = '' then Result := IntToStr(Id);
end;
end.
