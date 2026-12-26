unit ExMouseQQ;
{$mode objfpc}{$H+}
interface
uses ExKernel;

type
  TPointerState = record
    DeviceType,KeyCount: Integer;
    Relative: Boolean;
    MaxX,MaxY,X,Y: Integer;
    Keys: Cardinal;
  end;
  { Serial input arrives in five-byte Mouse Systems packets. The kernel
    must outlive the device and its readers. }
  TMouseQQ = class
  private
    Kernel: TExKernel;
    Available: TExSignal;
    Queue: array[0..255] of Cardinal;
    Head,Tail,Phase,DX,DY,Buttons,Previous: Integer;
    FName: string;
    FState: TPointerState;
  public
    constructor Create(K: TExKernel; Number: Integer=0);
    destructor Destroy; override;
    procedure Inject(X,Y,Keys: Integer);
    procedure Feed(const Bytes: array of Byte);
    function Read(out X,Y: Integer; out Keys: Cardinal): Cardinal;
    function Ready: Integer;
    function Wait(Ms: Integer): Cardinal;
    function Control(Op: Integer; var Info: TPointerState): Cardinal;
    property Name: string read FName;
    property State: TPointerState read FState;
  end;

implementation
uses SysUtils, ExDefErrors;

constructor TMouseQQ.Create(K: TExKernel; Number: Integer);
begin
  inherited Create;
  if not (Number in [0..9]) then raise ERangeError.Create('Invalid mouse number');
  FName := 'mou'+IntToStr(Number);
  Kernel := K;
  Available := K.NewSignal(0,True);
  FState.DeviceType := 1;
  FState.KeyCount := 2;
  FState.Relative := True;
end;

destructor TMouseQQ.Destroy;
begin
  if Available<>nil then Kernel.RemoveSignal(Available);
  inherited;
end;

procedure TMouseQQ.Inject(X,Y,Keys: Integer);
var Next: Integer;
begin
  Next:=(Tail+1) and 255;
  if Next=Head then Exit;
  Queue[Tail]:=((X+512) and 1023) or (((Y+512) and 1023) shl 10) or ((Keys and 7) shl 20);
  Tail:=Next; Previous:=Keys and 7;
  Available.Send;
end;

procedure TMouseQQ.Feed(const Bytes: array of Byte);
const Map: array[0..7] of Integer = (0,4,2,6,1,5,3,7);
var B: Byte;
    Next,D: Integer;
begin
  for B in Bytes do
  begin
    if Phase=0 then
    begin
      if not (B in [$80..$87]) then Continue;
      Buttons := Map[(B and 7) xor 7];
    end
    else
    begin
      D := B;
      if D>=128 then Dec(D,256);
      if Odd(Phase) then Inc(DX,D) else Inc(DY,D);
    end;
    Phase := (Phase+1) mod 5;
    if (Phase<>0) or ((DX=0) and (DY=0) and (Buttons=Previous)) then Continue;
    Next := (Tail+1) and 255;
    { Keep accumulated motion if all 255 slots are busy. }
    if Next=Head then
    begin
      DX := ((DX+512) and 1023)-512;
      DY := ((DY+512) and 1023)-512;
      Continue;
    end;
    Inject(DX,DY,Buttons);
    DX := 0;
    DY := 0;
  end;
end;

function TMouseQQ.Ready: Integer;
begin Result := (Tail-Head) and 255 end;

function TMouseQQ.Wait(Ms: Integer): Cardinal;
begin
  case Available.WaitDel((Int64(Ms)+TickMilliseconds-1) div TickMilliseconds) of
    WaitOK: begin Available.Send; Result := K_ok end;
    WaitTimeout: Result := K_time_out;
  else Result := K_ipted_op end;
end;

function TMouseQQ.Read(out X,Y: Integer; out Keys: Cardinal): Cardinal;
var V: Cardinal;
begin
  X := 0; Y := 0; Keys := 0;
  if Available.WaitDel(0)<>WaitOK then Exit(K_ipted_op);
  V := Queue[Head];
  Head := (Head+1) and 255;
  X := Integer(V and 1023)-512;
  Y := Integer((V shr 10) and 1023)-512;
  Keys := (V shr 20) and 7;
  FState.X := X;
  FState.Y := Y;
  FState.Keys := Keys;
  Result := K_ok;
end;

function TMouseQQ.Control(Op: Integer; var Info: TPointerState): Cardinal;
begin
  case Op of
    0: Info := FState;
    1,2: ; { MOUSEqq has no configurable mode. }
  else Exit(K_inv_op) end;
  Result := K_ok;
end;
end.
