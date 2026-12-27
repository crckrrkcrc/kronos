unit ExRpiSD;
{$mode objfpc}{$H+}
interface
uses Classes, SysUtils, osBlockDevice;

type
  TReadSD = function(Device: Pointer; const Start, Count: Int64; Buffer: Pointer): LongWord;
  TWriteSD = function(Device: Pointer; const Start, Count: Int64; Buffer: Pointer): LongWord;

{ The caller owns the stream. The device must remain available until it closes. }
function OpenXDPartition(Device: Pointer; Sectors: Int64; ReadSD: TReadSD;
                         out HasFat: Boolean): TStream; overload;
{ The card must remain inserted while the device is mounted. A nil writer
  makes the partition read-only, including calls to Reserve. }
function OpenXDDevice(Device: Pointer; Sectors: Int64; ReadSD: TReadSD; WriteSD: TWriteSD;
                      out HasFat: Boolean): IBlockDevice; overload;
{$if defined(ultibo) or defined(EX_BARE_SD)}
function OpenXDDevice(AllowWrites: Boolean; out HasFat, Writable: Boolean): IBlockDevice; overload;
{$endif}

implementation
{$ifdef EX_BARE_SD}
uses ExBareSD;
{$else}
{$ifdef ultibo}uses GlobalConst, Devices, Storage;{$endif}
{$endif}

const
  SectorSize = 512;
  SectorsPerPage = PageBytes div SectorSize;
  XDType = $DA;

type
  TSector = array[0..SectorSize div SizeOf(LongWord)-1] of LongWord;
  TXDPartition = class(TStream)
  private
    Card: Pointer;
    ReadSD: TReadSD;
    StartLBA, ByteLength, Cursor: Int64;
    procedure ReadBlocks(LBA, Blocks: Int64; Dest: Pointer);
  protected
    function GetSize: Int64; override;
  public
    constructor Create(Device: Pointer; Sectors: Int64; Reader: TReadSD; out HasFat: Boolean);
    function Seek(const Offset: Int64; Origin: TSeekOrigin): Int64; override;
    function Read(var Buffer; Count: LongInt): LongInt; override;
    function Write(const Buffer; Count: LongInt): LongInt; override;
  end;

  TXDDevice = class(TInterfacedObject,IBlockDevice)
  private
    Partition: TXDPartition;
    WriteSD: TWriteSD;
    function WriteLBA(Page: Cardinal; First,Count: Integer): Int64;
  public
    destructor Destroy; override;
    function GetSize: Int64;
    procedure ReadAt(Offset: Int64; var Buf; Count: Integer);
    procedure Reserve(Page: Cardinal; const Original: TBytes);
    procedure WriteSectors(Page: Cardinal; First,Count: Integer; const Buf);
    procedure Replace(const Image: TBytes);
    procedure SaveNew(const Path: string);
  end;

procedure TXDPartition.ReadBlocks(LBA, Blocks: Int64; Dest: Pointer);
var Status: LongWord;
begin
  Status := ReadSD(Card,LBA,Blocks,Dest);
  if Status<>0 then
    raise EBlockDevice.CreateFmt('SD read failed at LBA %d (status %d)',[LBA,Status]);
end;

constructor TXDPartition.Create(Device: Pointer; Sectors: Int64; Reader: TReadSD;
                                 out HasFat: Boolean);
var
  MBR: TSector;
  Bytes: PByte;
  First, Limit: array[0..3] of Int64;
  I,J,Entry: Integer;
  Kind: Byte;
  function LE32(Index: Integer): LongWord;
  begin
    Move(Bytes[Index],Result,SizeOf(Result));
    Result := LEtoN(Result);
  end;
begin
  inherited Create;
  if (Sectors<=0) or not Assigned(Reader) then raise EBlockDevice.Create('Invalid SD device');
  Card := Device;
  ReadSD := Reader;
  ReadBlocks(0,1,@MBR);
  Bytes := @MBR;
  if (Bytes[510]<>$55) or (Bytes[511]<>$AA) then raise EBlockDevice.Create('Invalid SD MBR');
  HasFat := False;
  for I := 0 to 3 do begin
    Entry := 446+16*I;
    Kind := Bytes[Entry+4];
    if Kind=0 then begin
      Limit[I] := 0;
      Continue;
    end;
    First[I] := LE32(Entry+8);
    Limit[I] := First[I]+LE32(Entry+12);
    if (First[I]=0) or (Limit[I]<=First[I]) or (Limit[I]>Sectors) or
       (Limit[I]>Int64(High(LongWord))+1) then
      raise EBlockDevice.Create('Invalid SD partition bounds');
    for J := 0 to I-1 do
      if (Limit[J]<>0) and (First[I]<Limit[J]) and (First[J]<Limit[I]) then
        raise EBlockDevice.Create('Overlapping SD partitions');
    case Kind of
      $01,$04,$06,$0B,$0C,$0E: HasFat := True;
      XDType: begin
        if StartLBA<>0 then raise EBlockDevice.Create('Multiple XD partitions on SD');
        StartLBA := First[I];
        ByteLength := (Limit[I]-First[I])*SectorSize;
      end;
    end;
  end;
  if StartLBA=0 then raise EBlockDevice.Create('Missing XD partition on SD');
