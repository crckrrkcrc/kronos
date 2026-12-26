const
  { defTerminal.d operation numbers, passed by the translated Terminal.m. }
  ScreenOps: array[$11..$23] of string = (
    'up','down','left','right','home','bottom','erase','erase_line','erase_chars',
    'repeat','set_pos','roll_up','roll_down','scroll_up','scroll_down',
    'ins_char','del_char','ins_line','del_line');

function KeyboardCode(const Name: string): Integer;
const
  Keys: array[128..139] of string = ('up','dw','right','left','pgup','pgdw',
    'home','end','del','ins','bcktab','newln');
var I: Integer;
begin
  if System.Copy(Name,1,9)<>'Keyboard.' then Exit(-1);
  case System.Copy(Name,10,MaxInt) of
    'lf': Result := 10;
    'cr': Result := 13;
    'break': Result := 3;
    'exit': Result := 5;
    'back': Result := 8;
    'tab': Result := 9;
    'vt': Result := 11;
    'rep': Result := 26;
    'nak': Result := 21;
    'can': Result := 24;
    'nl': Result := 30;
    'center': Result := 159;
  else
    for I := Low(Keys) to High(Keys) do
      if Name='Keyboard.'+Keys[I] then Exit(I);
    for I := 1 to 15 do
      if Name='Keyboard.f'+IntToStr(I) then Exit(143+I);
    Result := -1;
  end;
end;

function ScreenOp(const Name: string): Integer;
var I: Integer;
begin
  for I := Low(ScreenOps) to High(ScreenOps) do
    if (Name='Terminal.'+ScreenOps[I]) or (Name='defTerminal._'+ScreenOps[I]) then Exit(I);
  Result := -1;
end;

function TTaskImports.IsTTY: Boolean;
begin
  if Task.IO.Output<>nil then Exit(Task.IO.Output.IsTty);
  Result := TerminalHandle(StdOutputHandle);
end;

function TTaskImports.KeyReady(Timeout: Integer): Boolean;
var FD: TPollFD;
begin
  if Task.Background then Exit(False);
  if PendingKeys<>'' then Exit(True);
  if (Task.IO.Input<>nil) and not Task.IO.Input.IsTty then
    Exit(Task.IO.Input.Position<Task.IO.Input.Eof);
  FD := Default(TPollFD);
  FD.fd := StdInputHandle;
  FD.events := POLLIN;
  Result := (fpPoll(@FD,1,Timeout)>0) and ((FD.revents and POLLIN)<>0);
end;

procedure TTaskImports.Display(const Name: string; const A: array of ICell);
var S,Attr: string;
    N,I,Offset: Integer;
