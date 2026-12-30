unit ExCode;
{$mode objfpc}{$H+}{$B-}
{$ifdef EX_RPI_BARE}{$define EX_RPI_PORTS}{$endif}
{$ifdef EX_STATIC_UNITS}{$modeswitch nestedprocvars}{$endif}
interface
uses ExLegacyVideo, ExBIO, ExCodeTypes, ExCodeFormat, SysUtils, ExFiles, ExStdIO, ExTskEnv, osLoader;

type
  {$ifdef EX_RPI_BARE}
  TShellMonitor = function(Op,Value: LongInt; const Text: RawByteString): LongInt of object;
  {$endif}
  TCodeImport = ExCodeTypes.TCodeImport;
  TCodeModule = ExCodeTypes.TCodeModule;
  TGraphPump = function(const Memory: array of LongInt; Bitmap,Palette,CursorBase,Timeout: Integer;
    out DX,DY,Keys,Key: Integer): Boolean of object;
  TCodeGraph = class
  private
    Modules: array of TCodeModule;
    Aliases: TExEnvironment;
    Paths: TStringArray;
    Files: TExFiles;
    Parent: TCodeGraph;
    FBytes,PendingBytes: Integer;
    Embedded: TCodeModules;
    Owner: Word;
    {$ifdef EX_RPI_BARE}
    ArmImage: TArmImage;
    ArmPath: string;
    function OpenArm(const Name: string; Kind: Cardinal; Required: Boolean): Boolean;
    {$endif}
    procedure DecodeProgram(var M: TCodeModule);

    function ReadModule(const Name,FileName: string; Root: Boolean): TCodeModule;
    function Link(const Name,FileName: string; Depth: Integer; Stamp: Cardinal): Integer;
  public
    CreateOutput: TCreateOutput;
    GraphPump: TGraphPump;
    GameTone: procedure(Period: Integer) of object;
    LegacyPump: function(Video: TLegacyVideo): Integer of object;
    function Find(const Name: string): Integer;
    constructor Create(FS: TExFiles; Env,Overrides: TExEnvironment; Base: TCodeGraph);
    destructor Destroy; override;
    {$ifdef EX_RPI_BARE}
    procedure ExecuteArmCLI(Context: TObject; const Name: string);
    class procedure RunShellArm(Context: TObject; const Name: string; const Args: TStringArray;
                                Overrides: TExEnvironment; const LastError: string; Monitor: TShellMonitor); static;
    procedure ReleaseUserSpace;
    {$endif}
    function Resolve(const Command: string; Native: Boolean; CodeOnly: Boolean = False): Boolean;
    function Report: TStringArray;
    procedure Execute(Context: TObject);
    {$ifdef EX_AOT}
    procedure ExecuteStatic(Context: TObject; const EntryName: string; EntryIndex: Integer = -1);
    {$endif}
    property Bytes: Integer read FBytes;
  end;

{$ifdef EX_STATIC_UNITS}
var HostedTrace: Boolean;
{$endif}

implementation
uses
  {$ifdef EX_STATIC_UNITS}
  ExWMTerminal, ExDirectApi, ExSIOqqBUS, ExTT2Keys, ExHeap, ExGuestHeap, ExLexicon, ExCPD, ExMouseQQ,
  {$ifndef EX_RPI_BARE}ExSorts, ExExMem, ExExMacro, ExExTex, ExMyEditor,{$endif}
  ExRegExp, ExRealMath, ExDebug,
  {$I exstaticuses.inc}
  {$endif}
  {$ifdef EX_RPI_BARE}ExArmFormat, ExArmHost, ExUserArm,
  {$ifdef EX_STATIC_UNITS}ExUserDirect,{$endif}{$endif}
  ExFileTypes, ExStrings, ExProgramImports, ExValues, ExCommand, ExAccounts, osFileLookup, ExFormats, ExSignals, ExASCII, ExXDDriver, ExKernel, ExMetrics, ExStatistics, ExLowLevel, ExDefCode, ExDefErrors, ExUsers, ExKronos, ExLoader, ExMxRuntime, ExMxListing, ExFsWalk, ExTime;

constructor TCodeGraph.Create(FS: TExFiles; Env,Overrides: TExEnvironment; Base: TCodeGraph);
var S,T,Name,Rule: string;
    Parts: TStringArray;
    I: Integer;
