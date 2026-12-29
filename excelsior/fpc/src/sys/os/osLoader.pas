unit osLoader;
{$mode objfpc}{$H+}{$B-}
interface

uses SysUtils, ExWordArena, osKernel, ExCodeTypes
  {$ifdef EX_RPI_BARE}, ExArmFormat, ExUserArm{$endif};

const
  unic = 1;
  new_code = 2;

type
  { The host supplies a complete .cod image or an existing global frame.
    A frame returned by lookup must remain live while its users are running. }
  LOOKUP = function(task: task_ptr; const name: string; var image: TBytes;
                    var G: ADDRESS; var tags: Cardinal): Integer of object;
  TInitializer = procedure(task: task_ptr; const name: string; G: ADDRESS) of object;
  UNPACKED = record
    cmds,pool: TBytes;
    proc: array of Integer;
    code: ADDRESS;
    exts: array of ADDRESS;
  end;

  ELoadError = class(Exception);
  TGlobalSlot = record
    case Boolean of
      False: (IntValue: LongInt);
      True: (WordValue: Cardinal);
  end;
  PGlobalSlot = ^TGlobalSlot;

  IModuleData = interface
    function Slot(Index: Integer): PGlobalSlot;
  end;

  TModuleData = class(TInterfacedObject, IModuleData)
  private
    FSlots: array of TGlobalSlot;
  public
    constructor Create(Words: Integer);
    function Slot(Index: Integer): PGlobalSlot;
  end;

  { Native commands use the caller's task type. No dependency on Shell or
    the bytecode interpreter is required to register and bind a program. }
  generic TNativeRegistry<TContext> = class
  public type
    TModuleProc = procedure(Task: TContext);
    TModuleDef = record
      Name: string;
      Imports: array of string;
      WordCount: Integer;
      Init, Fini, Main: TModuleProc;
      Shared: IModuleData;
    end;
    TImage = class
    private
      FBindings: array of record
        Name: string;
        Data: IModuleData;
        Init, Fini: TModuleProc;
      end;
      FMain: TModuleProc;
      function Find(const Name: string): Integer;
    public
      function HasModule(const Name: string): Boolean;
      function Slot(const Name: string; Index: Integer): PGlobalSlot;
      procedure Run(Task: TContext);
    end;
  private
    FRegistry: array of TModuleDef;
    procedure CheckName(const Name: string);
    procedure Add(const Def: TModuleDef);
  protected
    procedure CopyRegistry(Source: TNativeRegistry);
  public
    function Find(const Name: string): Integer;
    procedure RegisterModule(const Name: string; const Imports: array of string;
                             Words: Integer; Init: TModuleProc = nil;
                             Fini: TModuleProc = nil; Main: TModuleProc = nil);
    procedure RegisterShared(const Name: string; Words: Integer);
    function Link(const Root: string): TImage;
  end;

  TProgramSelection = record
    native: Boolean;
    name,path: string;
  end;
  {$ifdef EX_RPI_BARE}
  TArmImage = class
  private
    Data: TBytes;
    Layout: TArmLayout;
    procedure Relocate(Kind: Cardinal);
  public
    Entry: Pointer;
    Space: TUserSpace;
    destructor Destroy; override;
    function Bytes: Integer;
    property Format: TArmLayout read Layout;
    procedure InitModule(const Name: string; var M: TCodeModule;
      const ExpectedImports: array of Integer);
  end;
  {$endif}
  TLoader = class
  private
    k: TKernel;
    mem: TKernelMemory;
    function rd(a: ADDRESS): Integer; inline;
    procedure wr(a: ADDRESS; v: Integer); inline;
    function reserve(t: task_ptr; words: Integer): ADDRESS;
    function new_loader(t: task_ptr): Integer;
    function read_name(a: ADDRESS): string;
    function code_name(c: ADDRESS): string;
    function cached_code(task: task_ptr; const name: string): ADDRESS;
    function Code(G: ADDRESS): ADDRESS;
    function Entry(G: ADDRESS): ADDRESS;
    function _lookup(t: task_ptr; const name: string; out c,G: ADDRESS): Boolean;
    function link_graph(t: task_ptr; const root: string; lookup: LOOKUP;
                        var msg: string; codesOnly: Boolean): Integer;
    procedure task_starter;
  public
    { Keep this object and its callback target alive until dispatch returns. }
    OnInit: TInitializer;
    OnNative: procedure(t: task_ptr; const name: string) of object;
    function load_native(t: task_ptr; const name: string; main: TEntry): Integer;
    class function select_program(const command: string; registered,aliased: Boolean): TProgramSelection; static;
    {$ifdef EX_RPI_BARE}
    class function load_arm(var image: TBytes; kind: Cardinal): TArmImage; static;
    {$endif}
    constructor Create(kernel: TKernel);
    procedure lookupModule(task: task_ptr; const name: string; out c,G: ADDRESS);
    function load(task: task_ptr; const name: string; lookup: LOOKUP; var msg: string): Integer;
    function load_codes(task: task_ptr; const name: string; lookup: LOOKUP; var msg: string): Integer;
    function run(task: task_ptr; stack: Integer): Integer;
    procedure unpack(glo: ADDRESS; out u: UNPACKED);
  end;

