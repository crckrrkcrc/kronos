unit osFileSystem;
{$mode objfpc}{$H+}{$B-}
interface
uses Classes, SysUtils, osKernel, ExWordArena, ExKernel, ExUsers, ExFileTypes, ExDefRequest, ExXDDriver, osInodes, osBlockDevice, ExMetrics;

const
  badFile = 4; { osFileSystem.m bad = {2} }
  FMAGIC = $454BB946;
  disk = 64; tty = 128; spec = 256; special = disk+tty+spec;
  fsys = 512;
type
  EXDError = class(Exception);
  EXDInvalidInode = class(EXDError);
  EXDNoData = class(EXDError);
  EXDNoSpace = class(EXDError);
  EXDNoInodes = class(EXDError);
  EXDTooLarge = class(EXDError);
  EXDDuplicate = class(EXDError);
  EXDBusy = class(EXDError);
  EXDNotFound = class(EXDError);
  EXDNotDirectory = class(EXDError);
  EXDBadPath = class(EXDError);
  TSectorSet = set of 0..7;
  PCashItem = ^TCashItem;
  TCashItem = record
    number: Cardinal;
    age: QWord;
    locked,writing: Boolean;
    holder: process;
    size: Integer;
    dirty: TSectorSet;
    data: array[0..4095] of Byte;
  end;
  TBlockCache = array of TCashItem;
  TPortDisk = class;
  TExcDisk = class
  private
    FFat: TObject;
    FDevice: IBlockDevice;
    FRootBound: Boolean;
    FOpen: TOpenInodes;
    FCache: TBlockCache;
    FActiveFlushes: Integer;
    FWriteSlots: Integer; { Normal cache size for write-through volumes. }
    FSuper: array of TCashItem;
    cacheKernel: TKernel;
    cachePort: TPortDisk;
    slotReleased: signal_rec;
    procedure bind_cache(link: TPortDisk);
    function di: Cardinal;
    procedure ei(mask: Cardinal);
    procedure wait_slot(c: PCashItem);
    procedure pin_slot(c: PCashItem);
    procedure configure_cache(slots: Integer);
    procedure update_super;
  private
    FClock: QWord;
    function cash_find(blk: Cardinal; limit: Integer): PCashItem;
    function cash_lock(blk: Cardinal; publishing: Boolean = False): PCashItem;
    procedure cash_unlock(c: PCashItem);
    procedure cash_read(c: PCashItem; len: Integer);
    procedure cached_read(offset: Int64; var buf; len: Integer);
    procedure update_dirty_block(c: PCashItem);
    procedure cash_write(blk: Cardinal; const original,data: TBytes; prior: Integer; var slot: Integer);
  private
    FCacheHits,FReads,FWrites: QWord;
    FLabel: UTF8String;
    FBlocks, FInodes, FInodeStart, FDataStart: Cardinal;
    FInodeMap: Int64;
    FFreeBlocks: Cardinal;
    FBlockCursor,FInodeCursor: Integer;
    procedure mount_super;
    function getindex(const node: TInode; var index: TBytes;
                      logical,requested: Integer; out count: Integer): Cardinal;
    procedure ReadAt(Offset: Int64; var Buf; Count: LongInt);
    procedure CheckAllocated(Map: Int64; Number: Cardinal);
    procedure CopyRange(const Node: TInode; Pos: Integer; var Buf: array of Byte;
                        Offset, Count: Integer; out Copied: Integer);
    function ReadNode(Number: Cardinal; out Node: TInode): TFileNode;
    function Contents(Number: Cardinal; Expected: TNodeKind): TBytes;
  public
    constructor CreateFat(const bytes: TBytes; writable: Boolean);
    constructor Create(const Image: string); overload;
    constructor Create(const Device: IBlockDevice; slots: Integer = 16; Blank: Boolean=False); overload;
    destructor Destroy; override;
    procedure MakeFS(const LabelText: UTF8String; Stamp: Cardinal);
    procedure Apply(var C: TFileChange);
    procedure LoadSuper;
    procedure EraseCache;
    procedure Flush;
    procedure SaveNew(const Path: string);
    property VolumeLabel: UTF8String read FLabel;
    property OpenInodes: TOpenInodes read FOpen;
    function Pin(const entry: TFileNode; writer: Boolean; out state: TFileDesc): Cardinal;
    function FreeBlocks: Cardinal;
    property BlockCount: Cardinal read FBlocks;
    property InodeCount: Cardinal read FInodes;
    function Find(const Path: UTF8String): TFileNode;
    function DirectoryBytes(Number: Cardinal): TBytes;
    function List(Number: Cardinal): TDirectory;
    function Attributes(Number: Cardinal): TFileNode;
    function ReadFile(Number: Cardinal): TBytes;
    procedure ReadRange(Number: Cardinal; Pos: Integer; var Buf: array of Byte;
                        Offset, Count: Integer; out Copied: Integer);
    property SectorsRead: QWord read FReads;
    property SectorsWritten: QWord read FWrites;
    property CacheHits: QWord read FCacheHits;
  end;

  TExHandle = LongInt;
  TRedirectMode = (redirectRead,redirectReplace,redirectAppend);
  TFileKey = packed record
    Inode,InodeGeneration: Cardinal;
    Driver: array[0..7] of AnsiChar;
    Device: Integer;
    VolumeGeneration: Cardinal;
  end;
  TResizeKind = (rsEOF,rsCut,rsExtend);
  TOpenState = TFileDesc;
  { A mounted filesystem can reject changes with K_write_pro. }
  IExVolume = interface
    function DiskTarget(const name: string; out target: TExcDisk; out canWrite: Boolean): Cardinal;
    function _openfh(const Key: TFileKey; out Chain: TDirectory): Cardinal;
    function Generation: Cardinal;
    function DevicePresent(const Name: string): Boolean;
    function PublishMessages(const Name: string; const Data: RawByteString; Owner: TObject): Cardinal;
    procedure RemoveMessages(Owner: TObject);
    function ReadMessages(const Name: string; out Data: RawByteString): Boolean;
    function RawDeviceKey(const Name: string): IInterface;
    function PublishDisk(const Name: string; const Media: ILiveDisk): Cardinal;
    function WithdrawDisk(const Media: ILiveDisk): Cardinal;
    function Device(Index: Integer): IExVolume;
    procedure Track(const Chain: TDirectory; Delta: Integer);
    function DoIO(const Name: string; var R: TXDRequest; var Bytes: array of Byte; sender: TPortDisk=nil): Cardinal;
    function Medium(const Name: string; var Data: TBytes; Op: TMediaOp): Cardinal;
    function FormatDevice(const Name,LabelText: string; Stamp: Cardinal; Confirmed: Boolean): Cardinal; overload;
    function FormatDevice(const Name,LabelText: string; Stamp: Cardinal; Confirmed: Boolean; var Media: ILiveDisk): Cardinal; overload;
    function Attach(const Chain: TDirectory; const Name: string; ReadOnly: Boolean; out LabelText: string; link: TPortDisk=nil): Cardinal;
    function Detach(const Point: TFileNode): Cardinal;
    function DiskStats: TDiskStats;
    function FlushVolume: Cardinal;
    function DiskUsage(out Available,Used: Integer): Cardinal;
    function InodeUsage(out Available,Total: Cardinal): Cardinal;
    function Writable: Boolean;
    function Pin(const Node: TFileNode; Writer: Boolean; out State: TOpenState): Cardinal;
    procedure Unpin(State: TOpenState; Writer: Boolean);
    function Apply(var Change: TFileChange): Cardinal;
    function ResolveMount(var node: TFileNode): Cardinal;
    function Attributes(Number: Cardinal; out Node: TFileNode): Cardinal;
    function Root(out Node: TFileNode): Cardinal;
    function DirectoryBytes(Number: Cardinal; out Data: TBytes): Cardinal;
    function List(Number: Cardinal; out Entries: TDirectory): Cardinal;
    function ReadAt(const Node: TFileNode; Pos: Integer; var Buf: array of Byte;
                    Offset, Count: Integer; out Copied: Integer): Cardinal;
  end;

  TChangeNotify = procedure(const volume: IExVolume) of object;
  TFileTable = class
  private
    FVolume: IExVolume;
    FUser: TUserCode;
    FCwd: TDirectory;
    FLast: TExHandle;
    FOpen: array of record
      Handle: TExHandle;
      Node: TFileNode;
      State: TOpenState;
      Writer: Boolean;
      Opens: Integer;
      Flags: Cardinal;
      Chain: TDirectory;
    end;
    function ApplyChange(const disk: IExVolume; var change: TFileChange): Cardinal;
    procedure DropPin(i: Integer);
    procedure CloseAll;
    function ListDir(const Node: TFileNode; out Entries: TDirectory): Cardinal;
    function ResolveFrom(const Base: TDirectory; const Path: UTF8String; out Chain: TDirectory): Cardinal;
    function CommitRewrite(const Node: TFileNode; Pin: TOpenState; const Data: TBytes; DataSize: Integer): Cardinal;
    function PinChain(const Chain: TDirectory; Writer: Boolean; Flags: Cardinal; out H: TExHandle): Cardinal;
    function Acquire(const Path: UTF8String; Directory,Writer: Boolean; out H: TExHandle): Cardinal;
    function Edit(Kind: TChangeKind; const Source,Target: UTF8String;
                  const Data: TBytes; DataSize: Integer; Hidden: Boolean=False;
                  NodeMask: Cardinal=$FA0; Created: Int64=-1; Modified: Int64=-1; DeferRemoval: Boolean=False): Cardinal;
    function GetCwd: UTF8String;

    function References(H: TExHandle): Integer;
    function Find(H: TExHandle; Closing: Boolean = False): Integer;
  public
    SyncWrites: Boolean;
    OnChange: TChangeNotify;
    constructor Create(const Volume: IExVolume; User: TUserCode = 0);
    destructor Destroy; override;
    function OpenRedirect(const Path: UTF8String; Mode: TRedirectMode; out H: TExHandle;
                          out Data: TBytes; out Len: Integer; out Dirty: Boolean): Cardinal;
    function OpenWriter(const Path: UTF8String; out H: TExHandle): Cardinal;
    function Rewrite(H: TExHandle; const Data: TBytes; DataSize: Integer): Cardinal;
    function Unlink(const Path: UTF8String): Cardinal;
    function CheckCreate(const Path: UTF8String): Cardinal;
    function CreateData(const Path: UTF8String; const Data: TBytes; DataSize: Integer; Hidden: Boolean=False; Created: Int64=-1; Modified: Int64=-1; Mask: Cardinal=$FA0): Cardinal;
    function DevicePresent(const Name: string): Boolean;
    function PublishMessages(const Name: string; const Data: RawByteString; Owner: TObject): Cardinal;
    procedure RemoveMessages(Owner: TObject);
    function ReadMessages(const Name: string; out Data: RawByteString): Boolean;
    function RawDeviceKey(const Name: string): IInterface;
    function PublishDisk(const Name: string; const Media: ILiveDisk): Cardinal;
    function WithdrawDisk(const Media: ILiveDisk): Cardinal;
    function GetFileKey(H: TExHandle; out Key: TFileKey): Cardinal;
    function OpenFileKey(const Key: TFileKey; out H: TExHandle): Cardinal;
    function IndependentTable: TFileTable;
    function Fork: TFileTable;
    function CreateAnonymous(Dir: TExHandle; Kind: TNodeKind; Size: Integer;
      Flags: Cardinal; const Ref: RawByteString; out H: TExHandle): Cardinal;
    function ResizeFile(H: TExHandle; Size: Integer; Kind: TResizeKind): Cardinal;
    function SetAttr(H: TExHandle; Attr: Integer; Value: Cardinal): Cardinal;
    function WriteAt(H: TExHandle; Pos: Integer; const Data: TBytes): Cardinal;
    function ChildPath(Dir: TExHandle; const Name: UTF8String; out Path: UTF8String): Cardinal;
    procedure SetPrivilege(Enabled: Boolean);
    property User: TUserCode read FUser write FUser;
    property Cwd: UTF8String read GetCwd;
    function PinChild(dir: TExHandle; const node: TFileNode; flags: Cardinal; out h: TExHandle): Cardinal;
    function HasAncestor(dir: TExHandle; const node: TFileNode; immediate: Boolean=False): Boolean;
    procedure MarkLinked(h: TExHandle; const name: UTF8String; hidden: Boolean);
    function LinkOpen(H: TExHandle; const Target: UTF8String; Hidden: Boolean): Cardinal;
    function MakeDir(const Path: UTF8String; Hidden: Boolean; Mask: Cardinal): Cardinal;
    function MakeNode(const Path: UTF8String; const DeviceName: RawByteString; Mask: Cardinal): Cardinal;
    function Protect(var Node: TFileNode; Value: Cardinal; Owner: Boolean): Cardinal;
    function CopyFile(const Source,Target: UTF8String; Options: TCopyOptions;
                      Owner: Integer; out Copied: Boolean): Cardinal;
    function Change(Kind: TChangeKind; const Source,Target: UTF8String; Hidden: Boolean=False): Cardinal;
    function DoIO(const Name: string; var R: TXDRequest; var Bytes: array of Byte): Cardinal;
    function Medium(const Name: string; var Data: TBytes; Op: TMediaOp): Cardinal;
    function FormatDevice(const Name,LabelText: string; Stamp: Cardinal; Confirmed: Boolean): Cardinal; overload;
    function FormatDevice(const Name,LabelText: string; Stamp: Cardinal; Confirmed: Boolean; var Media: ILiveDisk): Cardinal; overload;
    function Mount(const Path,Name: string; ReadOnly: Boolean; out LabelText: string): Cardinal;
    function Unmount(const Path: string): Cardinal;
    function ChDir(const Path: UTF8String): Cardinal;
    function DiskStats: TDiskStats;
    function Resolve(const Path: UTF8String; out Chain: TDirectory): Cardinal;
    function Stat(const Path: UTF8String; out Node: TFileNode): Cardinal;
    function StatForChange(const Path: UTF8String; var Node: TFileNode;
                           var VolumeGeneration: Cardinal; CheckPrevious: Boolean): Cardinal;
    function Flush(H: TExHandle): Cardinal;
    function DiskUsage(H: TExHandle; out Available,Used: Integer): Cardinal;
    function VolumeUsage(const Name: string; out Blocks,FreeBlocks,Files,FreeFiles: Cardinal): Cardinal;
    function OpenDir(const Path: UTF8String; out H: TExHandle): Cardinal;
    function ReadDirBytes(H: TExHandle; out Data: TBytes): Cardinal;
    function ReadDir(H: TExHandle; out Entries: TDirectory): Cardinal;
    function Open(const Path: UTF8String; out H: TExHandle): Cardinal;
    function OpenAt(Dir: TExHandle; const Name: UTF8String; Flags: Cardinal; out H: TExHandle): Cardinal;
    function Reopen(H: TExHandle): Cardinal;
    function State(H: TExHandle): Cardinal;
    function GetAttr(H: TExHandle; Attr: Integer; out Value: Cardinal): Cardinal;
    function Close(H: TExHandle): Cardinal;
    function Describe(H: TExHandle; out Node: TFileNode): Cardinal;
    function UserLock(H: TExHandle; K: TExKernel; Ticks: Integer): Cardinal;
    function UserUnlock(H: TExHandle; K: TExKernel): Cardinal;
    function PinnedInode(H: TExHandle): TOpenState;
    function SameFile(H,Other: TExHandle): Boolean;
    function SetTime(var Node: TFileNode; Creation: Boolean; Value: Cardinal): Cardinal;
    function Protection(H: TExHandle; out Bits: Cardinal): Cardinal;
    function Revision(H: TExHandle): QWord;
    function Size(H: TExHandle; out Bytes: Integer): Cardinal;
    function Read(H: TExHandle; Pos: Integer; var Buf: array of Byte;
                  Offset: Integer; var Count: Integer): Cardinal;
    function OpenCount: Integer;
  end;

  _FILE = LongInt;
  FHANDLE = packed record
    fsys: array[0..7] of AnsiChar;
    key: TFileKey;
  end;
  dnode = packed record
    name: array[0..31] of AnsiChar;
    rfe0: array[0..15] of AnsiChar;
    inod: LongInt;
    kind: Cardinal;
    rfe1: array[0..1] of LongInt;
  end;
  TDirScan = record
    parent,node: TFileNode;
    slot,vacant: Integer;
    rows: TBytes;
    raw: RawByteString;
  end;
  TExcVolume = class(TInterfacedObject, IExVolume)
  private
    FCatalogs: array of record
      Name: string;
      Data: RawByteString;
      Owner: TObject;
    end;
    FDevices: array of record
      Name,SaveAs: string;
      HostChain: TDirectory;
      Mounted: Boolean;
      LinkDevice: TPortDisk;  { retained by Disk.FDisk.FDevice }
      Driver: TXDDriver;
      LockKey: IInterface;
      Live: ILiveDisk;
      Disk: TExcVolume;
      Ref: IExVolume;
    end;
    FCwdRefs: array of Cardinal;
    FGeneration: Cardinal;
    FWritable,FWriteThrough: Boolean;
    FDisk: TExcDisk;
    FBacking: ILiveDisk;
    function mount_super(readOnly: Boolean; out lab: string; slots: Integer = 16): Cardinal;
    function unmount_super: Cardinal;
    function InUse(Number: Cardinal): Boolean;
  public
    constructor CreateFat(const bytes: TBytes; writableAccess: Boolean);
    constructor Create(const Image: string; AllowWrites: Boolean = False); overload;
    constructor Create(const Device: IBlockDevice; AllowWrites: Boolean = False; slots: Integer = 16;
                       WriteThrough: Boolean = False); overload;
    procedure AddDevice(const Name,Image,SaveAs: string; Raw: Boolean=False);
    procedure SaveDevices;
    function DiskTarget(const name: string; out target: TExcDisk; out canWrite: Boolean): Cardinal;
    function _openfh(const Key: TFileKey; out Chain: TDirectory): Cardinal;
    function Generation: Cardinal;
    function DevicePresent(const Name: string): Boolean;
    function PublishMessages(const Name: string; const Data: RawByteString; Owner: TObject): Cardinal;
    procedure RemoveMessages(Owner: TObject);
    function ReadMessages(const Name: string; out Data: RawByteString): Boolean;
    function RawDeviceKey(const Name: string): IInterface;
    function PublishDisk(const Name: string; const Media: ILiveDisk): Cardinal;
    function WithdrawDisk(const Media: ILiveDisk): Cardinal;
    function Device(Index: Integer): IExVolume;
    procedure Track(const Chain: TDirectory; Delta: Integer);
    function DoIO(const Name: string; var R: TXDRequest; var Bytes: array of Byte; sender: TPortDisk=nil): Cardinal;
    function Medium(const Name: string; var Data: TBytes; Op: TMediaOp): Cardinal;
    function FormatDevice(const Name,LabelText: string; Stamp: Cardinal; Confirmed: Boolean): Cardinal; overload;
    function FormatDevice(const Name,LabelText: string; Stamp: Cardinal; Confirmed: Boolean; var Media: ILiveDisk): Cardinal; overload;
    function Attach(const Chain: TDirectory; const DeviceName: string; ReadOnly: Boolean; out LabelText: string; link: TPortDisk=nil): Cardinal;
    function Detach(const Point: TFileNode): Cardinal;
    function DiskStats: TDiskStats;
    function FlushVolume: Cardinal;
    function DiskUsage(out Available,Used: Integer): Cardinal;
    function InodeUsage(out Available,Total: Cardinal): Cardinal;
    function Writable: Boolean;
    function Pin(const Node: TFileNode; Writer: Boolean; out State: TOpenState): Cardinal;
    procedure Unpin(State: TOpenState; Writer: Boolean);
    function Apply(var Change: TFileChange): Cardinal; virtual;
    procedure SaveNew(const Path: string);
    destructor Destroy; override;
    function ResolveMount(var node: TFileNode): Cardinal;
    function Attributes(Number: Cardinal; out Node: TFileNode): Cardinal;
    function Root(out Node: TFileNode): Cardinal;
    function DirectoryBytes(Number: Cardinal; out Data: TBytes): Cardinal;
    function List(Number: Cardinal; out Entries: TDirectory): Cardinal;
    function ReadAt(const Node: TFileNode; Pos: Integer; var Buf: array of Byte;
                    Offset, Count: Integer; out Copied: Integer): Cardinal;
  end;

  TRequestIO = procedure(var request: T_REQUEST; var data: array of Byte) of object;
  TDriverIO = procedure(var request: TXDRequest; var data: array of Byte) of object;
  TPort = class
    name: string;
    drn,opens: Integer;
    attached: TExcDisk; { borrowed while bound to an EXC cache }
    ownerTask: task_ptr;
    dead: Boolean;
    mode: Cardinal;
    host: TPort;
    io: TDriverIO;
    lock: mutex_rec;
    mounted: Boolean;
    requestIO: TRequestIO;
    procedure dispatch_disk(var r: TXDRequest; var data: array of Byte);
  end;
  TFileSystem = class;
  TPortDisk = class(TInterfacedObject,IBlockDevice)
  private
    owner: TFileSystem;
    port: TPort;
    info: string;
    backing: IBlockDevice;
    capacity: Int64;
    sector: Integer;
    protectedMedia,active: Boolean;
    function spec: Cardinal;
    function make_volume(const labelText: string): Cardinal;
    function start(const image: IBlockDevice; writable,ro: Boolean): Cardinal;
    function stop: Cardinal;
    procedure imageIO(var r: TXDRequest; var data: array of Byte);
    procedure transfer(op: Integer; offset: Int64; var data: TBytes);
  public
    function GetSize: Int64;
    procedure ReadAt(offset: Int64; var buf; count: Integer);
    procedure Reserve(page: Cardinal; const original: TBytes);
    procedure WriteSectors(page: Cardinal; first,count: Integer; const buf);
    procedure Replace(const image: TBytes);
    procedure SaveNew(const path: string);
  end;
  TFileLock = class
    refs: Integer;
    kernel: TKernel;
    ulock: mutex_rec;
  end;
  TDescriptor = class
    magic,flags: Cardinal;
    id,portRefs,pending,lockWaits: Integer;
    h: TExHandle;
    fileDesc: TFileDesc;  { owned for a port, borrowed for a regular handle }
    port: TPort;
    latch: TFileLock;
    mountPath: UTF8String;
    destructor Destroy; override;
  end;
  TMount = class
    path: UTF8String;
    port: TPort;
    fsname: string;
  end;
  { A filesystem supplies the mount and format operations for its devices.
    Directory and file operations go through the mounted IExVolume. }
  fsdesc0 = record
    mount: function(const path,device,info: string; ro: Boolean; out lab: string): Cardinal of object;
    unmount: function(const path: string; flush: Integer): Cardinal of object;
    makefs: function(const device,labelText: string; const bads: array of Integer): Cardinal of object;
    openfh: function(const key: TFileKey; out h: TExHandle): Cardinal of object;
    halt: signal_ptr;
  end;
  TRegistration = class
    name: string;
    fsd: fsdesc0;
    opens: Integer;
    ownerTask: task_ptr;
    dead: Boolean;
    waiter: signal_ptr;
  end;

  TFileSystem = class
  private
    files,ports,systems,mounts: TList;
    volumes: IExVolume;
    rootID,lastID,cacheSlots: Integer;
    rootName: string;
    rootLink: TPortDisk;
    rootHold: IBlockDevice;
    rootDisk: TExcDisk;
    procedure system_cash;
    procedure configured_root;
    function bind_root(p: TPort; const info: string; ro: Boolean; target: TExcDisk;
                       link: TPortDisk = nil; detail: PString = nil): Cardinal;
    procedure release_root;
  private
    updater: process;
    update: signal_rec;
    pending: array of IExVolume;
    function find(dir: _FILE; const name: RawByteString; writing: Boolean; out scan: TDirScan): Cardinal;
    function commit_dir(var change: TFileChange): Cardinal;
    procedure queue_dirty(const volume: IExVolume);
    procedure send_dirty(const volume: IExVolume);
    procedure sync_process;
    procedure sync_pending;
    function port_io(p: TPort; var r: TXDRequest; var data: array of Byte; link: TPortDisk): Cardinal;
    function register_port(const name,host: string; drn: Integer; mode: Cardinal;
                           io: TDriverIO; request: TRequestIO): Cardinal;
    procedure collect_port(p: TPort);
    procedure retire_port(p: TPort);
    procedure final_driver;
    procedure syslog_write(const text: RawByteString);
    function find_port(const name: string): TPort;
    procedure close_filesys(r: TRegistration);
    procedure final_filesys;
    function find_system(const name: string): TRegistration;
    function excmount(const path,device,info: string; ro: Boolean; out lab: string): Cardinal;
    function release_bad_files(device,flush: Integer): Cardinal;
    function excunmount(const path: string; flush: Integer): Cardinal;
    function excmakefs(const device,labelText: string; const bads: array of Integer): Cardinal;
    function excopenfh(const key: TFileKey; out h: TExHandle): Cardinal;
  protected
    k: TKernel;
    table: TFileTable;
    sectorsRead,sectorsWritten,cachedReads: QWord;
    function service_stats: TDiskStats;
    procedure check_p_stack(words: Integer);
    function read_blocks(d: TDescriptor; fpos: Integer; buf: ADDRESS; bpos: Integer; var len: Integer): Cardinal;
    function write_blocks(d: TDescriptor; fpos: Integer; buf: ADDRESS; bpos: Integer; var len: Integer): Cardinal;
    function link_entry(dir,f: _FILE; const name: RawByteString; hidden: Boolean): Cardinal;
    function unlink_entry(dir: _FILE; const name: RawByteString): Cardinal;
    function descriptor(f: _FILE): TDescriptor;
    function regular(f: _FILE): TExHandle;
    function publish(h: TExHandle; port: TPort; flags: Cardinal): _FILE;
    function child(dir: _FILE; const name: RawByteString; out path: UTF8String): Cardinal;
    function mount_path(const path: UTF8String; dev: _FILE; const fsname,info: string;
                        out lab: string; ro: Boolean): Cardinal;
    function detach_path(const path: UTF8String; flush: Integer; byHandle: Boolean=False): Cardinal;
  public
    constructor Create(kernel: TKernel; const volume: IExVolume);
    function open_root(const name,info: string; ro: Boolean): Cardinal;
    function open_block_root(const name: string; const device: IBlockDevice;
                             writable: Boolean; out volume: IExVolume; out detail: string): Cardinal;
    destructor Destroy; override;
    function define_filesys(const name: string; const fs: fsdesc0): Cardinal;
    function remove_filesys(const name: string): Cardinal;
    function define_disk_driver(const name,host: string; drn: Integer; io: TRequestIO): Cardinal;
    function define_driver(const name,host: string; drn: Integer; mode: Cardinal; io: TDriverIO): Cardinal;
    function remove_driver(const name: string): Cardinal;
    function move_dir(src: _FILE; const fname: RawByteString; dst: _FILE;
                      const tname: RawByteString; hid: Boolean): Cardinal;
    function openfile(dir: _FILE; out f: _FILE; const name: RawByteString; flags: Cardinal): Cardinal;
    function openfhandle(out f: _FILE; const fh: FHANDLE): Cardinal;
    function opendev(out f: _FILE; const dev: string; mode: Cardinal): Cardinal;
    function mountdev(dev: _FILE): Cardinal;
    function umountdev(dev: _FILE): Cardinal;
    function getroot: _FILE;
    function makefs(dev: _FILE; const fsname,labelText: string; const bads: array of Integer): Cardinal;
    function mount0(out root: _FILE; dev,host: _FILE; const fsname,info: string;
                    out lab: string; ro: Boolean): Cardinal;
    function unmount0(dir: _FILE; flush: Integer): Cardinal;
    function close(f: _FILE): Cardinal;
    function reopen(f: _FILE): Cardinal;
    function doio(f: _FILE; var r: TXDRequest; var data: array of Byte): Cardinal;
  end;

