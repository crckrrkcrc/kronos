unit Tasks;
{$mode objfpc}{$H+}
interface

uses ExArmShell, ExArmShellTools;

const
  ShellLineLimit = ExArmShell.ShellLineLimit;

type
  TLoginState = (loginRetry=ExArmShell.loginRetry,
                 loginChallenge=ExArmShell.loginChallenge,
                 loginReady=ExArmShell.loginReady);
  TVarKind = (varMissing=ExArmShellTools.varMissing,
              varPublic=ExArmShellTools.varPublic,
              varPrivate=ExArmShellTools.varPrivate);
  TJobAction = (jobWait,jobStop,jobKill);
  TToolVar = ExArmShellTools.TToolVar;
  TToolHeap = ExArmShellTools.TToolHeap;
  TToolMemory = ExArmShellTools.TToolMemory;
  TToolTask = ExArmShellTools.TToolTask;
  TToolMount = ExArmShellTools.TToolMount;
  TToolLoad = ExArmShellTools.TToolLoad;

{ The session selects the permitted operations when the command starts.
  Borrowed strings expire on the next string export. StdIO preserves them. }
function Interactive: Boolean;
procedure Prompt;
function Key: LongInt;
procedure Echo(Data: PAnsiChar; Count: LongInt);
procedure Dispatch(Line: PAnsiChar; Count: LongInt);
function Batch: Boolean;
function LoginName: TLoginState;
function LoginPassword: TLoginState;
procedure LoginStart;

function IntegerArg(Index: LongInt): LongInt;
function MaxDelay: LongInt;
procedure Delay(Seconds: LongInt);
procedure HeapInfo(out Heap: TToolHeap);
procedure MemoryInfo(out Info: TToolMemory);
function History(Id: LongInt): PAnsiChar;
function LastError: PAnsiChar;
function SelfId: LongInt;
function Job(Index: LongInt; out Line: PAnsiChar): Boolean;
procedure Signal(Action: TJobAction; Id: LongInt);
procedure WaitAll;
{ ListTasks creates the snapshot used by TaskAt and TaskById. }
function ListTasks(WithUsers: Boolean): LongInt;
procedure TaskAt(Index: LongInt; out Item: TToolTask);
function TaskById(Id: LongInt; out Item: TToolTask): Boolean;
procedure LoadOptions(out Options: TToolLoad);
procedure LoadCode(Index: LongInt);

procedure Mount(var Request: TToolMount; ReadOnly: Boolean);
procedure Unmount(Dir: PAnsiChar);
procedure ChDir(Dir: PAnsiChar);
function ReadVar(var Item: TToolVar): TVarKind;
{ False ends enumeration. A nil key denotes a skipped entry. }
function MatchVar(Index: LongInt; out Key: PAnsiChar): Boolean;
procedure PutVar(constref Item: TToolVar; Local: Boolean);
procedure RemoveVar(Key: PAnsiChar);
procedure ChangePrivilege;
procedure EndSession;
function ReadHome(out Dir: PAnsiChar): Boolean;
procedure HomeText(Text: PAnsiChar);
procedure UseHome;

implementation

uses ExProgram;

function Interactive: Boolean;
begin
  Result := CurrentApi^.Service(shInteractive,0,nil)<>0
end;

procedure Prompt;
begin
  CurrentApi^.Service(shPrompt,0,nil)
end;

function Key: LongInt;
begin
  Result := CurrentApi^.Service(shKey,0,nil)
end;

procedure Echo(Data: PAnsiChar; Count: LongInt);
begin
  CurrentApi^.Service(shEcho,Count,Data)
end;

procedure Dispatch(Line: PAnsiChar; Count: LongInt);
begin
  CurrentApi^.Service(shDispatch,Count,Line)
end;

function Batch: Boolean;
begin
  Result := CurrentApi^.Service(shBatch,0,nil)<>0
end;

function LoginName: TLoginState;
begin
  Result := TLoginState(CurrentApi^.Service(shLoginName,0,nil))
end;

function LoginPassword: TLoginState;
begin
  Result := TLoginState(CurrentApi^.Service(shLoginPassword,0,nil))
end;

procedure LoginStart;
begin
  CurrentApi^.Service(shLoginStart,0,nil)
