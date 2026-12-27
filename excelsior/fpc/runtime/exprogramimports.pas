unit ExProgramImports;
{$mode objfpc}{$H+}{$B-}
{$ifdef EX_RPI_BARE}{$define EX_RPI_PORTS}{$endif}
interface
uses ExBIO, ExPmWM, ExSIOqqBUS, ExLoader, SysUtils, ExTskEnv, ExValues;
type TEntry = function(H: TImports): Integer;
procedure RunImported(T: TExTask; Entry: TEntry);
function SupportsTaskImport(const Name: string; LoadCommandOnly: Boolean): Boolean;
function TaskServices(T: TExTask; StaticConsole: Boolean=False; CreateOutput: TCreateOutput=nil;
                      SingleKey: Boolean=False): TImports;
function TaskDesktop(Services: TImports): TDesktop;
function IsConsoleDevice(Services: TImports; Handle: Integer): Boolean;
{$ifdef EX_RPI_PORTS}
function IsGuestPort(Services: TImports; Handle: Integer): Boolean;
function GuestPortRequest(Services: TImports; Handle: Integer; const Request: ICell;
                          var Memory: array of LongInt; Stream: Boolean=False): Boolean;
{$endif}
procedure InstallTaskConsole(Services: TImports; Port: TSerialPort; UnitNo: Integer;
                             const Terminal,Keyboard: ICell);
procedure RestoreTaskConsole(Services: TImports);
procedure LoadCommand(T: TExTask; const Tokens: TStringArray; Overrides: TExEnvironment);
procedure RegisterTranslated(Loader: TExLoader);
procedure RunTemplate(Task: TExTask; const CurrentPath,Expanded: string);

implementation
uses ExFootprints, ExSVGPlotter, ExProgramSetHost, ExProgramConfigNet, ExScreen, ExBMG, ExFonts, ExPmWnd, ExDefScreen, ExFormats, ExRegExp, ExKernel, ExExecute, osInodes, ExTT2Keys, ExTasks, ExThreads, ExFiles, ExMetrics, ExProgramMknode, ExCommand, ExAccounts, ExUsers, ExProgramChmode,
     {$ifndef EX_RPI_BARE}ExProgramLn, ExProgramMv, ExProgramRm, ExProgramFind,
     ExProgramDiff, ExProgramAscii, ExProgramTxc, ExProgramUnpkr,{$endif}
     ExProgramMkfs, ExProgramTmspo, ExTaskEnv, ExPartsTerminal, ExStreams, ExHeap, ExProgramPatch, ExPartsKeyboard, ExShellLib, ExFsWalk, ExKronos, ExFileTypes,
     {$ifdef EX_RPI_PORTS}ExRpiDrivers, osFiles,{$endif}
     {$if defined(EX_BARE_GUI) or (defined(ultibo) and not defined(EX_RPI_UART))}ExRpiMouse,{$endif}
     ExTskArgs, ExProgramLoad, ExTime, ExProgramDt, ExTerminal, ExDefErrors, ExXDDriver, ExStdIO,
     ExMxRuntime, ExPartsTskArgs, ExPartsStrings, ExStrings, ExProgramMou;

type
  TTaskImports = class(TImports)
  private
    CreateOutput: TCreateOutput;
    Task: TExTask;
    Arguments: TExArguments;
    LegacyArg: Integer;
    Footprints: TFootprints;
    ModelReaction: ICell;
    Plotter: TSVGPlotter;
    Environment: TTaskEnvironment;
    Words: ICell;
    Tree: TWalkTree;
    WalkError: Cardinal;
    WalkPos: Integer;
    CurrentPath,FormatTarget: string;
    Formatting,Moving,MovePending: Boolean;
    Destination: TFileNode;
    Metadata: TFileNode;
    Search: array of TExPaths;
    EtcHandle: Integer;
    EtcPaths: string;
    Handles: array of TExBIO;
    HandleIds: array of Integer;
    NextHandle,CwdHandle: Integer;
    Error: Cardinal;
    CheckIO: Boolean;
    BioCount: Integer;
    CreationMask: Cardinal;
    Path: string;
    Screen,KeyState,DefaultEditor: ICell;
    GraphScreen: TGraphScreen;
    BuiltinFont: ICell;
    WindowStack: TDesktop;
    FontOK: Boolean;
    FontError: Cardinal;
    Patterns: array of record Expr: TExpression; Live: Boolean end;
    RegexOK: Boolean;
    RegexError,RegexPos: Integer;
    KeyOK,ScreenOK: Boolean;
    KeyError,ScreenError: Cardinal;
    ScreenCount: Integer;
    PendingKeys: string;
    Raw,Hidden,Styled,ClockKeys,PatchKeys,StaticConsole,SingleKey: Boolean;
    Serial: TSerialPort; { borrowed from ExecuteStatic }
    TaskAPI: TExTasks;
    Executor: TExecute;
    ThreadGroup: TExThreads;
    OSFiles: TExFiles;
    Drivers: array of record
      Name: string;
      Number,Mode: Integer;
      Console: Boolean;
      Handler: ICell;
    end;
    Devices: array of record
      Name: string;
      Driver,Flags,Refs: Integer;
      {$ifdef EX_RPI_PORTS}
      Port: osFiles.TFile;
      {$endif}
      RawFile: TExBIO;
      Attributes: TFileDesc;
    end;
    Heap: TExHeap;
    Std: TStandardStreams;
    Paths: array of string;
    Dirs: array of Boolean;
    function DeviceIndex(H: Integer): Integer;
    function ReleaseDevice(I: Integer): Cardinal;
    {$ifdef EX_RPI_PORTS}
    function PortRequest(I: Integer; Request: TCell; var Memory: array of LongInt; Stream: Boolean=False): Cardinal;
    {$endif}
    function DriverIndex(const Name: string): Integer;
    function OpenDevice(const Name: string; Flags: Integer; out H: Integer): Cardinal;
    function DriverCall(const Name: string; const A: array of ICell): ICell;
    function OSFileCall(const Name: string; const A: array of ICell): ICell;
    function WalkCall(const Name: string; const A: array of ICell): ICell;
    procedure UpdateWords;
    function IsTTY: Boolean;
    {$if defined(EX_BARE_GUI) or (defined(ultibo) and not defined(EX_RPI_UART))}
    function PumpMouse(Timeout: Integer): Boolean;
    {$endif}
    function Windows: TDesktop;
    function FootprintCall(const Name: string; const A: array of ICell): ICell;
    function GraphLookup(const Name: string): ICell;
    function GraphCall(const Name: string; const A: array of ICell): ICell;
    function ReadFont(const Name: string; out Font: ICell): Cardinal;
    function RegexCall(const Name: string; const A: array of ICell): ICell;
    procedure EditorCall(const Name: string; const A: array of ICell);
    function KeyReady(Timeout: Integer=0): Boolean;
    procedure Display(const Name: string; const A: array of ICell);
    function ClockCall(const Name: string; const A: array of ICell): ICell;
    function FormatArgs(const A: array of ICell; Start: Integer; const Mode: string=''): string;
    function ReadKey(Editing: Boolean): ICell;
    procedure KeyboardRead(const Dest: ICell; Editing: Boolean);
    procedure ConsoleOutput(const Data: RawByteString);
    function AllocateSlot: Integer;
    function LegacyBIO(const Name: string; const A: array of ICell): ICell;
    function CurrentDirectory: Integer;
    function HandleIndex(Id: Integer): Integer;
    function FileCall(const Name: string; const A: array of ICell): ICell;
  public
    constructor Create(T: TExTask; Params: TExArguments=nil);
    destructor Destroy; override;
    procedure RunFinals; override;
    procedure Require(const Names: array of string); override;
    function Lookup(const Name: string): ICell; override;
    function NewValue(const Name: string): ICell; override;
    function Call(const Name: string; const Args: array of ICell): ICell; override;
  end;

  TLoadImports = class(TTaskImports)
    Options: TExEnvironment;
    function Lookup(const Name: string): ICell; override;
    function NewValue(const Name: string): ICell; override;
    function Call(const Name: string; const Args: array of ICell): ICell; override;
  end;

function TaskDesktop(Services: TImports): TDesktop;
begin Result:=(Services as TTaskImports).Windows end;

function TaskServices(T: TExTask; StaticConsole: Boolean; CreateOutput: TCreateOutput;
                      SingleKey: Boolean): TImports;
begin
  Result := TTaskImports.Create(T);
  TTaskImports(Result).CreateOutput := CreateOutput;
  TTaskImports(Result).StaticConsole := StaticConsole;
  TTaskImports(Result).SingleKey := SingleKey;
end;

function IsConsoleDevice(Services: TImports; Handle: Integer): Boolean;
var H: TTaskImports;
    I,D: Integer;
begin
  H := Services as TTaskImports;
  I := H.DeviceIndex(Handle);
  if I<0 then Exit(False);
  D := H.Devices[I].Driver;
  Result := (D>=0) and H.Drivers[D].Console;
end;

procedure InstallTaskConsole(Services: TImports; Port: TSerialPort; UnitNo: Integer;
                             const Terminal,Keyboard: ICell);
const Names: array[0..2] of string = ('tty','SYSLOG','key');
var H: TTaskImports;
    First,I: Integer;
begin
  H := Services as TTaskImports;
  if not H.StaticConsole or (H.Serial<>nil) or (UnitNo<0) or (UnitNo>9) then
    raise EMxFault.Create('Invalid console installation');
  First := Length(H.Drivers);
  SetLength(H.Drivers,First+3);
  for I := 0 to 2 do with H.Drivers[First+I] do begin
    Name := Names[I]+IntToStr(UnitNo);
    Mode := 128; { osFiles.tty }
    Console := True;
    if I=2 then Handler := Keyboard else Handler := Terminal;
  end;
  H.Serial := Port;
end;

procedure RestoreTaskConsole(Services: TImports);
var H: TTaskImports;
begin
  if Services=nil then Exit;
  H := Services as TTaskImports;
  if H.Styled then H.Display('Terminal.reset',[]);
  if H.Hidden then H.Display('Terminal.set_cursor',[Num(1)]);
end;

constructor TTaskImports.Create(T: TExTask; Params: TExArguments=nil);
var Dictionary: string;
    I: Integer;
begin
  inherited Create;
  Task := T;
  CreationMask := $FA0;
  SetLength(Search,2);
  Search[0] := TExPaths.Create(T.Files);
  Search[1] := TExPaths.Create(T.Files);
  Search[1].OpenPaths('.');
  GraphScreen := TGraphScreen.Create;
  FontOK := True;
  RegexOK := True;
  KeyOK := True;
  KeyState := Scalar('STATE');
  for I := Low(KeyFields) to High(KeyFields) do
    KeyState.V.AddField(KeyFields[I],Num(KeyDefaults[I]));
  ScreenOK := True;
  Screen := Scalar('STATUS');
  Screen.V.AddField('type',Num(52));
  Screen.V.AddField('fonts',Num(1));
  Screen.V.AddField('screens',Num(1));
  Screen.V.AddField('cursor',Num(1));
  Screen.V.AddField('cinter',Num(1));
  Screen.V.AddField('lines',Num(24));
  Screen.V.AddField('columns',Num(80));
  Screen.V.AddField('min_color',Num(0));
  Screen.V.AddField('max_color',Num(7));
  Screen.V.AddField('color',Num(7));
  Screen.V.AddField('back',Num(0));
  Screen.V.AddField('reverse',Num(0));
  Screen.V.AddField('underline',Num(0));
  Screen.V.AddField('blinking',Num(0));
  Environment := TTaskEnvironment.Create(T);
  Std := TStandardStreams.Create(T.IO,T.Files);
  if T.Env.Get('MSG',Dictionary) and (Dictionary<>'') then Std.SysMsg.Open(T.Files,Dictionary);
  Heap := TExHeap.Create;
  Heap.SetLimit(MaxFileBytes div 4);
  if Params=nil then Arguments := T.Args else Arguments := Params;
  UpdateWords;