begin
  if (Name='Terminal.WriteString') and (A[0].V.AsText='') then Exit;
  ScreenOK := True;
  if Name='Terminal.write' then
  begin
    Offset := A[1].V.N;
    N := A[2].V.N;
    if (Offset<0) or (N<0) or (Int64(Offset)+N>A[0].V.Count) then
    begin
      ScreenOK := False;
      ScreenError := K_bad_parm;
      Exit;
    end;
    SetLength(S,N);
    for I := 0 to N-1 do S[I+1] := AnsiChar(A[0].V.Item(Offset+I).V.N);
    Task.IO.Write(S);
    ScreenCount := N;
    Exit;
  end;
  if Name='Terminal.set_cursor' then Screen.V.Field('cursor').V.N := Ord(A[0].V.Truth);
  if Name='Terminal.reset' then
  begin
    Screen.V.Field('cursor').V.N := 1;
    Screen.V.Field('color').V.N := 7;
    Screen.V.Field('back').V.N := 0;
    Screen.V.Field('reverse').V.N := 0;
    Screen.V.Field('underline').V.N := 0;
    Screen.V.Field('blinking').V.N := 0;
    Styled := False;
  end;
  case Name of
    'Terminal.set_color','Terminal.set_back','Terminal.set_reverse',
    'Terminal.set_underline','Terminal.set_blinking': begin
      Attr := System.Copy(Name,14,MaxInt);
      N := A[0].V.N;
      if (Attr='color') or (Attr='back') then
      begin
        if (N<0) or (N>7) then raise EMxFault.Create('Invalid terminal color');
      end
      else N := Ord(N<>0);
      Screen.V.Field(Attr).V.N := N;
      Styled := True;
    end;
  end;
  if Name='Terminal.repeat' then
  begin
    if (A[1].V.N<0) or (A[1].V.N>MaxFileBytes) then raise EMxFault.Create('Invalid repeat count');
    Task.IO.Write(StringOfChar(AnsiChar(A[0].V.N),A[1].V.N));
  end
  else if Name='Terminal.WriteLn' then
  begin
    if IsTTY then Task.IO.WriteLn('') else Task.IO.Write(#13#10);
    ScreenCount := 2;
  end
  else if (Name='Terminal.Write') or (Name='Terminal.WriteString') then
  begin
    S := A[0].V.AsText;
    Task.IO.Write(S);
    ScreenCount := Length(S);
  end
  else if IsTTY then
  begin
    case Name of
      'Terminal.nop': Exit;
      'Terminal.set_cursor': begin
        Hidden := not A[0].V.Truth;
        if Hidden then S := '?25l' else S := '?25h';
      end;
      'Terminal.set_color': S := IntToStr(30+N)+'m';
      'Terminal.set_back': S := IntToStr(40+N)+'m';
      'Terminal.set_reverse': if N<>0 then S := '7m' else S := '27m';
      'Terminal.set_underline': if N<>0 then S := '4m' else S := '24m';
      'Terminal.set_blinking': if N<>0 then S := '5m' else S := '25m';
      'Terminal.set_pos': S := SysUtils.Format('%d;%dH',[A[0].V.N+1,A[1].V.N+1]);
      'Terminal.home': S := 'H';
      'Terminal.bottom': S := '24;1H';
      'Terminal.up': S := IntToStr(A[0].V.N)+'A';
      'Terminal.down': S := IntToStr(A[0].V.N)+'B';
      'Terminal.erase': S := IntToStr(A[0].V.N)+'J';
      'Terminal.erase_chars': S := IntToStr(A[0].V.N)+'X';
      'Terminal.roll_up','Terminal.scroll_up': S := IntToStr(A[0].V.N)+'S';
      'Terminal.roll_down','Terminal.scroll_down': S := IntToStr(A[0].V.N)+'T';
      'Terminal.ins_char': S := IntToStr(A[0].V.N)+'@';
      'Terminal.del_char': S := IntToStr(A[0].V.N)+'P';
      'Terminal.ins_line': S := IntToStr(A[0].V.N)+'L';
      'Terminal.del_line': S := IntToStr(A[0].V.N)+'M';
      'Terminal.erase_line': S := IntToStr(A[0].V.N)+'K';
      'Terminal.left': S := IntToStr(A[0].V.N)+'D';
      'Terminal.right': S := IntToStr(A[0].V.N)+'C';
      'Terminal.reset': begin
        S := '0m';
        if Hidden then S := S+#27+'[?25h';
        Hidden := False;
      end;
    end;
    Task.IO.Write(#27'['+S);
  end;
end;

function TTaskImports.ClockCall(const Name: string; const A: array of ICell): ICell;
var T,I: Integer;
    Fields: array[1..6] of Integer;
begin
  Result := nil;
  case Name of
    'Time.day': Result := Num(ExTime.Day(A[0].V.N));
    'Time.delay': ExTime.Delay(Task.Kernel,A[0].V.N,TTimeUnit(A[1].V.N));
    'Time.pack': Result := Num(ExTime.PackTime(A[0].V.N,A[1].V.N,A[2].V.N,
                                               A[3].V.N,A[4].V.N,A[5].V.N));
    'Time.scan_date': begin
      ScanDateAt(T,A[1].V.AsText,A[2].V.Truth,ExTime.Time(Task.Kernel));
      A[0].V.N := T;
    end;
    'Time.set_time': ExTime.SetTime(Task.Kernel,A[0].V.N);
    'Time.sys_time': Result := Num(ExTime.SysTime(Task.Kernel,TTimeUnit(A[0].V.N)));
    'Time.time': Result := Num(ExTime.Time(Task.Kernel));
    'Time.unpack': begin
      ExTime.Unpack(A[0].V.N,Fields[1],Fields[2],Fields[3],Fields[4],Fields[5],Fields[6]);
      for I := 1 to 6 do A[I].V.N := Fields[I];
    end;
  end;
end;
