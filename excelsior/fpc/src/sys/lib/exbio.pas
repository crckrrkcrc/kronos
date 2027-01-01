unit ExBIO;
{$mode objfpc}{$H+}
interface
uses SysUtils, ExTskEnv, ExKernel, ExFiles, ExXDDriver, ExFileTypes, osBlockDevice;

type
  TExBIO = class;
  TConsoleWrite = procedure(const Data: RawByteString) of object;
  TCreateOutput = function(F: TExBIO; const Path: UTF8String): Cardinal of object;
  TFileCommitted = procedure(const Path: UTF8String; const Data: TBytes; Count: Integer) of object;
  TSharedFile = class
    Handle: TExHandle;
    Refs,Size,Reserved: Integer;
    Dirty,Writer: Boolean;
    Dates: array[2..3] of Int64;
    Mask: Cardinal;
    Data: TBytes;
    constructor Create;
  end;
  { One file or borrowed terminal descriptor per instance. Close commits
    pending writes. Free without Close discards unflushed changes. }
  TExBIO = class
  private
    FFiles: TExFiles;
    Shared: TSharedFile;
    Live: ILiveDisk;
    FTty,FDevice: Boolean;
    FTerminal: THandle;
    ConsoleWrite: TConsoleWrite;
    FPath: UTF8String;
    FOpen, FRead, FWrite, FHidden: Boolean;
    FPos, FIoLen: Integer;
    FDirectory,FWalking: Boolean;
    FEntries: TDirectory;
    FCursor: Integer;
    FBufferSize: Integer;
    FBuffers: array of record
      Base,Used: Integer;
      Revision: QWord;
      Data: TBytes;
    end;
    function BufferedRead(var Buf: array of Byte; Count: Integer): Cardinal;
    function WithdrawDisk: Cardinal;
    procedure ReleaseFile;
    function Commit(Closing: Boolean): Cardinal;
    function GetHidden: Boolean;
    function GetSize: Integer;
    procedure Grow(Needed: Integer);
    procedure Reset;
  public
    OnCommit: TFileCommitted;
    constructor Create(Files: TExFiles);
    destructor Destroy; override;
    function ChangeMode(const Mode: string): Cardinal;
    function Buffers(Count,Bytes: Integer): Cardinal;
    function Kind: Cardinal;
    function PublishLegacy(const Target: string): Cardinal;
    function Link(const Target: string; Hidden: Boolean): Cardinal;
    function Protect(Value: Cardinal; Owner: Boolean): Cardinal;
    function Lock(K: TExKernel; Timeout: Integer): Cardinal;
    function Unlock(K: TExKernel): Cardinal;
    function Dup(out Other: TExBIO): Cardinal;
    function Equal(Other: TExBIO): Boolean;
    function GetAttr(Attr: Integer; out Value: Cardinal): Cardinal;
    function SetAttr(Attr: Integer; Value: Cardinal): Cardinal;
    function PublishDisk(const Name: string; Sectors: Integer): Cardinal;
    function OpenDevice(const Name,Mode: UTF8String): Cardinal;
    function DoIO(var R: TXDRequest; var Bytes: array of Byte): Cardinal;
    function OpenDirectory(const Path: UTF8String): Cardinal;
    function DirWalk(SortKind: Integer): Cardinal;
    function RestartWalk: Cardinal;
    function GetEntry(out Name: UTF8String; out Mode: Cardinal; out More: Boolean): Cardinal;
    function EndWalk: Cardinal;
    function DiskUsage(out Available,Used: Integer): Cardinal;
    function Open(const Path,Mode: UTF8String; NewFile: Boolean = False; Mask: Cardinal=$FA0): Cardinal;
    function OpenRedirect(const Path: UTF8String; Mode: Char): Cardinal;
    function AttachOutput(Writer: TConsoleWrite): Cardinal;
    function AttachTerminal(H: THandle; ForWriting: Boolean): Cardinal;
    property TerminalFD: THandle read FTerminal;
    property FileName: UTF8String read FPath;
    property Hidden: Boolean read GetHidden;
    property Walking: Boolean read FWalking;
    property IsDirectory: Boolean read FDirectory;
    property IsDevice: Boolean read FDevice;
    property IsTty: Boolean read FTty;
    function Seek(Offset,Origin: Integer): Cardinal;
    function Read(var Buf: array of Byte; Count: Integer; PreserveCR: Boolean=False): Cardinal;
    function Write(const Buf: array of Byte; Count: Integer): Cardinal;
    function GetStr(var Buf: array of Byte; Offset: Integer): Cardinal;
    function PutStr(const Buf: array of Byte; Offset: Integer): Cardinal;
    function Cut(Size: Integer): Cardinal;
    function Extend(Size: Integer): Cardinal;
    function SetEnd(Size: Integer): Cardinal;
    function Flush: Cardinal;
    function Close: Cardinal;
    property Position: Integer read FPos;
    property Eof: Integer read GetSize;
    property IoLen: Integer read FIoLen;
  end;

  TExPaths = class
  private
    FFiles: TExFiles;
    Items: array of record
      Name: string;
      Dir: TExHandle;
    end;
  public
    constructor Create(Files: TExFiles);
    destructor Destroy; override;
    procedure OpenPaths(const Names: string);
    function GetPaths(Env: TExEnvironment; const Key: string): Cardinal;
    procedure ClosePaths;
    function Lookup(F: TExBIO; const Name,Mode: string; out Found: string): Cardinal;
  end;