end;

procedure TTaskImports.UpdateWords;
var I: Integer;
begin
  Words := Vector(Length(Arguments.Words),Scalar('STRING'));
  for I := 0 to High(Arguments.Words) do Words.V.Item(I).V.Put(TextValue(Arguments.Words[I]));
end;

destructor TTaskImports.Destroy;
var F: TExBIO;
    P: TExPaths;
    I: Integer;
begin
  if Task<>nil then Task.Files.RemoveMessages(Self);
  Footprints.Free;
  Plotter.Free;
  {$if defined(EX_BARE_GUI) or (defined(ultibo) and not defined(EX_RPI_UART))}
  if WindowStack<>nil then DetachMouse(WindowStack.Cursor.Mouse);
  {$endif}
  WindowStack.Free;
  GraphScreen.Free;
  ThreadGroup.Free;
  TaskAPI.Free;
  Executor.Free;
  for I := 0 to High(Devices) do
    if Devices[I].Refs<>0 then ReleaseDevice(I);
  for P in Search do P.Free;
  Environment.Free;
  Std.Free;
  OSFiles.Free;
  Heap.Free;
  for F in Handles do F.Free;
  inherited;
end;

{$I exprogramio.inc}
{$I exprogramtext.inc}
{$I exprogramgraphics.inc}

function SupportsTaskImport(const Name: string; LoadCommandOnly: Boolean): Boolean;
begin
  case Name of
    'Strings.Str1','StdIO.Show','Plotter.reset','Plotter.origin','Plotter.line','Plotter.circ',
    'FsPublic.File','FsPublic.FileName','BIO.CD','BIO.OpenOnDir','BIO.Create','BIO.Close',
    'BIO.GetEof','BIO.SetEof','BIO.Link','BIO.bRead','BIO.bWrite','BIO.checkHALT',
    'ModelPbl.Reaction','ModelPbl.Exception?','ModelPbl.Message','Image.image0','Image.GetNum',
    'Terminal.Read','Edit.ReadString','InOut.WriteString','InOut.WriteInt','InOut.WriteLn',
    'Args.ScanFlags','Args.Flag?','Args.NumFlag?','Args.ArgC','Args.TakeWord','Args.Num?',
    'defErrors.ok','ip.sethost','ip.range','ip.definedriver',
    'Threads.THREAD','Threads.Forkee','Threads.null','Threads.invalid','Threads.ready',
    'Threads.blocked','Threads.suspended','Threads.aborted','Threads.fork','Threads.xfork',
    'Threads.self','Threads.delay','Threads.suspend','Threads.resume','Threads.abort',
    'Threads.status','Threads.cause','Threads.history','Threads.get_prio','Threads.set_prio',
    'Threads.rem_thread','Signals.SIGNAL','Signals.MUTEX','Signals.null','Signals.new_signal',
    'Signals.rem_signal','Signals.new_mutex','Signals.rem_mutex','Signals.signal','Signals.send',
    'Signals.wait','Signals.broadcast','Signals.clear','Signals.awaited','Signals.sendings',
    'Signals.acquire','Signals.release','Signals.delay_wait','Signals.delay_acquire',
    'Signals.alt','Signals.alts',
    'osFiles.open_dev','osFiles.doio','osFiles.mount','osFiles.unmount','osFiles.make_fs',
    'osFiles.define_driver','osFiles.remove_driver','osFiles.disk','osFiles.tty','osFiles.spec',
    'osFiles.special','osFiles.DOIO','defRequest.REQUEST','defRequest.NOP','defRequest.READ',
    'defRequest.WRITE','defRequest.GET_SPEC','defRequest.SET_SPEC','defRequest.READY',
    'osFiles.getfhandle','osFiles.openfh','osFiles.FHANDLE',
    'osFiles.create','osFiles.make_dir','osFiles.make_node','osFiles.move_dir',
    'osFiles.setattr','osFiles.cut','osFiles.extend',
    'osFiles.FILE','osFiles.null','osFiles.root','osFiles.close','osFiles.open',
    'osFiles.reopen','osFiles.flush','osFiles.isdir','osFiles.state','osFiles.getattr',
    'osFiles.copy_fname','osFiles.usrlock','osFiles.usrunlock','osFiles.du',
    'osFiles.read_dir','osFiles.read','osFiles.write','osFiles.link','osFiles.unlink','osFiles.statistic',
    'osFiles.a_eof','osFiles.a_pro','osFiles.a_ctime','osFiles.a_wtime','osFiles.a_links',
    'osFiles.a_mode','osFiles.a_inode','osFiles.nodelay','osFiles.nocash','osFiles.wait_wr',
    'osFiles.fsys','osFiles.hidden',
    'BIO.chmode','BIO.buffers','BIO.check_io','BIO.doio','BIO.is_sys','BIO.link_pro',
    'BIO.own_search','BIO.gro_search','BIO.oth_search',
    'BIO.is_hidd','BIO.cmask','BIO.link','BIO.mkdir','BIO.unlink','BIO.fcreate',
    'BIO.fmkdir','BIO.fmknode','BIO.fmount','BIO.funmount',
    'BIO.chcmask','BIO.mknode','BIO.gro_exec','BIO.gro_write','BIO.gro_read',
    'BIO.oth_exec','BIO.oth_write','BIO.oth_read',
    'Execute.etc','BIO.PATHs','BIO.here','BIO.empty','BIO.open_paths','BIO.close_paths','BIO.get_paths','BIO.lookup',
    'BIO.fread','BIO.fwrite','BIO.getstr','BIO.putstr','BIO.print','BIO.du','BIO.fname',
    'BIO.access','BIO.owner','BIO.chdir','BIO.chroot',
    'BIO.dir_walk','BIO.restart_walk','BIO.end_walk','BIO.get_entry',
    'BIO.s_none','BIO.s_reverse','BIO.s_name','BIO.s_dirfwd','BIO.e_file',
    'BIO.lock','BIO.unlock','BIO.a_links','BIO.a_inode','BIO.dup','BIO.equal','BIO.set_attr','BIO.is_disk','BIO.is_file',
    'BIO.a_gid','BIO.a_uid','BIO.a_pro','BIO.chaccess','BIO.chowner',
    'BIO.own_exec','BIO.own_write','BIO.own_read','BIO.run_uid','BIO.run_priv',
    'Users.USER','Users.find','Users.get_user','Users.get_group',
    'BIO.flink','BIO.fmvdir','BIO.e_hidden','BIO.is_tty','BIO.is_spec','Strings.app',
    'defErrors.bad_name','defErrors.is_dir','defErrors.not_dir','defErrors.unsuitable','fsWalk.restart_dir','fsWalk.restart_walk','fsWalk.fname','fsWalk.fmode','fsWalk.dname',
    'fsWalk.substitute',
    'BIO.cd','BIO.fstype','BIO.mkfs','defErrors.bad_fsys',
    'BIO.funlink','fsWalk.dir','fsWalk.dpath','fsWalk.TREE','fsWalk.dispose','fsWalk.done','fsWalk.error','fsWalk.fpath',
    'fsWalk.next_dir','fsWalk.next_entry','fsWalk.pos','fsWalk.walk',
    'tskArgs.dispose','tskArgs.scan_string','tskArgs.del_word','Shell.get_echo','Shell.system',
    'Terminal.ioctl','Terminal.Show','defKeyboard._raw',
    'Keyboard.ioctl','defKeyboard._bell','Keyboard.bell','Strings.len','defErrors.bad_parm',
    'BIO.a_ctime','BIO.a_wtime','BIO.e_dir','BIO.e_esc','BIO.e_sys','BIO.get_attr','BIO.purge',
    'Time.day','Time.delay','Time.pack','Time.scan_date','Time.sec','Time.milisec',
    'Time.set_time','Time.sys_time','Time.time','Time.unpack',
    'StdIO.in','StdIO.done','StdIO.error','StdIO.iolen','StdIO.EOF','StdIO.perror',
    'StdIO.Write','StdIO.Read','StdIO.ReadString','StdIO.WriteString','StdIO.WriteLn',
    'StdIO.write','StdIO.read','StdIO.readstr','StdIO.writestr','StdIO.writeln',
    'Heap.done','Heap.error','Heap.limit','Heap.credit','Heap.set_limit','Heap.set_credit',
    'Heap.statistics','Heap.allocate','Heap.deallocate','Heap.DEALLOCATE',
    'Heap.reallocate','Heap.REALLOCATE','Heap.ALLOCATE','lowLevel._zero','BIO.read','BIO.write',
    'Keyboard.wait','Keyboard.drop','Keyboard.swallow','Keyboard.scan',
    'Keyboard.ready','Keyboard.state','Keyboard.done','Keyboard.error','Keyboard.nop',
    'Keyboard.reset','Keyboard.set_break','Keyboard.set_foreign','Keyboard.set_bell',
    'Keyboard.set_caps','Keyboard.set_shift','Keyboard.set_nums','Keyboard.set_autorep',
    'defKeyboard._break','defKeyboard._foreign','defKeyboard._bell_fd','defKeyboard._reset',
    'defKeyboard._caps','defKeyboard._shift','defKeyboard._nums','defKeyboard._autorep',
    'Terminal.iolen','Terminal.write',
    'Terminal.Write','Terminal.WriteLn','Terminal.WriteString','Terminal.erase_line',
    'Terminal.left','Terminal.right','Terminal.nop','Terminal.reset','Terminal.set_cursor',
    'Terminal.done','Terminal.error','Terminal.set_color','Terminal.set_back',
    'Terminal.set_underline','Terminal.set_blinking','Terminal.set_pos','Terminal.set_reverse','Terminal.state','StdIO.is_tty','StdIO.out',
    'regExpr.EXPR','regExpr.compile','regExpr.const','regExpr.match','regExpr.pos',
    'regExpr.len','regExpr.substitute','regExpr.dispose','regExpr.null','regExpr.done',
    'regExpr.error','regExpr.epos','strEditor.descriptor','strEditor.new','strEditor.dispose',
    'strEditor.set_prefix','strEditor.read_str','strEditor.edit_str','strEditor.empty','strEditor.show','strEditor.confirm',
    'Formats.format','Strings.append','Strings.insert','Strings.delete','Strings.sub_str',
    'Strings.sub_arr','Strings.replace','Strings.skip','Strings.search','Strings.scan','Strings.move',
    'Strings.iscan','Strings.rscan','Strings.copy','Strings.print','Strings.image','tskArgs.number','tskArgs.pack_words',
    'BIO.iolen','BIO.flush','BIO.cut','BIO.end','BIO.getch','BIO.putch',
    'BIO.fopen','BIO.is_dir','BIO.kind','BIO.null','BIO.splitpathname',
    'ASCII.NL','Keyboard.read','Keyboard.set_raw','StdIO.print','Terminal.print',
    'Terminal.perror','tskArgs.flag','tskArgs.string','tskArgs.words',
    'defErrors.no_entry','defErrors.busy','defErrors.too_large','BIO.FILE','BIO.close','BIO.create',
    'BIO.done','BIO.ename','BIO.eof','BIO.error','BIO.extend','BIO.get',
    'BIO.mount','BIO.open','BIO.pos','BIO.put','BIO.seek','BIO.unmount': Result := True;
  else
    Result := TFootprints.Supports(Name) or GraphicsImport(Name) or TExecute.Supports(Name) or TExTasks.Supports(Name) or (ScreenOp(Name)>=0) or (KeyboardCode(Name)>=0) or TTaskEnvironment.Supports(Name);
  end;
end;

