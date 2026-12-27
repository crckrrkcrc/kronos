unit ExRpiDrivers;
{$mode objfpc}{$H+}{$B-}
interface
uses osBoot, osFiles, ExXDDriver;

type
  TRpiPort = (console,syslog{$ifdef EX_BARE_GUI},keyboard,mouse,screen{$endif});
  TRpiDrivers = class(TBootPorts)
  private
    Service: TFiles;
    Handles: array[TRpiPort] of osFiles.TFile;
    Installed: set of TRpiPort;
    {$ifdef EX_RPI_TEST_CONTEXT}
    DidRead,DidWrite: Boolean;
    procedure CheckTerminal;
    {$endif}
    procedure TerminalIO(var R: TXDRequest; var Data: array of Byte);
    {$ifdef EX_BARE_GUI}
    procedure KeyboardIO(var R: TXDRequest; var Data: array of Byte);
    procedure MouseIO(var R: TXDRequest; var Data: array of Byte);
    procedure ScreenIO(var R: TXDRequest; var Data: array of Byte);
    {$endif}
  public
    procedure Attach(Files: TFiles); override;
    procedure Detach; override;
  end;

function RpiFiles: TFiles;
function RpiPortPresent(const Name: string): Boolean;
function RpiRequestBuffer(const Name: string; var R: TXDRequest; out Offset,Bytes: Integer): Cardinal;
function PortIO(Port: TRpiPort; var R: TXDRequest; var Data: array of Byte): Cardinal;
{$ifdef EX_BARE_GUI}
function PortKey(out Code: Integer; Poll: Boolean): Boolean;
procedure FlushPortKeys;
function PortMouse(out DX,DY,Buttons: Integer; Poll: Boolean): Boolean;
procedure ScreenFill(X,Y,W,H: Integer; Ink: Cardinal);
procedure ScreenPut(X,Y,W,H: Integer; Source: Pointer);
procedure ScreenConsole(Visible: Boolean);
{$endif}

implementation
uses SysUtils, osFileSystem, ExDefErrors, ExDefRequest, ExTerminal
     {$ifdef EX_BARE_GUI}, ExBareDisplay, ExBareUSB{$endif};

const
  Names: array[TRpiPort] of ShortString = ('tty0','SYSLOG0'
    {$ifdef EX_BARE_GUI},'key0','mou0','scr0'{$endif});
var
  Active: TRpiDrivers;

function RpiFiles: TFiles;
begin
  if Active=nil then Exit(nil);
  Result:=Active.Service;
end;

function RpiPortPresent(const Name: string): Boolean;
var Port: TRpiPort;
begin
  if Active<>nil then begin
    if Name='xd1' then Exit(True);
    for Port:=Low(TRpiPort) to High(TRpiPort) do
      if Names[Port]=Name then Exit(True);
  end;
  Result:=False;
end;

{$I exrpirequest.inc}

function PortIO(Port: TRpiPort; var R: TXDRequest; var Data: array of Byte): Cardinal;
begin
  Result:=Active.Service.doio(Active.Handles[Port],R,Data);
end;

procedure Check(Code: Cardinal; const Name: string);
begin
  if Code<>K_ok then raise EInOutError.CreateFmt('Device %s failed (%x)',[Name,Int64(Code)]);
end;

procedure TRpiDrivers.Attach(Files: TFiles);
  procedure Install(Port: TRpiPort; Mode: Cardinal; Handler: TDriverIO);
  var Host: string;
  begin
    { SYSLOG shares the terminal. The GUI ports also share USB state and
      the visible cursor. One reentrant host mutex serializes these calls. }
    if Port=console then Host:='' else Host:=Names[console];
    Check(Service.define_driver(Names[Port],Host,0,Mode,Handler),Names[Port]);
    Include(Installed,Port);
    Check(Service.open_dev(Handles[Port],Names[Port],0),Names[Port]);
  end;
begin
  if (Files=nil) or (Active<>nil) then raise EInvalidOp.Create('Invalid RPi driver attachment');
  Service:=Files;
  try
    Install(console,tty,@TerminalIO);
    Install(syslog,tty,@TerminalIO);
    {$ifdef EX_BARE_GUI}
    Install(keyboard,tty,@KeyboardIO);
    Install(mouse,spec,@MouseIO);
    Install(screen,spec,@ScreenIO);
    {$endif}
    {$ifdef EX_RPI_TEST_CONTEXT}CheckTerminal;{$endif}
    Active:=Self;
  except
    Detach;
    raise;
  end;
end;

procedure TRpiDrivers.Detach;
var Port: TRpiPort;
begin
  if Service=nil then Exit;
  if Active=Self then Active:=nil;
  for Port:=High(TRpiPort) downto Low(TRpiPort) do
    if Port in Installed then begin
      if Handles[Port]<>0 then Service.close(Handles[Port]);
      Service.remove_driver(Names[Port]);
      Exclude(Installed,Port);
      Handles[Port]:=0;
    end;
  Service:=nil;
  {$ifdef EX_RPI_TEST_CONTEXT}
  if DidRead and DidWrite then WriteLn('tty0 doio OK');
  {$endif}
end;

procedure TRpiDrivers.TerminalIO(var R: TXDRequest; var Data: array of Byte);
begin
  ExTerminal.BareTerminalIO(R,Data);
  {$ifdef EX_RPI_TEST_CONTEXT}
  if (R.Res=K_ok) and (R.Len>0) then begin
    if R.Op=rqRead then DidRead:=True;
    if R.Op=rqWrite then DidWrite:=True;
  end;
  {$endif}
end;

{$ifdef EX_RPI_TEST_CONTEXT}
procedure TRpiDrivers.CheckTerminal;
var F: osFiles.TFile; R: TXDRequest; Buf: array[0..0] of Byte;
begin
  DidRead:=False;
  DidWrite:=False;
  Check(Service.open_dev(F,'tty0',0),'reopen tty0');
  try
    R:=Default(TXDRequest);
    R.Op:=rqWrite;
    R.Len:=2;
    if Service.doio(F,R,Buf)<>K_bad_parm then
      raise EInvalidOp.Create('tty0 accepted a short buffer');
    R.Op:=K_CONTROL;
    if Service.doio(F,R,Buf)<>K_inv_op then
      raise EInvalidOp.Create('tty0 accepted unsupported info');
    R.Op:=rqWrite;
    R.Pos:=High(Integer);
    R.Len:=1;
    if Service.doio(F,R,Buf)<>K_bad_parm then
      raise EInvalidOp.Create('tty0 accepted invalid position');
    R.Pos:=1;
    R.Len:=0;
    Check(Service.doio(F,R,Buf),'empty tty0 suffix');
    R.Op:=rqReady;
    R.Ofs:=1;
    Check(Service.doio(F,R,Buf),'tty0 ready');
  finally
    Check(Service.close(F),'close tty0');
  end;
end;
{$endif}

{$ifdef EX_BARE_GUI}
{$I exrpiinput.inc}
{$I exrpiscreen.inc}
{$endif}
end.
