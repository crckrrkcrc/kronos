procedure Run33(var PC: Integer; const D: TDirectContext);
const
  { Run34.WriteChunk also checks this continuation and the frame extent. }
  Writing = 1000;
  GuestNil = $7FFFFF80;
  MaxField = 8388608;
  MaxString = 1048576;
  ChunkWords = 33;
type
  PState = ^TState;
  TState = record
    Writer,Param,Stop,Cursor,Offset: Integer;
  end;
  TSpec = record
    Base: AnsiChar;
    Left,Center,Plus,Space,Zero,Suffix,Caps: Boolean;
    Width,Precision,Offset: Integer;
  end;
  TArgument = record
    Value,Size,Snapshot,First,Count: Integer;
  end;
const
  StateWords = SizeOf(TState) div SizeOf(Integer);
var
  Chunk,Start,Top,Writer,Param,Used: Integer;
  State: PState;

  function Space(Words: Integer): Integer;
  begin
    Result := D.Reserve(Words);
    if (Result<>Top) or (Result>D.Limit-Words) then D.Trap(2);
    Inc(Top,Words);
  end;

  { A positive length precedes packed bytes. A negative length repeats the
    following byte. A zero refers to a previous snapshot by byte index and
    length. No argument or format byte is needed after the first callback. }
  procedure RepeatByte(Ch: AnsiChar; Count: Integer);
  var At: Integer;
  begin
    if Count<=0 then Exit;
    At := Space(2);
    D.MX[At] := -Count;
    D.MX[At+1] := Ord(Ch);
  end;

  function Snapshot(Source: PByte; Count: Integer): Integer;
  var At,I: Integer;
      Dest: PByte;
  begin
    At := Space(1+(Count+3) div 4);
    D.MX[At] := Count;
    Result := (At+1)*4;
    Dest := PByte(@D.MX[At+1]);
    for I := 0 to Count-1 do Dest[I] := Source[I];
  end;

  procedure Prepare;
  const
    ErrorText = '*** print_error: more then 256 bytes for argument ***';
  var
    Args: array[0..63] of TArgument;
    Fmt: PAnsiChar;
    Last,Address,Bound,Length,Posn,Arg,SavedPos,SavedArg,Size: Integer;
    Text: array[0..255] of AnsiChar;
    C: AnsiChar;

    function TextLength(W,MaxBytes: Integer): Integer;
    var Data: PByte;
    begin
      if (W<=0) or (W>=D.Limit) then D.Trap(2);
      if MaxBytes>(D.Limit-W)*4 then MaxBytes := (D.Limit-W)*4;
      Data := PByte(@D.MX[W]);
      Result := 0;
      while (Result<MaxBytes) and (Data[Result]<>0) do Inc(Result);
      if Result>MaxString then D.Trap(2);
    end;

    { Match Formatted's classification pass even for unknown fields.
      The formatter itself rolls back an unsuccessful field, so the two
      argument positions need not be the same. }
    procedure ReadArguments;
    var P,N,K: Integer;
    begin
      Last := D.Argument();
      Address := D.Argument();
      Bound := D.Argument();
      P := D.Argument();
      Writer := D.Argument();
      Param := D.ReadWord(D.Frame-1);
      if (Last < -1) or (Last>63) or (Bound>MaxString) then D.Trap(2);
      if Bound<0 then Length := 0
      else begin
        Length := TextLength(P,Bound+1);
        if Length>4096 then D.Trap(2);
        Fmt := PAnsiChar(@D.MX[P]);
      end;
      if (Last>=0) and ((Address<=0) or (Address>=D.Limit-Last)) then D.Trap(2);
      for K := 0 to Last do begin
        Args[K].Value := D.ReadWord(Address+K);
        Args[K].Size := -1;
        Args[K].Snapshot := 0;
      end;
      P := 0;
      N := 0;
      while (P<Length) and (N<=Last) do begin
        if Fmt[P]='%' then begin
          Inc(P);
          while (P<Length) and (Fmt[P] in ['0'..'9','-','+','|',' ','.','#','$','*']) do begin
            if Fmt[P]='*' then Inc(N);
            Inc(P);
          end;
          if (P>=Length) or (N>Last) then Break;
          if Fmt[P] in ['s','S'] then begin
            if Args[N].Value=GuestNil then Args[N].Size := 0
            else begin
              K := 0;
              while (K<N) and ((Args[K].Size<0) or (Args[K].Value<>Args[N].Value)) do Inc(K);
              if K<N then Args[N].Size := Args[K].Size
              else Args[N].Size := TextLength(Args[N].Value,MaxString+1);
            end;
          end;
          if Fmt[P]<>'%' then Inc(N);
        end;
        Inc(P);
      end;
    end;

    function WordArg: Integer;
    begin
      if Args[Arg].Size>=0 then D.Trap(2);
      Result := Args[Arg].Value;
      Inc(Arg);
    end;

    function Peek: AnsiChar;
    begin
      if Posn>=Length then Exit(#0);
      Result := Fmt[Posn];
    end;

    procedure Flush;
    begin
      if Size>0 then Snapshot(@Text[0],Size);
      Size := 0;
    end;

    procedure Put(Ch: AnsiChar);
    begin
      if Size=SizeOf(Text) then Flush;
      Text[Size] := Ch;
      Inc(Size);
    end;

    procedure StringPart(First,Count: Integer);
    var K,At: Integer;
    begin
      if Count=0 then Exit;
      for K := 0 to Arg-1 do
        if (Args[K].Snapshot<>0) and (Args[K].Value=Args[Arg].Value) and
           (First>=Args[K].First) and (First+Count<=Args[K].First+Args[K].Count) then begin
          At := Space(3);
          D.MX[At] := 0;
          D.MX[At+1] := Args[K].Snapshot+First-Args[K].First;
          D.MX[At+2] := Count;
          Exit;
        end;
      Args[Arg].First := First;
      Args[Arg].Count := Count;
      Args[Arg].Snapshot := Snapshot(PByte(@D.MX[Args[Arg].Value])+First,Count);
    end;

    procedure Decimal(Value: Cardinal);
    var Digits: array[0..9] of AnsiChar;
        I,Q: Integer;
    begin
      I := 0;
      repeat
        Q := Abs(KronosDivide(LongInt(Value),10,kdQuot));
        Digits[I] := Chr(48+Value-Cardinal(Q)*10);
        Value := Q;
        Inc(I);
      until Value=0;
      while I>0 do begin
        Dec(I);
        Put(Digits[I]);
      end;
    end;

    procedure SetText(Value: Cardinal);
    var I,First: Integer;
    begin
      Put('{');
      I := 0;
      while I<32 do begin
        if Value and (Cardinal(1) shl I)=0 then begin
          Inc(I);
          Continue;
        end;
        First := I;
        repeat Inc(I) until (I=32) or (Value and (Cardinal(1) shl I)=0);
        if Size>1 then Put(',');
        Decimal(First);
        if I>First+1 then begin
          Put('.');
          Put('.');
          Decimal(I-1);
        end;
      end;
      Put('}');
    end;

    function Field: Boolean;
    var
      F: TSpec;
      Ch,Sign: AnsiChar;
      Part,N,Padding,Tail,Zeros,First,Count: Integer;
      Value: Cardinal;

      procedure SetSign(Negative: Boolean);
      begin
        if Negative then Sign := '-'
        else if F.Space then Sign := ' '
        else if F.Plus then Sign := '+';
      end;

      procedure IntegerText;
      var Shift,Digit,K,Suffix: Integer;
          DigitChar: AnsiChar;
      begin
        if F.Base='d' then begin
          SetSign(LongInt(Value)<0);
          if LongInt(Value)<0 then Value := Cardinal(-Int64(LongInt(Value)));
          if Value<>0 then Decimal(Value);
        end else begin
          case F.Base of
            'i': Shift := 1;
            'o','b': Shift := 3;
          else Shift := 4;
          end;
          if F.Caps then DigitChar := 'A' else DigitChar := 'a';
          if Shift=1 then K := 31 else if Shift=3 then K := 30 else K := 28;
          while K>=0 do begin
            Digit := (Value shr K) and ((1 shl Shift)-1);
            if (Digit<>0) or (Size<>0) then begin
              if Digit<10 then Put(Chr(48+Digit))
              else Put(Chr(Ord(DigitChar)+Digit-10));
            end;
            Dec(K,Shift);
          end;
        end;
        N := F.Precision;
        if N<0 then N := 1;
        Suffix := Ord(F.Suffix and (F.Base<>'d'));
        if F.Zero and (F.Width-Ord(Sign<>#0)-Suffix>N) then
          N := F.Width-Ord(Sign<>#0)-Suffix;
        Zeros := N-Size;
        if Suffix<>0 then Put(F.Base);
        if Zeros<0 then Zeros := 0;
      end;

      procedure RealText;
      var R,Mantissa,Fraction: Single;
          E,Places,Digit,K: Integer;
          Exponential: Boolean;
      begin
        if (Value and $7FFFFFFF)>=$7F800000 then D.Trap(2);
        SetSign(Value shr 31<>0);
        if (Sign=' ') and F.Plus then Sign := '+';
        R := RealValue(Value and $7FFFFFFF);
        Mantissa := R;
        E := 0;
        while Mantissa>=10 do begin Mantissa := Mantissa/10; Inc(E) end;
        while (Mantissa>0) and (Mantissa<1) do begin Mantissa := Mantissa*10; Dec(E) end;
        Places := F.Precision;
        if Places<0 then Places := 3;
        Exponential := (F.Base='e') or ((F.Base='g') and ((E < -4) or (E>=Places)));
        if F.Base='g' then begin
          if Exponential then begin
            if Places>0 then Dec(Places);
          end else Dec(Places,E+1);
        end;
        if Exponential then begin
          if F.Width<0 then F.Width := 10;
          R := Mantissa;
          if Places>247-Ord(Sign<>#0) then Places := 247-Ord(Sign<>#0);
        end else if F.Width<0 then F.Width := 6;
        if R>=2147483648.0 then begin
          for K := 0 to E do begin
            Digit := TruncBits(RealBits(Mantissa));
            Put(Chr(48+Digit));
            Mantissa := (Mantissa-Digit)*10;
          end;
        end else Decimal(TruncBits(RealBits(R)));
        if (Places>0) or F.Suffix then Put('.');
        if Size+Places>255 then begin
          Sign := #0;
          Size := 0;
          for K := 1 to System.Length(ErrorText) do Put(ErrorText[K]);
          Exit;
        end;
        if R>1.0e9 then Fraction := 0 else Fraction := R-TruncBits(RealBits(R));
        for K := 1 to Places do begin
          Fraction := Fraction*10;
          Digit := TruncBits(RealBits(Fraction));
          Put(Chr(48+Digit));
          Fraction := Fraction-Digit;
        end;
        if Exponential then begin
          if F.Caps then Put('E') else Put('e');
          if E<0 then Put('-') else Put('+');
          K := KronosDivide(Abs(E),10,kdQuot);
          Put(Chr(48+K));
          Put(Chr(48+Abs(E)-10*K));
        end else begin
          if F.Zero and (F.Width>Size) then Zeros := F.Width-Size;
          if (F.Base='g') and not F.Suffix and (Places>0) then begin
            while Text[Size-1]='0' do Dec(Size);
            if Text[Size-1]='.' then Dec(Size);
          end;
        end;
      end;

    begin
      Result := False;
      F.Left := False;
      F.Center := False;
      F.Plus := False;
      F.Space := False;
      F.Zero := False;
      F.Suffix := False;
      F.Width := -1;
      F.Precision := -1;
      F.Offset := -1;
      Part := 0;
      repeat
        Ch := Peek;
        if Ch=#0 then Exit;
        Inc(Posn);
        case Ch of
          '#': F.Suffix := True;
          '+': F.Plus := True;
          '$': F.Zero := True;
          ' ': F.Space := True;
          '-': F.Left := True;
          '|': F.Center := True;
          '.': if Part<2 then Inc(Part);
          '*','0'..'9': begin
            if Ch='*' then begin
              if Arg>Last then Exit;
              N := WordArg;
            end else begin
              N := Ord(Ch)-48;
              if (Part=0) and (N=0) and (Peek in ['0'..'9']) then F.Zero := True;
              while Peek in ['0'..'9'] do begin
                N := N*10+Ord(Peek)-48;
                if N>MaxField then N := MaxField+1;
                Inc(Posn);
              end;
            end;
            if N<0 then N := -1;
            case Part of
              0: begin
                if N>MaxField then D.Trap(2);
                F.Width := N;
              end;
              1: begin
                if N>255 then N := 255;
                F.Precision := N;
              end;
              2: F.Offset := N;
            end;
          end;
        else Break;
        end;
      until False;
      if Arg>Last then Exit;
      F.Caps := not (Ch in ['A'..'Z']);
      if not F.Caps then Ch := Chr(Ord(Ch)+32);
      F.Base := Ch;
      Sign := #0;
      Zeros := 0;
      case Ch of
        'd','b','o','i','x','h': begin Value := Cardinal(WordArg); IntegerText end;
        'f','e','g': begin Value := Cardinal(WordArg); RealText end;
        's': begin
          Count := Args[Arg].Size;
          if Count<0 then D.Trap(2);
          First := F.Offset;
          if First<0 then First := 0;
          if First>Count then First := Count;
          Dec(Count,First);
          if F.Precision>=0 then begin
            if Count>F.Precision then Count := F.Precision;
          end else if ((F.Offset>=0) or (F.Width>=0)) and (Count>256) then Count := 256;
        end;
        'c': begin
          Value := Cardinal(WordArg);
          Count := F.Precision;
          if Count<0 then Count := 1;
        end;
        '{': begin
          if Peek<>'}' then Exit;
          Inc(Posn);
          SetText(Cardinal(WordArg));
        end;
      else Exit;
      end;
      if not (Ch in ['s','c']) then Count := Size+Zeros+Ord(Sign<>#0);
      Padding := F.Width-Count;
      if Padding<0 then Padding := 0;
      if F.Left then Tail := Padding
      else if F.Center then Tail := Padding div 2
      else Tail := 0;
      RepeatByte(' ',Padding-Tail);
      case Ch of
        's': begin StringPart(First,Count); Inc(Arg) end;
        'c': RepeatByte(AnsiChar(Value and $FF),Count);
      else
        if Sign<>#0 then RepeatByte(Sign,1);
        RepeatByte('0',Zeros);
        Flush;
      end;
      RepeatByte(' ',Tail);
      Result := True;
    end;

  begin
    ReadArguments;
    Space(ChunkWords+StateWords);
    Posn := 0;
    Arg := 0;
    Size := 0;
    while Posn<Length do begin
      C := Peek;
      Inc(Posn);
      case C of
        '\': begin
          C := Peek;
          if C<>#0 then Inc(Posn);
          case C of
            'n': Put(#30);
            'r': Put(#13);
            'l': Put(#10);
            'e': Put(#27);
            'g': Put(#7);
            #0,'\': Put('\');
          else Put('\'); Put(C);
          end;
        end;
        '%': begin
          if Peek in [#0,'%'] then begin
            Put('%');
            if Peek='%' then Inc(Posn);
          end else begin
            Flush;
            SavedPos := Posn;
            SavedArg := Arg;
            if not Field then begin
              Posn := SavedPos;
              Arg := SavedArg;
              Put('%');
            end;
          end;
        end;
      else Put(C);
      end;
    end;
    Flush;
    State^.Writer := Writer;
    State^.Param := Param;
    State^.Stop := Top;
    State^.Cursor := Start;
    State^.Offset := 0;
  end;

  { A writer can touch any MX data, including the saved iterator. Validate
    each fragment with the current stack extent before using its payload. }
  procedure FillChunk;
  var Cursor,Offset,Count,Next,Source,N,I: Integer;
      Dest: PByte;
  begin
    Cursor := State^.Cursor;
    Offset := State^.Offset;
    if (State^.Stop<>Top) or (Cursor<Start) or (Cursor>Top) or
       (Offset<0) or ((Cursor=Top) and (Offset<>0)) then D.Trap(2);
    Dest := PByte(@D.MX[Chunk]);
    Used := 0;
    while (Cursor<Top) and (Used<128) do begin
      Count := D.MX[Cursor];
      if Count>0 then begin
        if Count>MaxString then D.Trap(2);
        Source := (Cursor+1)*4;
        Next := Cursor+1+(Count+3) div 4;
        if Next>Top then D.Trap(2);
      end else if Count<0 then begin
        if (Count < -MaxField) or (Cursor>Top-2) then D.Trap(2);
        Count := -Count;
        Source := -1;
        Next := Cursor+2;
      end else begin
        if Cursor>Top-3 then D.Trap(2);
        Source := D.MX[Cursor+1];
        Count := D.MX[Cursor+2];
        if (Count<=0) or (Count>MaxString) or (Source<Start*4) or
           (Source>Cursor*4-Count) then D.Trap(2);
        Next := Cursor+3;
      end;
      if Offset>=Count then D.Trap(2);
      N := Count-Offset;
      if N>128-Used then N := 128-Used;
      if Source<0 then
        for I := 0 to N-1 do Dest[Used+I] := D.MX[Cursor+1] and $FF
      else
        for I := 0 to N-1 do Dest[Used+I] := PByte(D.MX)[Source+Offset+I];
      Inc(Used,N);
      Inc(Offset,N);
      if Offset=Count then begin
        Cursor := Next;
        Offset := 0;
      end;
    end;
    Dest[Used] := 0;
    State^.Cursor := Cursor;
    State^.Offset := Offset;
  end;

begin

  if PC=FormatEntry[0] then begin
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  if (D.Frame<=0) or (D.Frame>D.Limit-4) then D.Trap(2);
  if (PC<>FormatEntry[1]) and (PC<>Writing) then D.Trap(0);
  Chunk := D.Frame+4;
  Start := Chunk+ChunkWords+StateWords;
  Top := D.Reserve(0);
  if (Start>D.Limit) or (Top>D.Limit) then D.Trap(2);
  State := PState(@D.MX[Chunk+ChunkWords]);
  if PC=Writing then begin
    if Top<Start+2 then D.Trap(2);
    Writer := State^.Writer;
    Param := State^.Param;
  end else begin
    if Top<>Chunk then D.Trap(2);
    Prepare;
  end;
  FillChunk;
  if Used=0 then begin
    D.ReturnFrame();
    Exit;
  end;
  D.Store(Writer);
  D.ResultWord(Param);
  D.ResultWord(Chunk);
  D.ResultWord(Used);
  D.ResultWord(0);
  D.ResultWord(Used);
  PC := Writing;
  D.IndirectCall();
end;