procedure TTaskImports.Require(const Names: array of string);
var Name: string;
begin
  for Name in Names do
    if not SupportsTaskImport(Name,Self is TLoadImports) then
      raise EMxFault.Create('Unresolved import '+Name);
end;

function TTaskImports.FootprintCall(const Name: string; const A: array of ICell): ICell;
begin
  if Footprints=nil then Footprints:=TFootprints.Create(Task.Files);
  Result:=Footprints.Invoke(Name,A)
end;

function TTaskImports.Lookup(const Name: string): ICell;
var PathsValue: string;
begin
  if Name='Execute.etc' then begin
    if not Task.Env.Get('ETC',PathsValue) then PathsValue := '.';
    if (EtcHandle=0) or (Search[EtcHandle]=nil) or (PathsValue<>EtcPaths) then begin
      if EtcHandle<>0 then FreeAndNil(Search[EtcHandle]);
      EtcHandle := Length(Search);
      SetLength(Search,EtcHandle+1);
      Search[EtcHandle] := TExPaths.Create(Task.Files);
      Search[EtcHandle].OpenPaths(PathsValue);
      EtcPaths := PathsValue;
    end;
    Exit(Num(EtcHandle));
  end;
  if TExecute.Supports(Name) then begin
    if Executor=nil then Executor := TExecute.Create(Task);
    Exit(Executor.Lookup(Name));
  end;
  if TExTasks.Supports(Name) then
  begin
    if TaskAPI=nil then TaskAPI := TExTasks.Create(Task);
    Exit(TaskAPI.Lookup(Name));
  end;
  if Name='ModelPbl.Message' then begin
    if ModelReaction=nil then raise EMxFault.Create('no model handler');
    Exit(ModelReaction.V.Field('Message'))
  end;
  if TFootprints.Supports(Name) then Exit(FootprintCall(Name,[]));
  if GraphicsImport(Name) then Exit(GraphLookup(Name));
  if KeyboardCode(Name)>=0 then Exit(Character(KeyboardCode(Name)));
  case Name of
    'regExpr.done': Result := Bool(RegexOK);
    'regExpr.error': Result := Num(RegexError);
    'regExpr.epos': Result := Num(RegexPos);
    'strEditor.empty': Result := Num(5);
    'strEditor.show': Result := Num(6);
    'strEditor.confirm': Result := Num(4);
    'regExpr.null','Signals.null','Threads.null','Threads.invalid': Result := Num(0);
    'Threads.ready': Result := Num(1);
    'Threads.blocked': Result := Num(2);
    'Threads.suspended': Result := Num(3);
    'Threads.aborted': Result := Num(4);
    'osFiles.disk': Result := Builtin('BITSET',[Num(64)]);
    'osFiles.tty': Result := Builtin('BITSET',[Num(128)]);
    'osFiles.spec': Result := Builtin('BITSET',[Num(256)]);
    'osFiles.special': Result := Builtin('BITSET',[Num(448)]);
    'defRequest.NOP': Result := Num(rqNop);
    'defRequest.READ': Result := Num(rqRead);
    'defRequest.WRITE': Result := Num(rqWrite);
    'defRequest.GET_SPEC': Result := Num(rqGetSpec);
    'defRequest.SET_SPEC': Result := Num(rqSetSpec);
    'defRequest.READY': Result := Num(6);
    'osFiles.null','osFiles.a_eof': Result := Num(0);
    'osFiles.a_pro': Result := Num(1);
    'osFiles.a_ctime': Result := Num(2);
    'osFiles.a_wtime': Result := Num(3);
    'osFiles.a_links': Result := Num(4);
    'osFiles.a_mode': Result := Num(5);
    'osFiles.a_inode': Result := Num(6);
    'osFiles.nodelay': Result := Builtin('BITSET',[Num(8)]);
    'osFiles.nocash': Result := Builtin('BITSET',[Num(16)]);
    'osFiles.wait_wr': Result := Builtin('BITSET',[Num(32)]);
    'osFiles.fsys': Result := Builtin('BITSET',[Num(512)]);
    'osFiles.hidden': Result := Builtin('BITSET',[Num(1024)]);
    'Keyboard.state': Result := Builtin('ADR',[KeyState]);
    'Keyboard.done': Result := Bool(KeyOK);
    'Keyboard.error': Result := Num(KeyError);
    'defKeyboard._reset': Result := Num(1);
    'defKeyboard._break': Result := Num(4);
    'defKeyboard._foreign': Result := Num(5);
    'defKeyboard._bell_fd': Result := Num(6);
    'defKeyboard._nums': Result := Num(9);
    'defKeyboard._shift': Result := Num(10);
    'defKeyboard._caps': Result := Num(11);
    'defKeyboard._autorep': Result := Num(12);
    'defKeyboard._raw': Result := Num(8);
    'defKeyboard._bell': Result := Num(7);
    'defErrors.ok': Result := Num(K_ok);
    'defErrors.bad_parm': Result := Num(K_bad_parm);
    'BIO.is_sys': Result := Builtin('BITSET',[Num(32)]);
    'BIO.link_pro': Result := Builtin('BITSET',[Num($1000)]);
    'BIO.is_file': Result := Builtin('BITSET',[Num(1)]);
    'BIO.is_disk': Result := Builtin('BITSET',[Num(4)]);
    'BIO.a_links': Result := Num(0);
    'BIO.a_inode': Result := Num(1);
    'BIO.a_ctime': Result := Num(2);
    'BIO.a_wtime': Result := Num(3);
    'BIO.empty': Result := Num(0);
    'BIO.here': Result := Num(1);
    'BIO.s_none': Result := Num(0);
    'BIO.s_reverse': Result := Num(SortReverse);
    'BIO.s_name': Result := Num(SortName);
    'BIO.s_dirfwd': Result := Num(SortDirsFirst);
    'BIO.cmask': Result := Builtin('BITSET',[Num(CreationMask)]);
    'BIO.e_file': Result := Builtin('BITSET',[Num(0)]);
    'BIO.e_dir': Result := Builtin('BITSET',[Num(1)]);
    'BIO.e_esc': Result := Builtin('BITSET',[Num(4)]);
    'BIO.e_sys': Result := Builtin('BITSET',[Num(8)]);
    'fsWalk.done': Result := Bool(WalkError=K_ok);
    'fsWalk.error': Result := Num(WalkError);
    'fsWalk.pos': Result := Num(WalkPos);
    'Terminal.state': Result := Builtin('ADR',[Screen]);
    'Terminal.iolen': Result := Num(ScreenCount);
    'Terminal.done': Result := Bool(ScreenOK);
    'Terminal.error': Result := Num(ScreenError);
    'Time.sec': Result := Num(Ord(tuSec));
    'Time.milisec': Result := Num(Ord(tuMilisec));
    'Heap.done': Result := Bool(Heap.Done);
    'Heap.error': Result := Num(Heap.Error);
    'Heap.limit': Result := Num(Heap.Limit);
    'Heap.credit': Result := Num(Heap.Credit);
    'StdIO.in': Result := Scalar('stdin');
    'StdIO.done': Result := Bool(Std.Done);
    'StdIO.error': Result := Num(Std.Error);
    'StdIO.iolen': Result := Num(Std.IoLen);
    'StdIO.EOF': Result := Character(Ord(TStandardStreams.EndOfFile));
    'StdIO.out': Result := Scalar('stdout');
    'BIO.a_gid': Result := Num(4);
    'BIO.a_uid': Result := Num(5);
    'BIO.a_pro': Result := Num(6);
    'BIO.gro_search','BIO.gro_exec': Result := Builtin('BITSET',[Num($10)]);
    'BIO.gro_write': Result := Builtin('BITSET',[Num($20)]);
    'BIO.gro_read': Result := Builtin('BITSET',[Num($40)]);
    'BIO.oth_search','BIO.oth_exec': Result := Builtin('BITSET',[Num($100)]);
    'BIO.oth_write': Result := Builtin('BITSET',[Num($200)]);
    'BIO.oth_read': Result := Builtin('BITSET',[Num($400)]);
    'BIO.own_search','BIO.own_exec': Result := Builtin('BITSET',[Num(1)]);
    'BIO.own_write': Result := Builtin('BITSET',[Num(2)]);
    'BIO.own_read': Result := Builtin('BITSET',[Num(4)]);
    'BIO.run_priv': Result := Builtin('BITSET',[Num($4000)]);
    'BIO.run_uid': Result := Builtin('BITSET',[Num($8000)]);
    'BIO.is_tty': Result := Builtin('BITSET',[Num(8)]);
    'BIO.is_spec': Result := Builtin('BITSET',[Num(16)]);
    'BIO.e_hidden': Result := Builtin('BITSET',[Num(2)]);
    'defErrors.bad_name': Result := Num(K_bad_name);
    'defErrors.is_dir': Result := Num(K_is_dir);
    'defErrors.not_dir': Result := Num(K_not_dir);
    'defErrors.unsuitable': Result := Num(K_unsuitable);
    'BIO.cd': Result := Num(CurrentDirectory);
    'defErrors.bad_fsys': Result := Num(K_bad_fsys);
    'BIO.null': Result := Num(-1);
    'BIO.is_dir': Result := Builtin('BITSET',[Num(2)]);
    'ASCII.NL': Result := Character(30);
    'tskArgs.words': Result := Words;
    'defErrors.no_entry': Result := Num(K_no_entry);
    'defErrors.busy': Result := Num(K_busy);
    'defErrors.too_large': Result := Num(K_too_large);
    'BIO.iolen': Result := Num(BioCount);
    'BIO.done': Result := Bool(Error=K_ok);
    'BIO.error': Result := Num(Error);
    'BIO.ename': Result := TextValue(Path);
  else
    if TTaskEnvironment.Supports(Name) then Result := Environment.Lookup(Name)
    else if ScreenOp(Name)>=0 then Result := Num(ScreenOp(Name))
    else raise EMxFault.Create('Unknown value '+Name);
  end;
end;

function TTaskImports.NewValue(const Name: string): ICell;
const RequestNames: array[0..17] of string = ('op','drn','res','ofs','buf','pos','len','dmode','dsecs','ssc',
       'secsize','cyls','heads','minsec','maxsec','ressec','precomp','rate');
var FieldName: string;
begin
  case Name of
    'ModelPbl.Reaction': Exit(Scalar(Name));
    'Model.Object','Model.String': Exit(FootprintCall(Name,[]));
    'ip.range': begin
      Result := Scalar(Name);
      Result.V.AddField('from',Num(0));
      Result.V.AddField('to',Num(0));
      Exit;
    end;
    'CPD.STATUS': Exit(Windows.Cursor.Mouse.State.V.Clone);
    'CPD.STATE': Exit(Scalar(Name));
    'Screen.COLOR': Exit(NewColor);
    'Screen.PALETTE': Exit(Vector(0,NewColor));
    'BMG.BMD': Exit(NewMap);
    'BMG.BLOCK','pmWnd.BLOCK': Exit(BlockValue(Default(TBox)));
    'BMG.TOOL','pmWnd.TOOL': Exit(NewTool(0,0,0));
    'pmWM.WINDOW','pmWnd.PAINT','BMG.BITMAP','Fonts.FONT','pmWnd.WINDOW','regExpr.EXPR','strEditor.descriptor','Execute.ENV','Tasks.TASK','Threads.THREAD','Threads.Forkee','Signals.SIGNAL','Signals.MUTEX','osFiles.DOIO':
      Exit(Scalar(Name));
  end;
  if Name='defRequest.REQUEST' then
  begin
    Result := Scalar(Name);
    for FieldName in RequestNames do
      if FieldName='buf' then Result.V.AddField(FieldName,Scalar('ADDRESS'))
      else if FieldName='dmode' then Result.V.AddField(FieldName,Scalar('BITSET'))
      else Result.V.AddField(FieldName,Num(0));
    Exit;
  end;
  if Name='osFiles.FHANDLE' then
  begin
    Result := Scalar(Name);
    Result.V.AddField('fsys',Vector(8,Character(0)));
    Result.V.AddField('file',Vector(SizeOf(TFileKey),Character(0)));
    Result.V.Field('file').V.Kind := 'BINARY';
    Exit;
  end;
  if Name='Users.USER' then
  begin
    Result := Scalar(Name);
    Result.V.AddField('usr',Num(-1));
    Result.V.AddField('gro',Num(-1));
    Result.V.AddField('priv',Bool(False));
    Result.V.AddField('name',Vector(8,Character(0)));
    Result.V.AddField('pass',Vector(8,Character(0)));
    Result.V.AddField('done',Bool(False));
    Exit;
  end;
  if (Name='osFiles.FILE') or (Name='fsWalk.TREE') or (Name='BIO.PATHs') then Exit(Scalar(Name));
  if Name='FsPublic.FileName' then Exit(Vector(32,Character(0)));
  if (Name<>'FsPublic.File') and (Name<>'BIO.FILE') then raise EMxFault.Create('Unknown type '+Name);
  Result := Scalar(Name);
  Result.V.N := -1;
