program TestRpiSD;
{$mode objfpc}{$H+}
uses Classes, SysUtils, osBlockDevice, ExRpiSD;

const SectorSize = 512;
type
  TCard = record
    MBR: array[0..511] of Byte;
    First, Limit, FailAt: Int64;
    Calls, Writes: Integer;
    Media: array[0..17*SectorSize-1] of Byte;
    Blocked: Boolean;
  end;
var Card: TCard;

procedure Check(OK: Boolean; const Msg: string);
begin
  if not OK then raise Exception.Create(Msg);
end;

procedure Partition(Slot, Kind: Integer; Start, Count: LongWord);
var Entry: Integer;
begin
  Entry := 446+16*Slot;
  Card.MBR[Entry+4] := Kind;
  Start := NtoLE(Start);
  Count := NtoLE(Count);
  Move(Start,Card.MBR[Entry+8],4);
  Move(Count,Card.MBR[Entry+12],4);
end;

procedure Setup;
begin
  Card := Default(TCard);
  Card.First := 4;
  Card.Limit := 16;
  Card.FailAt := -1;
  Card.MBR[510] := $55;
  Card.MBR[511] := $AA;
  Partition(0,$06,1,3);
  Partition(1,$DA,4,12);
end;

function ReadSD(Device: Pointer; const Start, Count: Int64; Buffer: Pointer): LongWord;
var I: Integer;
begin
  Check(Device=@Card,'card identity');
  Check((PtrUInt(Buffer) and 3)=0,'unaligned transfer');
  Inc(Card.Calls);
  if Start=Card.FailAt then Exit(111);
  if Start=0 then begin
    Check(Count=1,'MBR size');
    Move(Card.MBR,Buffer^,SectorSize);
  end else begin
    Check((Start>=Card.First) and (Count>0) and (Count<=Card.Limit-Start),'out-of-range read');
    for I := 0 to Count*SectorSize-1 do
      PByte(Buffer)[I] := (Start*SectorSize+I) mod 251;
  end;
  Result := 0;
end;

function WriteSD(Device: Pointer; const Start, Count: Int64; Buffer: Pointer): LongWord;
begin
  Check(Device=@Card,'write device');
  Check((PtrUInt(Buffer) and 3)=0,'unaligned SD write');
  Check((Start>=Card.First) and (Count>0) and (Count<=8) and
        (Count<=Card.Limit-Start),'write outside XD');
  Inc(Card.Writes);
  if Card.Blocked then Exit(19);
  if Start=Card.FailAt then Exit(111);
  Move(Buffer^,Card.Media[Start*SectorSize],Count*SectorSize);
  Result := 0;
end;

function ReadMedia(Device: Pointer; const Start, Count: Int64; Buffer: Pointer): LongWord;
begin
  if Start=0 then Exit(ReadSD(Device,Start,Count,Buffer));
  Check((Start>=Card.First) and (Count>0) and (Count<=Card.Limit-Start),'media read bounds');
  Move(Card.Media[Start*SectorSize],Buffer^,Count*SectorSize);
  Result := 0;
end;

procedure Reject(const Msg: string; Sectors: Int64 = 16);
var Stream: TStream; Fat: Boolean;
begin
  try
    Stream := OpenXDPartition(@Card,Sectors,@ReadSD,Fat);
    Stream.Free;
  except
    on EBlockDevice do Exit;
  end;
  raise Exception.Create('Invalid card accepted: '+Msg);
end;

procedure CheckMBR;
begin
  Setup; Card.MBR[510] := 0; Reject('signature');
  Setup; Partition(1,0,0,0); Reject('missing XD');
  Setup; Partition(2,$DA,16,1); Reject('duplicate XD',17);
  Setup; Partition(0,$06,1,4); Reject('overlap');
  Setup; Partition(1,$DA,0,4); Reject('LBA zero');
  Setup; Partition(1,$DA,4,0); Reject('empty XD');
  Setup; Reject('past end',15);
  Setup; Partition(1,$DA,$FFFFFFFF,2); Reject('LBA overflow',Int64(High(LongWord))+2);
  Setup; Card.FailAt := 0; Reject('MBR read');
