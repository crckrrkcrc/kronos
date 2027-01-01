unit ExArmArchive;
{$mode objfpc}{$H+}
interface

{ FileOp. A task may keep the destination and one input dictionary open.
  A merge plan contains indices into these immutable snapshots. }
const
  arOpen = 250;
  arEmpty = 1;    { arOpen argument for a merger or a three-file vocabulary. }
  arSource = 251;
  arLegacy = 252;
  arEntry = 253;
  arInput = 254;
  arKeep = 255;
  arTake = 256;
  arFinish = 257;
  arSave = 258;
  arPattern = 259;
  arMatch = 260;
  arScan = 261;
  arFormat = 262;
  arDivide = 263;
  arModulo = 264;
  arFloat = 265;
  arAddMember = 266;
  arMember = 267;

type
  TArmEntry = record
    Key,Value: array[0..255] of AnsiChar;
  end;

  { No floating point ABI or RTL state is required in the user image. }
  TArmNumber = record
    A,B: LongInt;
    Text: array[0..256] of AnsiChar;
  end;

  TArmMember = record
    Offset,Size: LongInt;
    Name: array[0..96] of AnsiChar;
  end;

{$ifdef EX_RPI_BARE}
function NumberPrimitive(Op,Code: Cardinal; var N: TArmNumber; out Output: UTF8String): Cardinal;
{$endif}

implementation
{$ifdef EX_RPI_BARE}
uses SysUtils, ExKronos, ExFsWalk, ExStrings, ExFormats;

{ Only numeric scanning, Kronos arithmetic and formatting need the RTL.
  The caller chooses the format and supplies the operands as 32-bit words. }
function NumberPrimitive(Op,Code: Cardinal; var N: TArmNumber; out Output: UTF8String): Cardinal;
var
  I,J: Integer;
  IntOK,RealOK: Boolean;
  RealValue,X,Y: Single;
  Format,Text: RawByteString;
begin
  Result:=0;
  try
    case Op of
      arScan: begin
        if Code>255 then Exit;
        N.Text[255]:=#0; N.Text[256]:=#0;
        I:=Code; J:=I;
        IScan(Cardinal(N.A),N.Text,I,IntOK);
        RScan(RealValue,N.Text,J,RealOK);
        if RealOK and (not IntOK or ((J>I) and (N.Text[J-1]<>N.Text[J]))) then begin
          if N.B<>0 then System.Move(RealValue,N.A,4)
          else begin
            if (RealValue>High(LongInt)) or (RealValue<Low(LongInt)) then Exit;
            N.A:=LongInt(Trunc(RealValue))
          end;
          I:=J
        end else begin
          if not IntOK then Exit;
          if N.B<>0 then begin RealValue:=N.A; System.Move(RealValue,N.A,4) end
        end;
        Result:=I
      end;
      arDivide,arModulo: begin
        if N.B=0 then Exit;
        if Op=arDivide then N.A:=KronosDivide(N.A,N.B,kdDiv)
        else N.A:=KronosDivide(N.A,N.B,kdMod);
        Result:=1
      end;
      arFloat: begin
        System.Move(N.A,X,4); System.Move(N.B,Y,4);
        case Code of
          Ord('+'): X:=X+Y;
          Ord('-'): X:=X-Y;
          Ord('*'): X:=X*Y;
          Ord('/'): if Y=0 then Exit else X:=X/Y;
          else Exit
        end;
        System.Move(X,N.A,4);
        Result:=1
      end;
      arFormat: begin
        if (Code>255) or (N.B<0) or (N.B>255) then Exit;
        case AnsiChar(Code) of
          'i','d','c','g','f','e': Format:='%'+AnsiChar(Code);
          'b','h': Format:='%'+AnsiChar(Code)+AnsiChar(Code);
          '{','}': Format:='%{}';
          else Exit
        end;
        SetString(Text,PAnsiChar(@N.Text),N.B);
        Text:=FormatBytes('%s = '+Format,[Text,N.A]);
        if Length(Text)>255 then SetLength(Text,255);
        Output:=DecodePath(Text)+#10;
        Result:=1;
        Exit
      end
    else Exit end
  except
    on EMathError do Exit;
    on EConvertError do Exit
  end
end;

{$endif}
end.