function BioAttribute(const Node: TFileNode; Attr: Integer; out Value: Cardinal): Cardinal;

implementation
uses ExDefErrors, ExUsers, ExTerminal, osFileSystem;

{$I exlogicaldisk.inc}

constructor TExPaths.Create(Files: TExFiles);
begin
  inherited Create;
  FFiles := Files;
end;

destructor TExPaths.Destroy;
begin
  ClosePaths;
  inherited Destroy;
end;

procedure TExPaths.ClosePaths;
var I: Integer;
begin
  for I := 0 to High(Items) do
    if Items[I].Dir<>0 then FFiles.Close(Items[I].Dir);
  Items := nil;
end;

procedure TExPaths.OpenPaths(const Names: string);
var Parts: TStringArray;
    I: Integer;
begin
  ClosePaths;
  Parts := Names.Split([' '],TStringSplitOptions.ExcludeEmpty);
  SetLength(Items,Length(Parts));
  for I := 0 to High(Parts) do Items[I].Name := Parts[I];
end;

function TExPaths.GetPaths(Env: TExEnvironment; const Key: string): Cardinal;
var Names: string;
begin
  ClosePaths;
  if not Env.Get(Key,Names) then Exit(K_no_entry);
  OpenPaths(Names);
  Result := K_ok;
end;

function TExPaths.Lookup(F: TExBIO; const Name,Mode: string; out Found: string): Cardinal;
var I: Integer;
    Dir: string;

  function TryOpen(const Path: string): Cardinal;
  begin
    Result := F.Open(Path,Mode);
    if (Result=K_is_dir) and ((Mode='r') or (Mode='m')) then Result := F.OpenDirectory(Path);
    if Result=K_ok then Found := F.FileName;
  end;

begin
  Found := '';
  if (F=nil) or (F.FFiles<>FFiles) then Exit(K_bad_desc);
  if Name='' then Exit(K_bad_name);
  if Name[1]='/' then Exit(TryOpen(Name));
  Result := K_no_entry;
  for I := 0 to High(Items) do
  begin
    Dir := Items[I].Name;
    { Dot follows the current directory. Other relative directories are
      resolved once, on the first successful open, just as in BIO.m. }
    if (Dir<>'.') and (Items[I].Dir=0) then
    begin
      if Dir[1]<>'/' then Dir := XDDirectoryPrefix(FFiles.Cwd)+Dir;
      Result := FFiles.OpenDir(Dir,Items[I].Dir);
      if (Result=K_no_entry) or (Result=K_sec_vio) then Continue;
      if Result<>K_ok then Exit;
      Items[I].Name := Dir;
    end;
    Result := TryOpen(XDDirectoryPrefix(Dir)+Name);
    if (Result<>K_no_entry) and (Result<>K_sec_vio) then Exit;
  end;
end;

constructor TSharedFile.Create;
begin
  inherited Create;
  Dates[2] := -1;
  Dates[3] := -1;
end;

constructor TExBIO.Create(Files: TExFiles);
begin
  inherited Create;
  FFiles := Files;
  Shared := TSharedFile.Create;
  Shared.Refs := 1;
end;

function TExBIO.WithdrawDisk: Cardinal;
begin
  if Live=nil then Exit(K_ok);
  try Result:=FFiles.WithdrawDisk(Live)
  finally
    Live.Disconnect;
    Live:=nil
  end
end;

procedure TExBIO.ReleaseFile;
begin
  WithdrawDisk;
  if Shared=nil then Exit;
  Dec(Shared.Refs);
  if Shared.Refs=0 then
  begin
    if Shared.Handle<>0 then FFiles.Close(Shared.Handle);
    Shared.Free;
  end;
  Shared := nil;
end;

procedure TExBIO.Reset;
begin
  OnCommit := nil;
  ReleaseFile;
  Shared := TSharedFile.Create;
  Shared.Refs := 1;
  ConsoleWrite:=nil;
  FTty := False;
  FDevice := False;
  FDirectory := False;
  FWalking := False;
  FEntries := nil;
  FBuffers := nil;
  FOpen := False;
  FPos := 0;
  FIoLen := 0;
end;

destructor TExBIO.Destroy;
begin
  ReleaseFile;
  inherited Destroy;
end;

function TExBIO.Kind: Cardinal;
var Node: TFileNode;
begin
  if not FOpen then Exit(0);
  if FTty then Exit(8);
  if FDevice then Exit(4);
  Result := 1+Ord(FDirectory);
  if (Shared.Handle<>0) and (FFiles.Describe(Shared.Handle,Node)=K_ok) and
     (Node.IsSystem or (Node.Mode and 16<>0)) then Result := Result or 32;
end;

function TExBIO.ChangeMode(const Mode: string): Cardinal;
var CanR,CanW: Boolean;
    Bits: Cardinal;
    Candidate: TExBIO;
    Old: TExHandle;
