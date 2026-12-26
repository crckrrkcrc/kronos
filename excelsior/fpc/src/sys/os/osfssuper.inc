{ osFileSystem.mount_super. Maps start after the 16-word volume label.
  Bit 1 means free. Search data from low words and inodes from high words. }
procedure TExcDisk.mount_super;
var header,maps: TBytes;
    i,labelLen,bwords,iwords: Integer;
    bits: Cardinal;
    pos,n: Integer;
begin
  if FDevice.Size<3*BlockSize then raise EXDError.Create('Truncated XD image');
  SetLength(header,64);
  ReadAt(BlockSize,header[0],Length(header));
  if LE32(header,24)<>$00455843 then raise EXDError.Create('Bad CXE signature');
  labelLen := 0;
  while (labelLen<8) and (header[labelLen]<>0) do Inc(labelLen);
  FLabel := DecodeKOI8(header,0,labelLen);
  FInodes := LE32(header,16);
  FBlocks := LE32(header,20);
  if Int64(FBlocks)*BlockSize+2048=FDevice.Size then begin
    { XD0 has half a block of floppy filler after the last logical block. }
    SetLength(header,2048);
    ReadAt(FDevice.Size-2048,header[0],2048);
    for i:=0 to High(header) do
      if header[i]<>$E5 then raise EXDError.Create('Invalid XD padding');
  end else if Int64(FBlocks)*BlockSize<>FDevice.Size then
    raise EXDError.Create('Invalid XD image size');
  if FInodes<3 then raise EXDError.Create('Invalid inode count');
  bwords := CeilDiv(FBlocks,32);
  iwords := CeilDiv(FInodes,32);
  FInodeMap := BlockMap+4*bwords;
  FInodeStart := CeilDiv(FInodeMap+4*iwords,BlockSize);
  FDataStart := FInodeStart+CeilDiv(FInodes,64);
  if FDataStart>=FBlocks then raise EXDError.Create('Invalid inode table');

  { Keep the label and allocation maps resident until unmount. The
    regular LRU must not evict dirty map sectors ahead of file data. }
  SetLength(FSuper,FInodeStart-1);
  for i:=0 to High(FSuper) do FSuper[i].number := i+1;
  SetLength(maps,4*(bwords+iwords));
  { Reattaching must include allocation changes in the working image.
    The bitmap can span multiple 4096-byte blocks. }
  pos := 0;
  while pos<Length(maps) do begin
    n := BlockSize-(BlockMap+pos) mod BlockSize;
    if n>Length(maps)-pos then n := Length(maps)-pos;
    cached_read(BlockMap+pos,maps[pos],n);
    Inc(pos,n);
  end;
  FFreeBlocks := 0;
  FBlockCursor := bwords-1;
  for i:=bwords-1 downto 0 do begin
    bits := LE32(maps,i*4);
    if (i=bwords-1) and (FBlocks mod 32<>0) then
      bits := bits and ((Cardinal(1) shl (FBlocks mod 32))-1);
    if bits=0 then Continue;
    if i*32<FDataStart then begin
      if (i*32+32<=FDataStart) or
         (bits and ((Cardinal(1) shl (FDataStart mod 32))-1)<>0) then
        raise EXDError.Create('Metadata block marked free');
    end;
    FBlockCursor := i;
    Inc(FFreeBlocks,PopCnt(bits));
  end;
  if maps[4*bwords] and 7<>0 then raise EXDError.Create('Reserved inode marked free');
  FInodeCursor := iwords-1;
  while (FInodeCursor>0) and (LE32(maps,4*(bwords+FInodeCursor))=0) do Dec(FInodeCursor);
end;

procedure TExcDisk.update_super;
var i: Integer;
begin
  for i:=0 to High(FSuper) do
    update_dirty_block(@FSuper[i]);
end;

{ Find the next contiguous run. Stop at each indirect-page boundary, so an
  error in the following page cannot discard bytes already delivered. }
function TExcDisk.getindex(const node: TInode; var index: TBytes;
                            logical,requested: Integer; out count: Integer): Cardinal;
var slot,limit,words: Integer; page: Cardinal;
  function reference(n: Integer): Cardinal;
  begin
    if limit=8 then Result := LEtoN(node.ref[n])
    else Result := LE32(index,n*4);
  end;
begin
  if (logical<0) or (requested<=0) or (requested>8192-logical) then
    raise EXDTooLarge.Create('Invalid file block range');
  if LEtoN(node.mode) and LongMode=0 then begin
    slot := logical; limit := 8;
  end else begin
    slot := logical mod 1024; limit := 1024;
    if (slot=0) or (index=nil) then begin
      page := LEtoN(node.ref[logical div 1024]);
      if (page=0) or (page=High(Cardinal)) then raise EXDNoData.Create('Missing index page');
      if (page<FDataStart) or (page>=FBlocks) then raise EXDError.Create('Invalid index page');
      CheckAllocated(BlockMap,page);
      words := slot+requested;
      if words>1024 then words := 1024;
      SetLength(index,words*4);
      cached_read(Int64(page)*BlockSize,index[0],Length(index));
    end;
  end;
  if slot>=limit then raise EXDError.Create('Bad direct block index');
  Result := reference(slot);
  if (Result=0) or (Result=High(Cardinal)) then raise EXDNoData.Create('Missing data block');
  if (Result<FDataStart) or (Result>=FBlocks) then raise EXDError.Create('Invalid block reference');
  count := 1;
  while (count<requested) and (slot+count<limit) and
        (reference(slot+count)=Int64(Result)+count) do Inc(count);
end;
