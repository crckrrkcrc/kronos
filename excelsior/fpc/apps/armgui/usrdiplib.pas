program UsrDipLib;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, StdIO, BIO;

{ genlib from ped.1, ped.9 and ped1 writes a board containing only
  chip types. Only ped.1 adds an extension in pedModel.setName. }
const
  {$ifdef DIP_PCB}
  FileName = 'LIB.pcb';
  {$else}
  FileName = 'LIB';
  {$endif}
  Pitch = 96;
  TypeCount = 7;
  PinCount = 8+14+16+20+24+28+40;

procedure Run;
var
  { Header, chip types, pin records, empty signals and chips. }
  Model: array[0..10+TypeCount*11+PinCount*4+4-1] of LongInt;
  Used,Status: Integer;
  Request: TCopyRequest;

  procedure Word32(Value: LongInt);
  begin
    Model[Used]:=Value;
    Inc(Used)
  end;

  procedure Label16(Name: PAnsiChar);
  var I: Integer;
      Text: array[0..3] of LongInt;
  begin
    for I:=0 to 3 do Text[I]:=0;
    I:=0;
    while (I<15) and (Name[I]<>#0) do begin
      PAnsiChar(@Text)[I]:=Name[I];
      Inc(I)
    end;
    for I:=0 to 3 do Word32(Text[I])
  end;

  procedure Dip(Name: PAnsiChar; Id,Rows,Pins: Integer);
  var I: Integer;
  begin
    StdIO.WriteString(Name);
    StdIO.WriteString(#10,1);
    { pedModel writes the allocated type size but omits the pointer to
      copper from each pin. Readers use the old type address as an ID. }
    Word32(Pins*5+10);
    Label16(Name);
    Word32(Id);
    Word32((Pins div 2-1)*Pitch); Word32(Rows*Pitch);
    Word32(0); Word32(0);
    Word32(Pins);
    for I:=0 to Pins-1 do begin
      if I<Pins div 2 then begin
        Word32(I*Pitch); Word32(0)
      end else begin
        Word32((Pins-I-1)*Pitch); Word32(Rows*Pitch)
      end;
      Word32(4); Word32(0)
    end
  end;

begin
  Used:=0;
  Word32(334); Label16('lib');
  Word32(0); Word32(0); Word32(0);
  Word32(145); Word32(TypeCount);
  Dip('DIP8',1,3,8);
  Dip('DIP14',2,3,14);
  Dip('DIP16',3,3,16);
  Dip('DIP20',4,3,20);
  Dip('DIP24',5,6,24);
  Dip('DIP28',6,6,28);
  Dip('DIP40',7,6,40);
  Word32(789); Word32(0);
  Word32(666); Word32(0);

  Request.Source:=FileName;
  Status:=BIO.CopyOp(cmTryCreate,0,@Request);
  if Status=copyDuplicate then BIO.CopyOp(cmStop,1,nil);
  if Status<>0 then BIO.CopyOp(cmCheck,Status,@Request);
  BIO.CopyOp(cmResize,SizeOf(Model),@Request);
  Request.Data:=@Model; Request.Count:=SizeOf(Model); Request.Offset:=0;
  BIO.CopyOp(cmWrite,0,@Request);
  BIO.CopyOp(cmCreate,0,@Request)
end;

begin
  Run
end.
