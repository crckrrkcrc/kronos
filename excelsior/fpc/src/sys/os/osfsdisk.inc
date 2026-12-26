const
  EntryFlags: array[TNodeKind] of Cardinal = (2, 4, 16);
  DiskEntryMask = 2 or 4 or 16;
  BlockSize = PageBytes;
  NodeSize = SizeOf(TInode);
  BlockMap = BlockSize + 64;
  DirMode = 2;
  LongMode = 4;
  EscapeMode = 8;

function DecodeKOI8(const Data: TBytes; Start, Count: SizeInt): UTF8String;
var Raw: RawByteString;
begin
  if (Start < 0) or (Count < 0) or (Start > Length(Data) - Count) then
    raise EXDError.Create('Invalid text range');
  if Count = 0 then Exit('');
  SetString(Raw, PAnsiChar(@Data[Start]), Count);
  SetCodePage(Raw, 20866, False);
  Result := UTF8Encode(UnicodeString(Raw));
end;

function LE32(const B: TBytes; P: SizeInt): Cardinal;
begin
  Result := B[P] or (Cardinal(B[P+1]) shl 8) or
    (Cardinal(B[P+2]) shl 16) or (Cardinal(B[P+3]) shl 24);
end;

function CeilDiv(N, D: Int64): Int64;
begin
  Result := (N+D-1) div D;
end;

{$I osfsfat.inc}

procedure TExcDisk.ReadAt(Offset: Int64; var Buf; Count: LongInt);
begin
  FDevice.ReadAt(Offset,Buf,Count);
  if Count > 0 then Inc(FReads,((Offset mod 512)+Count+511) div 512);
end;

{$I osfscash.inc}
{$I osfssuper.inc}

constructor TExcDisk.Create(const Image: string);
begin
  Create(TXDImage.Create(Image));
end;

constructor TExcDisk.Create(const Device: IBlockDevice; slots: Integer; Blank: Boolean);
begin
  inherited Create;
  if Device=nil then raise EXDError.Create('Missing block device');
  FDevice := Device;
  FOpen := TOpenInodes.Create;
  configure_cache(slots);
  if not Blank then LoadSuper
  else begin
    { LD -c writes only the capacity and CXE signature. mkfs supplies
      the first inode table and bitmaps, one inode per logical page. }
    if (Device.Size<6*BlockSize) or (Device.Size>MaxFileBytes) or
       (Device.Size mod BlockSize<>0) then raise EXDTooLarge.Create('Invalid disk capacity');
    FBlocks:=Device.Size div BlockSize;
    FInodes:=FBlocks;
    FInodeMap:=BlockMap+4*CeilDiv(FBlocks,32);
    FInodeStart:=CeilDiv(FInodeMap+4*CeilDiv(FInodes,32),BlockSize);
    FDataStart:=FInodeStart+CeilDiv(FInodes,64)
  end;
end;

procedure TExcDisk.configure_cache(slots: Integer);
begin
  if slots<1 then raise EXDError.Create('Empty cache');
  if slots<>Length(FCache) then begin
    if Length(FCache)>0 then EraseCache;
    SetLength(FCache,slots);
  end;
  if FWriteSlots>0 then FWriteSlots := slots;
end;

procedure TExcDisk.EraseCache;
begin
  if not FOpen.empty then raise EXDBusy.Create('Volume still in use');
  Flush;
  FSuper := nil;
  FillChar(FCache[0],Length(FCache)*SizeOf(TCashItem),0);
  FClock := 0;
end;

procedure TExcDisk.LoadSuper;
var Node: TInode;
    Root: TFileNode;
begin
  EraseCache;
  mount_super;
  Root := ReadNode(0, Node);
  if Root.Kind <> nkDirectory then raise EXDError.Create('Invalid root directory');
end;

destructor TExcDisk.Destroy;
begin
  FFat.Free;
  FOpen.Free;
  inherited Destroy;
end;

function TExcDisk.FreeBlocks: Cardinal;
begin Result := FFreeBlocks end;