function hash_name(out name: RawByteString; const fname: RawByteString): Integer;
function CopyFileName(const Source: RawByteString; Capacity: Integer; out Name: RawByteString): Cardinal;
function DecodeKOI8(const Data: TBytes; Start, Count: SizeInt): UTF8String;
implementation
uses ExDefErrors, ExXDImage, fpwidestring, cpkoi8_r, DateUtils;

{$I osfsdisk.inc}

{$I osfilesystem_table.inc}
{$I osfilesystem_handles.inc}

{$I osfilesystem_driver.inc}
{$I osfilesystem_volumes.inc}
{$I osfilesystem_boot.inc}

function hash_name(out name: RawByteString; const fname: RawByteString): Integer;
var i,h: Integer;
begin
  name := ''; h := 0; i := 0;
  while (i<Length(fname)) and (fname[i+1]<>#0) do begin
    if (i>=31) or (fname[i+1] in [' ','/',':','\']) then Exit(-1);
    Inc(h,Ord(fname[i+1])-32+i); Inc(i);
  end;
  if i=0 then Exit(-1);
  name := Copy(fname,1,i);
  if name='..' then Exit(0);
  Result := (Abs(h) mod 64+Abs(h) div 32) mod 64;
end;

function decode_name(const raw: RawByteString): UTF8String;
var data: TBytes;
begin
  SetLength(data,Length(raw));
  if Length(raw)>0 then Move(raw[1],data[0],Length(raw));
  Result := DecodeKOI8(data,0,Length(data));
end;

destructor TDescriptor.Destroy;
begin
  if port<>nil then fileDesc.Free;
  if latch<>nil then begin
    Dec(latch.refs);
    if latch.refs=0 then begin
      latch.kernel.retire_mutex(latch.ulock);
      latch.Free;
    end;
  end;
  inherited Destroy;
end;

{ osFileSystem.m: send_dirty and sync_process. A volume owns its dirty
  sector masks. Queue it once and hold its reference until it is flushed. }
procedure TFileSystem.queue_dirty(const volume: IExVolume);
var i: Integer;
begin
  for i:=0 to High(pending) do if pending[i]=volume then Exit;
  SetLength(pending,Length(pending)+1);
  pending[High(pending)] := volume;
end;

procedure TFileSystem.send_dirty(const volume: IExVolume);
var wake: Boolean;
begin
  wake := (Length(pending)=0) or (update.queue<>nil);
  queue_dirty(volume);
  if wake then k.send(update);
end;

procedure TFileSystem.sync_pending;
var batch: array of IExVolume; i: Integer;
begin
  { A driver can yield. Edits made during a drain belong to the next batch. }
  batch := pending;
  pending := nil;
  for i:=0 to High(batch) do
    if batch[i].FlushVolume<>K_ok then queue_dirty(batch[i]);
end;

procedure TFileSystem.sync_process;
begin
  k.set_prio(k.active,-1);
  while True do begin
    k.active.backgroundTimer := True;
    try k.wait_del(200,update)
    finally k.active.backgroundTimer := False end;
    sync_pending;
  end;
end;

constructor TFileSystem.Create(kernel: TKernel; const volume: IExVolume);
var fs: fsdesc0; target: TExcDisk; writable: Boolean; p: TPort; code: Cardinal;
begin
  inherited Create;
  k := kernel;
  volumes := volume;
  table := TFileTable.Create(volume);
  system_cash;
  files := TList.Create; ports := TList.Create;
  systems := TList.Create; mounts := TList.Create;
  fs := Default(fsdesc0);
  fs.mount := @excmount; fs.unmount := @excunmount;
  fs.makefs := @excmakefs; fs.openfh := @excopenfh;
  code := define_filesys('EXC',fs);
  if code<>K_ok then raise EXDError.CreateFmt('Cannot install EXC (%x)',[Int64(code)]);
  if volume<>nil then begin
    code := volume.DiskTarget('',target,writable);
    if code=K_ok then begin
      p := TPort.Create;
      p.host := p; p.mode := disk;
      k.ini_mutex(p.lock);
      try
        code := bind_root(p,'',not writable,target);
      finally
        if not p.mounted then p.Free;
      end;
    end;
    if code<>K_ok then raise EXDError.CreateFmt('Cannot mount EXC root (%x)',[Int64(code)]);
  end;
  k.ini_signal(update,0,0);
  if k.make_service(updater,@sync_process,1024)<>K_ok then
    raise EOutOfMemory.Create('Cannot allocate filesystem sync process');
  table.OnChange := @send_dirty;
  k.start(updater);
end;

destructor TFileSystem.Destroy;
  procedure disposeList(list: TList);
  var i: Integer;
  begin
    if list=nil then Exit;
    for i:=list.Count-1 downto 0 do TObject(list[i]).Free;
    list.Free;
  end;
var i: Integer; m: TMount; r: TRegistration;
begin
  if k<>nil then k.detach_callbacks(Self);
  if table<>nil then table.CloseAll;
  { EXC unmount still scans descriptors for failed final closes. }
  if mounts<>nil then for i:=mounts.Count-1 downto 0 do begin
    m := TMount(mounts[i]);
    r := find_system(m.fsname);
    r.fsd.unmount(m.path,0);
    close_filesys(r);
  end;
  disposeList(files);
  FreeAndNil(table);
  if updater<>nil then begin
    k.stop(updater,True);
    k.rem_process(updater);
    sync_pending;
  end;
  release_root;
  disposeList(mounts); disposeList(ports); disposeList(systems);
  inherited Destroy;
end;

function TFileSystem.descriptor(f: _FILE): TDescriptor;
var i: Integer;
begin
  table.User := Word(k.self_task.user);
  for i:=0 to files.Count-1 do begin
    Result := TDescriptor(files[i]);
    if (Result.id=f) and (Result.magic=FMAGIC) then Exit;
  end;
  Result := nil;
end;

function TFileSystem.regular(f: _FILE): TExHandle;
var d: TDescriptor;
begin
  d := descriptor(f);
  if d=nil then Exit(0);
  Result := d.h;
end;

function TFileSystem.publish(h: TExHandle; port: TPort; flags: Cardinal): _FILE;
var d,other: TDescriptor; i: Integer;
begin
  { PinChild and OpenFileKey can return a handle with its reference already held. }
  if port=nil then
    for i:=0 to files.Count-1 do begin
      other := TDescriptor(files[i]);
      if other.h=h then Exit(other.id);
    end;
  d := TDescriptor.Create;
  Inc(lastID); d.id := lastID; d.magic := FMAGIC;
  d.h := h; d.port := port; d.flags := flags;
  if port<>nil then begin
    d.fileDesc := TFileDesc.CreatePort;
    Inc(port.opens); d.portRefs := 1;
  end else d.fileDesc := table.PinnedInode(h);
  for i:=0 to files.Count-1 do begin
    other := TDescriptor(files[i]);
    if ((port<>nil) and (port=other.port)) or ((d.fileDesc<>nil) and (d.fileDesc=other.fileDesc)) then begin
      d.latch := other.latch; Break;
    end;
  end;
  if d.latch=nil then begin
    d.latch := TFileLock.Create; d.latch.kernel := k; k.ini_mutex(d.latch.ulock);
  end;
  Inc(d.latch.refs);
  files.Add(d); Result := d.id;
end;

function TFileSystem.service_stats: TDiskStats;
begin
  Result.CacheWords := cacheSlots*1024;
  Result.SectorsRead := LongInt(sectorsRead and $FFFFFFFF);
  Result.SectorsWritten := LongInt(sectorsWritten and $FFFFFFFF);
  Result.CachedReads := LongInt(cachedReads and $FFFFFFFF);
end;

procedure TFileSystem.check_p_stack(words: Integer);
var p: process;
begin
  p := k.active;
  { The dispatcher runs on the host stack without a Kronos workspace. }
  if (p<>k.task0.prs) and (Int64(p.pp.S)+words>p.pp.H) then
    k.trap(K_pstk_overflow);
end;

function TFileSystem.getroot: _FILE;
var h: TExHandle;
begin
  configured_root;
  if descriptor(rootID)=nil then begin
    if table.OpenDir('/',h)<>K_ok then Exit(0);
    rootID := publish(h,nil,0);
  end;
  Result := rootID;
end;

function TFileSystem.child(dir: _FILE; const name: RawByteString; out path: UTF8String): Cardinal;
var raw: RawByteString; h: TExHandle;
begin
  h := regular(dir);
  if h=0 then Exit(K_bad_desc);
  if hash_name(raw,name)<0 then Exit(K_bad_name);
  Result := table.ChildPath(h,decode_name(raw),path);
end;

function TFileSystem.openfile(dir: _FILE; out f: _FILE; const name: RawByteString; flags: Cardinal): Cardinal;
var h,parent: TExHandle; raw: RawByteString; scan: TDirScan;
begin
  check_p_stack(128);
  f := 0;
  configured_root;
  if dir=0 then begin
    if flags and fsys=0 then Exit(K_not_dir);
    for h:=0 to mounts.Count-1 do
      if not TMount(mounts[h]).port.dead and (TMount(mounts[h]).port.name=name) then begin
        table.User := Word(k.self_task.user);
        Result := table.OpenDir(TMount(mounts[h]).path,parent);
        if Result=K_ok then f := publish(parent,nil,flags);
        Exit;
      end;
    Exit(K_no_entry);
  end;
  parent := regular(dir);
  if parent=0 then Exit(K_bad_desc);
  if hash_name(raw,name)<0 then Exit(K_bad_name);
  if raw='..' then
    Result := table.OpenAt(parent,decode_name(raw),flags,h)
  else begin
    Result := find(dir,raw,False,scan);
    if Result<>K_ok then Exit;
    Result := table.PinChild(parent,scan.node,flags,h);
    if (Result=K_inv_op) and (scan.node.Kind=nkEscape) then begin
      Result := opendev(f,scan.node.DeviceRef,flags);
      if Result=K_ok then descriptor(f).fileDesc.inheritNode(scan.node);
      Exit;
    end;
  end;
  if Result=K_ok then f := publish(h,nil,flags);
end;

{$I osfilesystem_dirs.inc}
{$I osfilesystem_io.inc}

function TFileSystem.reopen(f: _FILE): Cardinal;
var d: TDescriptor;
begin
  d := descriptor(f);
  if d=nil then Exit(K_bad_desc);
  if d.port=nil then Exit(table.Reopen(d.h));
  if d.portRefs=High(Integer) then Exit(K_not_enough);
  Inc(d.portRefs); Result := K_ok;
end;

function TFileSystem.close(f: _FILE): Cardinal;
var d: TDescriptor;
begin
  check_p_stack(128);
  d := descriptor(f);
  if d=nil then Exit(K_bad_desc);
  if d.portRefs>1 then begin Dec(d.portRefs); Exit(K_ok) end;
  if (d.port=nil) and (table.References(d.h)>1) then Exit(table.Close(d.h));
  if (d.pending<>0) or ((d.lockWaits<>0) and (d.latch.refs>1)) then Exit(K_busy);
  if d.port=nil then begin
    Result := table.Close(d.h);
    if Result<>K_ok then Exit;
  end else begin
    Dec(d.port.opens);
    collect_port(d.port);
    Result := K_ok;
  end;
  files.Remove(d); d.magic := 0; d.Free;
end;

{$I osfilesystem_devices.inc}
end.
