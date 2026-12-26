unit ExTT2Keys;
{$mode objfpc}{$H+}
interface

const
  KeyFields: array[0..14] of string = ('type','fkeys','buf','togs','ubrk',
    'freq','dur','breakon','foreign','caps','shift','raw','nums','scan','autorep');
  KeyDefaults: array[0..14] of LongInt = (7,14,0,0,0,-1,-1,1,0,0,0,0,0,0,1);

{ facit_kb returns inv_op for unsupported settings. }
function KeySetting(Op: Integer; var Value: Integer): Integer;

{ Keyboard translation from TT2ANSI.m, independent of the QBUS transport.
  Negative results leave incomplete or unknown escape sequences to the host. }
function LegacyKey(Prefix: Byte; const Tail: RawByteString): Integer;
function ForeignKey(Ch: Byte): Byte;

implementation

function KeySetting(Op: Integer; var Value: Integer): Integer;
begin
  case Op of
    4: begin Value := Ord(Value<>0); Result := 7 end;
    5: begin Value := Ord(Value>0); Result := 8 end;
    8: begin if Value<0 then Value := 0; Result := 11 end;
  else Result := -1 end;
end;

function LegacyKey(Prefix: Byte; const Tail: RawByteString): Integer;
begin
  Result := -1;
  if Length(Tail)=1 then
    case Prefix of
      $9B: case Tail[1] of
        'R': Result := 137;
        'S': Result := 136;
        'G': Result := 134;
        'O': Result := 135;
        'I': Result := 132;
        'Q': Result := 133;
      else Result := Ord(Tail[1]) end;
      0: case Tail[1] of
        #148: Result := 138;
        'G': Result := 146;
        'I': Result := 147;
        'H': Result := 148;
        'P': Result := 149;
        'O': Result := 150;
        'Q': Result := 151;
        'R': Result := 152;
        'S': Result := 153;
      else Result := Ord(Tail[1]) end;
      27: case Tail[1] of
        'A'..'D': Result := 128+Ord(Tail[1])-Ord('A');
        'P'..'S': Result := 144+Ord(Tail[1])-Ord('P');
      end;
    end
  else if (Prefix=27) and (Length(Tail)=2) and (Tail[1]='?') then
    case Tail[2] of
      'p'..'y': Result := 148+Ord(Tail[2])-Ord('p');
      'n': Result := 132;
      'M': Result := 133;
    end;
end;

function ForeignKey(Ch: Byte): Byte;
begin
  { The two alphabet ranges in tab0 are consecutive KOI8-R bytes. }
  case Ch of
    61: Result := $FF;
    64..94: Result := $E0+(Ch-64);
    95: Result := Ord('0');
    96..126: Result := $C0+(Ch-96);
  else Result := Ch end;
end;
end.
