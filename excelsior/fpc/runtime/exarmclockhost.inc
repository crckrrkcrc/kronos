{ Decode one console key for character-oriented clients of the terminal.
  A partial sequence belongs to this invocation, even after a task switch. }
function ArmKeyReady(var Call: TInvocation; Timeout: Integer): Boolean;
begin
  if Call.Task.Background then Exit(False);
  if Call.PendingKeys<>'' then Exit(True);
  if (Call.Task.IO.Input<>nil) and not Call.Task.IO.Input.IsTty then
    Exit(Call.Task.IO.Input.Position<Call.Task.IO.Input.EOF);
  Result := InputReady(Timeout)
end;

function ArmReadKey(var Call: TInvocation; Mode: Integer): Integer;
var Buf: array[0..0] of Byte;
    Sequence: RawByteString;
    Old: TTerminalState;
    Change,Editing,Raw,PreserveCR: Boolean;
    Prefix: Byte;
begin
  if Call.PendingKeys<>'' then begin
    Result := Ord(Call.PendingKeys[1]);
    System.Delete(Call.PendingKeys,1,1);
    Exit
  end;
  Raw := (Mode=clkEditorKey) and not Call.Task.Background;
  Editing := (Mode=1) or Raw or (Mode=clkTextKey);
  PreserveCR := Raw or (Mode=clkTextKey);
  Change := not Call.Task.Background and TerminalHandle(StdInputHandle);
  if Change then begin
    if Raw then BeginKeyInput(Old) else BeginKeyInput(Old,interruptibleInput)
  end;
  try
    if Call.Task.IO.Read(Buf,PreserveCR)<>1 then Exit(-1);
    if not Raw then Call.Task.BreakKey(Buf[0]);
    if not Editing and (Buf[0]=10) then Buf[0] := 13;
    if Editing and (Buf[0]=127) then Buf[0] := 8;
    Prefix := Buf[0];
    if Prefix in [0,27,$9B] then begin
      Sequence := '';
      while (Length(Sequence)<8) and ArmKeyReady(Call,30) do begin
        if Call.Task.IO.Read(Buf,PreserveCR)<>1 then Break;
        Sequence := Sequence+AnsiChar(Buf[0]);
        if Length(Sequence)=1 then begin
          if (Prefix<>27) or not (Sequence[1] in ['[','O','?']) then Break
        end else if Buf[0] in [$40..$7E] then Break
      end;
      Result := LegacyKey(Prefix,Sequence);
      if (Result<0) and (Prefix=27) then Result := DecodeKey(Sequence);
      if Result>=0 then Exit;
      Call.PendingKeys := Sequence
    end;
    Result := Prefix
  finally
    if Change then EndKeyInput(Old)
  end
end;

procedure ClockService(var Call: TInvocation);
var Op,Value,Reply: LongInt;
    Address: PtrUInt;
    Stamp: TArmDate;
begin
  Op := LongInt(Call.Space.R[1]);
  Value := LongInt(Call.Space.R[2]);
  Address := Call.Space.R[3];
  Reply := K_ok;
  case Op of
    clkTime: Reply := ExTime.Time(Call.Task.Kernel);
    clkSetTime:
      if SuperUser(Call.Task.Files.User) then ExTime.SetTime(Call.Task.Kernel,Value)
      else Reply := K_sec_vio;
    clkUptime: Reply := ExTime.SysTime(Call.Task.Kernel,tuSec);
    clkUnpack: begin
      CheckWords(Call.Space,Address,SizeOf(Stamp));
      with Stamp do ExTime.Unpack(Value,Year,Month,Day,Hour,Minute,Second);
      System.Move(Stamp,Pointer(Address)^,SizeOf(Stamp))
    end;
    clkPack: begin
      CheckWords(Call.Space,Address,SizeOf(Stamp));
      System.Move(Pointer(Address)^,Stamp,SizeOf(Stamp));
      with Stamp do Reply := ExTime.PackTime(Year,Month,Day,Hour,Minute,Second)
    end;
    clkScan: ScanDateAt(Reply,ReadText(Call.Space,Address),False,ExTime.Time(Call.Task.Kernel));
    clkDelayMs: begin
      if (Value<0) or (Value>60000) then InvalidBuffer;
      ExTime.Delay(Call.Task.Kernel,Value,tuMilisec)
    end;
    clkReadKey: Reply := ArmReadKey(Call,Value);
    clkReady: Reply := Ord(ArmKeyReady(Call,0));
    clkIsTty: begin
      if Call.Task.IO.Output=nil then Reply := Ord(TerminalHandle(StdOutputHandle))
      else Reply := Ord(Call.Task.IO.Output.IsTty);
      {$ifdef EX_BARE_GUI}
      if Reply<>0 then
        case Value of
          ttyColumns: Reply := ExBareDisplay.Cols;
          ttyRows: Reply := ExBareDisplay.Rows
        end;
      {$endif}
    end;
    clkStyle: begin
      if not (Value in [0,1,2]) then InvalidBuffer;
      Call.ClockStyle := Value
    end;
    clkDetach: Call.Task.BecomeIndependent;
    clkSetHost:
      if not SuperUser(Call.Task.Files.User) then Reply := K_sec_vio
      else if Cardinal(Value) shr 29=7 then Reply := K_bad_parm
      else with Call.Task.Kernel do begin
        DisableSwitch;
        try
          if HostConfigured then Reply := K_duplicate
          else begin
            HostAddress := Cardinal(Value);
            HostConfigured := True
          end
        finally EnableSwitch end
      end;
    clkHasHost: Reply := Ord(Call.Task.Kernel.HostConfigured);
    clkCanSet: if not SuperUser(Call.Task.Files.User) then Reply := K_sec_vio;
  else InvalidBuffer end;
  Call.Space.R[0] := Cardinal(Reply)
end;