implementation
uses ExCodeFormat, ExDefCode, ExDefErrors;

{$ifdef EX_RPI_BARE}
{$I osloader_arm.inc}
{$endif}

{ Word offsets of load_rec, entry_rec and node_rec in osKernel memory. }
const
  loader_magic = $4F4C;
  entries = 1; procs = 2; last_proc = 3; nodes = 4; stack_size = 5;
  owner = 1; initialized = 2; next_entry = 3;
  next_node = 1; image_words = 2;
  max_depth = 256;

function TLoader.rd(a: ADDRESS): Integer;
begin Result := mem.ReadWord(a) end;

procedure TLoader.wr(a: ADDRESS; v: Integer);
begin mem.WriteWord(a,v) end;

function TLoader.reserve(t: task_ptr; words: Integer): ADDRESS;
var i: Integer;
begin
  mem.ALLOCATE(t.area,Result,words);
  if Result<>0 then for i:=0 to words-1 do wr(Result+i,0);
end;

function TLoader.new_loader(t: task_ptr): Integer;
begin
  t.loader := reserve(t,6);
  if t.loader=0 then Exit(no_memory);
  wr(t.loader,loader_magic);
  wr(t.loader+last_proc,-1);
  Result := ok;
end;

{$I osloader_native.inc}

class function TLoader.select_program(const command: string;
    registered,aliased: Boolean): TProgramSelection;
begin
  Result.name := ExtractFileName(command);
  Result.path := command;
  Result.native := False;
  { Explicit code files and module aliases take priority over Pascal bindings. }
  if ExtractFileExt(Result.name)='.cod' then
    SetLength(Result.name,Length(Result.name)-4)
  else if registered and not aliased then begin
    Result.native := True;
    Result.path := '';
  end else Result.path += '.cod';
end;

constructor TLoader.Create(kernel: TKernel);
begin
  inherited Create;
  k := kernel; mem := k.memory;
  if (k.task0.loader=0) and (new_loader(k.task0)<>ok) then
    raise EOutOfMemory.Create('osLoader: task0');
end;

function TLoader.Code(G: ADDRESS): ADDRESS;
begin Result := rd(G+1)-K_info_size end;

function TLoader.Entry(G: ADDRESS): ADDRESS;
begin Result := rd(G-1) end;

function TLoader.code_name(c: ADDRESS): string;
begin Result := read_name(c+K_info_size) end;

function TLoader.read_name(a: ADDRESS): string;
var i: Integer; ch: Byte;
begin
  Result := '';
  for i:=0 to 255 do begin
    ch := (Cardinal(rd(a+i div 4)) shr ((i mod 4)*8)) and 255;
    if ch=0 then Exit;
    Result := Result+AnsiChar(ch);
  end;
  raise ECodeFormat.Create('Unterminated module name');
end;

function TLoader._lookup(t: task_ptr; const name: string; out c,G: ADDRESS): Boolean;
var n,e: ADDRESS;
begin
  c := 0; G := 0;
  if t.loader=0 then Exit(False);
  if rd(t.loader)<>loader_magic then raise ECodeFormat.Create('Invalid loader descriptor');
  n := rd(t.loader+nodes);
  while n<>0 do begin
    if code_name(rd(n))=name then begin c := rd(n); Exit(True) end;
    n := rd(n+next_node);
  end;
  e := rd(t.loader+entries);
  while e<>0 do begin
    if code_name(Code(rd(e)))=name then begin
      G := rd(e); c := Code(G); Exit(True);
    end;
    e := rd(e+next_entry);
  end;
  Result := False;
end;