begin
  inherited Create;
  Files := FS;
  Owner := FS.User;
  if (Base <> nil) and (Owner <> Base.Owner) then Base := nil;
  Parent := Base;
  {$ifdef EX_RPI_BARE}
  { Session images are opened by their fixed /bin name, outside the user's
    code graph. BIN and ALIAS still apply to programs they launch. }
  if Env=nil then Exit;
  {$endif}
  Aliases := TExEnvironment.Create;
  if not ((Overrides <> nil) and Overrides.Get('BIN',S)) and not Env.Get('BIN',S) then S := '. /bin /sys';
  Paths := S.Split([' '],TStringSplitOptions.ExcludeEmpty);
  Env.Get('ALIAS',S);
  if (Overrides <> nil) and Overrides.Get('ALIAS',T) then S += ' '+T;
  Parts := S.Split([' '],TStringSplitOptions.ExcludeEmpty);
  I := 0;
  while I < Length(Parts) do
  begin
    Rule := Parts[I][1];
    Name := System.Copy(Parts[I],2,MaxInt);
    Inc(I);
    if (Name = '') or (Pos('=',Name) <> 0) or not (Rule[1] in ['+','-','=']) then
      raise ECommandError.Create('invalid alias: '+Parts[I-1]);
    if Rule = '=' then
    begin
      if I >= Length(Parts) then raise ECommandError.Create('missing alias file: '+Name);
      Rule += Parts[I];
      Inc(I);
    end;
    if Aliases.Get(Name,T) and ((Rule <> T) or (Rule[1] = '=')) then
      raise ECommandError.Create('duplicate alias: '+Name);
    if (Rule = '+') and ((Base = nil) or (Base.Find(Name) < 0)) then
      raise ECommandError.Create('module not loaded: '+Name);
    Aliases.Put(Name,Rule);
  end;
end;

{$ifdef EX_RPI_BARE}
procedure TCodeGraph.ReleaseUserSpace;
begin
  if ArmImage=nil then Exit;
  ArmImage.Entry := nil;
  FreeAndNil(ArmImage.Space);
end;
{$endif}

destructor TCodeGraph.Destroy;
begin
  {$ifdef EX_RPI_BARE}
  ArmImage.Free;
  {$endif}
  Aliases.Free;
  inherited Destroy;
end;

function TCodeGraph.Find(const Name: string): Integer;
begin
  for Result := 0 to High(Modules) do
    if Modules[Result].Name = Name then Exit;
  Result := -1;
end;

{ pkc.m concatenates complete code images. Header word 11 counts
  words in this image, including its import list. Validate every member
  before linking, even if a parent or explicit alias overrides it. }
procedure TCodeGraph.DecodeProgram(var M: TCodeModule);
var Data: TBytes;
    Pos,N,I,Words: Integer;
    Part: TCodeModule;
begin
  if (Length(M.Data)<64) or (WordAt(M.Data,11)=0) then begin
    Decode(M);
    DecodeLinked(M,Embedded);
    for I:=0 to High(Embedded) do Inc(PendingBytes,Length(Embedded[I].Data));
    Exit;
  end;
  Data := M.Data;
  Pos := 0;
  while Pos<Length(Data) do begin
    if Length(Data)-Pos<64 then raise ECodeFormat.Create(M.Path+': truncated packed header');
    if WordAt(Data,Pos div 4+11)>Cardinal((Length(Data)-Pos) div 4) then
      raise ECodeFormat.Create(M.Path+': truncated packed module');
    Words := WordAt(Data,Pos div 4+11);
    if Words<16 then raise ECodeFormat.Create(M.Path+': invalid packed size');
    Part := Default(TCodeModule);
    Part.Path := M.Path;
    Part.Name := M.Name;
    Part.Data := System.Copy(Data,Pos,Words*4);
    Decode(Part,False,Pos<>0);
    if Pos=0 then M := Part
    else begin
      N := Length(Embedded);
      if N>=511 then raise ECodeFormat.Create(M.Path+': too many packed modules');
      if Part.Name=M.Name then raise ECodeFormat.Create(M.Path+': duplicate packed root');
      for I:=0 to N-1 do
        if Embedded[I].Name=Part.Name then
          raise ECodeFormat.Create(M.Path+': duplicate packed module '+Part.Name);
      SetLength(Embedded,N+1);
      Embedded[N] := Part;
      Inc(PendingBytes,Words*4);
    end;
    Inc(Pos,Words*4);
  end;
end;

function TCodeGraph.ReadModule(const Name,FileName: string; Root: Boolean): TCodeModule;
var Path: string;
    H: TExHandle;
    Status: Cardinal;
    N: Integer;
