const FlushQueue = K_CONTROL or $7D00;
{ The caller can wait outside the driver. A single doio always returns
  after draining the available input or filling the current hardware FIFO. }
procedure BareTerminalIO(var R: TXDRequest; var Data: array of Byte);
var Count: Integer;
begin
  case R.Op of
    rqNop: ;
    rqReady: R.Len:=Ord(HardwareReady(R.Ofs<>0));
    rqRead,rqWrite: begin
      Count:=R.Len;
      R.Len:=0;
      if (R.Op=rqRead) and (Count=-1) then Count:=1;
      if (Count<0) or (R.Pos<0) or (R.Pos>Length(Data)) or (Count>Length(Data)-R.Pos) then begin
        R.Res:=K_bad_parm;
        Exit;
      end;
      if Count>0 then R.Res:=HardwareTransfer(@Data[R.Pos],Count,R.Op=rqWrite,R.Len);
    end;
    FlushQueue: FlushInput;
    else R.Res:=K_inv_op;
  end;
end;

function TerminalReady(Writing: Boolean): Boolean;
var R: TXDRequest; Empty: TBytes;
begin
  if RpiFiles=nil then Exit(HardwareReady(Writing));
  R:=Default(TXDRequest);
  R.Op:=rqReady;
  R.Ofs:=Ord(Writing);
  Empty:=nil;
  Result:=(PortIO(console,R,Empty)=K_ok) and (R.Len>0);
end;

procedure EndKeyInput(const Old: TTerminalState; Flush: Boolean);
var R: TXDRequest; Empty: TBytes;
begin
  if not Flush then Exit;
  if RpiFiles=nil then FlushInput
  else begin
    R:=Default(TXDRequest);
    R.Op:=FlushQueue;
    Empty:=nil;
    if PortIO(console,R,Empty)<>K_ok then raise EInOutError.Create('Cannot flush tty0');
  end;
end;

function Transfer(H: THandle; Buf: Pointer; Count: Integer; Writing: Boolean;
                  out Transferred: Integer): Cardinal;
var R: TXDRequest;
begin
  Transferred:=0;
  if (Count<0) or not TerminalHandle(H) then Exit(K_bad_parm);
  if Count=0 then Exit(K_ok);
  if RpiFiles=nil then Exit(HardwareTransfer(Buf,Count,Writing,Transferred));
  R:=Default(TXDRequest);
  if Writing then R.Op:=rqWrite else R.Op:=rqRead;
  R.Len:=Count;
  Result:=PortIO(console,R,Slice(PByteArray(Buf)^,Count));
  Transferred:=R.Len;
end;