procedure TExcDisk.CheckAllocated(Map: Int64; Number: Cardinal);
var Bits: Byte;
begin
  cached_read(Map + Number div 8, Bits, 1);
  if Bits and (1 shl (Number mod 8)) <> 0 then begin
    if Map=FInodeMap then raise EXDInvalidInode.CreateFmt('Reference to free inode %d', [Number]);
    raise EXDError.CreateFmt('Reference to free block %d', [Number]);
  end;
end;

function TExcDisk.Attributes(Number: Cardinal): TFileNode;
var Node: TInode;
begin
  Result := ReadNode(Number,Node);
end;

function TExcDisk.Pin(const entry: TFileNode; writer: Boolean; out state: TFileDesc): Cardinal;
var node: TInode;
begin
  ReadNode(entry.Number,node);
  Result := FOpen.open(entry.Number,entry.Generation,node,writer,state);
end;

function TExcDisk.ReadNode(Number: Cardinal; out Node: TInode): TFileNode;
var Mode: Cardinal;
    L: Integer;
    f: TFileDesc;
begin
  if Number >= FInodes then raise EXDInvalidInode.CreateFmt('Invalid inode %d', [Int64(Number)]);
  f := FOpen.find(Number);
  Result.DosNames:=FFat<>nil;
  if FFat<>nil then TFatImage(FFat).inode(Number,Node)
  else if f<>nil then Node := f.i
  else begin
    CheckAllocated(FInodeMap, Number);
    cached_read(Int64(FInodeStart)*BlockSize + Int64(Number)*NodeSize, Node, NodeSize);
  end;
  Mode := LEtoN(Node.mode);
  Result.Mode := Mode;
  Result.Generation := LEtoN(Node.gen);
  Result.Device := 0;
  Result.Number := Number;
  Result.Name := '';
  Result.Links := LEtoN(Node.links);
  Result.Size := LEtoN(Node.eof);
  Result.Created := LEtoN(Node.ctime);
  Result.Modified := LEtoN(Node.wtime);
  Result.Protection := LEtoN(Node.pro);
  Result.Hidden := False;
  Result.IsSystem := False;
  case Mode and (DirMode or EscapeMode) of
    0: Result.Kind := nkFile;
    DirMode: Result.Kind := nkDirectory;
    EscapeMode: Result.Kind := nkEscape;
  else
    raise EXDError.Create('Invalid inode type');
  end;
  Result.DeviceRef := '';
  if Result.Kind=nkEscape then
  begin
    L := 0;
    while (L<32) and (PByte(@Node.ref)[L]<>0) do Inc(L);
    SetString(Result.DeviceRef,PAnsiChar(@Node.ref),L);
    Exit;
  end;
  if (Result.Size > 8*1024*BlockSize) or
     ((FFat=nil) and (Mode and LongMode = 0) and (Result.Size > 8*BlockSize)) or
     ((Result.Kind = nkDirectory) and (Result.Size mod NodeSize <> 0)) then
    raise EXDError.CreateFmt('Invalid size at inode %d', [Number]);
end;

procedure TExcDisk.CopyRange(const Node: TInode; Pos: Integer;
                               var Buf: array of Byte; Offset, Count: Integer;
                               out Copied: Integer);
var Index: TBytes;
    Block: Cardinal;
    Run,Chunk,Start: Integer;
begin
  Copied := 0;
  Index := nil;
  while Copied<Count do begin
    Start := Pos mod BlockSize;
    Block := getindex(Node,Index,Pos div BlockSize,CeilDiv(Start+Count-Copied,BlockSize),Run);
    while Run>0 do begin
      if Block>=FBlocks then raise EXDError.Create('Invalid data block');
      CheckAllocated(BlockMap,Block);
      Chunk := Count-Copied;
      if Chunk>BlockSize-Start then Chunk := BlockSize-Start;
      cached_read(Int64(Block)*BlockSize+Start,Buf[Offset+Copied],Chunk);
      Inc(Pos,Chunk); Inc(Copied,Chunk);
      Start := 0;
      Dec(Run); Inc(Block);
    end;
  end;
end;

procedure TExcDisk.ReadRange(Number: Cardinal; Pos: Integer;
                               var Buf: array of Byte; Offset, Count: Integer;
                               out Copied: Integer);
var Node: TInode;
    Entry: TFileNode;