procedure TLoader.lookupModule(task: task_ptr; const name: string; out c,G: ADDRESS);
begin
  c := 0; G := 0;
  if (task=nil) or (task.magic<>osKernel.MAGIC) then Exit;
  while task<>nil do begin
    if _lookup(task,name,c,G) then Exit;
    if task=k.task0 then Exit;
    task := task.parent;
  end;
  _lookup(k.task0,name,c,G);
end;

{ Only immutable code in a live ancestor can be reused without consulting
  the host for the sharing policy of a global frame. }
function TLoader.cached_code(task: task_ptr; const name: string): ADDRESS;
var g: ADDRESS;
begin
  Result := 0;
  if task.parent=nil then Exit;
  lookupModule(task.parent,name,Result,g);
  if g<>0 then Result := 0;
end;

function TLoader.link_graph(t: task_ptr; const root: string; lookup: LOOKUP;
                            var msg: string; codesOnly: Boolean): Integer;
var l,bound,mainG: ADDRESS; gstk,pstk: Int64; count: Integer;

  function check_version(const name: string; flags: Cardinal): Integer;
  begin
    if (flags and K_vers_mask)<>K_cur_vers then
      msg := 'illegal version "'+name+'"'
    else if (flags and K_cpu_mask) shr 24>2 then
      msg := 'illegal cpu version "'+name+'"'
    else Exit(ok);
    Result := K_ill_vers;
  end;

  function check_code(const caller,name: string; stamp,impl,flags,dtime: Integer): Integer;
  begin
    if (flags and K_check_time<>0) and (dtime>=0) and (stamp<>dtime) then begin
      if impl<dtime then msg := Format('recompile "%s": time conflict with "%s"',[name,caller])
      else msg := Format('recompile "%s": time conflict with "%s"',[caller,name]);
      Exit(K_inconsistency);
    end;
    Result := ok;
  end;

  function check_existing(c: ADDRESS; const caller,name: string; dtime: Integer): Integer;
  var internal: string;
  begin
    Result := check_version(name,Cardinal(rd(c)));
    if Result<>ok then Exit;
    internal := code_name(c);
    if internal<>name then begin
      msg := '"'+name+'"#"'+internal+'"';
      Exit(K_inconsistency);
    end;
    Result := check_code(caller,name,rd(c+1),rd(c+2),rd(c),dtime);
  end;

  { _load probes uniqueness before link performs its own lookup. }
  function probe_root: Integer;
  var image: TBytes; frame: ADDRESS; tags: Cardinal;
  begin
    if cached_code(t,root)<>0 then Exit(ok);
    frame := 0; tags := 0; image := nil;
    Result := lookup(t,root,image,frame,tags);
    if (Result=ok) and (frame<>0) and
       ((tags and unic<>0) or (rd(Code(frame)+13)=1)) then Exit(busy);
  end;

  function link(const caller,name: string; dtime,depth: Integer; out G: ADDRESS): Integer;
  var m: TCodeModule; tags: Cardinal; c,e,n,base,extra,dep: ADDRESS;
      i,pos,ofs,words,ext: Integer; flags: Cardinal; imported: string;
  begin
    G := 0;
    if depth>max_depth then begin msg := 'Import depth exceeded'; Exit(not_enough) end;
    c := 0;
    if not codesOnly then begin
      if _lookup(t,name,c,G) and (G<>0) then
        Exit(check_existing(c,caller,name,dtime));
      c := cached_code(t,name);
    end;
    tags := 0;
    m := Default(TCodeModule);
    m.Name := name; m.Path := name;
    if c=0 then begin
      Result := lookup(t,name,m.Data,G,tags);
      if Result<>ok then Exit;
    end;
    if c<>0 then begin
      Result := check_existing(c,caller,name,dtime);
      if Result<>ok then Exit;
    end else if G<>0 then begin
      c := Code(G);
      Result := check_existing(c,caller,name,dtime);
      if Result<>ok then Exit;
      if codesOnly then Exit(ok);
      if (rd(c+13)=1) or (tags and unic<>0) or (rd(Entry(G)+owner)=t.id) then begin
        if depth=0 then Exit(busy);
        if pstk<rd(c+6) then pstk := rd(c+6);
        Exit(ok);
      end;
      { A non-unique module shares code but needs a private frame. }
      G := 0;
    end else begin
      if (Length(m.Data)<64) or (Length(m.Data)>MaxGraphBytes) then begin
        msg := 'invalid header "'+name+'"'; Exit(K_inconsistency);
      end;
      flags := WordAt(m.Data,0);
      Result := check_version(name,flags);
      if Result<>ok then Exit;
      try
        Decode(m,True);
      except
        on ECode: ECodeFormat do begin msg := ECode.Message; Exit(K_inconsistency) end;
      end;
      Result := check_code(caller,name,LongInt(m.Stamp),LongInt(WordAt(m.Data,2)),LongInt(flags),dtime);
      if Result<>ok then Exit;
      if codesOnly and (tags and new_code=0) then Exit(ok);
      words := Length(m.Data) div 4;
      if codesOnly then begin
        { Consult lookup even for repeated names. Only fold identical
          images already published by this call, including cyclic imports. }
        n := rd(l+nodes);
        while n<>bound do begin
          if (rd(n+image_words)=words) and (code_name(rd(n))=name) then begin
            i := 0;
            while (i<words) and (Cardinal(rd(rd(n)+i))=WordAt(m.Data,i)) do Inc(i);
            if i=words then Exit(ok);
          end;
          n := rd(n+next_node);
        end;
      end;
      c := reserve(t,words);
      if c=0 then Exit(no_memory);
      for i:=0 to words-1 do wr(c+i,LongInt(WordAt(m.Data,i)));
    end;
    ext := rd(c+8);
    if codesOnly then begin
      n := reserve(t,3);
      if n=0 then begin mem.DEALLOCATE(t.area,c,words); Exit(no_memory) end;
      wr(n,c); wr(n+next_node,rd(l+nodes)); wr(n+image_words,words);
      wr(l+nodes,n);
    end else begin
      Inc(gstk,rd(c+5));
      if pstk<rd(c+6) then pstk := rd(c+6);
      base := reserve(t,rd(c+7));
      if base=0 then Exit(no_memory);
      G := base+ext;
      wr(G,c+K_info_size+rd(c+3)); wr(G+1,c+K_info_size);
      e := reserve(t,4);
      if e=0 then Exit(no_memory);
      wr(G-1,e); wr(e,G); wr(e+owner,t.id);
      wr(e+next_entry,rd(l+entries)); wr(l+entries,e);
      Inc(count);
    end;
    { Publish before recursion so cycles reuse the same entry. }
    pos := c+K_info_size+rd(c+3)+rd(c+4);
    for i:=1 to rd(c+10) do begin
      if not codesOnly then begin
        ofs := rd(pos);
        extra := reserve(t,rd(pos+1));
        if extra=0 then Exit(no_memory);
        wr(G+ofs,extra);
      end;
      Inc(pos,2);
    end;
    for i:=0 to ext-2 do begin
      imported := read_name(pos+1);
      Result := link(name,imported,rd(pos),depth+1,dep);
      if Result<>ok then Exit;
      if not codesOnly then wr(base+i,Entry(dep));
      Inc(pos,2+Length(imported) div 4);
    end;
    Result := ok;
  end;

  procedure initmodule(e: ADDRESS);
  var g,i,dep: ADDRESS;
  begin
    if (rd(e+owner)<>t.id) or (rd(e+initialized)<>0) then Exit;
    wr(e+initialized,1);
    g := rd(e);
    for i:=2 to rd(Code(g)+8) do begin
      dep := rd(g-i);
      initmodule(dep);
    end;
    Inc(count);
    wr(rd(l+procs)+count-1,e);
  end;

  procedure rollback;
  var n,c,words: ADDRESS;
  begin
    while rd(l+nodes)<>bound do begin
      n := rd(l+nodes); c := rd(n); words := rd(n+image_words);
      wr(l+nodes,rd(n+next_node));
      mem.DEALLOCATE(t.area,c,words);
      mem.DEALLOCATE(t.area,n,3);
    end;
  end;

