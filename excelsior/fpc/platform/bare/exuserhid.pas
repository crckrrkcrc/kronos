unit ExUserHid;
{$mode objfpc}{$H+}{$B-}{$J-}

interface

implementation

uses ExHidApi;

function KeyCode(Usage, Modifiers: Byte; var CapsLock: Boolean): Integer;
const
  Plain: ShortString = '1234567890'#13#27#8#9' -=[]\#;'''#96',./';
  Shifted: ShortString = '!@#$%^&*()'#13#27#8#9' _+{}|~:"~<>?';
var Shift: Boolean;
begin
  Shift := (Modifiers and $22)<>0;
  case Usage of
    4..29: begin
      if (Modifiers and $11)<>0 then Exit(Usage-3);
      if Shift xor CapsLock then Exit(Ord('A')+Usage-4);
      Exit(Ord('a')+Usage-4);
    end;
    30..56: begin
      if (Usage=49) and ((Modifiers and $11)<>0) then Exit(28);
      if (Usage=43) and Shift then Exit(149);
      if Shift then Exit(Ord(Shifted[Usage-29]));
      Exit(Ord(Plain[Usage-29]));
    end;
    57: CapsLock := not CapsLock;
    58..68: Exit(138+Usage-58);
    69: Exit(-1);
    73: Exit(137);
    74: Exit(134);
    75: Exit(132);
    76: Exit(136);
    77: Exit(135);
    78: Exit(133);
    79: Exit(130);
    80: Exit(131);
    81: Exit(129);
    82: Exit(128);
    84: Exit(Ord('/'));
    85: Exit(Ord('*'));
    86: Exit(Ord('-'));
    87: Exit(Ord('+'));
    88: Exit(13);
    89..97: Exit(Ord('1')+Usage-89);
    98: Exit(Ord('0'));
    99: Exit(Ord('.'));
  end;
  Result := 0;
end;

{ Boot protocol decoding runs in USR. Report, key state, event output
  and stack all live in the driver task's private writable section. }
procedure DecodeHID(M: PHidReport; Keyboard: LongWord); cdecl; public name 'DecodeHID';
var I,J,Code: Integer;
    Usage: Byte;
begin
  if Keyboard=0 then
  begin
    M^.Buttons := M^.Report[0] and 7;
    M^.DX := ShortInt(M^.Report[1]);
    M^.DY := ShortInt(M^.Report[2]);
    Exit;
  end;

  M^.Count := 0;
  { Ignore HID errors, including rollover. Only new presses become events.
    A release lets the next press of the same key through. }
  for I:=2 to 7 do
    if M^.Report[I] in [1..3] then Exit;
  for I:=2 to 7 do
  begin
    Usage := M^.Report[I];
    if Usage=0 then Continue;
    J := 0;
    while (J<Length(M^.Previous)) and (M^.Previous[J]<>Usage) do Inc(J);
    if J<Length(M^.Previous) then Continue;
    Code := KeyCode(Usage,M^.Report[0],M^.CapsLock);
    if Code=0 then Continue;
    M^.Events[M^.Count] := Code;
    Inc(M^.Count);
  end;
  for I:=0 to High(M^.Previous) do M^.Previous[I] := M^.Report[I+2];
end;

end.
