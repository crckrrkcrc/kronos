procedure CloseBareText(var T: TextRec);
begin
  { Tasks share the hardware even when one task closes its stream. }
end;

procedure ReadBareText(var T: TextRec);
var
  Ch: Char;
  Buffer: PChar;
  N: Integer;
  Code: Cardinal;
begin
  InOutRes := 0;
  T.BufPos := 0;
  T.BufEnd := 0;
  Buffer := PChar(T.BufPtr);
  while T.BufEnd<T.BufSize do begin
    if RpiFiles=nil then begin
      { Early UART diagnostics read the raw CR before the shell starts. }
      if not BootChar(Ch) then Break;
    end else begin
      repeat
        InputReady(-1);
        Code:=TryHostRead(StdInputHandle,Ch,1,N);
      until Code<>K_not_ready;
      if (Code<>K_ok) or (N<>1) then begin InOutRes:=100; Break end;
    end;
    Buffer[T.BufEnd] := Ch;
    Inc(T.BufEnd);
    if Ch=#10 then Break;
    if Ch=#13 then begin
      if T.BufEnd<T.BufSize then begin
        Buffer[T.BufEnd] := #10;
        Inc(T.BufEnd);
      end;
      Break;
    end;
  end;
end;

procedure WriteBareText(var T: TextRec);
var
  I,N: SizeInt;
  Code: Cardinal;
begin
  if T.BufPos=0 then Exit;
  InOutRes := 0;
  I:=0;
  while I<T.BufPos do begin
    Code:=TryHostWrite(StdOutputHandle,PByte(T.BufPtr)[I],T.BufPos-I,N);
    Inc(I,N);
    if (Code<>K_ok) and (Code<>K_not_ready) then begin
      InOutRes := 101;
      Break;
    end;
  end;
  T.BufPos := 0;
end;

procedure OpenBareText(var F: Text; Mode: LongInt);
begin
  Assign(F,'');
  TextRec(F).Mode := Mode;
  TextRec(F).CloseFunc := @CloseBareText;
  if Mode=fmInput then begin
    TextRec(F).Handle := StdInputHandle;
    TextRec(F).InOutFunc := @ReadBareText;
    TextRec(F).FlushFunc := nil;
  end else begin
    TextRec(F).Handle := StdOutputHandle;
    TextRec(F).InOutFunc := @WriteBareText;
    TextRec(F).FlushFunc := @WriteBareText;
  end;
end;

procedure OpenBareStreams;
begin
  { Each task enters with fresh RTL threadvars even after hardware setup. }
  OpenBareText(Input,fmInput);
  OpenBareText(Output,fmOutput);
  OpenBareText(ErrOutput,fmOutput);
  { The embedded RTL aliases StdOut and StdErr to Output and ErrOutput. }
  if @StdOut<>@Output then OpenBareText(StdOut,fmOutput);
  if @StdErr<>@ErrOutput then OpenBareText(StdErr,fmOutput);
end;