var list: ADDRESS;
begin
  msg := '';
  if (t=nil) or (t.magic<>osKernel.MAGIC) then Exit(bad_desc);
  if not Assigned(lookup) then Exit(bad_parm);
  k.acquire(t.lock);
  try
    if codesOnly then begin
      if not (t.status in [loaded,task_ready,running]) then Exit(ill_desc);
      if (t.loader=0) or (rd(t.loader)<>loader_magic) then Exit(bad_desc);
    end else begin
      if t.status<>task_new then Exit(ill_desc);
      Result := new_loader(t);
      if Result<>ok then Exit;
      t.status := loaderr;
    end;
    l := t.loader; bound := rd(l+nodes);
    gstk := 0; pstk := 0; count := 0;
    try
      if not codesOnly then begin
        Result := probe_root;
        if Result<>ok then Exit;
      end;
      Result := link('',root,-1,0,mainG);
    except
      if codesOnly then rollback;
      raise;
    end;
    if codesOnly then begin
      if Result<>ok then rollback;
      Exit;
    end;
    if Result<>ok then Exit;
    if gstk+2*pstk>High(Integer) then Exit(no_memory);
    list := reserve(t,count);
    if list=0 then Exit(no_memory);
    wr(l+procs,list); wr(l+last_proc,count-1);
    t.mucode := rd(Code(mainG)+14);
    count := 0;
    initmodule(Entry(mainG));
    wr(l+stack_size,gstk+2*pstk);
    t.status := loaded;
  finally k.release(t.lock) end;
