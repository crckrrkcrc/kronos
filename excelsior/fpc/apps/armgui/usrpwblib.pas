program UsrPwbLib;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, StdIO, BIO;

type TLayout = (SingleRow,DoubleRow,Matrix,Planar,Resistor);

{ pwbWorld.wr_mdl packs the next 32-bit word immediately after the
  terminating zero of each name. Only the transfer buffer is aligned. }
procedure Package(Path: PAnsiChar; Layout: TLayout; Pins,Size: Integer);
const
  Pitch = 96;
  Radius = 25;
  PadStyle = $01903013;  { fixed circle, layers 0 and 1, via size 1 }
var
  Block: array[0..copyChunk div 4-1] of LongInt;
  Used,Width,Height,I,X,Y,Index,NameLen,Status: Integer;
  Request: TCopyRequest;

  procedure Word32(Value: LongInt);
  var J: Integer;
  begin
    if Used>SizeOf(Block)-4 then StdIO.Fail('Package too large: ',Path);
    for J:=0 to 3 do begin
      PByte(@Block)[Used]:=Byte(Value);
      Value:=Value shr 8;
      Inc(Used)
    end
  end;

  procedure LabelText(Text: PAnsiChar; Count: Integer);
  var J: Integer;
  begin
    Word32(Count);
    if Count>=SizeOf(Block)-Used then StdIO.Fail('Package name too long: ',Path);
    for J:=0 to Count-1 do begin
      PByte(@Block)[Used]:=Ord(Text[J]);
      Inc(Used)
    end;
    PByte(@Block)[Used]:=0;
    Inc(Used)
  end;

  procedure Pin(Number,XPos,YPos: Integer);
  var LabelBuf: array[0..1] of AnsiChar;
      Start: Integer;
  begin
    Word32(0);
    Word32((XPos+$8000-Radius) or ((YPos+$8000-Radius) shl 16));
    Word32((XPos+$8000+Radius) or ((YPos+$8000+Radius) shl 16));
    Word32(PadStyle);
    LabelBuf[0]:='0';
    Start:=1;
    while Number>=10 do begin
      Inc(LabelBuf[0]);
      Dec(Number,10)
    end;
    LabelBuf[1]:=Chr(Ord('0')+Number);
    if LabelBuf[0]<>'0' then Start:=0;
    LabelText(@LabelBuf[Start],2-Start)
  end;

begin
  NameLen:=0;
  while (Path[NameLen]<>'.') and (Path[NameLen]<>#0) do Inc(NameLen);
  StdIO.WriteString(Path,NameLen);
  StdIO.WriteString(#13#10,2);
  Request.Source:=Path;
  Status:=BIO.CopyOp(cmTryCreate,0,@Request);
  if Status=copyDuplicate then Exit;
  if Status<>0 then BIO.CopyOp(cmCheck,Status,@Request);

  Width:=(Pins-1)*Pitch;
  Height:=Size*Pitch;
  case Layout of
    DoubleRow: Width:=(Pins div 2-1)*Pitch;
    Planar: Width:=((Pins div 2+1) div 2-1)*Pitch;
    Matrix: begin
      Height:=(Size-1)*Pitch;
      Pins:=Pins*Size
    end;
    Resistor: begin Width:=Size*Pitch; Height:=Pitch end
  end;

  if Pins>99 then StdIO.Fail('Too many pins: ',Path);

  { No nested models. Two reserved signals precede the numbered pads. }
  Used:=0;
  Word32(-1); Word32(1);
  Word32(-1); Word32($40000000); Word32(-1); LabelText('',0);
  Word32(-1); Word32($40000004); Word32(-1); LabelText('..free..',8);
  Word32(-1); Word32(Pins); Word32(-1); LabelText('',0);
  X:=0; Y:=Height;
  for I:=0 to Pins-1 do begin
    case Layout of
      SingleRow: begin X:=I*Pitch; Y:=0 end;
      Resistor: begin X:=I*Width; Y:=0 end;
      Matrix: if X>Width then begin X:=0; Dec(Y,Pitch) end;
      DoubleRow,Planar: begin
        if I<Pins div 2 then begin Index:=I; Y:=0 end
        else begin Index:=Pins-1-I; Y:=Height end;
        X:=Index*Pitch;
        if Layout=Planar then begin
          X:=Index*(Pitch div 2);
          if I<Pins div 2 then Y:=(1-(I and 1))*Pitch
          else Dec(Y,(I and 1)*Pitch)
        end
      end
    end;
    Pin(I+1,X,Y);
    if Layout=Matrix then Inc(X,Pitch)
  end;
  Word32(Width); Word32(Height); Word32(-2); LabelText(Path,NameLen);
  BIO.CopyOp(cmResize,Used,@Request);
  Request.Offset:=0; Request.Data:=@Block; Request.Count:=Used;
  BIO.CopyOp(cmWrite,0,@Request);
  BIO.CopyOp(cmCreate,0,@Request)
end;

begin
  Package('SIP8.pkg',SingleRow,8,1);
  Package('SNP59.pkg',Matrix,32,3);
  Package('DIP8.pkg',DoubleRow,8,3);
  Package('DIP14.pkg',DoubleRow,14,3);
  Package('DIP16.pkg',DoubleRow,16,3);
  Package('DIP18.pkg',DoubleRow,18,3);
  Package('DIP20.pkg',DoubleRow,20,3);
  Package('DIP24.pkg',DoubleRow,24,6);
  Package('DIP28.pkg',DoubleRow,28,6);
  Package('DIP40.pkg',DoubleRow,40,6);
  Package('SIP10.pkg',SingleRow,10,1);
  Package('PLN42.pkg',Planar,42,10);
  Package('PLN48.pkg',Planar,48,10);
  Package('MLT125.pkg',SingleRow,2,1);
  Package('STR3.pkg',SingleRow,3,1);
  Package('PIN.pkg',SingleRow,1,1);
  Package('RH.pkg',Resistor,2,4);
  Package('STR32.pkg',SingleRow,32,1);
  Package('DIP64.pkg',DoubleRow,64,9);
  Package('CON6.pkg',DoubleRow,6,1);
  Package('DIP18W.pkg',DoubleRow,18,4)
end.