begin
  Copied := 0;
  Entry := ReadNode(Number, Node);
  if not (Entry.Kind in [nkFile,nkDirectory]) then raise EXDError.Create('Wrong file type');
  if (Pos < 0) or (Offset < 0) or (Count < 0) or
     (Count > Length(Buf)-Offset) or (Pos > Integer(Entry.Size)-Count) then
    raise EXDError.Create('Invalid read range');
  if FFat<>nil then begin
    TFatImage(FFat).read(Number,Pos,Buf,Offset,Count);
    Copied:=Count; Exit
  end;
  CopyRange(Node, Pos, Buf, Offset, Count, Copied);
end;

function TExcDisk.Contents(Number: Cardinal; Expected: TNodeKind): TBytes;
var Node: TInode;
    Entry: TFileNode;
    Copied: Integer;
begin
  Entry := ReadNode(Number, Node);
  if Entry.Kind <> Expected then raise EXDError.Create('Wrong file type');
  Result := nil;
  if FFat<>nil then Exit(TFatImage(FFat).contents(Number));
  SetLength(Result, Entry.Size);
  CopyRange(Node, 0, Result, 0, Length(Result), Copied);
end;

function TExcDisk.ReadFile(Number: Cardinal): TBytes;
begin
  Result := Contents(Number, nkFile);
end;

function TExcDisk.DirectoryBytes(Number: Cardinal): TBytes;
begin
  Result := Contents(Number,nkDirectory);
end;

function TExcDisk.List(Number: Cardinal): TDirectory;
var Data: TBytes; Node: TInode;
    P, N, Used, L: SizeInt;
    Flags, Id: Cardinal;
    Entry: TFileNode;
    Names: TStringList;
begin
  Data := DirectoryBytes(Number);
  Result := nil;
  Used := 0;
  Names := TStringList.Create;
  try
    Names.Sorted := True;
    Names.CaseSensitive := True;
    for P := 0 to Length(Data) div NodeSize - 1 do
    begin
      N := P*NodeSize;
      Flags := LE32(Data, N+52);
      if (Flags and 1 <> 0) or (Flags and DiskEntryMask = 0) then Continue;
      Id := LE32(Data, N+48);
      Entry := ReadNode(Id, Node);
      if Flags and DiskEntryMask <> EntryFlags[Entry.Kind] then
        raise EXDError.CreateFmt('Directory type mismatch at inode %d', [Id]);
      L := 0;
      while (L < 32) and (Data[N+L] <> 0) do
      begin
        if (Data[N+L] < 32) or (Data[N+L] = 47) then
          raise EXDError.Create('Invalid directory entry name');
        Inc(L);
      end;
      Entry.Hidden := Flags and 8 <> 0;
      Entry.IsSystem := Flags and 32 <> 0;
      SetString(Entry.SortKey,PAnsiChar(@Data[N]),L);
      Entry.Name := DecodeKOI8(Data, N, L);
      if Entry.Name = '..' then Continue;
      if (Entry.Name = '') or (Entry.Name = '.') or (Names.IndexOf(Entry.Name) >= 0) then
        raise EXDError.Create('Invalid or duplicate name');
      Names.Add(Entry.Name);
      if Used = Length(Result) then SetLength(Result, 2*Used + 16);
      Result[Used] := Entry;
      Inc(Used);
    end;
    SetLength(Result, Used);
  finally
    Names.Free;
  end;
end;

function TExcDisk.Find(const Path: UTF8String): TFileNode;
var Part: UTF8String;
    Entry: TFileNode;
    Found: Boolean;
    Node: TInode;
begin
  Result := ReadNode(0, Node);
  for Part in string(Path).Split(['/']) do
  begin
    if Result.Kind <> nkDirectory then raise EXDNotDirectory.Create('Not a directory');
    if (Part = '') or (Part = '.') then Continue;
    if Part = '..' then raise EXDBadPath.Create('Parent traversal is unsupported');
    Found := False;
    for Entry in List(Result.Number) do
      if Entry.Name = Part then
      begin
        Result := Entry;
        Found := True;
        Break;
      end;
    if not Found then raise EXDNotFound.Create('Path not found: ' + Path);
  end;
end;

{$I osfswrite.inc}

procedure TExcDisk.SaveNew(const Path: string);
begin
  Flush;
  FDevice.SaveNew(Path);
end;
