procedure RunLegacy(var PC: Integer; const D: TDirectContext);
const HeaderBytes = 4096;
var Name,Last,Size,Bounds,Words,Width,Height,Pitch,Row,Block,Source,Dest: Integer;
    HeaderLen,FirstBit,StartByte,BitIndex,X,Y: Integer;
    Output,Input: PByte;

  procedure Invalid(Reason: Integer);
  begin
    D.Service(devRasterError,Reason,0);
    D.Trap(2);
  end;

  function Dimension(First,LastValue: Integer): Integer;
  var N: Int64;
  begin
    N := Int64(LastValue)-First+1;
    if (N<1) or (N>32768) then Invalid(1);
    Result := Integer(N);
  end;

  procedure Append(Value: Integer);
  begin
    Output[HeaderLen] := Byte(Value);
    Inc(HeaderLen);
  end;

  procedure Decimal(Value: Integer);
  begin
    if Value>=10 then Decimal(Value div 10);
    Append(Ord('0')+(Value-(Value div 10)*10));
  end;

  procedure Transfer(Op,Offset,Address,Count: Integer);
  begin
    D.WriteWord(Block,Offset);
    D.WriteWord(Block+1,Address);
    D.Service(Op,Block,Count);
  end;

begin
  if PC<>1 then D.Trap(1);
  Last := D.Argument();
  Name := D.Argument();
  Size := D.Service(devLoadFile,Name,Last);
  if (Size<HeaderBytes) or (Size>16777216) then Invalid(0);

  Block := D.Reserve(2);
  Bounds := D.Reserve(5);
  Transfer(devReadBlock,0,Bounds,20);
  Words := D.ReadWord(Bounds);
  Width := Dimension(D.ReadWord(Bounds+1),D.ReadWord(Bounds+2));
  Height := Dimension(D.ReadWord(Bounds+3),D.ReadWord(Bounds+4));
  if Words<>(Size-HeaderBytes) div 4 then Invalid(1);
  { Some PED writers align each row to a word. Others pack the raster
    continuously, with one final word even at an exact word boundary. }
  Pitch := Width;
  if Words=((Width+31) div 32)*Height then Pitch := ((Width+31) div 32)*32
  else if Words<>Width*Height div 32+1 then Invalid(2);

  Row := (Width+7) div 8;
  Source := D.Reserve((Row+4) div 4);
  Dest := D.Reserve((Row+3) div 4+4);
  Input := PByte(@D.MX[Source]);
  Output := PByte(@D.MX[Dest]);
  HeaderLen := 0;
  Append(Ord('P')); Append(Ord('4')); Append(10);
  Decimal(Width); Append(32); Decimal(Height); Append(10);
  D.Service(devBeginFile,HeaderLen+Row*Height,0);
  Transfer(devWriteBlock,0,Dest,HeaderLen);
  for Y := 0 to Height-1 do begin
    FirstBit := (Height-1-Y)*Pitch;
    StartByte := FirstBit div 8;
    BitIndex := FirstBit and 7;
    Transfer(devReadBlock,HeaderBytes+StartByte,Source,(BitIndex+Width+7) div 8);
    FillChar(Output^,Row,0);
    for X := 0 to Width-1 do begin
      if (Input[BitIndex div 8] and (1 shl (BitIndex and 7)))<>0 then
        Output[X div 8] := Output[X div 8] or ($80 shr (X and 7));
      Inc(BitIndex);
    end;
    Transfer(devWriteBlock,HeaderLen+Y*Row,Dest,Row);
  end;
  D.Service(devCreateFile,0,0);
  D.ReturnFrame();
end;
