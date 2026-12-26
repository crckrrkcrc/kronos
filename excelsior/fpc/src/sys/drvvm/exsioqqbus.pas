unit ExSIOqqBUS;
{$mode objfpc}{$H+}
interface
uses ExKernel, ExStdIO, ExDefErrors;

type
  { The original interrupt and monitor rings each leave one slot unused.
    The host supplies receive interrupts on demand, through the task's IO. }
  TSerialPort = class
  private
    Kernel: TExKernel;
    Available: TExSignal;
    Keys: array[0..63] of Byte;
    Input: array[0..255] of Byte;
    KeyIn,KeyOut,First,Last: Integer;
  public
    Active,RawOutput,XInput: Boolean;
    CSR,Vector: Integer;
    constructor Create(K: TExKernel);
    destructor Destroy; override;
    function Start(Address,TrapAddress: Integer): Cardinal;
    procedure Stop;
    function Receive(Ch: Byte): Boolean;
    function Get(IO: TExStdIO; out Ch: Byte): Boolean;
    procedure Put(Ch: Byte);
    function Ready: Integer;
    function Take(out Ch: Byte): Boolean;
    function Wait(Milliseconds: Integer; Listen: Boolean=False): Cardinal;
    function Encode(const Data: RawByteString): RawByteString;
  end;

implementation

constructor TSerialPort.Create(K: TExKernel);
begin
  inherited Create;
  Kernel := K;
  Available := K.NewSignal(0,True);
  XInput := True;
end;

destructor TSerialPort.Destroy;
begin
  if Available<>nil then Kernel.RemoveSignal(Available);
  inherited Destroy;
end;

function TSerialPort.Start(Address,TrapAddress: Integer): Cardinal;
begin
  { Retain the QBUS coordinates for diagnostics. Never dereference them. }
  if (Address<0) or (TrapAddress<0) then Exit(K_bad_parm);
  CSR := Address; Vector := TrapAddress;
  Active := True;
  Result := K_ok;
end;

procedure TSerialPort.Stop;
begin
  Active := False;
  Available.Broadcast;
end;

function TSerialPort.Receive(Ch: Byte): Boolean;
var Next: Integer;
begin
  Next := (KeyIn+1) and High(Keys);
  Result := Active and (Next<>KeyOut);
  if Result then begin Keys[KeyIn] := Ch; KeyIn := Next end;
end;

function TSerialPort.Get(IO: TExStdIO; out Ch: Byte): Boolean;
var B: array[0..0] of Byte;
begin
  Result := False;
  if not Active then Exit;
  if KeyIn=KeyOut then begin
    if (IO=nil) or (IO.Read(B)=0) then Exit;
    if not Receive(B[0]) then Exit;
  end;
  Ch := Keys[KeyOut];
  KeyOut := (KeyOut+1) and High(Keys);
  Result := True;
end;

procedure TSerialPort.Put(Ch: Byte);
var Next: Integer;
begin
  Next := (Last+1) and High(Input);
  if Next=First then Exit;
  Input[Last] := Ch;
  Last := Next;
  Available.Broadcast;
end;

function TSerialPort.Ready: Integer;
begin
  Result := (Last-First) and High(Input);
end;

function TSerialPort.Take(out Ch: Byte): Boolean;
begin
  Result := First<>Last;
  if not Result then Exit;
  Ch := Input[First];
  First := (First+1) and High(Input);
end;

function TSerialPort.Wait(Milliseconds: Integer; Listen: Boolean): Cardinal;
var Ticks: Integer;
begin
  if Ready>0 then Exit(K_ok);
  if not Active then Exit(K_not_ready);
  if Milliseconds<0 then Exit(K_bad_parm);
  Ticks := (Int64(Milliseconds)+TickMilliseconds-1) div TickMilliseconds;
  if Listen then begin
    if Kernel.WaitIODel(StdInputHandle,ioReadable,Ticks,Available)=WaitTimeout then Exit(K_time_out);
  end else if Available.WaitDel(Ticks)=WaitTimeout then Exit(K_time_out);
  if not Active then Exit(K_ipted_op);
  Result := K_ok;
end;

function TSerialPort.Encode(const Data: RawByteString): RawByteString;
var I,N: Integer;
begin
  if RawOutput then Exit(Data);
  SetLength(Result,Length(Data)*2);
  N := 0;
  for I := 1 to Length(Data) do begin
    if Data[I]=#30 then begin
      Inc(N); Result[N] := #13;
      Inc(N); Result[N] := #10;
    end else begin Inc(N); Result[N] := Data[I] end;
  end;
  SetLength(Result,N);
end;
end.