begin
  if not FOpen then Exit(K_bad_desc);
  CanR := (Pos('r',Mode)>0) or (Pos('m',Mode)>0);
  CanW := (Pos('w',Mode)>0) or (Pos('m',Mode)>0) or (Pos('a',Mode)>0);
  if FTty or FDevice then
  begin
    if (CanR and not FRead) or (CanW and not FWrite) then Exit(K_sec_vio);
  end
  else
  begin
    if Shared.Handle<>0 then
    begin
      Result := FFiles.Protection(Shared.Handle,Bits);
      if Result<>K_ok then Exit;
    end
    else Bits := Shared.Mask or (Cardinal(FFiles.User and $7F7F) shl 16);
    if Pos('X',Mode)>0 then
    begin
      CanR := CanRead(FFiles.User,Bits);
      CanW := CanWrite(FFiles.User,Bits);
    end;
    if (CanR and not CanRead(FFiles.User,Bits)) or (CanW and not CanWrite(FFiles.User,Bits))
       or ((Pos('x',Mode)>0) and not CanExecute(FFiles.User,Bits)) then Exit(K_sec_vio);
    if FDirectory then Exit(K_ok);
    if CanW and not Shared.Writer then
    begin
      { Acquire the writer before dropping the old pin. A failed upgrade
        must leave the reader and its duplicates usable. }
      Candidate := TExBIO.Create(FFiles);
      try
        Result := Candidate.Open(FPath,'m');
        if Result<>K_ok then Exit;
        if not Equal(Candidate) then Exit(K_busy);
        Old := Shared.Handle;
        Shared.Handle := Candidate.Shared.Handle;
        Candidate.Shared.Handle := Old;
        Shared.Data := Candidate.Shared.Data;
        Shared.Size := Candidate.Shared.Size;
        Shared.Writer := True;
      finally Candidate.Free end;
    end;
  end;
  FRead := CanR;
  FWrite := CanW;
  Result := K_ok;
end;

function TExBIO.Buffers(Count,Bytes: Integer): Cardinal;
var I: Integer;
    Block: Int64;
begin
  if not FOpen then Exit(K_bad_desc);
  if (Count<0) or (Bytes<0) then Exit(K_bad_parm);
  if FTty or FDevice then Exit(K_ok);
  if Bytes=0 then Count := 0;
  Block := ((Int64(Bytes)+4095) div 4096)*4096;
  if Block*Count>MaxFileBytes then Exit(K_no_memory);
  FBuffers := nil;
  if Count=0 then Exit(K_ok);
  FBufferSize := Block;
  SetLength(FBuffers,Count);
  for I := 0 to High(FBuffers) do
  begin
    FBuffers[I].Base := -1;
    SetLength(FBuffers[I].Data,FBufferSize);
  end;
  Result := K_ok;
end;

function TExBIO.BufferedRead(var Buf: array of Byte; Count: Integer): Cardinal;
var Page,Offset,N: Integer;
    Version: QWord;
begin
  Version := FFiles.Revision(Shared.Handle);
  while FIoLen<Count do
  begin
    Page := FPos div FBufferSize;
    Offset := FPos mod FBufferSize;
    with FBuffers[Page mod Length(FBuffers)] do
    begin
      if (Base<>FPos-Offset) or (Revision<>Version) then
      begin
        Base := -1;
        Used := FBufferSize;
        Result := FFiles.Read(Shared.Handle,FPos-Offset,Data,0,Used);
        if Result<>K_ok then Exit;
        Base := FPos-Offset;
        Revision := Version;
      end;
      if Offset>=Used then Exit(K_no_data);
      N := Used-Offset;
      if N>Count-FIoLen then N := Count-FIoLen;
      Move(Data[Offset],Buf[FIoLen],N);
      Inc(FPos,N);
      Inc(FIoLen,N);
    end;
  end;
  Result := K_ok;
end;

function TExBIO.Link(const Target: string; Hidden: Boolean): Cardinal;
var Path: string;
begin
  if not FOpen then Exit(K_bad_desc);
  if FDevice or FTty then Exit(K_unsuitable);
  { create defers the directory entry until commit. An explicit link
    under that same name publishes it now, exactly once. }
  if (Shared.Handle=0) and Shared.Dirty and (Target<>'') then begin
    Path:=Target;
    if Path[1]<>'/' then Path:=XDDirectoryPrefix(FFiles.Cwd)+Path;
    if Path=FPath then begin
      FHidden:=Hidden;
      Exit(Flush)
    end
  end;
  Result := Flush;
  if Result=K_ok then Result := FFiles.LinkOpen(Shared.Handle,Target,Hidden);
end;

function TExBIO.PublishLegacy(const Target: string): Cardinal;
var Writer: TExHandle;
    Data: TBytes;
    N: Integer;
begin
  if (FPath<>'') or not FOpen or not FWrite then Exit(K_bad_desc);
  Result:=Link(Target,False);
  if Result<>K_duplicate then Exit;
  { Old BIO.Link also replaces a file. Keep the existing directory entry
    until all output is available and commit via the normal writer checks. }
  Result:=FFiles.OpenWriter(Target,Writer);
  if Result<>K_ok then Exit;
  try
    N:=Shared.Size;
    SetLength(Data,N);
    if N>0 then begin
      Result:=FFiles.Read(Shared.Handle,0,Data,0,N);
      if Result<>K_ok then Exit;
      if N<>Shared.Size then Exit(K_no_data)
    end;
    Result:=FFiles.Rewrite(Writer,Data,N)
  finally FFiles.Close(Writer) end
