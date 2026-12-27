{ The terminal pumps mouse and keyboard together. When it has already
  polled both endpoints, take only the queued event on the second port. }
const
  FlushQueue = K_CONTROL or $7D00;
  ReadQueued = rqRead or $7F00;
type
  TMouseReport = record
    DX,DY,Buttons: LongInt;
  end;
  TMousePacket = array[0..SizeOf(TMouseReport)-1] of Byte;

procedure TRpiDrivers.KeyboardIO(var R: TXDRequest; var Data: array of Byte);
var Code,N: Integer;
begin
  case R.Op of
    rqNop: ;
    rqReady: begin
      PollUSB;
      R.Len:=KeysQueued;
    end;
    rqRead,ReadQueued: begin
      N:=R.Len;
      R.Len:=0;
      if N=-1 then N:=1;
      if N>6 then N:=6;
      if (N<0) or (R.Pos<0) or (R.Pos>Length(Data)) or (N>Length(Data)-R.Pos) then begin
        R.Res:=K_bad_parm;
        Exit;
      end;
      if N=0 then Exit;
      if R.Op=rqRead then PollUSB;
      while (R.Len<N) and ReadKey(Code) do begin
        { F12 is -1 in the graphics interface and $FF on the wire. }
        Data[R.Pos+R.Len]:=Byte(Code and $FF);
        Inc(R.Len);
      end;
      if R.Len=0 then R.Res:=K_not_ready;
    end;
    FlushQueue: FlushKeys;
    else R.Res:=K_inv_op;
  end;
end;

function PortKey(out Code: Integer; Poll: Boolean): Boolean;
var R: TXDRequest; Data: array[0..0] of Byte; Status: Cardinal;
begin
  if Active=nil then begin
    if Poll then PollUSB;
    Exit(ReadKey(Code));
  end;
  R:=Default(TXDRequest);
  if Poll then R.Op:=rqRead else R.Op:=ReadQueued;
  R.Len:=-1;
  Status:=PortIO(keyboard,R,Data);
  if Status=K_not_ready then begin Code:=0; Exit(False) end;
  Check(Status,'key0');
  if Data[0]=$FF then Code:=-1 else Code:=Data[0];
  Result:=True;
end;

procedure FlushPortKeys;
var R: TXDRequest; Empty: TBytes;
begin
  if Active=nil then begin FlushKeys; Exit end;
  R:=Default(TXDRequest);
  R.Op:=FlushQueue;
  Empty:=nil;
  Check(PortIO(keyboard,R,Empty),'key0');
end;

function NextMotion(out Event: TMouseReport): Boolean;
var Raw: Integer;
begin
  Result:=ReadMouse(Event.DX,Event.DY,Raw);
  { MOUSEqq returns three words. HID reports right before middle and
    uses a downwards Y axis, opposite to Excelsior. }
  Event.DY:=-Event.DY;
  Event.Buttons:=(Raw and 1) or ((Raw and 2) shl 1) or ((Raw and 4) shr 1);
end;

procedure TRpiDrivers.MouseIO(var R: TXDRequest; var Data: array of Byte);
var Event: TMouseReport;
begin
  case R.Op of
    rqNop: ;
    rqReady: begin
      PollUSB;
      R.Len:=Ord(MouseQueued);
    end;
    rqRead,ReadQueued: begin
      if (R.Len<>-1) or (R.Pos<>0) or (R.Ofs<>0) or (Length(Data)<SizeOf(Event)) then begin
        R.Res:=K_bad_parm;
        Exit;
      end;
      if R.Op=rqRead then PollUSB;
      if not NextMotion(Event) then begin
        R.Res:=K_not_ready;
        R.Len:=0;
        Exit;
      end;
      Move(Event,Data[0],SizeOf(Event));
    end;
    else R.Res:=K_inv_op;
  end;
end;

function PortMouse(out DX,DY,Buttons: Integer; Poll: Boolean): Boolean;
var R: TXDRequest; Packet: TMousePacket; Event: TMouseReport; Status: Cardinal;
begin
  if Active=nil then begin
    if Poll then PollUSB;
    if not NextMotion(Event) then Exit(False);
  end else begin
    R:=Default(TXDRequest);
    if Poll then R.Op:=rqRead else R.Op:=ReadQueued;
    R.Len:=-1;
    Status:=PortIO(mouse,R,Packet);
    if Status=K_not_ready then Exit(False);
    Check(Status,'mou0');
    Move(Packet,Event,SizeOf(Event));
  end;
  DX:=Event.DX;
  DY:=Event.DY;
  Buttons:=Event.Buttons;
  Result:=True;
end;
