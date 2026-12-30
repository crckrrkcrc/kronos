program UsrCRC;
{$mode objfpc}{$H+}{$B-}
uses StdIO;

{ myio/crc.m tests the 16 basis words and the zero word. }
const
  C00 = $8757;

function Feedback(R: Cardinal): Cardinal; inline;
begin
  Result:=((R shr 3) xor (R shr 10) xor (R shr 15)) and 1
end;

function InitialState: Cardinal;
var I: Integer;
    Bit: Cardinal;
begin
  Result:=0;
  for I:=0 to 31 do begin
    if I<16 then Bit:=(C00 shr I) and 1 else Bit:=Result and 1;
    Result:=Result shr 1;
    Result:=Result or ((Feedback(Result) xor Bit) shl 15)
  end
end;

procedure Binary(Value: Cardinal);
var Digits: array[0..15] of AnsiChar;
    I: Integer;
begin
  for I:=High(Digits) downto 0 do begin
    Digits[I]:=Chr(Ord('0')+(Value and 1));
    Value:=Value shr 1
  end;
  WriteString(@Digits,Length(Digits))
end;

procedure Run;
var Start,Input,R,Output: Cardinal;
    I,Bit: Integer;
begin
  Start:=InitialState;
  for I:=0 to 16 do begin
    Input:=(Cardinal(1) shl I) and $FFFF;
    R:=Start;
    for Bit:=15 downto 0 do
      R:=((R shl 1) and $FFFF) or (Feedback(R) xor ((Input shr Bit) and 1));
    Output:=0;
    for Bit:=15 downto 0 do begin
      Output:=(Output shl 1) or Feedback(R);
      R:=(R shl 1) and $FFFF
    end;
    Binary(Input);
    WriteString('    ');
    Binary(Output);
    WriteString('  ');
    Binary(Output xor C00);
    WriteString(#10)
  end
end;

begin
  Run
end.