end;

function TExBIO.Protect(Value: Cardinal; Owner: Boolean): Cardinal;
var Node: TFileNode;
begin
  if not FOpen then Exit(K_bad_desc);
  if FDevice or FTty then Exit(K_unsuitable);
  Result := Flush;
  if Result<>K_ok then Exit;
  Result := FFiles.Describe(Shared.Handle,Node);
  if Result=K_ok then Result := FFiles.Protect(Node,Value,Owner);
end;

function TExBIO.Lock(K: TExKernel; Timeout: Integer): Cardinal;
begin
  if not FOpen then Exit(K_bad_desc);
  if FTty then Exit(K_unsuitable);
  if FDevice then begin
    if K=nil then Exit(K_not_ready);
    if K.AcquireKey(FFiles.RawDeviceKey(FPath),0,Timeout) then Exit(K_ok);
    Exit(K_time_out)
  end;
  { BIO.m passes the argument unchanged to osKernel.acquire_del. }
  Result := FFiles.UserLock(Shared.Handle,K,Timeout);
end;

function TExBIO.Unlock(K: TExKernel): Cardinal;
begin
  if not FOpen then Exit(K_bad_desc);
  if FTty then Exit(K_unsuitable);
  if FDevice then begin
    if K=nil then Exit(K_not_ready);
    if K.ReleaseKey(FFiles.RawDeviceKey(FPath),0) then Exit(K_ok);
    Exit(K_inv_op)
  end;
  Result := FFiles.UserUnlock(Shared.Handle,K);
end;

function TExBIO.Dup(out Other: TExBIO): Cardinal;
begin
  Other := nil;
  if not FOpen then Exit(K_bad_desc);
  Other := TExBIO.Create(FFiles);
  Other.ReleaseFile;
  Other.Shared := Shared;
  Inc(Shared.Refs);
  Other.FOpen := True;
  Other.FPos := FPos;
  Other.FPath := FPath;
  Other.OnCommit := OnCommit;
  Other.FHidden := FHidden;
  Other.FRead := FRead;
  Other.FWrite := FWrite;
  Other.FDevice := FDevice;
  Other.FDirectory := FDirectory;
  Other.FTty := FTty;
  Other.FTerminal := FTerminal;
  Other.ConsoleWrite:=ConsoleWrite;
  Result := K_ok;
end;

function TExBIO.Equal(Other: TExBIO): Boolean;
begin
  if not FOpen or (Other=nil) or not Other.FOpen then Exit(False);
  if Shared=Other.Shared then Exit(True);
  if FTty or Other.FTty then Exit(FTty and Other.FTty and (FTerminal=Other.FTerminal));
  if FFiles<>Other.FFiles then Exit(False);
  if FDevice or Other.FDevice then Exit(FDevice and Other.FDevice and (FPath=Other.FPath));
  Result := FFiles.SameFile(Shared.Handle,Other.Shared.Handle);
end;

function BioAttribute(const Node: TFileNode; Attr: Integer; out Value: Cardinal): Cardinal;
begin
  case Attr of
    0: Value := Node.Links;
    1: Value := Node.Number;
    2: Value := Node.Created;
    3: Value := Node.Modified;
    4: Value := GroupId(Node.Protection shr 16);
    5: Value := UserId(Node.Protection shr 16);
    6: Value := Node.Protection and $FFFF;
  else Value := 0; Exit(K_bad_parm) end;
  Result := K_ok;
end;

function TExBIO.GetAttr(Attr: Integer; out Value: Cardinal): Cardinal;
var Node: TFileNode;
begin
  if not FOpen then Exit(K_bad_desc);
  if FDevice or FTty then Exit(K_unsuitable);
  if (Shared.Handle=0) and (Attr in [2,3]) and (Shared.Dates[Attr]>=0) then
  begin
    Value := Shared.Dates[Attr];
    Exit(K_ok);
  end;
  Result := FFiles.Describe(Shared.Handle,Node);
  if Result=K_ok then Result := BioAttribute(Node,Attr,Value);
end;

function TExBIO.SetAttr(Attr: Integer; Value: Cardinal): Cardinal;
var Node: TFileNode;
begin
  if not FOpen then Exit(K_bad_desc);
  if FDevice or FTty then Exit(K_unsuitable);
  if not (Attr in [2,3]) then Exit(K_bad_parm);
  if Shared.Handle=0 then
  begin
    { A pending creation must still be discardable by purge. }
    Shared.Dates[Attr] := Value;
    Exit(K_ok);
  end;
  Result := Flush;
  if Result<>K_ok then Exit;
  Result := FFiles.Describe(Shared.Handle,Node);
  if Result=K_ok then Result := FFiles.SetTime(Node,Attr=2,Value);
end;

function TExBIO.GetSize: Integer;
begin
  if FTty then Exit(-1);
  if FOpen and not FDevice and not Shared.Writer then FFiles.Size(Shared.Handle,Shared.Size);
  Result := Shared.Size;