end;

procedure CheckStream;
var
  Stream: TStream;
  Fat: Boolean;
  Buffer: array[0..1024] of LongWord;
  I, Before: Integer;
  procedure InvalidSeek(Offset: Int64; Origin: TSeekOrigin);
  var Previous: Int64;
  begin
    Previous := Stream.Position;
    try
      Stream.Seek(Offset,Origin);
    except
      on EBlockDevice do begin
        Check(Stream.Position=Previous,'failed seek moved cursor');
        Exit;
      end;
    end;
    raise Exception.Create('Invalid seek accepted');
  end;
begin
  Setup;
  Stream := OpenXDPartition(@Card,16,@ReadSD,Fat);
  try
    Check(Fat and (Stream.Size=6144) and (Stream.Position=0),'partition size');
    Stream.ReadBuffer(Buffer,4096);
    Check(Card.Calls=2,'expected MBR and one page read');
    for I := 0 to 4095 do Check(PByte(@Buffer)[I]=(2048+I) mod 251,'page data');
    Stream.Position := 511;
    Stream.ReadBuffer(PByte(@Buffer)[1],1026);
    for I := 1 to 1026 do Check(PByte(@Buffer)[I]=(2558+I) mod 251,'unaligned data');
    Check(Stream.Seek(-1,soEnd)=6143,'last byte');
    Check((Stream.Read(Buffer,8)=1) and (PByte(@Buffer)^=8191 mod 251),'EOF clamp');
    Before := Card.Calls;
    Check((Stream.Read(Buffer,1)=0) and (Card.Calls=Before),'EOF read');
    InvalidSeek(-1,soBeginning);
    InvalidSeek(High(Int64),soCurrent);
    InvalidSeek(Low(Int64),soEnd);
    Stream.Position := 0;
    Card.FailAt := 4;
    try
      Stream.ReadBuffer(Buffer,512);
      raise Exception.Create('Read error ignored');
    except
      on EBlockDevice do Check(Stream.Position=0,'failed transfer moved cursor');
    end;
    try
      Stream.WriteBuffer(Buffer,1);
      raise Exception.Create('Write accepted');
    except
      on EBlockDevice do Check(Card.Calls=Before+1,'write accessed SD');
    end;
  finally
    Stream.Free;
  end;
end;

procedure CheckWrites;
var
  Disk: IBlockDevice;
  Fat: Boolean;
  Original: TBytes;
  Buf: array[0..1024] of LongWord;
  I, Before: Integer;
  procedure RejectRead(Offset: Int64; Count: Integer);
  begin
    try
      Disk.ReadAt(Offset,Buf,Count);
    except
      on EBlockDevice do Exit;
    end;
    raise Exception.Create('Invalid page read accepted');
  end;
  procedure RejectWrite(Page: Cardinal; First, Count: Integer);
  begin
    try
      Disk.WriteSectors(Page,First,Count,Buf);
    except
      on EBlockDevice do Exit;
    end;
    raise Exception.Create('Invalid write accepted');
  end;
  procedure RejectReserve(Page: Cardinal);
  begin
    try
      Disk.Reserve(Page,Original);
    except
      on EBlockDevice do Exit;
    end;
    raise Exception.Create('Invalid reservation accepted');
  end;