end;

function TTaskImports.FormatArgs(const A: array of ICell; Start: Integer; const Mode: string): string;
var Args: array of TVarRec;
    Text: array of RawByteString;
    I: Integer;
    X: TCell;
    PackedArgs: Boolean;
    Sink: TFormatSink;
    Buffer: TMxString;
    Pos: Integer;
begin
  PackedArgs := (High(A)=Start+1) and (A[High(A)].V.Kind='SEQ');
  if PackedArgs then
    SetLength(Args,A[High(A)].V.Count)
  else SetLength(Args,High(A)-Start);
  SetLength(Text,Length(Args));
  for I := 0 to High(Args) do
  begin
    if PackedArgs then X := A[Start+1].V.Item(I).V
    else X := A[I+Start+1].V;
    case X.Kind of
      'CHAR': begin Args[I].VType := vtChar; Args[I].VChar := AnsiChar(X.N) end;
      'ARRAY','STRING': begin
        Text[I] := X.AsText;
        Args[I].VType := vtAnsiString;
        Args[I].VAnsiString := Pointer(Text[I]);
      end;
    else
      Args[I].VType := vtInteger;
      Args[I].VInteger := X.N;
    end;
  end;
  Result := '';
  case Mode of
    'Formats.format': begin
      Sink.Param := A[0];
      Sink.Writer := A[1];
      ExFormats.Format(@Sink,@WriteFormatChunk,MxChars(A[Start].V.AsText),Args);
    end;
    'Strings.print','Strings.append','Strings.image': begin
      Buffer := CharBuffer(A[0]);
      Pos := 0;
      if Mode='Strings.image' then Pos := A[1].V.N
      else if Mode='Strings.append' then Pos := ExStrings.Len(Buffer);
      ExStrings.Image(Buffer,Pos,MxChars(A[Start].V.AsText),Args);
      StoreBuffer(A[0],Buffer);
      if Mode='Strings.image' then A[1].V.N := Pos;
    end;
  else Result := Render(MxChars(A[Start].V.AsText),Args) end;
end;

procedure TTaskImports.KeyboardRead(const Dest: ICell; Editing: Boolean);
var I: Integer;
begin
  I := ReadKey(Editing).V.N;
  if not StaticConsole and not Raw and (KeyState.V.Field('foreign').V.N<>0) then I := ForeignKey(I);
  KeyState.V.Field('buf').V.N := I;
  Dest.V.Put(Character(I));
  KeyOK := True;
end;

function TTaskImports.ReadKey(Editing: Boolean): ICell;
var Buf: array[0..0] of Byte;
    Old: TTerminalState;
    Change: Boolean;
    Seq: string;
    Code: Integer;
    Prefix: Byte;
  function ReadByte: Boolean;
  begin
    if Serial<>nil then Result := Serial.Get(Task.IO,Buf[0])
    else Result := Task.IO.Read(Buf)=1;
  end;
begin
  if PendingKeys<>'' then
  begin
    Result := Character(Ord(PendingKeys[1]));
    System.Delete(PendingKeys,1,1);
    Exit;
  end;
  Change := (SingleKey or Raw or Editing) and not Task.Background and TerminalHandle(StdInputHandle);
  if Change then BeginKeyInput(Old);
  try
    if not ReadByte then raise EMxHalt.Create('EOF');
    if not Raw and (KeyState.V.Field('breakon').V.N<>0) then Task.BreakKey(Buf[0]);
    if (ClockKeys or Editing) and (Buf[0]=10) then Buf[0] := 13;
    if (PatchKeys or Editing) and (Buf[0]=127) then Buf[0] := 8;
    Prefix := Buf[0];
    if ((ClockKeys or PatchKeys) and (Prefix=27)) or
       (not Raw and (Prefix in [0,27,$9b])) then
    begin
      Seq := '';
      while (Length(Seq)<8) and KeyReady(30) do
      begin
        if not ReadByte then Break;
        Seq := Seq+AnsiChar(Buf[0]);
        if Length(Seq)=1 then
        begin
          if Prefix<>27 then Break;
          if not ((Seq[1] in ['[','O']) or (Seq[1]='?')) then Break;
        end
        else if Buf[0] in [$40..$7E] then Break;
      end;
      Code := LegacyKey(Prefix,Seq);
      if (Code<0) and (Prefix=27) then Code := DecodeKey(Seq);
      if Code>=0 then Exit(Character(Code));
      PendingKeys := Seq;
      Buf[0] := Prefix;
    end;
    Result := Character(Buf[0]);
  finally
    if Change then EndKeyInput(Old);
  end;
end;

