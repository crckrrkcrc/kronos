unit ExASCII;
{$mode objfpc}
interface

uses ExKronos;

const
  NUL = #0; SOH = #1; STX = #2; ETX = #3; ExBreak = ETX;
  EOT = #4; ENQ = #5; ACK = #6; BEL = #7;
  BS = #8; HT = #9; LF = #10; VT = #11;
  FF = #12; CR = #13; SO = #14; SI = #15;
  DLE = #16; DC1 = #17; XON = DC1; DC2 = #18; DC3 = #19; XOFF = DC3;
  DC4 = #20; NAK = #21; SYN = #22; ETB = #23;
  CAN = #24; EM = #25; SUB = #26; ESC = #27;
  FS = #28; GS = #29; RS = #30; US = #31;
  Space = #32; DEL = #127; Rubbout = DEL;
  NL = RS; ExEOF = FS;

  { Bit indices from ASCII.d. Prefixes avoid collisions with Small and Capital. }
  BitControl = 0; BitSpecial = 1; BitDigit = 2; BitDig16 = 3;
  BitCyril = 4; BitLatin = 5; BitSmall = 6; BitCapital = 7;

function Kind(C: TExChar): TExBits;
function Small(C: TExChar): TExChar;
function Capital(C: TExChar): TExChar;

implementation

function Kind(C: TExChar): TExBits;
begin
  case Ord(C) of
    0..31, 128..159: Result := 1 shl BitControl;
    48..57: Result := (1 shl BitSpecial) or (1 shl BitDigit) or (1 shl BitDig16);
    65..90: Result := (1 shl BitLatin) or (1 shl BitCapital);
    97..122: Result := (1 shl BitLatin) or (1 shl BitSmall);
    // ASCII.m sets only the case bit on the two opening brackets.
    91: Result := 1 shl BitCapital;
    123: Result := 1 shl BitSmall;
    192..223: Result := (1 shl BitCyril) or (1 shl BitSmall);
    224..255: Result := (1 shl BitCyril) or (1 shl BitCapital);
  else
    Result := 1 shl BitSpecial;
  end;
  if C in ['A'..'F', 'a'..'f'] then
    Result := Result or (1 shl BitDig16);
end;

function Small(C: TExChar): TExChar;
begin
  case Ord(C) of
    65..90: Result := Chr(Ord(C) + 32);
    224..255: Result := Chr(Ord(C) - 32);
  else
    Result := C;
  end;
end;

function Capital(C: TExChar): TExChar;
begin
  case Ord(C) of
    97..122: Result := Chr(Ord(C) - 32);
    192..223: Result := Chr(Ord(C) + 32);
  else
    Result := C;
  end;
end;

end.
