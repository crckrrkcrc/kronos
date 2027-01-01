unit ExArmHost;
{$mode objfpc}{$H+}{$B-}
interface
uses ExUserArm, SysUtils, ExCode, ExTskEnv;

procedure RunShellPackage(Context: TObject; Space: TUserSpace; Entry: Pointer; const Name: string;
                          const Args: TStringArray; Overrides: TExEnvironment;
                          const LastError: string; Monitor: TShellMonitor);

procedure RunArmCommand(Context: TObject; Space: TUserSpace; Entry: Pointer);

implementation
uses Classes, ExArmServices, ExArmApi, ExLoader, ExFiles, ExFileTypes, ExFsWalk,
     ExUsers, ExCommand, ExStdIO, ExBIO, ExDefErrors, ExKronos, ExArmLs,
     ExMxListing, ExMxRuntime, ExTime, ExShellLib, ExTerminal, ExAccounts, ExArmCopy, ExArmMove, ExProgramImports,
     ExArmAdmin, ExArmClock, ExArmPatch, ExTT2Keys, osBlockDevice,
     ExArmShell, ExArmShellTools, ExKernel, ExTskArgs
     {$ifdef EX_RPI_BARE}, ExBareMemory{$endif}
     {$ifdef EX_BARE_GUI}, ExBareDisplay, ExArmFile, ExArmGui, ExRpiCAD, ExRpiGraph, ExPed, ExValues,
     ExArmModel, ExFootprints, ExArmLegacy, ExArmGrammar, ExArmArchive, ExFormats,
     ExScreen, ExBMG, ExFonts, ExPmWM{$endif};

type
  { A single, task-owned walk and two seekable staging buffers. Medium data
    and file contents can be larger than the entire user address space. }
  TCopySession = class
    Tree: TWalkTree;
    Active,InDirectory,HasEntry,Writable: Boolean;
    FileData,DeviceData: TBytes;
    Device,Output: string;
    Backing: TExBIO;
    Replacing: Boolean;
    Written: Integer;
  end;
  {$ifdef EX_BARE_GUI}
  TGuiSession = class
    Graph: TRpiGraph;
    Screen: TGraphScreen;
    Desktop: TDesktop;
    Win,Font: ICell;
    Brush: TBrush;
    Drawing: Boolean;
    Board: TPedSession;
    destructor Destroy; override;
  end;
  {$endif}
  TInvocation = record
    Task: TExTask;
    Space: TUserSpace;
    Environment: TStringArray;
    Directory: TDirectory;
    Order: TList;
    Pending: UTF8String;
    Reader: TExBIO;
    PatchFile: TExBIO;
    PendingKeys: RawByteString;
    ClockStyle: Byte;
    {$I exarmlsdata.inc}
    CopyState: TCopySession;
    AdminNode: TFileNode;
    AdminVolumeGeneration: Cardinal;
    AdminValid: Boolean;
    Detailed: Boolean;
    {$ifdef EX_BARE_GUI}
    Gui: TGuiSession;
    ModelState,LegacyState,GrammarState,ArchiveState: TObject;
    {$endif}
  end;

{ The first half of the user data section holds argument strings and two
  independent scratch areas. The stack grows down from the other end. }
const
  ArgLimit = UserSectionSize div 4;
  ValueLimit = ArgLimit + UserSectionSize div 8;
  NodeLimit = UserSectionSize div 2;

procedure InvalidBuffer;
begin
  raise ECommandError.Create('invalid user buffer');
end;

{ Validate before accessing the identity mapping from SYS. Subtract the
  offset from the section size so a forged address or count cannot wrap. }
function Readable(Space: TUserSpace; Address: PtrUInt): SizeUInt;
begin
  if (Address>=Space.DataBase) and (Address<Space.DataBase+UserSectionSize) then
    Exit(Space.DataBase+UserSectionSize-Address);
  if (Address>=Space.CodeBase) and (Address<Space.CodeBase+UserCodeLimit) then
    Exit(Space.CodeBase+UserCodeLimit-Address);
  InvalidBuffer;
end;

procedure CheckWords(Space: TUserSpace; Address,Bytes: PtrUInt);
begin
  if (Address mod 4<>0) or (Address<Space.DataBase) or (Bytes>UserSectionSize) or
     (Address-Space.DataBase>UserSectionSize-Bytes) then InvalidBuffer;
end;