procedure TTaskImports.ConsoleOutput(const Data: RawByteString);
begin
  Task.IO.Write(StringReplace(DecodePath(Data),#30,#10,[rfReplaceAll]))
end;

function TTaskImports.AllocateSlot: Integer;
begin
  Result := 0;
  while (Result<Length(Handles)) and (Handles[Result]<>nil) do Inc(Result);
  if Result=Length(Handles) then
  begin
    SetLength(Handles,Result+1);
    SetLength(HandleIds,Result+1);
    SetLength(Dirs,Result+1);
    SetLength(Paths,Result+1);
  end;
end;

function TTaskImports.CurrentDirectory: Integer;
var I: Integer;
    Code: Cardinal;
begin
  if HandleIndex(CwdHandle)>=0 then Exit(CwdHandle);
  I := AllocateSlot;
  Handles[I] := TExBIO.Create(Task.Files);
  Code := Handles[I].OpenDirectory('.');
  if Code<>K_ok then
  begin
    FreeAndNil(Handles[I]);
    Error := Code;
    Exit(-1);
  end;
  Inc(NextHandle);
  CwdHandle := NextHandle;
  HandleIds[I] := CwdHandle;
  Dirs[I] := True;
  Paths[I] := Task.Files.Cwd;
  Result := CwdHandle;
end;

{ A copied FILE must not grant access to a later open in the same slot. }
function TTaskImports.HandleIndex(Id: Integer): Integer;
var I: Integer;
begin
  for I := 0 to High(Handles) do
    if (Handles[I]<>nil) and (HandleIds[I]=Id) then Exit(I);
  Result := -1;
end;

{ defRequest uses 32-bit words. Only the guest heap may back a sector buffer. }
function DeviceRequest(F: TExBIO; X: TCell): Cardinal;
var R: TXDRequest;
    Words: array[0..13] of LongInt absolute R;
    I,Size: Integer;
    Data: TBytes;
    Addr: TCell;
    Memory: IHeapBlock;
begin
  Result := K_bad_parm;
  if X.Count<3 then Exit;
  X.Item(2).V.N := LongInt(Result);
  FillChar(R,SizeOf(R),0);
  R.Op := X.Item(0).V.N;
  Size := 0;
  case R.Op of
    rqGetSpec,rqSetSpec: begin
      if X.Count<14 then Exit;
      if R.Op=rqSetSpec then
        for I := 3 to 13 do Words[I] := X.Item(I).V.N;
    end;
    rqRead,rqWrite: begin
      if X.Count<7 then Exit;
      R.Ofs := X.Item(3).V.N;
      R.Pos := X.Item(5).V.N;
      R.Len := X.Item(6).V.N;
      if (R.Len<0) or (R.Len>MaxFileBytes div xdSectorSize) then Exit;
      Size := R.Len*xdSectorSize;
      if Size>0 then
      begin
        Addr := X.Item(4).V;
        if not Addr.IsHeapAddress then Exit;
        Memory := Addr.HeapStorage;
        if (Addr.N<0) or (Int64(Addr.N)*4+Size>Int64(Memory.Block.Words)*4) then Exit;
        SetLength(Data,Size);
        if R.Op=rqWrite then Memory.Block.Transfer(Addr.N,Data,Size,False);
      end;
    end;
    rqSeek: begin
      if X.Count<4 then Exit;
      R.Ofs := X.Item(3).V.N;
    end;
  end;
  Result := F.DoIO(R,Data);
  X.Item(1).V.N := R.Drn;
  X.Item(2).V.N := LongInt(Result);
  if Result<>K_ok then Exit;
  if R.Op=rqGetSpec then
    for I := 3 to 13 do X.Item(I).V.N := Words[I];
  if (R.Op=rqRead) and (Size>0) then Memory.Block.Transfer(Addr.N,Data,Size,True);
end;

function TTaskImports.FileCall(const Name: string; const A: array of ICell): ICell;
var F: TExBIO;
    Buf: TBytes;
    EntryName: UTF8String;
    More,Reading,Creating: Boolean;
    ScalarValue: ICell;
    Bits: Cardinal;
    I,J,Size,Width,Index,Offset: Integer;
    S: string;
    X: TCell;


  function AtDirectory(Id: Integer; const Child: string): Boolean;
  var D: Integer;
  begin
    D := HandleIndex(Id);
    if D<0 then begin Error := K_bad_desc; Exit(False) end;
    if not Dirs[D] then begin Error := K_not_dir; Exit(False) end;
    if Child='' then begin Error := K_bad_name; Exit(False) end;
    if Child[1]='/' then Path := Child
    else Path := XDDirectoryPrefix(Paths[D])+Child;
    Result := True;
  end;

begin
  Result := nil;
  if Name='BIO.check_io' then begin CheckIO := A[0].V.Truth; Exit end;
  if (Name='BIO.open_paths') or (Name='BIO.get_paths') then
  begin
    { Monotone ids keep a stale copy from referring to a newer path list. }
    I := Length(Search);
    SetLength(Search,I+1);
    Search[I] := TExPaths.Create(Task.Files);
    Error := K_ok;
    if Name='BIO.get_paths' then Error := Search[I].GetPaths(Task.Env,A[1].V.AsText)
    else Search[I].OpenPaths(A[1].V.AsText);
    if Error=K_ok then A[0].V.N := I
    else begin FreeAndNil(Search[I]); A[0].V.N := 0 end;
    Exit;
  end;
  if (Name='BIO.close_paths') or (Name='BIO.lookup') then
  begin
    I := A[0].V.N;
    if (I<0) or (I>=Length(Search)) or (Search[I]=nil) then begin Error := K_bad_desc; Exit end;
    if Name='BIO.close_paths' then
    begin
      if I>1 then FreeAndNil(Search[I]);
      A[0].V.N := 0;
      Error := K_ok;
      Exit;
    end;
    Index := AllocateSlot;
    F := TExBIO.Create(Task.Files);
    Handles[Index] := F;
    Error := Search[I].Lookup(F,A[2].V.AsText,A[3].V.AsText,Paths[Index]);
    if Error<>K_ok then begin FreeAndNil(Handles[Index]); A[1].V.N := -1; Exit end;
    Dirs[Index] := F.IsDirectory;
    Inc(NextHandle);
    HandleIds[Index] := NextHandle;
    A[1].V.N := NextHandle;
    Exit;
  end;
  if Name='BIO.lock' then
  begin
    I := HandleIndex(A[1].V.N);
    if I<0 then Error := K_bad_desc else Error := Handles[I].Lock(Task.Kernel,A[0].V.N);
    Exit;
  end;
  if Name='BIO.dup' then
  begin
    I := HandleIndex(A[1].V.N);
    if I<0 then begin Error := K_bad_desc; Exit end;
    Index := AllocateSlot;
    Error := Handles[I].Dup(Handles[Index]);
    if Error<>K_ok then Exit;
    Dirs[Index] := Dirs[I];
    Paths[Index] := Paths[I];
    Inc(NextHandle);
    HandleIds[Index] := NextHandle;
    A[0].V.N := NextHandle;
    Exit;
  end;
  if Name='BIO.equal' then
  begin
    I := HandleIndex(A[0].V.N);
    J := HandleIndex(A[1].V.N);
    Error := K_ok;
    if (I<0) or (J<0) then Error := K_bad_desc;
    Result := Bool((Error=K_ok) and Handles[I].Equal(Handles[J]));
    Exit;
  end;
  if Name='BIO.chcmask' then
  begin
    CreationMask := Cardinal(A[0].V.N) and $CFFF;
    if not SuperUser(Task.Files.User) then CreationMask := CreationMask and $FFF;
    Error := K_ok;
    Exit;
  end;
  if (Name='BIO.mkdir') or (Name='BIO.unlink') then
  begin
    Path := A[0].V.AsText;
    if Name='BIO.mkdir' then Error := Task.Files.MakeDir(Path,A[1].V.Truth,CreationMask)
    else Error := Task.Files.Change(ckRemove,Path,'');
    Exit;
  end;
  if (Name='BIO.fmkdir') or (Name='BIO.fmknode') or (Name='BIO.fmount') or
     (Name='BIO.funmount') or ((Name='BIO.funlink') and (A[0].V.N<>-3)) then
  begin
    if not AtDirectory(A[0].V.N,A[1].V.AsText) then Exit;
    case Name of
      'BIO.fmkdir': Error := Task.Files.MakeDir(Path,A[2].V.Truth,CreationMask);
      'BIO.fmknode': Error := Task.Files.MakeNode(Path,EncodePath(A[2].V.AsText),CreationMask);
      'BIO.funlink': Error := Task.Files.Change(ckRemove,Path,'');
      'BIO.funmount': Error := Task.Files.Unmount(Path);
      'BIO.fmount': begin
        if (A[3].V.AsText<>'') or (A[4].V.AsText<>'EXC') then Error := K_bad_fsys
        else
        begin
          Error := Task.Files.Mount(Path,A[2].V.AsText,A[5].V.Truth,S);
          if Error=K_ok then A[4].V.Put(TextValue(S));
        end;
      end;
    end;
    Exit;
  end;
  if (Name='BIO.link') or ((Name='BIO.flink') and (A[1].V.N<>-2)) then
  begin
    J := Ord(Name='BIO.flink');
    I := HandleIndex(A[J].V.N);
    if I<0 then begin Error := K_bad_desc; Exit end;
    if J=0 then Path := A[1].V.AsText
    else if not AtDirectory(A[0].V.N,A[2].V.AsText) then Exit;
    Error := Handles[I].Link(Path,Pos('h',A[J+2].V.AsText)>0);
    Exit;
  end;
  if Name='BIO.mknode' then
  begin
    Error := Task.Files.MakeNode(A[0].V.AsText,EncodePath(A[1].V.AsText),CreationMask);
    Exit;
  end;
  if Name='BIO.chroot' then begin Error := K_inv_op; Exit end;
  if Name='BIO.chdir' then
  begin
    I := HandleIndex(CwdHandle);
    if (I>=0) and Handles[I].Walking then begin Error := K_busy; Exit end;
    Error := Task.Files.ChDir(A[0].V.AsText);
    if (Error=K_ok) and (I>=0) then FreeAndNil(Handles[I]);
    Exit;
  end;
  if Name='BIO.fstype' then
  begin
    if HandleIndex(A[0].V.N)<0 then Error := K_bad_desc
    else
    begin
      A[1].V.N := 1;
      A[2].V.N := 4096;
      Error := K_ok;
    end;
    Exit;
  end;
  if Formatting and (Name='BIO.open') then
  begin
    FormatTarget := A[1].V.AsText;
    Error := Task.Files.FormatDevice(FormatTarget,'',0,False);
    if Error=K_ok then A[0].V.N := -5 else A[0].V.N := -1;
    Exit;
  end;
  if Name='BIO.mkfs' then
  begin
    if not Formatting or (A[0].V.N<>-5) then Error := K_bad_desc
    else if A[1].V.N<>1 then Error := K_bad_fsys
    else if A[4].V.Count<>0 then Error := K_bad_parm
    else Error := Task.Files.FormatDevice(FormatTarget,A[3].V.AsText,ExTime.Time(Task.Kernel),True);
    Exit;
  end;
  if (Name='BIO.fopen') and (A[0].V.N=-1) and (A[2].V.AsText='/') and (A[3].V.AsText='') then
  begin
    Error := Task.Files.Stat('/',Metadata);
    if Error=K_ok then A[1].V.N := -2 else A[1].V.N := -1;
    Exit;
  end;
  if (Name='BIO.funlink') or ((Name='BIO.fopen') and (A[0].V.N=-3)) then
  begin
    { Use the full name returned by this walk. Never unlink a truncated
      prefix if an XD name exceeds the caller's fixed CHAR buffer. }
    S := A[1+Ord(Name='BIO.fopen')].V.AsText;
    if (A[0].V.N<>-3) or (CurrentPath='') or (S='') or (S='.') or (S='..') or
       (Pos('/',S)<>0) or (DecodePath(JoinPath(Tree.Path,EncodePath(S)))<>CurrentPath) then
    begin Error := K_bad_name; Exit end;
    Path := CurrentPath;
    if Name='BIO.funlink' then
    begin
      { mv.m unlinks first, then relinks, with rollback on failure.
        Keep the original name until the atomic XD rename commits. }
      if Moving then begin MovePending := True; Error := K_ok end
      else Error := Task.Files.Change(ckRemove,Path,'');
    end
    else if A[3].V.AsText<>'' then Error := K_bad_parm
    else
    begin
      Error := Task.Files.Stat(Path,Metadata);
      if Error=K_ok then A[1].V.N := -2 else A[1].V.N := -1;
    end;
    Exit;
  end;
  if (Name='BIO.flink') or (Name='BIO.fmvdir') then
  begin
    J := Ord(Name='BIO.fmvdir');
    if (J=0) and (A[1].V.N<>-2) then begin Error := K_bad_desc; Exit end;
    if (J=0) and Moving and (A[0].V.N=-3) then
    begin
      { The original rollback request follows a failed atomic rename. }
      Error := K_ok;
      Exit;
    end;
    I := HandleIndex(A[J].V.N);
    if (I<0) or not Dirs[I] then begin Error := K_not_dir; Exit end;
    S := A[2+J].V.AsText;
    if (S='') or (S='.') or (S='..') or (Pos('/',S)>0) then begin Error := K_bad_name; Exit end;
    Path := XDDirectoryPrefix(Paths[I])+S;
    if J=1 then
    begin
      if (A[0].V.N<>-3) or (Metadata.Kind<>nkDirectory) or
         (DecodePath(JoinPath(Tree.Path,EncodePath(A[2].V.AsText)))<>CurrentPath) then Error := K_bad_desc
      else Error := Task.Files.Change(ckRename,CurrentPath,Path,Metadata.Hidden);
    end
    else if Moving then
    begin
      if not MovePending then Error := K_bad_desc
      else Error := Task.Files.Change(ckRename,CurrentPath,Path,A[3].V.AsText='h');
      MovePending := False;
    end
    else Error := Task.Files.Change(ckLink,CurrentPath,Path,A[3].V.AsText='h');
    Exit;
  end;
  if Name='BIO.mount' then
  begin
    if (A[2].V.AsText<>'') or (A[3].V.AsText<>'EXC') then Error := K_bad_fsys
    else
    begin
      Error := Task.Files.Mount(A[0].V.AsText,A[1].V.AsText,A[4].V.Truth,S);
      if Error=K_ok then A[3].V.Put(TextValue(S));
    end;
    Exit;
  end;
  if Name='BIO.unmount' then
  begin
    Error := Task.Files.Unmount(A[0].V.AsText);
    Exit;
  end;
  if Name='BIO.splitpathname' then
  begin
    S := A[0].V.AsText;
    A[1].V.Put(TextValue(ExtractFileName(S)));
    A[0].V.Put(TextValue(ExtractFileDir(S)));
    Error := K_ok;
    Exit;
  end;
  Creating := (Name='BIO.create') or (Name='BIO.fcreate');
  if Creating or (Name='BIO.open') or (Name='BIO.fopen') then
  begin
    J := Ord((Name='BIO.fopen') or (Name='BIO.fcreate'));
    if J=0 then Path := A[1].V.AsText
    else if not AtDirectory(A[0].V.N,A[2].V.AsText) then Exit;
    if not Creating and (J=1) and (A[3].V.AsText='') and
       (Task.Files.RawDeviceKey(Path)=nil) then
    begin
      Error := Task.Files.Stat(Path,Destination);
      if Error=K_ok then A[1].V.N := -6 else A[1].V.N := -1;
      Exit;
    end;
    { find uses one short-lived attribute-only handle, even for directories. }
    if (Name='BIO.open') and (A[2].V.AsText='') then
    begin
      Error := Task.Files.Stat(Path,Metadata);
      if Error=K_ok then A[0].V.N := -2 else A[0].V.N := -1;
      Exit;
    end;
    Index := AllocateSlot;
    Dirs[Index] := False;
    F := TExBIO.Create(Task.Files);
    Handles[Index] := F;
    Paths[Index] := Path;
    if Creating and Assigned(CreateOutput) and (A[J+2].V.AsText='w') then
      Error := CreateOutput(F,Path)
    else if not Creating and (Path='/dev/tty0') and (A[J+2].V.AsText='w') then
      Error:=F.AttachOutput(@ConsoleOutput)
    else if not Creating and (A[J+2].V.AsText='rx') then
    begin
      Error := F.OpenDirectory(Path);
      Dirs[Index] := Error=K_ok;
    end
    else if not Creating and (A[J+2].V.AsText='') and (J=1) then
      Error:=F.OpenDevice(Path,'r')
    else Error := F.Open(Path,A[J+2].V.AsText,Creating,CreationMask);
    { BIO callers such as fsdb retry in read mode on denied modify access. }
    if not Creating and (Error=K_write_pro) and (A[J+2].V.AsText='mc') and
       (Task.Files.RawDeviceKey(Path)<>nil) then Error:=K_sec_vio;
    if Creating and (Error=K_ok) and (A[J+3].V.N>0) then Error := F.Extend(A[J+3].V.N);
    if (Error=K_is_dir) and ((A[J+2].V.AsText='m') or (A[J+2].V.AsText='r')) then
    begin
      Error := F.OpenDirectory(Path);
      Dirs[Index] := Error=K_ok;
    end;
    if Error=K_ok then Paths[Index] := F.FileName;
    if Error=K_ok then
    begin
      Inc(NextHandle);
      HandleIds[Index] := NextHandle;
      A[J].V.N := NextHandle;
    end
    else begin FreeAndNil(Handles[Index]); A[J].V.N := -1 end;
    Exit;
  end;
  Index := A[0].V.N;
  if Index=-6 then
  begin
    Error := K_ok;
    if Name='BIO.close' then A[0].V.N := -1
    else if Name='BIO.kind' then Result := Builtin('BITSET',[Num(1+Ord(Destination.Kind=nkDirectory))])
    else Error := K_bad_parm;
    Exit;
  end;
  if Index=-2 then
  begin
    Error := K_ok;
    if (Name='BIO.purge') or (Name='BIO.close') then A[0].V.N := -1
    else if Name='BIO.kind' then Result := Builtin('BITSET',[Num(1+Ord(Metadata.Kind=nkDirectory))])
    else if Name='BIO.chaccess' then Error := Task.Files.Protect(Metadata,Cardinal(A[1].V.N),False)
    else if Name='BIO.chowner' then Error := Task.Files.Protect(Metadata,PackUser(A[1].V.N,A[2].V.N,False),True)
    else if Name='BIO.eof' then Result := Num(Metadata.Size)
    else if Name='BIO.get_attr' then
    begin
      Error := BioAttribute(Metadata,A[1].V.N,Bits);
      A[2].V.N := Bits;
    end
    else if (Name='BIO.set_attr') and (A[1].V.N in [2,3]) then
      Error := Task.Files.SetTime(Metadata,A[1].V.N=2,Cardinal(A[2].V.N))
    else Error := K_bad_parm;
    Exit;
  end;
  if (Index=-1) and (Name='BIO.kind') then begin
    Error:=K_bad_desc; Exit(Builtin('BITSET',[Num(0)]))
  end;
  if (Index=-1) and (Name='BIO.close') then begin Error:=K_ok; Exit end;
  Index := HandleIndex(Index);
  if Index<0 then raise EMxFault.Create(Name+' invalid BIO handle '+IntToStr(A[0].V.N));
  F := Handles[Index];
  Error := K_ok;
  case Name of
    'BIO.kind': Result := Builtin('BITSET',[Num(F.Kind)]);
    'BIO.chmode': Error := F.ChangeMode(A[1].V.AsText);
    'BIO.buffers': Error := F.Buffers(A[1].V.N,A[2].V.N);
    'BIO.doio': Error := DeviceRequest(F,A[1].V);
    'BIO.get_attr': begin
      Error := F.GetAttr(A[1].V.N,Bits);
      if Error=K_ok then A[2].V.N := Bits;
    end;
    'BIO.set_attr': Error := F.SetAttr(A[1].V.N,Cardinal(A[2].V.N));
    'BIO.purge': begin
      FreeAndNil(Handles[Index]);
      Dirs[Index] := False;
      A[0].V.N := -1;
      Error := K_ok;
    end;
    'BIO.is_hidd': Result := Bool(F.Hidden);
    'BIO.chaccess': Error := F.Protect(Cardinal(A[1].V.N),False);
    'BIO.chowner': Error := F.Protect(PackUser(A[1].V.N,A[2].V.N,False),True);
    'BIO.fname': begin
      A[1].V.Put(TextValue(Paths[Index]));
      Error := K_ok;
    end;
    'BIO.access': begin
      Error := F.GetAttr(6,Bits);
      if Error<>K_ok then Bits := 7;
      Result := Builtin('BITSET',[Num(Bits)]);
    end;
    'BIO.owner': begin
      Error := F.GetAttr(5,Bits);
      if Error=K_ok then
      begin
        A[1].V.N := Bits;
        Error := F.GetAttr(4,Bits);
        if Error=K_ok then A[2].V.N := Bits;
      end;
    end;
    'BIO.du': begin
      Error := F.DiskUsage(I,J);
      if Error=K_ok then begin A[1].V.N := I; A[2].V.N := J end;
    end;
    'BIO.print': begin
      S := FormatArgs(A,1);
      SetLength(Buf,Length(S));
      if S<>'' then System.Move(S[1],Buf[0],Length(S));
      Error := F.Write(Buf,Length(Buf));
      BioCount := F.IoLen;
    end;
    'BIO.getstr','BIO.putstr': begin
      X := A[1].V;
      Offset := A[2].V.N;
      if (Name='BIO.putstr') and (X.Kind='CHAR') then
      begin
        SetLength(Buf,1);
        Buf[0] := X.N;
      end
      else
      begin
        SetLength(Buf,X.Count);
        for I := 0 to High(Buf) do Buf[I] := X.Item(I).V.N;
      end;
      if Name='BIO.getstr' then
      begin
        Error := F.GetStr(Buf,Offset);
        if Offset>=0 then
          for I := Offset to High(Buf) do X.Item(I).V.N := Buf[I];
      end
      else Error := F.PutStr(Buf,Offset);
      BioCount := F.IoLen;
    end;
    'BIO.dir_walk': Error := F.DirWalk(A[1].V.N);
    'BIO.restart_walk': Error := F.RestartWalk;
    'BIO.end_walk': Error := F.EndWalk;
    'BIO.get_entry': begin
      Error := F.GetEntry(EntryName,Bits,More);
      Result := Bool(More);
      if More then
      begin
        A[1].V.Put(TextValue(EntryName));
        A[2].V.N := Bits;
      end;
    end;
    'BIO.unlock': Error := F.Unlock(Task.Kernel);
    'BIO.seek': Error := F.Seek(A[1].V.N,A[2].V.N);
    'BIO.eof': Result := Num(F.Eof);
    'BIO.pos': Result := Num(F.Position);
    'BIO.close': begin
      Error := F.Close;
      Dirs[Index] := False;
      FreeAndNil(Handles[Index]);
      A[0].V.N := -1;
    end;
    'BIO.flush': Error := F.Flush;
    'BIO.cut': Error := F.Cut(A[1].V.N);
    'BIO.end': Error := F.SetEnd(A[1].V.N);
    'BIO.getch','BIO.putch': begin
      SetLength(Buf,1);
      if Name='BIO.getch' then
      begin
        Error := F.Read(Buf,1);
        if F.IoLen=1 then A[1].V.N := Buf[0];
      end
      else
      begin
        Buf[0] := Byte(A[1].V.N);
        Error := F.Write(Buf,1);
      end;
      BioCount := F.IoLen;
    end;
    'BIO.extend': Error := F.Extend(A[1].V.N);
    'BIO.read','BIO.write','BIO.fread','BIO.fwrite': begin
      Offset := 0;
      Size := A[2].V.N;
      if (Name='BIO.fread') or (Name='BIO.fwrite') then
      begin
        Offset := Size;
        Size := A[3].V.N;
      end;
      BioCount := 0;
      if Offset<0 then begin Error := K_bad_parm; Exit end;
      if Size<=0 then begin Error := K_ok; Exit end;
      Reading := (Name='BIO.read') or (Name='BIO.fread');
      X := A[1].V;
      if not X.AddressRange(Offset,Size) then
      begin
        if X.IsHeapAddress then raise EMxFault.Create('Invalid heap transfer length');
        ScalarValue := X.Deref;
        if (Int64(Offset)+Size>4) or not ((ScalarValue.V.Kind='INTEGER') or
            (ScalarValue.V.Kind='WORD') or (ScalarValue.V.Kind='CARDINAL') or
            (not Reading and (ScalarValue.V.Kind='BIO.FILE'))) then
          raise EMxFault.Create('Expected one scalar word');
        SetLength(Buf,Size);
        Bits := Cardinal(ScalarValue.V.N);
        if Reading then
        begin
          Error := F.Read(Buf,Size);
          for I := 0 to F.IoLen-1 do
          begin
            J := (Offset+I)*8;
            Bits := (Bits and not (Cardinal(255) shl J)) or (Cardinal(Buf[I]) shl J);
          end;
          ScalarValue.V.N := LongInt(Bits);
        end
        else
        begin
          for I := 0 to Size-1 do Buf[I] := (Bits shr ((Offset+I)*8)) and 255;
          Error := F.Write(Buf,Size);
        end;
      end
      else
      begin
        SetLength(Buf,Size);
        if Reading then
        begin
          Error := F.Read(Buf,Size);
          X.TransferBytes(Offset,Buf,F.IoLen,True);
        end
        else
        begin
          X.TransferBytes(Offset,Buf,Size,False);
          Error := F.Write(Buf,Size);
        end;
      end;
      BioCount := F.IoLen;
    end;
    'BIO.get','BIO.put': begin
      Size := A[2].V.N;
      X := A[1].V;
      if (Size<0) or (Size>X.Bytes) then raise EMxFault.Create('Invalid transfer length');
      if Size=0 then begin BioCount := 0; Error := K_ok; Exit end;
      Width := X.Item(0).V.Bytes;
      SetLength(Buf,Size);
      if Name='BIO.get' then
      begin
        Error := F.Read(Buf,Size);
        for I := 0 to F.IoLen-1 do
        begin
          J := I div Width;
          if I mod Width=0 then X.Item(J).V.N := 0;
          X.Item(J).V.N := X.Item(J).V.N or (LongInt(Buf[I]) shl (8*(I mod Width)));
        end;
      end
      else
      begin
        for I := 0 to Size-1 do
          Buf[I] := (X.Item(I div Width).V.N shr (8*(I mod Width))) and 255;
        Error := F.Write(Buf,Size);
      end;
      BioCount := F.IoLen;
    end;
  else raise EMxFault.Create('Unknown BIO call '+Name);
  end;
end;

{$I exlegacybio.inc}
{$ifdef EX_RPI_PORTS}{$I exprogramports.inc}{$endif}
{$I exprogramdevices.inc}
{$I exprogramfiles.inc}
{$I exprogramwalk.inc}
{$I exprogramload.inc}

function TTaskImports.Call(const Name: string; const Args: array of ICell): ICell;
var S: string;
    I,P,Used: Integer;
    X: TCell;
    Memory: IHeapBlock;
    Ch: AnsiChar;
    Line: array of AnsiChar;
    WordValue: Cardinal;
    Buffer,Source: TMxString;
    RealValue: Single;
    U: TUserRecord;
    Done: Boolean;
begin
  case Name of
    'BIO.CD','BIO.OpenOnDir','BIO.Create','BIO.Close','BIO.GetEof','BIO.SetEof',
    'BIO.Link','BIO.bRead','BIO.bWrite','BIO.checkHALT': Exit(LegacyBIO(Name,Args));
    'Strings.Str1': begin Args[0].V.Put(Args[1]); Exit(nil) end;
    'StdIO.Show': begin Std.WriteString(Args[0].V.AsText); Std.WriteLn; Exit(nil) end;
    'Plotter.reset','Plotter.origin','Plotter.line','Plotter.circ': begin
      if Plotter=nil then Plotter:=TSVGPlotter.Create;
      Plotter.Draw(Name,Args);
      Exit(nil)
    end;
    'InOut.WriteString': Exit(Call('StdIO.print',[TextValue('%-*s'),Args[1],Args[0]]));
    'InOut.WriteInt': Exit(Call('StdIO.print',[TextValue('%*d'),Args[1],Args[0]]));
    'InOut.WriteLn': Exit(Call('StdIO.WriteLn',[]));
    'Image.image0': begin Args[0].V.Put(Args[1]); Exit(nil) end;
    'Image.GetNum': begin
      S:=Args[0].V.AsText;
      if not TryStrToInt(Trim(S),I) then raise EMxFault.Create('invalid coordinate');
      Args[1].V.N:=I;
      Exit(Num(Length(S)))
    end;
    'ModelPbl.Exception?': begin
      ModelReaction:=Args[0];
      ModelReaction.V.AddField('Message',Vector(512,Character(0)));
      Exit(Bool(False))
    end;
    'Terminal.Read': Exit(ReadKey(ModelReaction<>nil));
    'Edit.ReadString': begin
      if ModelReaction<>nil then begin
        ConsoleOutput(Args[0].V.AsText);
        { Model names are KOI8-R. Reserve room for UTF-8 input and LF. }
        SetLength(Line,4*Args[1].V.Count+1);
        Std.ReadString(Line);
        if not Std.Done then Check(Std.Error,'Edit.ReadString');
        if Std.IoLen=0 then Check(K_no_data,'Edit.ReadString');
        if Std.IoLen>=Length(Line) then Check(K_bad_name,'Edit.ReadString');
        S:=EncodePath(PAnsiChar(@Line[0]));
        if Length(S)>=Args[1].V.Count then Check(K_bad_name,'Edit.ReadString');
        Args[1].V.Put(TextValue(S));
        Exit(nil)
      end;
      Task.IO.Write(Args[0].V.AsText);
      Call('StdIO.ReadString',[Args[1]]);
      if not Std.Done then Check(Std.Error,'Edit.ReadString');
      if Std.IoLen=0 then Check(K_no_data,'Edit.ReadString');
      if Std.IoLen>=Args[1].V.Count then Check(K_bad_name,'Edit.ReadString');
      Exit(nil)
    end;
  end;
  if TFootprints.Supports(Name) then Exit(FootprintCall(Name,Args));
  if GraphicsImport(Name) then Exit(GraphCall(Name,Args));
  if TExecute.Supports(Name) then begin
    if Executor=nil then Executor := TExecute.Create(Task);
    Executor.Call(Name,Args);
    Exit(nil);
  end;
  if System.Copy(Name,1,6)='Tasks.' then
  begin
    if TaskAPI=nil then TaskAPI := TExTasks.Create(Task);
    if (ThreadGroup=nil) and (Name='Tasks.get_signal') then ThreadGroup := TExThreads.Create(Task.Kernel);
    TaskAPI.Call(ThreadGroup,Name,Args);
    Exit(nil);
  end;
  if (System.Copy(Name,1,8)='Threads.') or (System.Copy(Name,1,8)='Signals.') then
  begin
    if ThreadGroup=nil then ThreadGroup := TExThreads.Create(Task.Kernel);
    Exit(ThreadGroup.Call(Name,Args));
  end;
  if System.Copy(Name,1,8)='osFiles.' then Exit(OSFileCall(Name,Args));
  Result := nil;
  case Name of
    'Users.find','Users.get_user','Users.get_group': begin
      X := Args[0].V;
      U := Default(TUserRecord);
      U.Uid := X.Field('usr').V.N;
      U.Gid := X.Field('gro').V.N;
      U.Name := X.Field('name').V.AsText;
      try
        case Name of
          'Users.find': Accounts.FindUser(U);
          'Users.get_user': Accounts.GetUser(Task.Files.User,U);
          'Users.get_group': Accounts.GetGroup(U);
        end;
      except
        on ECommandError do U.Done := False;
      end;
      X.Field('done').V.Put(Bool(U.Done));
      X.Field('usr').V.N := U.Uid;
      X.Field('gro').V.N := U.Gid;
      X.Field('name').V.Put(TextValue(U.Name));
      X.Field('priv').V.Put(Bool(U.Privileged));
      X.Field('pass').V.Put(TextValue(U.Password));
    end;
    'fsWalk.restart_dir','fsWalk.restart_walk','fsWalk.fname','fsWalk.fmode','fsWalk.dname',
    'fsWalk.substitute','fsWalk.dir','fsWalk.dpath','fsWalk.walk','fsWalk.next_dir','fsWalk.next_entry','fsWalk.fpath','fsWalk.dispose':
      Result := WalkCall(Name,Args);
    'tskArgs.dispose','tskArgs.scan_string','tskArgs.del_word': begin
      case Name of
        'tskArgs.dispose': Arguments.Dispose;
        'tskArgs.del_word': Arguments.DelWord(Args[0].V.N);
        'tskArgs.scan_string': Arguments.ScanString(Args[0].V.AsText,Args[1].V.Truth,
          Args[2].V.Truth,Args[3].V.Truth,Args[4].V.AsText,Args[5].V.AsText);
      end;
      UpdateWords;
    end;
    'Shell.get_echo': begin
      Task.Env.Get('ECHO',S);
      Args[0].V.Put(TextValue(S));
    end;
    'Shell.system': RunTemplate(Task,CurrentPath,Args[0].V.AsText);
    'Keyboard.bell','Keyboard.set_raw','Keyboard.set_break','Keyboard.set_foreign',
    'Keyboard.set_bell','Keyboard.set_caps','Keyboard.set_shift','Keyboard.set_nums',
    'Keyboard.set_autorep','Keyboard.reset':
      Result := ExPartsKeyboard.Invoke(System.Copy(Name,10,MaxInt),Self,Args);
    'Keyboard.nop': KeyOK := True;
    'Keyboard.ioctl': begin
      KeyOK := True;
      I := Args[0].V.N;
      P := -1;
      if High(Args)>=1 then P := Args[1].V.N;
      case I of
        1: begin
          for Used := Low(KeyFields) to High(KeyFields) do
            if Used<>4 then KeyState.V.Field(KeyFields[Used]).V.N := KeyDefaults[Used];
          Raw := False;
        end;
        7: begin
          if P<=0 then P := 1;
          if P>MaxFileBytes then raise EMxFault.Create('Invalid bell count');
          Task.IO.Write(StringOfChar(#7,P));
        end;
      else
        Used := KeySetting(I,P);
        if Used<0 then begin KeyOK := False; KeyError := K_inv_op end
        else begin
          KeyState.V.Field(KeyFields[Used]).V.N := P;
          if I=8 then Raw := P<>0;
        end;
      end;
    end;
    'Strings.len': Result := ExPartsStrings.Invoke('len',Self,Args);
    'Heap.set_limit': begin
      I := Args[0].V.N;
      if (I<0) or (I>MaxFileBytes div 4) then I := MaxFileBytes div 4;
      Heap.SetLimit(I);
    end;
    'Heap.set_credit': Heap.SetCredit(Args[0].V.N);
    'Heap.statistics': begin
      Heap.Statistics(I,P,Used);
      Args[0].V.N := I;
      Args[1].V.N := P;
      Args[2].V.N := Used;
    end;
    'Heap.allocate','Heap.ALLOCATE': begin
      if Name='Heap.ALLOCATE' then Heap.Allocate(Memory,Args[1].V.N)
      else Heap.TryAllocate(Memory,Args[1].V.N);
      Args[0].V.Put(HeapAddress(Memory));
    end;
    'Heap.deallocate','Heap.DEALLOCATE','Heap.reallocate','Heap.REALLOCATE': begin
      if Args[0].V.N<>0 then raise EMxFault.Create('Heap: expected block base');
      if Binary('#',Args[0],Scalar('ADDRESS')).V.Truth then Memory := Args[0].V.HeapStorage;
      I := Args[1].V.N;
      case Name of
        'Heap.deallocate': Heap.TryDeallocate(Memory,I);
        'Heap.DEALLOCATE': Heap.Deallocate(Memory,I);
        'Heap.reallocate': Heap.TryReallocate(Memory,I,Args[2].V.N,Args[3].V.N);
        'Heap.REALLOCATE': Heap.Reallocate(Memory,I,Args[2].V.N,Args[3].V.N);
      end;
      if Heap.Done then
      begin
        if (Memory=nil) or Binary('=',Args[0],Scalar('ADDRESS')).V.Truth then
          Args[0].V.Put(HeapAddress(Memory));
        if Length(Args)=4 then Args[1].V.N := I;
      end;
    end;
    'lowLevel._zero': Args[0].V.HeapStorage.Block.Clear(Args[0].V.N,Args[1].V.N);
    'ip.sethost': begin
      { ip.m rejects class D/E before checking for an existing host.
        An explicit flag keeps address zero distinct from unconfigured. }
      if (Cardinal(Args[0].V.N) shr 29)=7 then Exit(Num(K_bad_parm));
      if Task.Slot('ip.config',0)^.IntValue<>0 then Exit(Num(K_duplicate));
      Task.Slot('ip.config',1)^.IntValue := Args[0].V.N;
      Task.Slot('ip.config',0)^.IntValue := 1;
      Result := Num(K_ok);
    end;
    'ip.definedriver': begin
      if Task.Slot('ip.config',0)^.IntValue=0 then Exit(Num(K_undef));
      if (Args[0].V.AsText='') or (Args[1].V.Count=0) then Exit(Num(K_bad_parm));
      { No ARCnet device is registered in the host shell. netdrv.open
        must fail without installing a route. }
      Result := Num(K_no_entry);
    end;
    'tskArgs.number': Result := ExPartsTskArgs.Invoke('number',Self,Args);
    'Strings.rscan': begin
      P := Args[2].V.N;
      ExStrings.RScan(RealValue,MxChars(Args[1].V.AsText),P,Done);
      if Done then begin
        System.Move(RealValue,WordValue,SizeOf(WordValue));
        Args[0].V.N := LongInt(WordValue);
      end;
      Args[2].V.N := P;
      Args[3].V.N := Ord(Done);
    end;
    'Strings.iscan': begin
      WordValue := Cardinal(Args[0].V.N);
      P := Args[2].V.N;
      ExStrings.IScan(WordValue,MxChars(Args[1].V.AsText),P,Done);
      Args[0].V.N := LongInt(WordValue);
      Args[2].V.N := P;
      Args[3].V.N := Ord(Done);
    end;
    'tskArgs.pack_words': begin
      Arguments.PackWords(Args[0].V.N,Args[1].V.N);
      UpdateWords;
    end;
    'Time.day','Time.delay','Time.pack','Time.scan_date','Time.set_time',
    'Time.sys_time','Time.time','Time.unpack': Result := ClockCall(Name,Args);
    'Keyboard.ready': begin
      KeyOK := True;
      if PendingKeys<>'' then Result := Num(Length(PendingKeys))
      else Result := Num(Ord(KeyReady));
    end;
    'Keyboard.wait': begin
      I := Args[0].V.N;
      if (I>0) and not KeyReady and not Task.Background and
         ((Task.IO.Input=nil) or Task.IO.Input.IsTty) then
        Task.Kernel.WaitIODel(StdInputHandle,ioReadable,
          (Int64(I)+TickMilliseconds-1) div TickMilliseconds);
      KeyOK := KeyReady;
      if not KeyOK then KeyError := K_time_out;
    end;
    'Keyboard.scan': begin
      { TT2ANSI does not implement _readtogs. }
      Args[0].V.N := 0;
      Args[1].V.N := 0;
      KeyOK := False;
      KeyError := K_inv_op;
    end;
    'Keyboard.drop': Call('Keyboard.read',[Character(0)]);
    'Keyboard.swallow': begin
      while KeyReady do Call('Keyboard.drop',[]);
      KeyOK := True;
    end;
    'StdIO.is_tty':
      case Args[0].V.Kind of
        'stdin': Result := Bool(Std.IsTTY(Task.IO.Input));
        'stdout': Result := Bool(Std.IsTTY(Task.IO.Output));
      else
        I := HandleIndex(Args[0].V.N);
        if I<0 then raise EMxFault.Create('Invalid BIO handle');
        Result := Bool(Std.IsTTY(Handles[I]));
      end;
    'StdIO.Read','StdIO.read': begin
      Std.Read(Ch);
      Args[0].V.N := Ord(Ch);
    end;
    'StdIO.ReadString','StdIO.readstr': begin
      X := Args[0].V;
      SetLength(Line,X.Count);
      Std.ReadString(Line);
      for I := 0 to High(Line) do X.Item(I).V.N := Ord(Line[I]);
    end;
    'StdIO.Write','StdIO.write': Std.Write(AnsiChar(Args[0].V.N));
    'StdIO.WriteString','StdIO.writestr': Std.WriteString(Args[0].V.AsText);
    'StdIO.WriteLn','StdIO.writeln': Std.WriteLn;
    'StdIO.perror': Std.WriteError(Cardinal(Args[0].V.N),FormatArgs(Args,1));
    'Terminal.Show': Result := ExPartsTerminal.Invoke('Show',Self,Args);
    'Terminal.ioctl': begin
      I := Args[0].V.N;
      if (I<Low(ScreenOps)) or (I>High(ScreenOps)) then raise EMxFault.Create('Unsupported Terminal.ioctl');
      S := 'Terminal.'+ScreenOps[I];
      case Length(Args) of
        1: Display(S,[]);
        2: Display(S,[Args[1]]);
        3: Display(S,[Args[1],Args[2]]);
      else raise EMxFault.Create('Terminal.ioctl argument count') end;
    end;
    'Terminal.Write','Terminal.WriteLn','Terminal.WriteString','Terminal.write','Terminal.nop',
    'Terminal.set_color','Terminal.set_back','Terminal.set_underline','Terminal.set_blinking',
    'Terminal.reset','Terminal.set_cursor','Terminal.set_reverse': Display(Name,Args);
    'Strings.app','Strings.copy','Strings.delete','Strings.sub_str','Strings.sub_arr',
    'Strings.replace','Strings.skip','Strings.search','Strings.scan':
      Result := ExPartsStrings.Invoke(System.Copy(Name,9,MaxInt),Self,Args);
    'Strings.insert': begin
      Buffer := CharBuffer(Args[0]);
      ExStrings.Insert(Buffer,Args[1].V.N,Args[2].V.N);
      StoreBuffer(Args[0],Buffer);
    end;
    'Strings.move': begin
      Buffer := CharBuffer(Args[0]);
      if Args[0].V=Args[2].V then Source := Buffer else Source := CharBuffer(Args[2]);
      ExStrings.Move(Buffer,Args[1].V.N,Source,Args[3].V.N,Args[4].V.N);
      StoreBuffer(Args[0],Buffer);
    end;
    'Strings.print','Strings.append','Strings.image': FormatArgs(Args,1+Ord(Name='Strings.image'),Name);
    'Formats.format': FormatArgs(Args,2,Name);
    'regExpr.compile','regExpr.const','regExpr.match','regExpr.len','regExpr.pos',
    'regExpr.substitute','regExpr.dispose': Result := RegexCall(Name,Args);
    'strEditor.new','strEditor.dispose','strEditor.set_prefix','strEditor.read_str','strEditor.edit_str': EditorCall(Name,Args);
    { Historical Args reports TRUE on failed numeric reads. Each import
      provider has its own cursor; never delete the task's original words. }
    'Args.ScanFlags': LegacyArg:=0;
    'Args.ArgC': Result:=Num(Length(Arguments.Words)-LegacyArg);
    'Args.TakeWord': begin
      S:=Arguments.TakeWord(LegacyArg);
      if Args[0].V.Kind<>'STRING' then
        S:=System.Copy(S,1,Args[0].V.Count-1);
      Args[0].V.Put(TextValue(S))
    end;
    'Args.Num?': begin
      Done:=Arguments.TakeNumber(LegacyArg,I);
      if Done then Args[0].V.N:=I;
      Result:=Bool(not Done)
    end;
    'Args.Flag?','Args.NumFlag?': begin
      if Args[0].V.Kind='CHAR' then Ch:=AnsiChar(Args[0].V.N)
      else begin
        S:=Args[0].V.AsText;
        if Length(S)<>1 then raise EMxFault.Create('Expected one flag character');
        Ch:=S[1]
      end;
      if Name='Args.Flag?' then Result:=Bool(Arguments.Flag('-',Ch))
      else begin
        Done:=Arguments.Number(Ch,I);
        if Done then Args[1].V.N:=I;
        Result:=Bool(not Done)
      end
    end;
    'tskArgs.flag': Result := Bool(Arguments.Flag(Chr(Args[0].V.N),Chr(Args[1].V.N)));
    'tskArgs.string': begin
      Result := Bool(Arguments.Value(Args[0].V.AsText,S));
      if Result.V.Truth then Args[1].V.Put(TextValue(S));
    end;
    'Keyboard.read': KeyboardRead(Args[0],False);
    'Terminal.print': begin
      S := FormatArgs(Args,0);
      if ModelReaction<>nil then ConsoleOutput(S) else Task.IO.Write(S);
      ScreenCount := Length(S);
      ScreenOK := True;
    end;
    'StdIO.print': begin
      Std.WriteText(FormatArgs(Args,0));
      if not Std.Done then Check(Std.Error,'stdout');
    end;
    'Terminal.perror': begin
      if Formatting and (Cardinal(Args[0].V.N)=K_write_pro) then
        S := StringReplace(FormatArgs(Args,1),'%s','read-only, use --save-device NEW_IMAGE',[])
      else S := StringReplace(FormatArgs(Args,1),'%s',FileDiagnostic(Cardinal(Args[0].V.N),''),[]);
      Task.IO.Error(S);
    end;
  else
    I := ScreenOp(Name);
    if I>=0 then Result := ExPartsTerminal.Invoke(ScreenOps[I],Self,Args)
    else if TTaskEnvironment.Supports(Name) then Result := Environment.Call(Self,Name,Args)
    else begin
      Result := FileCall(Name,Args);
      if CheckIO and (Error<>K_ok) and (Error<>K_bad_parm) and
         (Error<>K_bad_desc) and (Error<>K_sec_vio) then
        case Name of
          'BIO.get','BIO.put','BIO.read','BIO.write','BIO.fread','BIO.fwrite','BIO.getch','BIO.putch',
          'BIO.getstr','BIO.putstr','BIO.print','BIO.flush','BIO.dir_walk':
            Builtin('HALT',[Num(LongInt(Error))]);
        end;
    end;
  end;
end;

procedure Execute(T: TExTask; Entry: TEntry; ClockKeys: Boolean=False; PatchKeys: Boolean=False; Formatting: Boolean=False; Moving: Boolean=False);
var H: TTaskImports;
    Status: Integer;
    Old: TTerminalState;
    Change: Boolean;
begin
  H := TTaskImports.Create(T);
  Change := False;
  try
    H.Formatting := Formatting;
    H.Moving := Moving;
    H.ClockKeys := ClockKeys;
    H.PatchKeys := PatchKeys;
    if (ClockKeys or PatchKeys) and not T.Background and TerminalHandle(StdInputHandle) then
    begin
      BeginKeyInput(Old,interruptibleInput);
      Change := True;
    end;
    try
      Status := Entry(H)
    except
      on E: Exception do begin
        { CDS chp/sig install a single outer ModelPbl handler that prints
          the diagnostic and halts. Unwind on the host Pascal stack. }
        if (H.ModelReaction=nil) or not ((E is EMxFault) or (E is EStreamFailure)) then raise;
        H.Lookup('ModelPbl.Message').V.Put(TextValue(EncodePath(E.Message)));
        H.ConsoleOutput(H.Lookup('ModelPbl.Message').V.AsText+#10);
        raise ETaskHalt.Create(1)
      end
    end;
    if Status<>0 then raise ETaskHalt.Create(Status);
    if H.Plotter<>nil then T.IO.WriteLn(H.Plotter.Document);
  finally
    try
      if Change then EndKeyInput(Old);
      RestoreTaskConsole(H);
    finally
      H.Free;
    end;
  end;
end;

procedure RunImported(T: TExTask; Entry: TEntry);
begin Execute(T,Entry) end;

procedure MakeFileSystem(T: TExTask);
begin
  if T.Background then raise ECommandError.Create('mkfs requires interactive confirmation');
  Execute(T,@ExProgramMkfs.Run,False,True,True);
end;

procedure MakeNode(T: TExTask);
begin Execute(T,@ExProgramMknode.Run) end;

procedure ChangeMode(T: TExTask);
begin Execute(T,@ExProgramChmode.Run,False,not T.Args.Flag('-','q')) end;

{$ifndef EX_RPI_BARE}
procedure LinkFiles(T: TExTask);
begin Execute(T,@ExProgramLn.Run,False,not T.Args.Flag('-','q')) end;

procedure MoveFiles(T: TExTask);
begin Execute(T,@ExProgramMv.Run,False,not T.Args.Flag('-','q'),False,True) end;

procedure RemoveTree(T: TExTask);
begin Execute(T,@ExProgramRm.Run,False,not T.Args.Flag('-','q')) end;
{$endif}

procedure TimeSpooler(T: TExTask);
begin Execute(T,@ExProgramTmspo.Run) end;

procedure PatchFile(T: TExTask);
begin
  if T.Args.Flag('-','m') and T.Args.Flag('-','e') then
    raise ECommandError.Create('patch: only XD files are supported');
  if T.Args.Flag('-','h') or (Length(T.Args.Words)=0) then
    T.IO.WriteLn('XD files only. The original -mem mode is unavailable.');
  Execute(T,@ExProgramPatch.Run,False,True);
end;

procedure Dt(T: TExTask);
begin
  Execute(T,@ExProgramDt.Run,T.Args.Flag('-','c') or T.Args.Flag('-','e'));
end;
procedure Mou(T: TExTask);
begin Execute(T,@ExProgramMou.Run) end;
{$ifndef EX_RPI_BARE}
procedure FindFiles(T: TExTask);
begin Execute(T,@ExProgramFind.Run) end;
procedure Diff(T: TExTask);
begin Execute(T,@ExProgramDiff.Run) end;
procedure Ascii(T: TExTask);
begin Execute(T,@ExProgramAscii.Run) end;
procedure Txc(T: TExTask);
begin Execute(T,@ExProgramTxc.Run) end;
procedure Unpkr(T: TExTask);
begin Execute(T,@ExProgramUnpkr.Run) end;
{$endif}

procedure SetHost(T: TExTask);
begin Execute(T,@ExProgramSetHost.Run) end;
procedure ConfigNet(T: TExTask);
begin Execute(T,@ExProgramConfigNet.Run) end;

procedure RegisterTranslated(Loader: TExLoader);
begin
  Loader.RegisterShared('ip.config',2);
  Loader.RegisterModule('sethost',['ip.config'],0,nil,nil,@SetHost);
  Loader.RegisterModule('confignet',['ip.config'],0,nil,nil,@ConfigNet);
  Loader.RegisterModule('mkfs',[],0,nil,nil,@MakeFileSystem);
  Loader.RegisterModule('mknode',[],0,nil,nil,@MakeNode);
  Loader.RegisterModule('chmode',[],0,nil,nil,@ChangeMode);
  {$ifndef EX_RPI_BARE}
  Loader.RegisterModule('ln',[],0,nil,nil,@LinkFiles);
  Loader.RegisterModule('mv.mx',[],0,nil,nil,@MoveFiles);
  Loader.RegisterModule('rm.mx',[],0,nil,nil,@RemoveTree);
  {$endif}
  Loader.RegisterModule('tmspo',[],0,nil,nil,@TimeSpooler);
  Loader.RegisterModule('patch',[],0,nil,nil,@PatchFile);
  Loader.RegisterModule('dt',[],0,nil,nil,@Dt);
  {$ifndef EX_RPI_BARE}
  Loader.RegisterModule('find',[],0,nil,nil,@FindFiles);
  Loader.RegisterModule('diff',[],0,nil,nil,@Diff);
  Loader.RegisterModule('ascii',[],0,nil,nil,@Ascii);
  Loader.RegisterModule('txc',[],0,nil,nil,@Txc);
  Loader.RegisterModule('unpkr',[],0,nil,nil,@Unpkr);
  {$endif}
  Loader.RegisterModule('mou',[],0,nil,nil,@Mou);
end;
end.