begin
  Setup;
  FillChar(Card.Media,SizeOf(Card.Media),$77);
  SetLength(Original,PageBytes);
  Disk := OpenXDDevice(@Card,17,@ReadMedia,nil,Fat);
  Check(Fat and (Disk.Size=12*SectorSize),'read-only size');
  Disk.ReadAt(0,Buf,1);
  Check(PByte(@Buf)^=$77,'protected read');
  Before := Card.Calls;
  RejectRead(-1,1);
  RejectRead(PageBytes-1,2);
  RejectRead(High(Int64),1);
  RejectRead(Disk.Size,1);
  RejectRead(0,0);
  Check(Card.Calls=Before,'bad read reached card');
  RejectReserve(0);
  RejectWrite(0,0,1);
  Disk := OpenXDDevice(@Card,17,@ReadMedia,@WriteSD,Fat);
  Disk.Reserve(0,Original);
  RejectReserve(1);
  RejectReserve(High(Cardinal));
  SetLength(Original,PageBytes-1);
  RejectReserve(0);
  RejectWrite(0,-1,1);
  RejectWrite(0,0,-1);
  RejectWrite(0,8,1);
  RejectWrite(0,7,2);
  RejectWrite(0,0,0);
  RejectWrite(1,3,2);
  RejectWrite(1,4,1);
  RejectWrite(High(Cardinal),0,1);
  RejectWrite(0,1,High(Integer));
  try
    Disk.Replace(Original);
    raise Exception.Create('Mounted XD replaced');
  except on EBlockDevice do ; end;
  try
    Disk.SaveNew('unused');
    raise Exception.Create('SD export accepted');
  except on EBlockDevice do ; end;
  Check(Card.Writes=0,'invalid write accessed SD');
  FillChar(Buf,SizeOf(Buf),$11);
  Disk.WriteSectors(0,0,8,Buf);
  Check(Card.Writes=1,'aligned page write split');
  FillChar(Buf,SizeOf(Buf),$22);
  PByte(@Buf)[0] := $CC;
  PByte(@Buf)[1025] := $DD;
  Disk.WriteSectors(0,2,2,PByte(@Buf)[1]);
  Card.Blocked := True;
  RejectWrite(0,4,1);
  Card.Blocked := False;
  Card.FailAt := 15;
  Before := Card.Writes;
  RejectWrite(1,3,1);
  Check((Card.Writes=Before+1) and (Card.Media[15*SectorSize]=$77),'error changed SD');
  Card.FailAt := -1;
  Disk.WriteSectors(1,3,1,PByte(@Buf)[1]);
  Disk := nil;
  Disk := OpenXDDevice(@Card,17,@ReadMedia,nil,Fat);
  Disk.ReadAt(11*SectorSize,Buf,SectorSize);
  Check(PByte(@Buf)^=$22,'last sector after reopen');
  for I := 0 to High(Card.Media) do
    case I div SectorSize of
      4,5,8..11: Check(Card.Media[I]=$11,'first page data');
      6,7,15: Check(Card.Media[I]=$22,'sector data');
    else Check(Card.Media[I]=$77,'neighbour modified') end;
end;

procedure CheckHighLBA;
var Stream: TStream; Fat: Boolean; B: Byte; Disk: IBlockDevice;
begin
  Setup;
  Partition(0,0,0,0);
  Partition(1,$DA,High(LongWord),1);
  Card.First := High(LongWord);
  Card.Limit := Card.First+1;
  Stream := OpenXDPartition(@Card,Card.Limit,@ReadSD,Fat);
  try
    Check(not Fat and (Stream.Size=512),'XD without FAT');
    Stream.ReadBuffer(B,1);
    Check(B=(Card.First*512) mod 251,'high LBA');
  finally
    Stream.Free;
  end;
  Disk := OpenXDDevice(@Card,Card.Limit,@ReadSD,@WriteSD,Fat);
  Card.FailAt := Card.First;
  try
    Disk.WriteSectors(0,0,1,Card.MBR);
    raise Exception.Create('High LBA write error ignored');
  except
    on E: EBlockDevice do Check((Card.Writes=1) and (Pos('4294967295',E.Message)>0),
                                 'write truncated high LBA');
  end;
end;

begin
  CheckMBR;
  CheckStream;
  CheckHighLBA;
  CheckWrites;
  WriteLn('RPi SD: MBR, bounds, partial reads, sector writes, protection and retry OK');
end.