function ReadText(Space: TUserSpace; Address: PtrUInt; Count: LongInt=-1): UTF8String;
var Limit: SizeUInt;
begin
  Limit := Readable(Space,Address);
  if Count=-1 then
  begin
    Count := 0;
    while (SizeUInt(Count)<Limit) and (PAnsiChar(Address)[Count]<>#0) do Inc(Count);
    if SizeUInt(Count)=Limit then InvalidBuffer;
  end
  else if (Count<0) or (SizeUInt(Count)>Limit) then InvalidBuffer;
  SetString(Result,PAnsiChar(Address),Count);
end;

function PutText(var Cursor: PtrUInt; Limit: PtrUInt; const Value: RawByteString): PAnsiChar;
begin
  if (Cursor>=Limit) or (SizeUInt(Length(Value))>=Limit-Cursor) then InvalidBuffer;
  Result := PAnsiChar(Cursor);
  if Value<>'' then System.Move(Value[1],Result^,Length(Value));
  Result[Length(Value)] := #0;
  Inc(Cursor,Length(Value)+1);
end;

procedure EnvironmentValue(var Call: TInvocation; Service: Cardinal);
var Found: Boolean;
    Value: string;
    Cursor: PtrUInt;
    Index: LongInt;
begin
  with Call.Space do
  begin
    CheckWords(Call.Space,R[2],SizeOf(Pointer));
    CheckWords(Call.Space,R[3],SizeOf(LongInt));
    if Service=SysGetEnv then
      Found := Call.Task.Env.Get(ReadText(Call.Space,R[1]),Value)
    else
    begin
      if Call.Environment=nil then Call.Environment := Call.Task.Env.Entries;
      Index := LongInt(R[1]);
      Found := (Index>=0) and (Index<Length(Call.Environment));
      if Found then Value := Call.Environment[Index];
    end;
    Cursor := DataBase+ArgLimit;
    PPointer(R[2])^ := PutText(Cursor,DataBase+ValueLimit,Value);
    PLongInt(R[3])^ := Length(Value);
    R[0] := Ord(Found);
  end;
end;

procedure WriteOutput(var Call: TInvocation; const Text: UTF8String);
begin
  with Call do
  begin
    { Stream reads must reach stdout before a subsequent open can fail. }
    if (Reader<>nil) or (Task.IO.Input<>nil) then
    begin
      Task.IO.Write(Pending+Text);
      Pending := '';
      Exit;
    end;
    Pending := Pending + Text;
    if ((Pending <> '') and (Pending[Length(Pending)] = #10)) or (Length(Pending) >= 4096) then
    begin
      Task.IO.Write(Pending);
      Pending := '';
    end;
  end;
end;

procedure OpenDir(var Call: TInvocation);
var Handle: TExHandle;
    I: Integer;
    Path: UTF8String;
    All,Dirs,FilesOnly: Boolean;
begin
  with Call.Space do
  begin
    Path := ReadText(Call.Space,R[1]);
    All := R[2]<>0;
    Dirs := R[3]<>0;
    { EABI puts the last two LongBool arguments on the caller's stack. }
    CheckWords(Call.Space,R[13],2*SizeOf(LongBool));
    FilesOnly := PLongBool(R[13])[0];
    Call.Detailed := PLongBool(R[13])[1];
  end;
  with Call do
  begin
    FreeAndNil(Order);
    Directory := nil;
    Check(Task.Files.OpenDir(Path,Handle),Path);
    try
      Check(Task.Files.ReadDir(Handle,Directory),Path);
    finally
      Task.Files.Close(Handle);
    end;
    { osFiles selects entries in the application. Older ABI 7 clients
      can request a filtered index over this snapshot. }
    if All and not Dirs and not FilesOnly then
    begin
      Space.R[0] := Length(Directory);
      Exit
    end;
    Order := TList.Create;
    for I := 0 to High(Directory) do
    begin
      if Directory[I].Hidden and not All then Continue;
      if Dirs and (Directory[I].Kind <> nkDirectory) then Continue;
      if FilesOnly and (Directory[I].Kind = nkDirectory) then Continue;
      Order.Add(@Directory[I]);
    end;
    Space.R[0] := Order.Count;
  end;
end;

function DirectoryItem(const Call: TInvocation; Index: Cardinal): PNode;
begin
  { Before the first successful OpenDir the snapshot has length zero. }
  if Call.Order=nil then
  begin
    if Index>=Cardinal(Length(Call.Directory)) then InvalidBuffer;
    Result := @Call.Directory[Index]
  end
  else
  begin
    if Index>=Cardinal(Call.Order.Count) then InvalidBuffer;
    Result := Call.Order[Index]
  end
end;

procedure ReadDir(var Call: TInvocation);
var Item: PNode;
    Owner: TUserCode;
    Node: TArmNode;
    Cursor,Limit: PtrUInt;
begin
  with Call do
  begin
    Item := DirectoryItem(Call,Space.R[1]);
    CheckWords(Space,Space.R[3],SizeOf(Node));
    Cursor := Space.DataBase+ValueLimit;
    Limit := Space.DataBase+NodeLimit;
    Node := Default(TArmNode);
    Node.Name := PutText(Cursor,Limit,Item^.Name);
    Node.SortKey := PutText(Cursor,Limit,Item^.SortKey);
    if Detailed then Node.Rights := PutText(Cursor,Limit,Rights(Item^.Protection));
    Owner := Item^.Protection shr 16;
    Node.UserId := UserId(Owner);
    Node.GroupId := GroupId(Owner);
    if Space.R[2]<>0 then
    begin
      Node.UserName := PutText(Cursor,Limit,Accounts.UserName(Node.UserId));
      Node.GroupName := PutText(Cursor,Limit,Accounts.GroupName(Node.GroupId));
    end;
    Node.Size := Item^.Size;
    Node.Directory := Item^.Kind = nkDirectory;
    Node.Hidden := Item^.Hidden;
    System.Move(Node,Pointer(Space.R[3])^,SizeOf(Node));
  end;
end;

{$ifdef EX_BARE_GUI}
{$I exarmguihost.inc}
{$endif}

{ Task-local descriptors never become user pointers. Only the reader opened by
  this invocation belongs to it. Redirected streams belong to the shell. }
procedure FileChange(var Call: TInvocation);
var Source,Target: UTF8String;
    Operation: TChangeKind;
    Status: Cardinal;
begin
  with Call.Space do
  begin
    Source := ReadText(Call.Space,R[2]);
    case R[1] of
      Ord(acRemove): Operation := ckRemove;
      Ord(acCopy): Operation := ckCopy;
      Ord(acMove): Operation := ckMove;
      Ord(acMkdir): Operation := ckMkdir;
    else raise ECommandError.Create('invalid file operation') end;
    Target := '';
    if Operation in [ckCopy,ckMove] then Target := ReadText(Call.Space,R[3]);
  end;
  if Operation=ckMkdir then
  begin
    Status := Call.Task.Files.Change(ckMkdir,'',Source);
    if Status<>K_ok then
      raise ECommandError.Create(FileDiagnostic(Status,'make directory "'+Source+'":'));
    Exit;
  end;
  Status := Call.Task.Files.Change(Operation,Source,Target);
  if Operation in [ckCopy,ckMove] then Source := Source + ' -> ' + Target;
  Check(Status,Source);
end;

function InputFile(var Call: TInvocation): TExBIO;
begin
  if Call.Reader<>nil then Result := Call.Reader else Result := Call.Task.IO.Input;
end;

procedure OpenInput(var Call: TInvocation);
var Name: UTF8String;
    Reader: TExBIO;
    Code: Cardinal;
begin
  if Call.Reader<>nil then raise ECommandError.Create('input already open');
  if Call.Space.R[1]<>0 then
  begin
    Name := ReadText(Call.Space,Call.Space.R[1]);
    Call.Reader := TExBIO.Create(Call.Task.Files);
    Code := Call.Reader.Open(Name,'r');
    if Code<>K_ok then raise ECommandError.Create(FileDiagnostic(Code,'cat: '+Name+' -'));
  end;
  Reader := InputFile(Call);
  if Reader=nil then Call.Space.R[0] := High(Cardinal)
  else Call.Space.R[0] := Ord(Reader.IsTty);
end;

procedure ReadInput(var Call: TInvocation);
var Data: array[0..4095] of Byte;
    Address,Count: PtrUInt;
    Reader: TExBIO;
    Code: Cardinal;
begin
  Address := Call.Space.R[1];
  Count := Call.Space.R[2];
  CheckWords(Call.Space,Address,Count);
  if Count>SizeOf(Data) then InvalidBuffer;
  Reader := InputFile(Call);
  if Reader=nil then raise ECommandError.Create('input not open');
  Code := ReadBIO(Call.Task.Kernel,Reader,Data,Count);
  if (Code<>K_ok) and (Code<>K_no_data) then
    raise ECommandError.Create(FileDiagnostic(Code,'cat: read -'));
  if Cardinal(Reader.IoLen)>Count then InvalidBuffer;
  if Reader.IoLen>0 then System.Move(Data[0],Pointer(Address)^,Reader.IoLen);
  Call.Space.R[0] := Reader.IoLen;
end;

procedure CloseInput(var Call: TInvocation);
var Code: Cardinal;
    Path: UTF8String;
begin
  if Call.Reader=nil then Exit;
  Path := Call.Reader.FileName;
  try
    Code := Call.Reader.Close;
    if Code<>K_ok then raise ECommandError.Create(FileDiagnostic(Code,'cat: '+Path+' -'));
  finally
    FreeAndNil(Call.Reader);
  end;
end;

procedure DiskUsage(var Call: TInvocation);
var Path: UTF8String;
    Dir: TExBIO;
    Usage: TArmUsage;
    Status: Cardinal;
begin
  CheckWords(Call.Space,Call.Space.R[2],SizeOf(Usage));
  Path := ReadText(Call.Space,Call.Space.R[1]);
  if Path='' then raise ECommandError.Create(FileDiagnostic(K_bad_name,'open(""):'));
  Dir := TExBIO.Create(Call.Task.Files);
  try
    Status := Dir.OpenDirectory(Path);
    if Status<>K_ok then raise ECommandError.Create(FileDiagnostic(Status,'open("'+Path+'"):'));
    Status := Dir.DiskUsage(Usage.Available,Usage.Used);
    if Status<>K_ok then raise ECommandError.Create(FileDiagnostic(Status,'du("'+Path+'"):'));
    System.Move(Usage,Pointer(Call.Space.R[2])^,SizeOf(Usage));
  finally
    Dir.Free;
  end;
end;

type
  TArmShell = class(TExShellLib)
  protected
    procedure ChangePrivilege(Enabled: Boolean); override;
    procedure DispatchLine(Line: RawByteString); override;
  public
    procedure RunArgs;
    function RunLine(const Line: RawByteString): Integer;
  end;

procedure TArmShell.ChangePrivilege(Enabled: Boolean);
begin
  raise ECommandError.Create('privilege change requires a session');
end;

procedure TArmShell.DispatchLine(Line: RawByteString);
var Echo: RawByteString;
begin
  GetEcho(Echo);
  SystemCommand(Line,Echo);
end;

procedure TArmShell.RunArgs;
begin
  { Preserve token boundaries. Joining and reparsing ARGS would turn
    quoted text into shell operators. }
  ExecuteTokens(Task.Args.Raw,Default(TRedirect),False,nil);
end;

function TArmShell.RunLine(const Line: RawByteString): Integer;
begin
  DispatchLine(Line);
  Result:=ShellResult
end;

function ExecuteLine(var Call: TInvocation; const Line: RawByteString): Integer;
var Shell: TArmShell;
begin
  if Call.Pending<>'' then begin
    Call.Task.IO.Write(Call.Pending);
    Call.Pending:=''
  end;
  Shell:=TArmShell.Create(Call.Task);
  try
    Result:=Shell.RunLine(Line)
  finally Shell.Free end
end;

procedure ExecuteArgs(var Call: TInvocation);
var Shell: TArmShell;
begin
  Shell := TArmShell.Create(Call.Task);
  try
    Shell.RunArgs;
  finally
    Shell.Free;
  end;
end;

procedure StartShellArm(Space: TUserSpace; Entry: Pointer; const Args: TStringArray);
var Api: TArmShellApi;
    Cursor,Limit: PtrUInt;
    I: Integer;
begin
  Cursor := Space.DataBase+SizeOf(Api);
  Limit := Space.DataBase+ArgLimit;
  Api.Argc := Length(Args);
  if SizeUInt(Api.Argc)>(Limit-Cursor) div SizeOf(Pointer) then InvalidBuffer;
  Api.Argv := PPAnsiChar(Cursor);
  Inc(Cursor,Api.Argc*SizeOf(Pointer));
  for I := 0 to Api.Argc-1 do Api.Argv[I] := PutText(Cursor,Limit,Args[I]);
  Pointer(Api.Service) := Space.Stub(SysShell);
  System.Move(Api,Pointer(Space.DataBase)^,SizeOf(Api));
  Space.StartProgram(profileShell,Entry,Space.DataBase,0);
end;

function ShellOutput(Task: TExTask; Space: TUserSpace): Boolean;
var Msg: string;
begin
  case Space.R[0] of
    shWrite: Task.IO.Write(ReadText(Space,Space.R[2],LongInt(Space.R[1])));
    shFail:
      begin
        Msg := ReadText(Space,Space.R[2]);
        if Space.R[1]<>0 then Msg += ReadText(Space,Space.R[1]);
        raise ECommandError.Create(Msg);
      end;
    shNumber: Task.IO.Write(IntToStr(LongInt(Space.R[1])));
  else Exit(False) end;
  Space.R[0] := 0;
  Result := True;
end;

{$I exarmshelltoolhost.inc}
{$I exarmshellhost.inc}
{$I exarmlshost.inc}
{$I exarmopthost.inc}
{$I exarmcopyhost.inc}
{$I exarmmovehost.inc}
{$I exarmadminhost.inc}
{$I exarmclockhost.inc}
{$I exarmpatchhost.inc}
{$ifdef EX_BARE_GUI}
{$I exarmmodelhost.inc}
{$I exarmlegacyhost.inc}
{$I exarmgrammarhost.inc}
{$I exarmarchivehost.inc}
{$I exarmfilehost.inc}
{$endif}

procedure ServiceCall(var Call: TInvocation; Service: Cardinal);
var Msg: string;
begin
  { Ignore the untrusted context word. Task and handles come from this
    invocation, even if the caller changed every field in its own Api. }
  with Call.Space do
    case Service of
      SysGetEnv,SysEnvAt: EnvironmentValue(Call,Service);
      SysWrite: WriteOutput(Call,ReadText(Call.Space,R[1],LongInt(R[2])));
      SysWriteNumber: WriteOutput(Call,IntToStr(R[1]));
      SysFail:
        begin
          Msg := ReadText(Call.Space,R[1]);
          if R[2]<>0 then Msg := Msg+ReadText(Call.Space,R[2]);
          raise ECommandError.Create(Msg);
        end;
      SysOpenDir: OpenDir(Call);
      SysReadDir: ReadDir(Call);
      SysYield: Call.Task.Kernel.Delay(0);
      SysListMx: ListService(Call);
      SysChange: FileChange(Call);
      SysOpenInput: OpenInput(Call);
      SysReadInput: ReadInput(Call);
      SysCloseInput: CloseInput(Call);
      SysDiskUsage: DiskUsage(Call);
      SysHasFlag: R[0] := Ord(Call.Task.Args.Flag(AnsiChar(Byte(R[1])),AnsiChar(Byte(R[2]))));
      SysClock: R[0] := SysTime(Call.Task.Kernel,tuMilisec);
      SysExecArgs: ExecuteArgs(Call);
      SysCopy: CopyService(Call);
      {$ifdef EX_BARE_GUI}SysFile: FileService(Call);{$endif}
      SysMove: MoveService(Call);
      SysAdmin: AdminService(Call);
      SysClockOp: ClockService(Call);
      SysPatch: PatchService(Call);
      SysArgumentNumber,SysArgumentValue: OptionalCall(Call,Service);
      {$ifdef EX_BARE_GUI}SysGui: GuiCall(Call);{$endif}
    else
      raise ECommandError.Create('user fault: unknown CLI service');
    end;
end;

function InitApi(Task: TExTask; Space: TUserSpace): PtrUInt;
var Api: TArmApi;
    I,WordIndex: Integer;
    Cursor,Limit: PtrUInt;
begin
  Result := Space.DataBase;
  Cursor := Result+SizeOf(Api);
  Limit := Result+ArgLimit;
  Api.Context := nil;
  Api.Argc := Length(Task.Args.Raw);
  if SizeUInt(Api.Argc)>(Limit-Cursor) div SizeOf(Pointer) then InvalidBuffer;
  Api.Argv := PPAnsiChar(Cursor);
  Inc(Cursor,Api.Argc*SizeOf(Pointer));
  Api.WordCount := Length(Task.Args.Words);
  if SizeUInt(Api.WordCount)>(Limit-Cursor) div SizeOf(Pointer) then InvalidBuffer;
  Api.Words := PPAnsiChar(Cursor);
  Inc(Cursor,Api.WordCount*SizeOf(Pointer));
  Api.Cwd := PutText(Cursor,Limit,Task.Files.Cwd);
  for I := 0 to Api.Argc-1 do Api.Argv[I] := PutText(Cursor,Limit,Task.Args.Raw[I]);
  Pointer(Api.GetEnv) := Space.Stub(SysGetEnv);
  Pointer(Api.EnvAt) := Space.Stub(SysEnvAt);
  Pointer(Api.Write) := Space.Stub(SysWrite);
  Pointer(Api.WriteNumber) := Space.Stub(SysWriteNumber);
  Pointer(Api.Fail) := Space.Stub(SysFail);
  Pointer(Api.OpenDir) := Space.Stub(SysOpenDir);
  Pointer(Api.ReadDir) := Space.Stub(SysReadDir);
  Pointer(Api.Yield) := Space.Stub(SysYield);
  Pointer(Api.ListMx) := Space.Stub(SysListMx);
  {$ifdef EX_BARE_GUI}
  Pointer(Api.Gui) := Space.Stub(SysGui);
  {$else}
  Pointer(Api.Gui) := nil;
  {$endif}
  { The loader has already parsed flags and assignments. The remaining
    words are an ordered subsequence of Argv, including literal "--" tails. }
  I := 0;
  for WordIndex := 0 to Api.WordCount-1 do
  begin
    while (I<Api.Argc) and (Task.Args.Raw[I]<>Task.Args.Words[WordIndex]) do Inc(I);
    if I=Api.Argc then InvalidBuffer;
    Api.Words[WordIndex] := Api.Argv[I];
    Inc(I);
  end;
  Pointer(Api.HasFlag) := Space.Stub(SysHasFlag);
  Pointer(Api.Change) := Space.Stub(SysChange);
  Pointer(Api.OpenInput) := Space.Stub(SysOpenInput);
  Pointer(Api.ReadInput) := Space.Stub(SysReadInput);
  Pointer(Api.CloseInput) := Space.Stub(SysCloseInput);
  Pointer(Api.DiskUsage) := Space.Stub(SysDiskUsage);
  Pointer(Api.ClockMs) := Space.Stub(SysClock);
  Pointer(Api.ExecArgs) := Space.Stub(SysExecArgs);
  InitOptional(Api,Space);
  Pointer(Api.CopyOp) := Space.Stub(SysCopy);
  Pointer(Api.MoveOp) := Space.Stub(SysMove);
  Pointer(Api.AdminOp) := Space.Stub(SysAdmin);
  Pointer(Api.ClockOp) := Space.Stub(SysClockOp);
  Pointer(Api.PatchOp) := Space.Stub(SysPatch);
  {$ifdef EX_BARE_GUI}
  Pointer(Api.FileOp) := Space.Stub(SysFile);
  {$else}
  Pointer(Api.FileOp) := nil;
  {$endif}
  System.Move(Api,Pointer(Result)^,SizeOf(Api));
end;

procedure RunArmCommand(Context: TObject; Space: TUserSpace; Entry: Pointer);
var Call: TInvocation;
    Service: Cardinal;
begin
  Call.Task := Context as TExTask;
  Call.Space := Space;
  Call.Order := nil;
  Call.Reader := nil;
  Call.PatchFile := nil;
  Call.ClockStyle := 0;
  Call.CopyState := nil;
  Call.AdminValid := False;
  {$ifdef EX_BARE_GUI}
  Call.Gui := nil;
  Call.ModelState := nil;
  Call.LegacyState := nil;
  Call.GrammarState := nil;
  Call.ArchiveState := nil;
  {$endif}
  try
    InitListing(Call);
    Space.StartProgram(profileCLI,Entry,InitApi(Call.Task,Space),0);
    repeat
      case Space.NextService(Service) of
        svcReturn: Break;
        svcInvalid: raise ECommandError.Create('user fault: unknown CLI service');
      end;
      { HALT without an error status is a normal return, including the
        pending output flush below. }
      if (Service=SysCopy) and (Space.R[1]=cmStop) and (Space.R[2]=0) then Break;
      ServiceCall(Call,Service);
    until False;
    if Call.Pending <> '' then Call.Task.IO.Write(Call.Pending);
  finally
    {$ifdef EX_BARE_GUI}
    Call.ArchiveState.Free;
    Call.GrammarState.Free;
    Call.LegacyState.Free;
    Call.ModelState.Free;
    Call.Gui.Free;
    {$endif}
    Call.Reader.Free;
    Call.PatchFile.Free;
    if Call.CopyState<>nil then begin
      Call.Task.Files.RemoveMessages(Call.CopyState);
      Call.CopyState.Backing.Free
    end;
    Call.CopyState.Free;
    FreeListing(Call);
    Call.Order.Free;
    if Call.ClockStyle<>0 then Call.Task.IO.Write(#27'[0m');
    if Call.ClockStyle=2 then Call.Task.IO.Write(#27'[?25h');
  end;
end;
end.