end;

function TExBIO.OpenDevice(const Name,Mode: UTF8String): Cardinal;
var R: TXDRequest;
    Empty: TBytes;
    C: Char;
begin
  if FOpen then Exit(K_busy);
  FRead := False;
  FWrite := False;
  for C in Mode do
    case C of
      'r': FRead := True;
      'w': FWrite := True;
      'm': begin FRead := True; FWrite := True end;
      'X': FRead:=True;
      'd','c': ; { all sector transfers bypass the filesystem cache }
    else Exit(K_bad_parm) end;
  if not (FRead or FWrite) then Exit(K_bad_parm);
  R := Default(TXDRequest);
  R.Op := rqGetSpec;
  Empty := nil;
  Result := FFiles.DoIO(Name,R,Empty);
  if Result<>K_ok then Exit;
  if (Pos('X',Mode)>0) and (R.DMode and xdWriteProtected=0) then FWrite:=True;
  if FWrite and (R.DMode and xdWriteProtected<>0) then Exit(K_write_pro);
  Shared.Size := R.DSecs*R.SecSize;
  FPath := Name;
  FDevice := True;
  FOpen := True;
  Shared.Dirty := False;
end;

function TExBIO.DoIO(var R: TXDRequest; var Bytes: array of Byte): Cardinal;
begin
  if not FOpen then Result := K_bad_desc
  else if not FDevice then Result := K_unsuitable
  else if ((R.Op=rqRead) and not FRead) or ((R.Op=rqWrite) and not FWrite) then Result := K_sec_vio
  else Result := FFiles.DoIO(FPath,R,Bytes);
  R.Res := Result;
end;

function TExBIO.OpenDirectory(const Path: UTF8String): Cardinal;
begin
  if FOpen then Exit(K_busy);
  Result := FFiles.OpenDir(Path,Shared.Handle);
  if Result=K_ok then
  begin
    FPath := Path;
    if Path[1]<>'/' then FPath := XDDirectoryPrefix(FFiles.Cwd)+Path;
  end;
  FDirectory := Result=K_ok;
  FOpen := Result = K_ok;
  FRead := False;
  FWrite := False;
  Shared.Dirty := False;
end;

function TExBIO.DirWalk(SortKind: Integer): Cardinal;
var Protection: Cardinal;
begin
  if not FOpen then Exit(K_bad_desc);
  if not FDirectory then Exit(K_not_dir);
  if FWalking then Exit(K_busy);
  Result := FFiles.Protection(Shared.Handle,Protection);
  if Result<>K_ok then Exit;
  if not CanExecute(FFiles.User,Protection) then Exit(K_sec_vio);
  Result := FFiles.ReadDir(Shared.Handle,FEntries);
  if Result<>K_ok then Exit;
  SortEntries(FEntries,SortKind);
  FCursor := 0;
  FWalking := True;
end;

function TExBIO.RestartWalk: Cardinal;
begin
  if not FOpen then Exit(K_bad_desc);
  if not FDirectory then Exit(K_not_dir);
  if not FWalking then Exit(K_inv_op);
  FCursor := 0;
  Result := K_ok;
end;

function TExBIO.GetEntry(out Name: UTF8String; out Mode: Cardinal; out More: Boolean): Cardinal;
begin
  More := False;
  if not FOpen then Exit(K_bad_desc);
  if not FWalking then Exit(K_inv_op);
  if FCursor<Length(FEntries) then
  begin
    Name := FEntries[FCursor].Name;
    Mode := EntryMode(FEntries[FCursor]);
    Inc(FCursor);
    More := True;
  end;
  Result := K_ok;
end;

function TExBIO.EndWalk: Cardinal;
begin
  if not FOpen then Exit(K_bad_desc);
  if not FWalking then Exit(K_inv_op);
  FEntries := nil;
  FWalking := False;
  Result := K_ok;
end;

function TExBIO.DiskUsage(out Available,Used: Integer): Cardinal;
begin
  if not FOpen or FTty then Exit(K_bad_desc);
  Result := FFiles.DiskUsage(Shared.Handle,Available,Used);
end;

function TExBIO.Open(const Path,Mode: UTF8String; NewFile: Boolean; Mask: Cardinal): Cardinal;
var C: Char;
    Append,ExecuteOnly: Boolean;
    ProtectionBits: Cardinal;
    Dir: TExHandle;
    N: Integer;