end;

function TLoader.load(task: task_ptr; const name: string; lookup: LOOKUP; var msg: string): Integer;
begin Result := link_graph(task,name,lookup,msg,False) end;

function TLoader.load_codes(task: task_ptr; const name: string; lookup: LOOKUP; var msg: string): Integer;
begin Result := link_graph(task,name,lookup,msg,True) end;

{ Native entry points are already linked by FPC. They still need a
  loader frame for load_codes, a task environment and a kernel stack. }
function TLoader.load_native(t: task_ptr; const name: string; main: TEntry): Integer;
var data: RawByteString; priv: Boolean;
begin
  if (t=nil) or (t.magic<>osKernel.MAGIC) then Exit(bad_desc);
  if (name='') or not Assigned(main) then Exit(bad_parm);
  if t.status<>task_new then Exit(ill_desc);
  Result := k.get_env(t,-1,'NAME',data,priv);
  if Result=no_entry then priv := False
  else if Result<>ok then Exit;
  Result := k.put_str(t,'NAME',name,priv);
  if Result<>ok then Exit;
  Result := new_loader(t);
  if Result<>ok then Exit;
  t.nativeMain := main;
  t.status := loaded;
  if Assigned(OnNative) then OnNative(t,name);
end;

procedure TLoader.task_starter;
var t: task_ptr; l,i,g,list,e: ADDRESS; main: TEntry;
begin
  t := k.self_task;
  if Assigned(t.nativeMain) then begin
    main := t.nativeMain;
    t.nativeMain := nil;
    main();
    Exit;
  end;
  l := t.loader; list := rd(l+procs);
  for i:=0 to rd(l+last_proc) do begin
    e := rd(list+i);
    g := rd(e);
    OnInit(t,code_name(Code(g)),g);
  end;
end;

function TLoader.run(task: task_ptr; stack: Integer): Integer;
var extra: Integer;
begin
  if (task=nil) or (task.magic<>osKernel.MAGIC) then Exit(bad_desc);
  k.acquire(task.lock);
  try
    if task.status<>loaded then Exit(ill_desc);
    if (task.loader=0) or (rd(task.loader)<>loader_magic) then Exit(bad_desc);
    if (not Assigned(OnInit) and not Assigned(task.nativeMain)) or (stack<0) then Exit(bad_parm);
    extra := rd(task.loader+stack_size);
  finally k.release(task.lock) end;
  if stack>High(Integer)-extra then Exit(no_memory);
  Result := k.run(task,@task_starter,stack+extra);
end;

procedure TLoader.unpack(glo: ADDRESS; out u: UNPACKED);
var c,i,n: Integer;
  function bytesAt(a,len: Integer): TBytes;
  var j: Integer;
  begin
    Result := nil; SetLength(Result,len*4);
    for j:=0 to len-1 do PCardinal(@Result[j*4])^ := NtoLE(Cardinal(rd(a+j)));
  end;
begin
  if glo<=0 then raise ECodeFormat.Create('Invalid global frame');
  c := Code(glo); u.code := c;
  u.cmds := bytesAt(rd(glo),rd(c+4)); u.pool := bytesAt(rd(glo+1),rd(c+3));
  SetLength(u.proc,rd(c+9));
  for i:=0 to High(u.proc) do u.proc[i] := rd(rd(glo)+i);
  n := rd(c+8); SetLength(u.exts,n-1);
  for i:=0 to High(u.exts) do u.exts[i] := rd(glo-n+i);
end;
end.
