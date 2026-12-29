{ Buffer fields in user memory so a redirected grammar listing needs no
  system call per character or symbol. Line lengths may exceed this buffer. }
var Output: array[0..4095] of AnsiChar;
    Used: Integer;

  procedure Flush;
  begin
    if Used<>0 then Api.Write(Api.Context,@Output,Used);
    Used:=0
  end;

  procedure Put(C: AnsiChar);
  begin
    if Used=Length(Output) then Flush;
    Output[Used]:=C;
    Inc(Used)
  end;

  procedure Text(S: PAnsiChar);
  begin
    while S^<>#0 do begin Put(S^); Inc(S) end
  end;

  procedure Decimal(Value: LongInt; Width: Integer=0; Fill: AnsiChar=' ');
  var Digits: array[0..10] of AnsiChar;
      I: Integer;
      N,Q: Cardinal;
  begin
    if Value<0 then N:=Cardinal(0)-Cardinal(Value) else N:=Value;
    I:=Length(Digits);
    repeat
      Q:=N div 10;
      Dec(I); Digits[I]:=Chr(48+N-Q*10);
      N:=Q
    until N=0;
    if Value<0 then begin Dec(I); Digits[I]:='-' end;
    while Length(Digits)-I<Width do begin Put(Fill); Dec(Width) end;
    while I<Length(Digits) do begin Put(Digits[I]); Inc(I) end
  end;

  procedure EndLine;
  begin
    Put(#10);
    Flush
  end;