begin
  if FOpen then Exit(K_busy);
  if (Path='') and not NewFile then Exit(K_bad_name);
  if not NewFile and (Copy(Path,1,5)='/dev/') and (RawDiskNumber(Copy(Path,6,Length(Path)))>=0) then
  begin
    Result := OpenDevice(Path,Mode);
    if (Result=K_no_entry) and (Copy(Path,6,2)='fd') then Exit(K_not_ready);
    if (Result<>K_no_entry) and (Result<>K_unsuitable) then Exit;
  end;
  FRead := False;
  FWrite := False;
  Append := False;
  ExecuteOnly := (Mode='x') and not NewFile;
  FHidden := False;
  for C in Mode do
    case C of
      'x': if not ExecuteOnly then Exit(K_bad_parm);
      'c': ; { bypass optional BIO buffers }
      'h': if NewFile then FHidden := True else Exit(K_bad_parm);
      'r': FRead := True;
      'w': FWrite := True;
      'm': begin FRead := True; FWrite := True end;
      'a': begin Append := True; FWrite := True end;
    else Exit(K_bad_parm);
    end;
  if not (FRead or FWrite or ExecuteOnly) or (NewFile and not FWrite) then Exit(K_bad_parm);
  FPath := Path;
  if Path='' then begin
    { An unnamed file has a live, unlinked inode. Write directly so disk
      exhaustion is reported by write, and the last close releases it. }
    Result:=FFiles.OpenDir('.',Dir);
    if Result<>K_ok then Exit;
    try
      Result:=FFiles.CreateAnonymous(Dir,nkFile,0,0,'',Shared.Handle)
    finally FFiles.Close(Dir) end;
    if Result<>K_ok then Exit;
    FOpen:=True;
    Result:=Protect(Mask,False);
    if Result<>K_ok then Reset;
    Exit
  end;
  if Path[1] <> '/' then FPath := XDDirectoryPrefix(FFiles.Cwd)+Path;
  Shared.Mask := Mask;
  Shared.Writer := FWrite;
  Shared.Dirty := NewFile;
  if NewFile then
  begin
    Result := FFiles.CheckCreate(FPath);
    if Result <> K_ok then Exit;
  end
  else
  begin
    if FWrite then Result := FFiles.OpenWriter(FPath,Shared.Handle)
    else Result := FFiles.Open(FPath,Shared.Handle);
    if Result <> K_ok then Exit;
    if ExecuteOnly then begin
      Result := FFiles.Protection(Shared.Handle,ProtectionBits);
      if (Result=K_ok) and not CanExecute(FFiles.User,ProtectionBits) then Result:=K_sec_vio;
      if Result<>K_ok then begin Reset; Exit end;
    end;
    Result := FFiles.Size(Shared.Handle,Shared.Size);
    if (Result = K_ok) and FWrite and (Shared.Size > 0) then
    begin
      SetLength(Shared.Data,Shared.Size);
      N := Shared.Size;
      Result := FFiles.Read(Shared.Handle,0,Shared.Data,0,N);
      if (Result = K_ok) and (N <> Shared.Size) then Result := K_no_data;
    end;
    if Result <> K_ok then
    begin
      Reset;
      Exit;
    end;
  end;
  if Append then FPos := Shared.Size;
  FOpen := True;
  Result := K_ok;
end;

function TExBIO.OpenRedirect(const Path: UTF8String; Mode: Char): Cardinal;
var redirectMode: TRedirectMode;
begin
  if FOpen then Exit(K_busy);
  if Path='' then Exit(K_bad_name);
  case Mode of
    'r': redirectMode := redirectRead;
    'w': redirectMode := redirectReplace;
    'a': redirectMode := redirectAppend;
  else Exit(K_bad_parm) end;
  if (Copy(Path,1,5)='/dev/') and (RawDiskNumber(Copy(Path,6,Length(Path)))>=0) then begin
    Result := OpenDevice(Path,Mode);
    if (Result=K_no_entry) and (Copy(Path,6,2)='fd') then Exit(K_not_ready);
    if (Result<>K_no_entry) and (Result<>K_unsuitable) then Exit;
  end;
  FPath := Path;
  if Path[1]<>'/' then FPath := XDDirectoryPrefix(FFiles.Cwd)+Path;
  Result := FFiles.OpenRedirect(FPath,redirectMode,Shared.Handle,Shared.Data,Shared.Size,Shared.Dirty);
  if Result<>K_ok then begin Reset; Exit end;
  FHidden := False;
  FRead := redirectMode=redirectRead;
  FWrite := not FRead;
  Shared.Writer := FWrite;
  Shared.Mask := $FA0;
  if redirectMode=redirectAppend then FPos := Shared.Size;
  FOpen := True;
end;

function TExBIO.AttachOutput(Writer: TConsoleWrite): Cardinal;
begin
  if FOpen then Exit(K_busy);
  if not Assigned(Writer) then Exit(K_bad_parm);
  ConsoleWrite:=Writer;
  FTerminal:=THandle(-1);
  FTty:=True; FRead:=False; FWrite:=True; FOpen:=True;
  Result:=K_ok
end;

function TExBIO.AttachTerminal(H: THandle; ForWriting: Boolean): Cardinal;
begin
  if FOpen then Exit(K_busy);
  if not TerminalHandle(H) then Exit(K_unsuitable);
  FTerminal := H;
  FTty := True;
  FRead := not ForWriting;
  FWrite := ForWriting;
  FOpen := True;
  Result := K_ok;
end;

function TExBIO.Seek(Offset,Origin: Integer): Cardinal;
var NewPos: Int64;
begin
  if FTty then Exit(K_inv_op);
  if not FOpen then Exit(K_bad_desc);
  NewPos := Offset;
  case Origin of
    0: ;
    1: Inc(NewPos,FPos);
    2: Inc(NewPos,GetSize);
  else Exit(K_bad_parm);
  end;
  if (NewPos < 0) or (NewPos > High(Integer)) then Exit(K_bad_parm);
  FPos := NewPos;
  Result := K_ok;
