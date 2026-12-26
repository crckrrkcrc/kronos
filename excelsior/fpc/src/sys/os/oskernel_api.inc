
const
  MAGIC = $4154;
  sMAGIC = $4953;
  guard = 1;
  break_tag = 2;
  sendup = 4;
  abort_tag = 1;
  suspend_tag = 2;
  _new = 0; _ready = 1; _suspended = 2; _wait = 3; _brk_wait = 4; _aborted = 5;
  task_new = 1; loaded = 2; loaderr = 3; task_ready = 4;
  running = 5; stopped = 6; killed = 7;
  sig_start = 0; sig_stop = 1; sig_kill = 2; sig_ipr = 3;
  ok = 0; no_memory = $80; not_enough = $81; busy = $82;
  bad_parm = $84; inv_op = $85; bad_desc = $87; ill_desc = $88; duplicate = $8D; no_entry = $8F;
  frequency = 50;
  tick = 1000 div frequency;
  version = 1310;
  min_size = 9+20+6+5+16;

type
  TKernel = class;
  process = class;
  task_ptr = class;
  TEntry = procedure of object;
  TWakeHandler = procedure(code: Integer) of object;
  print_proc = procedure(const text: RawByteString) of object;
  queue_ptr = ^queue_rec;
  queue_ref = ^queue_ptr;
  queue_rec = record
    fwd,bck,next: queue_ptr;
    sig: queue_ref;
    prs: process;
    info: Integer;
  end;
  signal_ptr = ^signal_rec;
  signal_rec = record
    magic: Integer;
    queue: queue_ptr;
    cou,tags: Integer;
  end;
  mutex_ptr = ^mutex_rec;
  mutex_rec = record
    magic: Integer;
    prs: process;
    cou: Integer;
    queue: queue_ptr;
    next: mutex_ptr;
  end;
  HW_descriptor = record
    G,L,PC: ADDRESS;
    M: Cardinal;
    S,H,T,XX: LongInt;
    prs: process;
  end;
  process = class
  private
    context: TExContext;
    entry: TEntry;
    onWake: TWakeHandler;
    node: queue_rec;
    wsp,storage: ADDRESS;
    size: Integer;
    servicing: Boolean;
    procedure ServiceTrap;
    procedure RecordException(E: Exception);
    procedure Execute;
  public
    magic,status,tags,guard,prio,ticks,r_time: Integer;
    pp: HW_descriptor;
    halt: signal_ptr;
    backgroundTimer: Boolean; { This timer alone cannot keep dispatch alive. }
    autoRemove: Boolean; { Release a completed worker on the dispatcher stack. }
    mutex: mutex_ptr;
    task: task_ptr;
    parent,sons,bro: process;
    server: TEntry;
    failure: string;
    destructor Destroy; override;
  end;
  env_ptr = ^env_rec;
  env_rec = record
    name: RawByteString;
    data,storage: ADDRESS;
    words: Integer;
    textLen: Integer; { Host string length, -1 for an array of words }
    priv: Boolean;
    next: env_ptr;
  end;
  reso_ptr = ^reso_rec;
  reso_rec = record
    proc: TEntry;
    storage: ADDRESS;
    next: reso_ptr;
  end;
  task_ptr = class
  private
    inputs,outputs: array[0..7] of signal_rec;
    closeNext: task_ptr;
    lastParent,lastBrother: Integer; { IDs survive detachment, without retaining objects. }
    wspX: ADDRESS; { Reserved for closure, owned by the task area. }
    queued: Boolean;
  public
    magic,id,user,opens,status: Integer;
    lock: mutex_rec;
    area: osKernel.AREA;
    env: env_ptr;
    prs,main: process;
    reso: reso_ptr;
    res: Integer;
    ipr: Boolean;
    inp,output: array[0..7] of signal_ptr;
    mucode: Integer;
    loader: ADDRESS;
    nativeMain: TEntry;
    parent,sons,bro: task_ptr;
    destructor Destroy; override;
  end;

  { The caller drives the host dispatcher. A process runs on its own stack
    until transfer. Only one stack can execute kernel code at a time. }
  TKernel = class
  private
    tasks,processes: TList;
    current: process;
    ready,timeq: queue_ptr;
    act: array[0..31] of TEntry;
    noAct,cur_id: Integer;
    closeq: task_ptr;
    params: TStringList;
    printer: print_proc;
    procedure transfer;
    procedure tick_clock;
    function foreground_timer: Boolean;
    procedure next_ready(ipted: process; n: Integer);
    procedure finish(p: process);
    procedure _suspend(p: process);
    procedure q_wait(var q: queue_ptr; status: Integer);
    procedure q_send(x: queue_ptr; up: Boolean);
    procedure tie_to_timeq(r_time: Integer; n: queue_ptr);
    function timed_wait(var q: queue_ptr; status,timeout: Integer): Integer;
    procedure handoff(var m: mutex_rec);
    procedure header;
    procedure closure;
    procedure kill(t: task_ptr);
    procedure dispose_task(t: task_ptr);
    procedure enqueue_closed(t: task_ptr);
    function make_process1(var p: process; t: task_ptr; parent: process;
                           base: TEntry; size: Integer): Integer;
    procedure ini_scheduler;
    procedure vis(l: slice_ptr);
    procedure print(const text: RawByteString);
    function read_data(e: env_ptr): RawByteString;
    function new_env(t: task_ptr; const name,data: RawByteString; priv: Boolean; textLen: Integer): Integer;
  public
    memory: TKernelMemory;
    task0: task_ptr;
    { Called on the dispatcher stack only when no process can run. }
    OnIdle: function(waitTicks: Integer): Boolean of object;
    timer,time,zone: Integer;
    mask: Cardinal;
    constructor Create(words: Integer = 262144);
    destructor Destroy; override;
    function active: process;
    function self_task: task_ptr;
    function step: Boolean;
    function next_timeout: Integer;
    procedure dispatch(maxSteps: Integer = 100000); reintroduce;
    procedure Clock;
    procedure advance_ticks(count: Integer);
    procedure interrupt(n: Integer);
    procedure trap(cause: Integer);
    procedure start(p: process);
    procedure stop(p: process; waitForHalt: Boolean);
    procedure abort(p: process; waitForHalt: Boolean);
    procedure set_prio(p: process; prio: Integer);
    procedure lock;
    procedure unlock;
    procedure delay(ticks: Integer);
    procedure suspend(p: process; ticks: Integer; notify: TWakeHandler = nil);
    procedure resume(p: process);
    procedure ini_signal(var s: signal_rec; tags,no: Integer);
    procedure send(var s: signal_rec);
    procedure signal(var s: signal_rec; no: Integer);
    procedure broadcast(var s: signal_rec);
    procedure wait(var s: signal_rec);
    function wait_del(timeout: Integer; var s: signal_rec): Integer;
    function alt_wait(timeout: Integer; const s: array of signal_ptr;
                      notify: TWakeHandler = nil): Integer;
    procedure cancel_wait(p: process);
    procedure ini_mutex(var m: mutex_rec);
    procedure retire_mutex(var m: mutex_rec);
    procedure acquire(var m: mutex_rec);
    procedure release(var m: mutex_rec);
    function acquire_del(timeout: Integer; var m: mutex_rec; notify: TWakeHandler = nil): Boolean;
    function insert_action(p: TEntry): Integer;
    procedure remove_action(p: TEntry);
    procedure new_process(proc,halt0: Cardinal; wsp: ADDRESS; size,owner: Integer;
                          ws: Boolean; var descriptor: ADDRESS); overload;
    procedure extract(var his: RawByteString; descriptor: ADDRESS); overload;
    procedure new_process(base: TEntry; wsp: ADDRESS; size: Integer; var p: process); overload;
    procedure extract(var his: RawByteString; p: process); overload;
    function create_task(var t: task_ptr; father: task_ptr): Integer;
    function run(t: task_ptr; proc: TEntry; size: Integer): Integer;
    function open(var t: task_ptr; father: task_ptr; id: Integer): Integer;
    procedure reopen(t: task_ptr);
    procedure close(var t: task_ptr);
    procedure papa(t: task_ptr; var id: Integer);
    procedure son(t: task_ptr; var id: Integer);
    procedure brother(t: task_ptr; var id: Integer);
    function final(t: task_ptr; proc: TEntry): Integer;
    function make_process(var p: process; base: TEntry; size: Integer): Integer;
    function make_service(var p: process; base: TEntry; size: Integer): Integer;
    function rem_process(var p: process): Integer;
    function put_env(t: task_ptr; const name: RawByteString; const data: array of LongInt; priv: Boolean): Integer;
    function put_str(t: task_ptr; const name,data: RawByteString; priv: Boolean): Integer;
    function get_env(t: task_ptr; timeout: Integer; const name: RawByteString;
                     var data: RawByteString; var priv: Boolean): Integer;
    function del_env(t: task_ptr; const name: RawByteString): Integer;
    function copy_env(f,t: task_ptr): Integer;
    function show_env(t: task_ptr; entry,timeout: Integer;
                      var name,data: RawByteString; var priv: Boolean; textLen: PInteger = nil): Integer;
    procedure task_manager;
    procedure set_debug(p: print_proc);
    procedure debug_off;
    procedure detach_callbacks(owner: TObject);
    function get_sys_parm(var n: Integer; var s: RawByteString): Boolean;
    procedure set_mask(cpu: Integer; ws: Boolean);
    procedure vis_common;
    procedure vis_area(ar: AREA);
    property parameters: TStringList read params;
  end;

  { An open command descriptor can outlive its process. Keep the family
    visible through Tasks.open until the last descriptor is released. }
  TCommandTask = class(TInterfacedObject)
  private
    FChildren: array of TCommandTask;
    FNativeKernel: TKernel;
    FReserved: task_ptr;
    FStatus,FId,FResult,FCause: Integer;
    FIndependent: Boolean;
    FNativeTask: task_ptr;
    procedure SetIndependent(Value: Boolean);
    procedure UnlinkParent;
  protected
    FParent: TCommandTask;
    FManaged,FStarted,FDone,FStopped: Boolean;
    FCreated,FFinished: QWord;
    FFailure: string;
    procedure SetParent(Parent: TCommandTask);
    procedure BindDescriptor(T: task_ptr);
    procedure UnbindDescriptor;
    procedure MarkStarted;
    procedure SetResult(Code: Integer);
    procedure RecordFailure(E: Exception);
    procedure CompleteTask(Closing: Boolean);
    procedure CancelProcess; virtual; abstract;
    procedure NotifyTask(No: Integer); virtual; abstract;
    function RootDescriptor: TCommandTask;
    function FindDescriptor(Number: Integer): TCommandTask;
    function ReserveTask(K: TKernel): Integer;
  public
    constructor Create;
    destructor Destroy; override;
    function AcquireNative(K: TKernel; out T: task_ptr): Integer;
    function Relative(const Name: string): Integer;
    function ControlTask(No: Integer): Cardinal;
    function TaskStatus: Integer;
    property Id: Integer read FId;
    property Independent: Boolean read FIndependent write SetIndependent;
    property ExitCode: Integer read FResult;
    property Cause: Integer read FCause;
    property Interrupted: Boolean read FStopped;
    property TaskFailure: string read FFailure;
  end;

function ProcessCause(E: Exception): Integer;
