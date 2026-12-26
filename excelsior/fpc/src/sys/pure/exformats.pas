unit ExFormats;
{$mode objfpc}{$H+}{$B-}

interface
uses ExKronos;

type
  TExWrite = procedure(Context: Pointer; const Data: array of TExChar;
                       Start, Count: TExInteger);

procedure Format(Context: Pointer; Writer: TExWrite; const Fmt: array of TExChar;
                 const Args: array of const);

function FormatBytes(const Fmt: RawByteString; const Args: array of const): RawByteString;
function ByteStringOf(const Data: array of TExChar): RawByteString;

implementation
uses SysUtils, Math;

function ByteStringOf(const Data: array of TExChar): RawByteString;
var N: SizeInt;
begin
  N := 0;
  while (N < Length(Data)) and (Data[N] <> #0) do Inc(N);
  if N = 0 then Exit('');
  SetString(Result, PAnsiChar(@Data[0]), N);
end;

type
  TSpec = record
    Base: AnsiChar;
    Left, Center, Plus, Space, Zero, Suffix, Caps: Boolean;
    Width, Precision, Offset: Integer;
  end;

function WordOf(const V: TVarRec): Cardinal;
begin
  case V.VType of
    vtInteger: Result := Cardinal(V.VInteger);
    vtInt64: Result := Cardinal(V.VInt64^);
    vtQWord: Result := Cardinal(V.VQWord^);
    vtChar: Result := Ord(V.VChar);
    vtBoolean: Result := Ord(V.VBoolean);
  else
    raise EConvertError.Create('Expected a Kronos word');
  end;
end;

function BytesOf(const V: TVarRec): RawByteString;
var N: SizeInt;
begin
  case V.VType of
    vtAnsiString: Result := RawByteString(V.VAnsiString);
    vtString: Result := V.VString^;
    vtChar: Result := V.VChar;
    vtPointer: if V.VPointer = nil then Result := ''
               else raise EConvertError.Create('Use a byte string for %s');
  else
    raise EConvertError.Create('Expected a byte string for %s');
  end;
  N := Pos(#0, Result);
  if N > 0 then SetLength(Result, N-1);
end;

function SignOf(Negative: Boolean; const F: TSpec): AnsiString;
begin
  if Negative then Exit('-');
  if F.Space then Exit(' ');
  if F.Plus then Exit('+');
  Result := '';
end;

function IntegerText(Value: Cardinal; const F: TSpec): AnsiString;
const Digits = '0123456789ABCDEF';
var Base, MinDigits: Integer;
    Sign, Suffix: AnsiString;
begin
  Sign := '';
  Suffix := '';
  case F.Base of
    'd': begin
      Base := 10;
      Sign := SignOf(LongInt(Value) < 0, F);
      Value := Abs(Int64(LongInt(Value)));
    end;
    'i': Base := 2;
    'o','b': Base := 8;
  else Base := 16;
  end;
  if F.Suffix and (Base <> 10) then Suffix := F.Base;
  MinDigits := F.Precision;
  if MinDigits < 0 then MinDigits := 1;
  if F.Zero then MinDigits := Max(MinDigits, F.Width-Length(Sign)-Length(Suffix));
  Result := '';
  while Value <> 0 do
  begin
    Result := Digits[1 + Value mod Cardinal(Base)] + Result;
    Value := Value div Cardinal(Base);
  end;
  if not F.Caps then Result := LowerCase(Result);
  Result := Sign + StringOfChar('0', Max(0, MinDigits-Length(Result))) + Result + Suffix;
end;

function SetText(Value: Cardinal): AnsiString;
var I, First: Integer;
begin
  Result := '{';
  I := 0;
  while I < 32 do
  begin
    if Value and (Cardinal(1) shl I) = 0 then
    begin
      Inc(I);
      Continue;
    end;
    First := I;
    repeat Inc(I) until (I = 32) or (Value and (Cardinal(1) shl I) = 0);
    if Length(Result) > 1 then Result += ',';
    Result += IntToStr(First);
    if I > First+1 then Result += '..' + IntToStr(I-1);
  end;
  Result += '}';
end;

function RealText(const V: TVarRec; var F: TSpec): AnsiString;
var
  R, Mantissa, FracPart: Single;
  Bits: Cardinal;
  E, D, I, Places: Integer;
  Sign: AnsiString;
  Exponential: Boolean;
begin
  if V.VType = vtExtended then R := V.VExtended^
  else begin
    Bits := WordOf(V);
    Move(Bits, R, SizeOf(R));
  end;
  if IsNan(R) or IsInfinite(R) then raise EConvertError.Create('Non-finite REAL');
  Move(R, Bits, SizeOf(R));
  Sign := SignOf((Bits shr 31) <> 0, F);
  if F.Plus and (Sign = ' ') then Sign := '+';
  R := Abs(R);
  Mantissa := R;
  E := 0;
  while Mantissa >= 10 do begin Mantissa := Mantissa/10; Inc(E) end;
  while (Mantissa > 0) and (Mantissa < 1) do begin Mantissa := Mantissa*10; Dec(E) end;
  Places := F.Precision;
  if Places < 0 then Places := 3;
  Exponential := (F.Base = 'e') or ((F.Base = 'g') and ((E < -4) or (E >= Places)));
  if F.Base = 'g' then
    if Exponential then Places := Max(0, Places-1)
    else Places := Places-E-1;
  if Exponential then
  begin
    if F.Width < 0 then F.Width := 10;
    R := Mantissa;
    Places := Min(Places, 247-Length(Sign));
  end
  else if F.Width < 0 then F.Width := 6;
  if R >= 2147483648.0 then
  begin
    Result := '';
    for I := 0 to E do
    begin
      D := Trunc(Mantissa);
      Result += Chr(48+D);
      Mantissa := (Mantissa-D)*10;
    end;
  end
  else Result := IntToStr(Trunc(R));
  if (Places > 0) or F.Suffix then Result += '.';
  if Length(Result)+Places > 255 then
    Exit('*** print_error: more then 256 bytes for argument ***');
  if R > 1.0e9 then FracPart := 0 else FracPart := R-Trunc(R);
  { Formats.m truncates each digit with single precision, without rounding. }
  for I := 1 to Places do
  begin
    FracPart := FracPart*10;
    D := Trunc(FracPart);
    Result += Chr(48+D);
    FracPart := FracPart-D;
  end;
  if Exponential then
  begin
    if F.Caps then Result += 'E' else Result += 'e';
    if E < 0 then Result += '-' else Result += '+';
    Result += Chr(48+Abs(E) div 10) + Chr(48+Abs(E) mod 10);
  end
  else begin
    if F.Zero then Result := StringOfChar('0', Max(0, F.Width-Length(Result))) + Result;
    if (F.Base = 'g') and not F.Suffix and (Places > 0) then
    begin
      while Result[Length(Result)] = '0' do SetLength(Result, Length(Result)-1);
      if Result[Length(Result)] = '.' then SetLength(Result, Length(Result)-1);
    end;
  end;
  Result := Sign + Result;
end;

procedure Format(Context: Pointer; Writer: TExWrite; const Fmt: array of TExChar;
                 const Args: array of const);
var
  Chunk: array[0..127] of TExChar;
  Used, Posn, Arg, SavedPos, SavedArg: Integer;
  C: AnsiChar;

  procedure Flush;
  begin
    Chunk[Used] := #0;
    Writer(Context, Chunk, 0, Used);
    Used := 0;
  end;

  procedure Put(Ch: AnsiChar);
  begin
    if Used = High(Chunk) then Flush;
    Chunk[Used] := Ch;
    Inc(Used);
  end;

  function Peek: AnsiChar;
  begin
    if Posn > High(Fmt) then Exit(#0);
    Result := Fmt[Posn];
  end;

  function Field: Boolean;
  const MaxField = 8388608; { Same output budget as the static console. }
  var
    F: TSpec;
    Part, N, I, Padding, Tail: Integer;
    Ch: AnsiChar;
    S: RawByteString;
  begin
    Result := False;
    F := Default(TSpec);
    F.Width := -1;
    F.Precision := -1;
    F.Offset := -1;
    Part := 0;
    repeat
      Ch := Peek;
      if Ch = #0 then Exit;
      Inc(Posn);
      case Ch of
        '#': F.Suffix := True;
        '+': F.Plus := True;
        '$': F.Zero := True;
        ' ': F.Space := True;
        '-': F.Left := True;
        '|': F.Center := True;
        '.': Part := Min(2, Part+1);
        '*','0'..'9': begin
          if Ch = '*' then
          begin
            if Arg > High(Args) then Exit;
            N := LongInt(WordOf(Args[Arg]));
            Inc(Arg);
          end
          else begin
            N := Ord(Ch)-48;
            if (Part = 0) and (N = 0) and (Peek in ['0'..'9']) then F.Zero := True;
            while Peek in ['0'..'9'] do
            begin
              N := Min(MaxField+1, 10*N + Ord(Peek)-48);
              Inc(Posn);
            end;
          end;
          if N < 0 then N := -1;
          if (Part=0) and (N>MaxField) then raise ERangeError.Create('Format field exceeds output limit');
          case Part of
            0: F.Width := N;
            1: F.Precision := Min(N,255);
            2: F.Offset := N;
          end;
        end;
      else Break;
      end;
    until False;
    if Arg > High(Args) then Exit;
    F.Caps := not (Ch in ['A'..'Z']);
    if not F.Caps then Ch := Chr(Ord(Ch)+32);
    F.Base := Ch;
    case Ch of
      'd','b','o','i','x','h': S := IntegerText(WordOf(Args[Arg]), F);
      'f','e','g': S := RealText(Args[Arg], F);
      's': begin
        S := BytesOf(Args[Arg]);
        if F.Offset > 0 then Delete(S, 1, F.Offset);
        if F.Precision >= 0 then S := Copy(S, 1, F.Precision)
        else if (F.Offset >= 0) or (F.Width >= 0) then S := Copy(S, 1, 256);
      end;
      'c': begin
        if F.Precision < 0 then F.Precision := 1;
        S := StringOfChar(AnsiChar(Byte(WordOf(Args[Arg]))), F.Precision);
      end;
      '{': begin
        if Peek <> '}' then Exit;
        Inc(Posn);
        S := SetText(WordOf(Args[Arg]));
      end;
    else Exit;
    end;
    Inc(Arg);
    Padding := Max(0, F.Width-Length(S));
    if F.Left then Tail := Padding
    else if F.Center then Tail := Padding div 2
    else Tail := 0;
    for I := 1 to Padding-Tail do Put(' ');
    for I := 1 to Length(S) do Put(S[I]);
    for I := 1 to Tail do Put(' ');
    Result := True;
  end;

begin
  Used := 0;
  Posn := 0;
  Arg := 0;
  while Peek <> #0 do
  begin
    C := Peek;
    Inc(Posn);
    case C of
      '\': begin
        if Used >= High(Chunk)-1 then Flush;
        C := Peek;
        if C <> #0 then Inc(Posn);
        case C of
          'n': Put(#30);
          'r': Put(#13);
          'l': Put(#10);
          'e': Put(#27);
          'g': Put(#7);
          #0, '\': Put('\');
        else Put('\'); Put(C);
        end;
      end;
      '%': begin
        if Peek in [#0, '%'] then
        begin
          Put('%');
          if Peek = '%' then Inc(Posn);
        end
        else begin
          SavedPos := Posn;
          SavedArg := Arg;
          if not Field then
          begin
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
end;

procedure Collect(Context: Pointer; const Data: array of TExChar; Start,Count: TExInteger);
var S: ^RawByteString;
    N: Integer;
begin
  if Count=0 then Exit;
  S := Context;
  N := Length(S^);
  SetLength(S^,N+Count);
  Move(Data[Start],S^[N+1],Count);
end;

function FormatBytes(const Fmt: RawByteString; const Args: array of const): RawByteString;
var Chars: array of TExChar;
begin
  Result := '';
  SetLength(Chars,Length(Fmt));
  if Fmt<>'' then Move(Fmt[1],Chars[0],Length(Fmt));
  Format(@Result,@Collect,Chars,Args);
end;
end.