end;

function IntegerArg(Index: LongInt): LongInt;
begin
  Result := CurrentApi^.Service(shInteger,Index,nil)
end;

function MaxDelay: LongInt;
begin
  Result := CurrentApi^.Service(shMaxDelay,0,nil)
end;

procedure Delay(Seconds: LongInt);
begin
  CurrentApi^.Service(shDelay,Seconds,nil)
end;

procedure HeapInfo(out Heap: TToolHeap);
begin
  CurrentApi^.Service(shHeap,0,@Heap)
end;

procedure MemoryInfo(out Info: TToolMemory);
begin
  { Older kernels only return the heap counters. }
  Info.Physical := 0;
  Info.Arm := 0;
  Info.Video := 0;
  CurrentApi^.Service(shHeap,SizeOf(Info),@Info)
end;

function History(Id: LongInt): PAnsiChar;
begin
  CurrentApi^.Service(shHistory,Id,@Result)
end;

function LastError: PAnsiChar;
begin
  CurrentApi^.Service(shLastError,0,@Result)
end;

function SelfId: LongInt;
begin
  Result := CurrentApi^.Service(shTaskId,0,nil)
end;

function Job(Index: LongInt; out Line: PAnsiChar): Boolean;
begin
  Result := CurrentApi^.Service(shJob,Index,@Line)<>0
end;

procedure Signal(Action: TJobAction; Id: LongInt);
begin
  case Action of
    jobWait: CurrentApi^.Service(shWait,Id,nil);
    jobStop: CurrentApi^.Service(shStop,Id,nil);
    jobKill: CurrentApi^.Service(shKill,Id,nil)
  end
end;

procedure WaitAll;
begin
  Signal(jobWait,-1)
end;

function ListTasks(WithUsers: Boolean): LongInt;
begin
  Result := CurrentApi^.Service(shTasks,Ord(WithUsers),nil)
end;

procedure TaskAt(Index: LongInt; out Item: TToolTask);
begin
  CurrentApi^.Service(shTask,Index,@Item)
end;

function TaskById(Id: LongInt; out Item: TToolTask): Boolean;
begin
  Result := CurrentApi^.Service(shTaskById,Id,@Item)<>0
end;

procedure LoadOptions(out Options: TToolLoad);
begin
  CurrentApi^.Service(shLoadOptions,0,@Options)
end;

procedure LoadCode(Index: LongInt);
begin
  CurrentApi^.Service(shLoadCode,Index,nil)
end;

procedure Mount(var Request: TToolMount; ReadOnly: Boolean);
begin
  CurrentApi^.Service(shMount,Ord(ReadOnly),@Request)
end;

procedure Unmount(Dir: PAnsiChar);
begin
  CurrentApi^.Service(shUnmount,0,Dir)
end;

procedure ChDir(Dir: PAnsiChar);
begin
  CurrentApi^.Service(shChDir,0,Dir)
end;

function ReadVar(var Item: TToolVar): TVarKind;
begin
  Result := TVarKind(CurrentApi^.Service(shReadVar,0,@Item))
end;

function MatchVar(Index: LongInt; out Key: PAnsiChar): Boolean;
begin
  Result := CurrentApi^.Service(shMatchVar,Index,@Key)<>0
end;

procedure PutVar(constref Item: TToolVar; Local: Boolean);
begin
  CurrentApi^.Service(shPutVar,Ord(Local),@Item)
end;

procedure RemoveVar(Key: PAnsiChar);
begin
  CurrentApi^.Service(shRemoveVar,0,Key)
end;

{ The kernel determines the direction from the loaded command (su or us). }
procedure ChangePrivilege;
begin
  CurrentApi^.Service(shPrivilege,0,nil)
end;

procedure EndSession;
begin
  CurrentApi^.Service(shEndSession,0,nil)
end;

function ReadHome(out Dir: PAnsiChar): Boolean;
begin
  Result := CurrentApi^.Service(shReadHome,0,@Dir)<>0
end;

procedure HomeText(Text: PAnsiChar);
begin
  CurrentApi^.Service(shHomeText,0,Text)
end;

procedure UseHome;
begin
  CurrentApi^.Service(shUseHome,0,nil)
end;

end.
