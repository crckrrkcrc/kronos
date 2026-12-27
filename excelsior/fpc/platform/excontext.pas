unit ExContext;
{$mode objfpc}{$H+}
{$if defined(CPUARM) and (defined(ULTIBO) or defined(EX_RPI_BARE)) and not defined(EX_RPI_THREAD_CONTEXT)}
  {$define EX_ARM_CONTEXT}
{$endif}
interface

uses Classes, SysUtils;

const ProcessStackBytes = 512*1024;

type
  EContextClosed = class(Exception);
{$ifdef EX_ARM_CONTEXT}
  TExContext = class(TObject)
  private
  type
      TContextState = record
        Registers: array[4..11] of LongWord;
        SP, LR, FPSCR: LongWord;
        TLS: Pointer;
        VFP: array[8..15] of QWord;
      end;
  private
    FHost, FProcess: TContextState;
    FStack: Pointer;
    FSize, FOwner: SizeUInt;
    FPreemptState: LongWord;
    {$ifdef EX_RPI_BARE}
    FTextStart,FTextEnd: PtrUInt;
    {$endif}
    FStarted, FRunning, FTerminated: Boolean;
{$else}
  { One host stack per process. Only the dispatcher or the selected stack runs
    user code. Both events are auto-reset and carry a single handoff. }
  TExContext = class(TThread)
  private
    FEnter, FReturn: PRTLEvent;
{$endif}
    FBody: TThreadMethod;
    FDone: Boolean;
    FError: string;
{$ifdef EX_ARM_CONTEXT}
    procedure RunBody;
{$endif}
  protected
{$ifdef EX_ARM_CONTEXT}
    procedure Execute;
  public
    FallbackClock: TThreadMethod;
    procedure Terminate;
{$else}
    procedure Execute; override;
{$endif}
  public
    constructor Create(Body: TThreadMethod; StackWords: Integer = 0);
    destructor Destroy; override;
    procedure RunSlice;
    procedure YieldToHost;
    property Done: Boolean read FDone;
    property Error: string read FError;
  end;

implementation
{$ifdef EX_ARM_CONTEXT}
{$i excontext_arm.inc}
{$else}


constructor TExContext.Create(Body: TThreadMethod; StackWords: Integer = 0);
begin
  if StackWords>ProcessStackBytes div 4 then
    inherited Create(True,SizeUInt(StackWords)*4)
  else inherited Create(True,ProcessStackBytes);
  FBody := Body;
  FEnter := RTLEventCreate;
  FReturn := RTLEventCreate;
  Start;
end;

destructor TExContext.Destroy;
begin
  { The controller owns the baton here. Unwind a parked stack before freeing it. }
  Terminate;
  if FEnter <> nil then RTLEventSetEvent(FEnter);
  inherited Destroy;
  if FEnter <> nil then RTLEventDestroy(FEnter);
  if FReturn <> nil then RTLEventDestroy(FReturn);
end;

procedure TExContext.Execute;
begin
  try
    RTLEventWaitFor(FEnter);
    if not Terminated then FBody();
  except
    on EContextClosed do ;
    on E: Exception do FError := E.ClassName + ': ' + E.Message;
    else FError := 'Unhandled process failure';
  end;
  FDone := True;
  RTLEventSetEvent(FReturn);
end;

procedure TExContext.RunSlice;
begin
  RTLEventSetEvent(FEnter);
  RTLEventWaitFor(FReturn);
end;

procedure TExContext.YieldToHost;
begin
  if Terminated then raise EContextClosed.Create('Process stopped');
  RTLEventSetEvent(FReturn);
  RTLEventWaitFor(FEnter);
  if Terminated then raise EContextClosed.Create('Process stopped');
end;

{$endif}
end.