begin
  Result := Default(TCodeModule);
  Result.Name := Name;
  Status := TFileLookup.open_program(Files,Paths,FileName,Path,H);
  if (Status = K_no_entry) and Root then raise ECommandError.Create('unknown command: '+Name);
  if Status=K_sec_vio then Check(Status,Path);
  Check(Status,FileName);
  try
    Check(Files.Size(H,N),Path);
    if N > MaxGraphBytes-FBytes-PendingBytes then raise ECommandError.Create('code graph too large');
    Result.Path := Path;
    SetLength(Result.Data,N);
    Check(Files.Read(H,0,Result.Data,0,N),Path);
    if N <> Length(Result.Data) then raise ECommandError.Create('short read: '+Path);
  finally
    Files.Close(H);
  end;
  try
    if Root then DecodeProgram(Result) else Decode(Result);
  except
    on E: ECodeFormat do raise ECommandError.Create(E.Message);
  end;
end;

function TCodeGraph.Link(const Name,FileName: string; Depth: Integer; Stamp: Cardinal): Integer;
var M: TCodeModule;
    Rule,Path: string;
    I,J: Integer;
begin
  Result := Find(Name);
  if Result < 0 then
  begin
    if (Depth > 96) or (Length(Modules) >= 512) then raise ECommandError.Create('too many modules');
    Aliases.Get(Name,Rule);
    if (Rule = '+') or ((Rule = '') and (Depth > 0) and
       (Parent <> nil) and (Parent.Find(Name) >= 0)) then
    begin
      M := Parent.Modules[Parent.Find(Name)];
      M.Imports := System.Copy(M.Imports);
    end
    else
    begin
      Path := FileName;
      if System.Copy(Rule,1,1) = '=' then Path := System.Copy(Rule,2,MaxInt);
      if Rule='' then
        for I:=0 to High(Embedded) do
          if Embedded[I].Name=Name then begin
            M := Embedded[I];
            Dec(PendingBytes,Length(M.Data));
            Break;
          end;
      if M.Name='' then M := ReadModule(Name,Path,Depth = 0);
    end;
    Inc(FBytes,Length(M.Data)+4*(M.Globals+M.Extra));
    if FBytes+PendingBytes > MaxGraphBytes then raise ECommandError.Create('code graph too large');
    Result := Length(Modules);
    SetLength(Modules,Result+1);
    Modules[Result] := M;
    for I := 0 to High(M.Imports) do
    begin
      J := Link(M.Imports[I].Name,M.Imports[I].Name+'.cod',Depth+1,M.Imports[I].Stamp);
      Modules[Result].Imports[I].Target := J;
    end;
  end;
  if (Depth > 0) and (Modules[Result].Flags and K_check_time <> 0) and
     (Stamp <= $7FFFFFFF) and (Modules[Result].Stamp <> Stamp) then
    raise ECommandError.CreateFmt('time conflict: %s (expected %s, got %s)',
      [Name,IntToHex(Stamp,8),IntToHex(Modules[Result].Stamp,8)]);
end;

{$ifdef EX_RPI_BARE}
{$I excode_arm.inc}
{$endif}

function TCodeGraph.Resolve(const Command: string; Native: Boolean; CodeOnly: Boolean): Boolean;
var choice: TProgramSelection; rule: string;
    Aliased: Boolean;
begin
  Aliased := Aliases.Get(ExtractFileName(Command),rule);
  choice := osLoader.TLoader.select_program(Command,Native,Aliased);
  if choice.native then Exit(False);
  if choice.name='' then raise ECommandError.Create('empty module name');
  {$ifdef EX_RPI_BARE}
  { An explicit /bin/arm path opts into the same restricted directory lookup.
    A bare name with a .cod suffix continues to select the original code. }
  if not CodeOnly and not Aliased and
     ((Command=choice.name) or (Command='/bin/arm/'+choice.name+'.cod')) and
     OpenArm(choice.name,ArmCLI,(Command<>choice.name) or RequiredArmCommand(choice.name)) then
  begin
    Files := nil;
    Parent := nil;
    Exit(True);
  end;
  {$endif}
  Link(choice.name,choice.path,0,0);
  Embedded := nil;
  PendingBytes := 0;
  Parent := nil;
  Files := nil;
  Result := True;
end;

function TCodeGraph.Report: TStringArray;
var I: Integer;
begin
  {$ifdef EX_RPI_BARE}
  if ArmImage<>nil then
  begin
    SetLength(Result,1);
    Result[0] := ArmPath+' code='+IntToStr(ArmImage.Bytes);
    Exit;
  end;
  {$endif}
  Result := nil;
  SetLength(Result,Length(Modules));
  for I := 0 to High(Modules) do with Modules[I] do
    Result[I] := SysUtils.Format('%s %s code=%d globals=%d procedures=%d imports=%d tag=%d',
      [Name,Path,Code,Globals,Procs,Length(Imports),Tag]);
end;

{$I excpu.inc}
{$ifdef EX_AOT}
{$define STATIC_BODY}
{$I excpu.inc}
{$undef STATIC_BODY}
{$endif}
end.