end;

function TXDPartition.GetSize: Int64;
begin
  Result := ByteLength;
end;

function TXDPartition.Seek(const Offset: Int64; Origin: TSeekOrigin): Int64;
var Base: Int64;
begin
  case Origin of
    soBeginning: Base := 0;
    soCurrent: Base := Cursor;
    soEnd: Base := ByteLength;
  else
    raise EBlockDevice.Create('Invalid SD seek origin');
  end;
  if (Offset < -Base) or (Offset > ByteLength-Base) then
    raise EBlockDevice.Create('Seek outside XD partition');
  Cursor := Base+Offset;
  Result := Cursor;
end;

function TXDPartition.Read(var Buffer; Count: LongInt): LongInt;
var
  Sector: TSector;
  Dest: PByte;
  LBA: Int64;
  Part, Chunk: Integer;
begin
  if Count<0 then raise EBlockDevice.Create('Invalid SD read size');
  if Count>ByteLength-Cursor then Count := ByteLength-Cursor;
  Dest := @Buffer;
  Result := 0;
  while Count>0 do begin
    LBA := StartLBA+Cursor div SectorSize;
    Part := Cursor mod SectorSize;
    if (Part=0) and (Count>=SectorSize) and ((PtrUInt(Dest) and 3)=0) then begin
      { Ultibo's MMC driver takes word-aligned buffers. Limit each request to a page. }
      Chunk := Count div SectorSize * SectorSize;
      if Chunk>PageBytes then Chunk := PageBytes;
      ReadBlocks(LBA,Chunk div SectorSize,Dest);
    end else begin
      ReadBlocks(LBA,1,@Sector);
      Chunk := SectorSize-Part;
      if Chunk>Count then Chunk := Count;
      Move(PByte(@Sector)[Part],Dest^,Chunk);
    end;
    Inc(Cursor,Chunk);
    Inc(Dest,Chunk);
    Inc(Result,Chunk);
    Dec(Count,Chunk);
  end;
end;

function TXDPartition.Write(const Buffer; Count: LongInt): LongInt;
begin
  if Count<>0 then raise EBlockDevice.Create('Read-only XD partition');
  Result := 0;
end;

function OpenXDPartition(Device: Pointer; Sectors: Int64; ReadSD: TReadSD;
                         out HasFat: Boolean): TStream;
begin
  Result := TXDPartition.Create(Device,Sectors,ReadSD,HasFat);
end;

function OpenXDDevice(Device: Pointer; Sectors: Int64; ReadSD: TReadSD; WriteSD: TWriteSD;
                      out HasFat: Boolean): IBlockDevice;
var Disk: TXDDevice;
begin
  Disk := TXDDevice.Create;
  Result := Disk;
  Disk.Partition := TXDPartition.Create(Device,Sectors,ReadSD,HasFat);
  Disk.WriteSD := WriteSD;
end;

destructor TXDDevice.Destroy;
begin
  Partition.Free;
  inherited Destroy;
end;

function TXDDevice.GetSize: Int64;
begin
  Result := Partition.Size;
end;

procedure TXDDevice.ReadAt(Offset: Int64; var Buf; Count: Integer);
begin
  if (Offset<0) or (Count<1) or (Count>PageBytes-Offset mod PageBytes) or
     (Offset>GetSize-Count) then raise EBlockDevice.Create('Invalid XD page read');
  Partition.Position := Offset;
  Partition.ReadBuffer(Buf,Count);
end;

function TXDDevice.WriteLBA(Page: Cardinal; First,Count: Integer): Int64;
begin
  if not Assigned(WriteSD) then raise EBlockDevice.Create('Read-only XD partition');
  if (First<0) or (First>=SectorsPerPage) or (Count<1) or (Count>SectorsPerPage-First) then
    raise EBlockDevice.Create('Invalid XD sector range');
  Result := Int64(Page)*SectorsPerPage+First;
  if Result>Partition.Size div SectorSize-Count then
    raise EBlockDevice.Create('Write outside XD partition');
  Inc(Result,Partition.StartLBA);
end;

procedure TXDDevice.Reserve(Page: Cardinal; const Original: TBytes);
begin
  { All sectors already exist. Check the entire page before the cache changes. }
  if Length(Original)<>PageBytes then raise EBlockDevice.Create('Invalid XD backing page');
  WriteLBA(Page,0,SectorsPerPage);
end;

procedure TXDDevice.WriteSectors(Page: Cardinal; First,Count: Integer; const Buf);
var
  Sector: TSector;
  Source: PByte;
  LBA: Int64;
  Status: LongWord;
begin
  LBA := WriteLBA(Page,First,Count);
  { The cache passes the address of the first dirty sector. }
  Source := @Buf;
  if (PtrUInt(Source) and 3)=0 then
    Status := WriteSD(Partition.Card,LBA,Count,Source)
  else begin
    repeat
      Move(Source^,Sector,SectorSize);
      Status := WriteSD(Partition.Card,LBA,1,@Sector);
      if Status<>0 then Break;
      Inc(LBA);
      Inc(Source,SectorSize);
      Dec(Count);
    until Count=0;
  end;
  if Status<>0 then
    raise EBlockDevice.CreateFmt('SD write failed at LBA %d (status %d)',[LBA,Status]);
end;

procedure TXDDevice.Replace(const Image: TBytes);
begin
  raise EBlockDevice.Create('Cannot format the mounted XD partition');
end;

procedure TXDDevice.SaveNew(const Path: string);
begin
  raise EBlockDevice.Create('SD partition has no image path');
end;

{$ifdef EX_BARE_SD}
function OpenXDDevice(AllowWrites: Boolean; out HasFat, Writable: Boolean): IBlockDevice;
var Sectors: Int64; Writer: TWriteSD;
begin
  Sectors := InitCard(Writable);
  Writable := Writable and AllowWrites;
  if Writable then Writer := @WriteCard else Writer := nil;
  Result := OpenXDDevice(nil,Sectors,@ReadCard,Writer,HasFat);
end;
{$else}
{$ifdef ultibo}
function Ready(Card: PStorageDevice): Boolean;
begin
  Result := (Card^.Device.DeviceBus=DEVICE_BUS_SD) and (Card^.StorageState=STORAGE_STATE_INSERTED) and
     ((Card^.Device.DeviceFlags and (STORAGE_FLAG_NOT_READY or STORAGE_FLAG_NO_MEDIA or
       STORAGE_FLAG_WRITE_ONLY))=0) and (Card^.BlockSize=SectorSize) and (Card^.BlockCount>0);
end;

function FindSD(Card: PStorageDevice; Data: Pointer): LongWord;
begin
  if Ready(Card) then PPointer(Data)^ := Card;
  Result := ERROR_SUCCESS;
end;

function ReadCard(Device: Pointer; const Start, Count: Int64; Buffer: Pointer): LongWord;
var Card: PStorageDevice;
begin
  Card := PStorageDevice(Device);
  if not Ready(Card) or (Start<0) or (Count<1) or (Start>Card^.BlockCount-Count) then
    Exit(ERROR_NOT_READY);
  Result := StorageDeviceRead(Card,Start,Count,Buffer);
end;

function CanWrite(Card: PStorageDevice): Boolean;
begin
  Result := Assigned(Card^.DeviceWrite) and ((Card^.Device.DeviceFlags and STORAGE_FLAG_READ_ONLY)=0);
end;

function WriteCard(Device: Pointer; const Start, Count: Int64; Buffer: Pointer): LongWord;
var Card: PStorageDevice;
begin
  Card := PStorageDevice(Device);
  if not Ready(Card) or (Start<0) or (Count<1) or (Start>Card^.BlockCount-Count) then
    Exit(ERROR_NOT_READY);
  if not CanWrite(Card) then Exit(ERROR_WRITE_PROTECT);
  Result := StorageDeviceWrite(Card,Start,Count,Buffer);
end;

function OpenXDDevice(AllowWrites: Boolean; out HasFat, Writable: Boolean): IBlockDevice;
var
  Card: PStorageDevice;
  Started: QWord;
  Writer: TWriteSD;
begin
  Started := GetTickCount64;
  repeat
    Card := nil;
    if StorageDeviceEnumerate(@FindSD,@Card)<>ERROR_SUCCESS then
      raise EBlockDevice.Create('Cannot enumerate SD devices');
    if Card<>nil then begin
      Writable := AllowWrites and CanWrite(Card);
      if Writable then Writer := @WriteCard else Writer := nil;
      Exit(OpenXDDevice(Card,Card^.BlockCount,@ReadCard,Writer,HasFat));
    end;
    if GetTickCount64-Started>=15000 then raise EBlockDevice.Create('SD card not ready');
    Sleep(100);
  until False;
end;
{$endif}
{$endif}
end.
