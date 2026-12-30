{$I exuserlegacyfileline.inc}
{$I exuserlegacyfileformat.inc}

procedure TerminalCall(const D: TDirectContext; Slot: Integer);
var Ch,X,Y: Integer;
    Seq: ShortString;

  procedure Coordinate(Value: Integer);
  var I,Last: Integer;
      N: Cardinal;
      C: AnsiChar;
  begin
    Value := LongInt(Int64(Value)+1);
    if Value<0 then begin
      Inc(Seq[0]);
      Seq[Length(Seq)] := '-';
      N := Cardinal(-Int64(Value));
    end else N := Value;
    I := Length(Seq)+1;
    repeat
      Inc(Seq[0]);
      Seq[Length(Seq)] := AnsiChar(Ord('0')+(N-(N div 10)*10));
      N := N div 10;
    until N=0;
    Last := Length(Seq);
    while I<Last do begin
      C := Seq[I];
      Seq[I] := Seq[Last];
      Seq[Last] := C;
      Inc(I);
      Dec(Last);
    end;
  end;
begin
  case Slot of
    1: EmitFormat(D);
    2: EmitChars(D,AnsiChar(D.Argument() and 255));
    3: EmitChars(D,#10);
    4,5,6: begin
      SendArgument(D);
      if Slot>4 then EmitChars(D,#10);
      if Slot=6 then D.Service(ftReadChar,0,0);
    end;
    7: EmitChars(D,#13#27'[K');
    8: EmitChars(D,#27'[2J'#27'[H');
    9: EmitChars(D,#27'[H');
    10: begin
      Y := D.Argument();
      X := D.Argument();
      Seq[0] := #2;
      Seq[1] := #27;
      Seq[2] := '[';
      Coordinate(X);
      Inc(Seq[0]);
      Seq[Length(Seq)] := ';';
      Coordinate(Y);
      Inc(Seq[0]);
      Seq[Length(Seq)] := 'H';
      EmitChars(D,Seq);
    end;
    11: begin
      Ch := D.Service(ftReadChar,0,0);
      if D.Service(ftSession,0,0)=ftEditor then begin
        if Ch=0 then begin D.Service(ftStop,0,0); Exit end;
        D.Service(ftResetCounters,0,0);
      end;
      D.ResultWord(Ch);
    end;
    12,13: begin
      Ch := D.Service(ftInputReady,0,0);
      if (Slot=12) and (Ch<>0) then Ch := D.Service(ftReadChar,0,0);
      D.ResultWord(Ch);
    end;
    14: if D.Argument()=0 then EmitChars(D,#27'[27m') else EmitChars(D,#27'[7m');
    16: EmitChars(D,#27'[D');
    17: EmitChars(D,#27'[C');
    18: EmitChars(D,#27'[A');
    19: EmitChars(D,#27'[B');
    20: EmitChars(D,#7);
    21,22: begin
      if Slot=21 then EmitChars(D,#27'[L') else EmitChars(D,#27'[M');
      D.ResultWord(1);
    end;
    24: begin
      Ch := D.Argument();
      D.Service(ftTerm,Ch,0);
      if Ch=0 then D.Service(ftTransparent,0,0);
    end;
    25: D.Service(ftTransparent,D.Argument(),0);
    26: begin
      Ch := D.Argument();
      D.ResultWord(D.Service(ftCursor,Ch,0));
      if Ch=0 then EmitChars(D,#27'[?25l') else EmitChars(D,#27'[?25h');
    end;
  else D.Service(ftFault,ftBadTerminal,0) end;
end;
