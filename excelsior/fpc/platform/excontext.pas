unit ExContext;
{$mode objfpc}{$H+}
interface

uses Classes, SysUtils;

const ProcessStackBytes = 512*1024;

type
  EContextClosed = class(Exception);
  { One host stack per process. Only the dispatcher or the selected stack runs
    user code. Both events are auto-reset and carry a single handoff. }
  TExContext = class(TThread)
  private
    FEnter, FReturn: PRTLEvent;
    FBody: TThreadMethod;
    FDone: Boolean;
    FError: string;
  protected
    procedure Execute; override;
  public
    constructor Create(Body: TThreadMethod; StackWords: Integer = 0);
    destructor Destroy; override;
    procedure RunSlice;
    procedure YieldToHost;
    property Done: Boolean read FDone;
    property Error: string read FError;
  end;

implementation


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

end.