end;

function TExBIO.Read(var Buf: array of Byte; Count: Integer; PreserveCR: Boolean): Cardinal;
var R: TXDRequest;
    Block: TBytes;
    N,Skip: Integer;
begin
  FIoLen := 0;
  if not FOpen then Exit(K_bad_desc);
  if not FRead then Exit(K_sec_vio);
  if (Count < 0) or (Count > Length(Buf)) then Exit(K_bad_parm);
  if Count = 0 then Exit(K_ok);
  if FTty then Exit(TryHostRead(FTerminal,Buf[0],Count,FIoLen,PreserveCR));
  if FDevice then
  begin
    if FPos>=Shared.Size then Exit(K_no_data);
    N := Count;
    if N>Shared.Size-FPos then N := Shared.Size-FPos;
    Skip := FPos mod xdSectorSize;
    R := Default(TXDRequest);
    R.Op := rqRead;
    R.Ofs := FPos div xdSectorSize;
    R.Len := (Skip+N+xdSectorSize-1) div xdSectorSize;
    SetLength(Block,R.Len*xdSectorSize);
    Result := DoIO(R,Block);
    if Result<>K_ok then Exit;
    Move(Block[Skip],Buf[0],N);
    FIoLen := N;
  end
  else if Shared.Writer then
  begin
    if FPos >= Shared.Size then Exit(K_no_data);
    FIoLen := Count;
    if FIoLen > Shared.Size-FPos then FIoLen := Shared.Size-FPos;
    Move(Shared.Data[FPos],Buf[0],FIoLen);
  end
  else if Length(FBuffers)>0 then Exit(BufferedRead(Buf,Count))
  else
  begin
    FIoLen := Count;
    Result := FFiles.Read(Shared.Handle,FPos,Buf,0,FIoLen);
    if Result <> K_ok then Exit;
  end;
  Inc(FPos,FIoLen);
  if FIoLen < Count then Exit(K_no_data);
  Result := K_ok;
end;

function TExBIO.GetStr(var Buf: array of Byte; Offset: Integer): Cardinal;
var Chunk: array[0..63] of Byte;
    N,I,Total: Integer;
begin
  FIoLen := 0;
  if not FOpen then Exit(K_bad_desc);
  if not FRead then Exit(K_sec_vio);
  if Offset<0 then Exit(K_bad_parm);
  Total := 0;
  Result := K_ok;
  while Offset<Length(Buf) do
  begin
    N := Length(Buf)-Offset;
    if N>Length(Chunk) then N := Length(Chunk);
    if FTty then N := 1;
    Result := Read(Chunk,N);
    for I := 0 to FIoLen-1 do
    begin
      Inc(Total);
      if Chunk[I] in [10,30] then
      begin
        if not FTty then Dec(FPos,FIoLen-I-1);
        FIoLen := Total;
        Buf[Offset] := 0;
        Exit(K_ok);
      end;
      Buf[Offset] := Chunk[I];
      Inc(Offset);
    end;
    if (Result<>K_ok) or (FIoLen=0) then Break;
  end;
  if Offset<Length(Buf) then Buf[Offset] := 0;
  FIoLen := Total;
  if Result=K_no_data then Result := K_ok;
end;

function TExBIO.PutStr(const Buf: array of Byte; Offset: Integer): Cardinal;
var I: Integer;
begin
  FIoLen := 0;
  if Offset<0 then Exit(K_bad_parm);
  I := Offset;
  while (I<Length(Buf)) and (Buf[I]<>0) do Inc(I);
  if I=Offset then Exit(K_ok);
  Result := Write(Buf[Offset..I-1],I-Offset);
end;

procedure TExBIO.Grow(Needed: Integer);
var Capacity: Integer;
begin
  if Needed <= Length(Shared.Data) then Exit;
  Capacity := Length(Shared.Data)*2;
  if Capacity < 4096 then Capacity := 4096;
  if Capacity < Needed then Capacity := Needed;
  if Capacity > MaxFileBytes then Capacity := MaxFileBytes;
  SetLength(Shared.Data,Capacity);
end;

function TExBIO.Write(const Buf: array of Byte; Count: Integer): Cardinal;
var R: TXDRequest;
    Text: RawByteString;
    Block: TBytes;
    Skip: Integer;
