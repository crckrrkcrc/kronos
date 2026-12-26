unit ExCPD;
{$mode objfpc}{$H+}
interface
uses ExMouseQQ, ExTskEnv;

type
  TCPD = class
  private
    Env: TExEnvironment;
    Devices: array of TMouseQQ;
    Device: TMouseQQ;
    Saved: TPointerState;
    FError: Cardinal;
    function Started: Boolean;
    function GetState: TPointerState;
    function GetDone: Boolean;
  public
    constructor Create(Environment: TExEnvironment; const Drivers: array of TMouseQQ);
    destructor Destroy; override;
    procedure Attach(const Name: string);
    procedure Nop;
    procedure Ioctl(Op: Integer; var Info: TPointerState);
    procedure Reset;
    procedure Restore(Info: TPointerState);
    function Ready: Integer;
    procedure Wait(Ms: Integer);
    procedure Read(out X,Y: Integer; out Keys: Cardinal);
    property Done: Boolean read GetDone;
    property Error: Cardinal read FError;
    property State: TPointerState read GetState;
  end;

implementation
uses ExDefErrors;

constructor TCPD.Create(Environment: TExEnvironment; const Drivers: array of TMouseQQ);
var I: Integer;
begin
  inherited Create;
  Env := Environment;
  SetLength(Devices,Length(Drivers));
  for I := 0 to High(Drivers) do Devices[I] := Drivers[I];
end;

destructor TCPD.Destroy;
begin
  if Device<>nil then Restore(Saved);
  inherited;
end;

function TCPD.GetDone: Boolean;
begin Result := FError=K_ok end;

function TCPD.GetState: TPointerState;
begin
  if Device=nil then Exit(Default(TPointerState));
  Result := Device.State;
end;

procedure TCPD.Attach(const Name: string);
var Driver: TMouseQQ;
begin
  for Driver in Devices do
    if (Driver<>nil) and (Driver.Name=Name) then
    begin
      if Device<>nil then Restore(Saved);
      Device := Driver;
      FError := Device.Control(0,Saved);
      if Done then Reset;
      Exit;
    end;
  FError := K_no_entry;
end;

function TCPD.Started: Boolean;
var Name: string;
begin
  if Device<>nil then Exit(True);
  if (Env<>nil) and Env.Get('CPD',Name) then Attach(Name)
  else FError := K_no_entry;
  Result := Device<>nil;
end;

procedure TCPD.Nop;
begin if Started then FError := K_ok end;

procedure TCPD.Ioctl(Op: Integer; var Info: TPointerState);
begin if Started then FError := Device.Control(Op,Info) end;

procedure TCPD.Reset;
var Info: TPointerState;
begin Ioctl(1,Info) end;

procedure TCPD.Restore(Info: TPointerState);
begin Ioctl(2,Info) end;

function TCPD.Ready: Integer;
begin
  if not Started then Exit(0);
  FError := K_ok;
  Result := Device.Ready;
end;

procedure TCPD.Wait(Ms: Integer);
begin
  if Ms<0 then Ms := 0;
  if Started then FError := Device.Wait(Ms);
end;

procedure TCPD.Read(out X,Y: Integer; out Keys: Cardinal);
begin
  X := 0; Y := 0; Keys := 0;
  if Started then FError := Device.Read(X,Y,Keys);
end;
end.