begin
  FIoLen := 0;
  if not FOpen then Exit(K_bad_desc);
  if not FWrite then Exit(K_sec_vio);
  if (Count < 0) or (Count > Length(Buf)) then Exit(K_bad_parm);
  if Count = 0 then Exit(K_ok);
  if Assigned(ConsoleWrite) then begin
    SetString(Text,PAnsiChar(@Buf[0]),Count);
    ConsoleWrite(Text);
    FIoLen:=Count;
    Exit(K_ok)
  end;
  if FTty then Exit(TryHostWrite(FTerminal,Buf[0],Count,FIoLen));
  if FDevice then
  begin
    if Count>Shared.Size-FPos then Exit(K_no_space);
    Skip := FPos mod xdSectorSize;
    R := Default(TXDRequest);
    R.Ofs := FPos div xdSectorSize;
    R.Len := (Skip+Count+xdSectorSize-1) div xdSectorSize;
    SetLength(Block,R.Len*xdSectorSize);
    if Count<>Length(Block) then
    begin
      { Preserve the bytes outside a partial write, even on a write-only file. }
      R.Op := rqRead;
      Result := FFiles.DoIO(FPath,R,Block);
      if Result<>K_ok then Exit;
    end;
    Move(Buf[0],Block[Skip],Count);
    R.Op := rqWrite;
    Result := DoIO(R,Block);
    if Result=K_ok then
    begin
      Inc(FPos,Count);
      FIoLen := Count;
    end;
    Exit;
  end;
  if FPos > MaxFileBytes-Count then Exit(K_too_large);
  if FPath='' then begin
    SetLength(Block,Count);
    Move(Buf[0],Block[0],Count);
    Result:=FFiles.WriteAt(Shared.Handle,FPos,Block);
    if Result=K_ok then begin
      Inc(FPos,Count); FIoLen:=Count;
      if FPos>Shared.Size then Shared.Size:=FPos
    end;
    Exit
  end;
  Grow(FPos+Count);
  Move(Buf[0],Shared.Data[FPos],Count);
  Inc(FPos,Count);
  if FPos > Shared.Size then Shared.Size := FPos;
  Shared.Dirty := True;
  FIoLen := Count;
  Result := K_ok;
end;

function TExBIO.SetEnd(Size: Integer): Cardinal;
begin
  if not FOpen then Exit(K_bad_desc);
  if not FWrite then Exit(K_sec_vio);
  if FTty or FDevice then Exit(K_ok);
  if FDirectory then Exit(K_is_dir);
  if Size < 0 then Exit(K_bad_parm);
  if Size > MaxFileBytes then Exit(K_too_large);
  if FPath='' then begin
    Result:=FFiles.ResizeFile(Shared.Handle,Size,rsEOF);
    if Result=K_ok then Shared.Size:=Size;
    Exit
  end;
  Grow(Size);
  if Size < Shared.Size then FillChar(Shared.Data[Size],Shared.Size-Size,0);
  Shared.Size := Size;
  Shared.Dirty := True;
  Result := K_ok;
end;

function TExBIO.Cut(Size: Integer): Cardinal;
begin
  if not FOpen then Exit(K_bad_desc);
  if not FWrite then Exit(K_sec_vio);
  if FTty or FDevice then Exit(K_ok);
  if FDirectory then Exit(K_is_dir);
  if Size < 0 then Exit(K_bad_parm);
  if FPath='' then begin
    Result:=FFiles.ResizeFile(Shared.Handle,Size,rsCut);
    if (Result=K_ok) and (Size<Shared.Size) then Result:=SetEnd(Size);
    Exit
  end;
  if Size < Shared.Reserved then
  begin
    Shared.Reserved := Size;
    Shared.Dirty := True;
  end;
  if Size < Shared.Size then Exit(SetEnd(Size));
  Result := K_ok;
end;

function TExBIO.Extend(Size: Integer): Cardinal;
begin
  if not FOpen then Exit(K_bad_desc);
  if not FWrite then Exit(K_sec_vio);
  if FTty or FDevice then Exit(K_ok);
  if FDirectory then Exit(K_is_dir);
  if Size > MaxFileBytes then Exit(K_too_large);
  if FPath='' then Exit(FFiles.ResizeFile(Shared.Handle,Size,rsExtend));
  if Size > Shared.Reserved then
  begin
    Shared.Reserved := Size;
    Shared.Dirty := True;
  end;
  Result := K_ok;
end;

function TExBIO.GetHidden: Boolean;
var Node: TFileNode;
begin
  if Shared.Handle=0 then Exit(FHidden);
  Result := (FFiles.Describe(Shared.Handle,Node)=K_ok) and Node.Hidden;
end;

function TExBIO.Commit(Closing: Boolean): Cardinal;
var Needed: Integer;
begin
  if not FOpen then Exit(K_bad_desc);
  if not Shared.Dirty then Exit(K_ok);
  Needed := Shared.Size;
  if Shared.Reserved > Needed then Needed := Shared.Reserved;
  SetLength(Shared.Data,Needed);
  if Shared.Handle = 0 then
  begin
    Result := FFiles.CreateData(FPath,Shared.Data,Shared.Size,FHidden,Shared.Dates[2],Shared.Dates[3],Shared.Mask);
    { Do not reopen on final close. The new mask may prohibit it. }
    if (Result=K_ok) and (not Closing or (Shared.Refs>1)) then
      Result := FFiles.OpenWriter(FPath,Shared.Handle);
  end
  else Result := FFiles.Rewrite(Shared.Handle,Shared.Data,Shared.Size);
  if Result = K_ok then
  begin
    if Assigned(OnCommit) then OnCommit(FPath,Shared.Data,Shared.Size);
    Shared.Dirty := False;
  end;
end;

function TExBIO.Flush: Cardinal;
begin
  Result := Commit(False);
  if (Result=K_ok) and (Shared.Handle<>0) then Result := FFiles.Flush(Shared.Handle);
end;

function TExBIO.Close: Cardinal;
begin
  Result:=WithdrawDisk;
  if Result=K_ok then Result:=Commit(True);
  if Result=K_ok then Reset;
end;
end.
