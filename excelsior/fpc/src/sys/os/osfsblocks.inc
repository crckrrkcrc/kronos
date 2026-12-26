{ osFileSystem.m: b_alloc0, b_deall0, i_alloc0 and i_deall0.
  The XD transaction owns private blocks. An exception discards the entire edit,
  including any partially allocated index blocks and bitmap changes. }

function TExcEdit.take_bit(map: SizeInt; limit: Cardinal; var cursor: Integer;
                          direction: Integer): Cardinal;
var bits,mask: Cardinal; pos: SizeInt; j: Integer;
begin
  while (cursor>=0) and (cursor<Integer(CeilDiv(limit,32))) do begin
    pos := map+cursor*4;
    bits := get(pos);
    if (cursor=Integer(limit div 32)) and (limit mod 32<>0) then
      bits := bits and ((Cardinal(1) shl (limit mod 32))-1);
    if bits<>0 then begin
      j := 0;
      while bits and 1=0 do begin Inc(j); bits := bits shr 1 end;
      mask := Cardinal(1) shl j;
      Put(pos,get(pos) and not mask);
      Exit(cursor*32+j);
    end;
    Inc(cursor,direction);
  end;
  if direction>0 then raise EXDNoSpace.Create('No free blocks');
  raise EXDNoInodes.Create('No free inodes');
end;

procedure TExcEdit.free_bit(map: SizeInt; number: Cardinal);
var pos: SizeInt; mask,bits: Cardinal;
begin
  pos := map+4*(number div 32);
  bits := get(pos);
  mask := Cardinal(1) shl (number mod 32);
  if bits and mask<>0 then raise EXDError.Create('Double release in allocation map');
  Put(pos,bits or mask);
end;

function TExcEdit.i_alloc0: Cardinal;
begin
  { Search inode words from the end, then take the lowest set bit. }
  Result := take_bit(V.FInodeMap,V.FInodes,sb_i,-1);
  if Result<3 then raise EXDError.Create('Reserved inode marked free');
end;

procedure TExcEdit.i_deall0(id: Cardinal);
begin
  if (id<3) or (id>=V.FInodes) then raise EXDError.Create('Invalid inode release');
  free_bit(V.FInodeMap,id);
  if Integer(id div 32)>sb_i then sb_i := id div 32;
end;

function TExcEdit.b_alloc0: Cardinal;
begin
  Result := take_bit(BlockMap,V.FBlocks,sb_b,1);
  if Result<V.FDataStart then raise EXDError.Create('Metadata block marked free');
  Dec(available);
  FillChar(at_byte(SizeInt(Result)*BlockSize)^,BlockSize,0);
end;

procedure TExcEdit.b_deall0(b: Cardinal);
begin
  if (b<V.FDataStart) or (b>=V.FBlocks) then raise EXDError.Create('Invalid block release');
  free_bit(BlockMap,b);
  Inc(available);
  if Integer(b div 32)<sb_b then sb_b := b div 32;
end;

{ Keep the inode's first eight data blocks in place when changing layout.
  References are signed words on Kronos. Old XD tools also use zero for NIL. }
procedure TExcEdit.resize_file(p: SizeInt; n: Integer; op: TChangeKind);
var
  mode: Cardinal;
  oldCount,i,j: Integer;
  pageBlock,b: Cardinal;
  seen: TBits;

  procedure check_block(id: Cardinal);
  begin
    if (id<V.FDataStart) or (id>=V.FBlocks) then raise EXDError.Create('Invalid block reference');
    if at_byte(BlockMap+id div 8)^ and (1 shl (id mod 8))<>0 then
      raise EXDError.Create('Reference to free block');
    if seen[id] then raise EXDError.Create('Repeated block reference');
    seen[id] := True;
  end;

  procedure count_ref(id: Cardinal; logical: Integer);
  begin
    if (id=0) or (id=High(Cardinal)) then Exit;
    check_block(id);
    { Sparse files may contain gaps before their last allocated block. }
    oldCount := logical+1;
  end;

  function new_index: Cardinal;
  begin
    Result := b_alloc0;
    FillChar(at_byte(SizeInt(Result)*BlockSize)^,BlockSize,$FF);
  end;

  procedure short2long;
  var idx: Cardinal;
  begin
    idx := new_index;
    Move(at_byte(p)^,at_byte(SizeInt(idx)*BlockSize)^,oldCount*4);
    FillChar(at_byte(p)^,32,$FF);
    Put(p,idx);
    mode := mode or LongMode;
  end;

  procedure long2short;
  var idx: Cardinal;
  begin
    idx := get(p);
    FillChar(at_byte(p)^,32,$FF);
    if (idx<>0) and (idx<>High(Cardinal)) then begin
      Move(at_byte(SizeInt(idx)*BlockSize)^,at_byte(p)^,n*4);
      b_deall0(idx);
    end;
    mode := mode and not Cardinal(LongMode);
  end;

  procedure extend_file0;
  var logical: Integer; slot,ref: SizeInt; idx: Cardinal;
  begin
    { HIGH(ref)=7 on extension. On truncation SIZE(ref)=8. }
    if (n>=8) and (mode and LongMode=0) then short2long;
    for logical:=oldCount to n-1 do begin
      if mode and LongMode=0 then slot := p+logical*4
      else begin
        ref := p+(logical div 1024)*4;
        idx := get(ref);
        if (idx=0) or (idx=High(Cardinal)) then begin
          idx := new_index;
          Put(ref,idx);
        end;
        slot := SizeInt(idx)*BlockSize+(logical mod 1024)*4;
      end;
      Put(slot,b_alloc0);
    end;
  end;

  procedure cut_file0;
  var page: Integer; ref: SizeInt; idx: Cardinal;

    procedure release_tail(base: SizeInt; first,last: Integer);
    var k: Integer; id: Cardinal;
    begin
      for k:=last downto first do begin
        id := get(base+k*4);
        if (id=0) or (id=High(Cardinal)) then Continue;
        b_deall0(id);
        Put(base+k*4,High(Cardinal));
      end;
    end;

  begin
    if mode and LongMode=0 then begin
      release_tail(p,n,7);
      Exit;
    end;
    { Walk actual pages, including empty pages beyond the last data block. }
    for page:=7 downto n div 1024 do begin
      ref := p+page*4;
      idx := get(ref);
      if (idx=0) or (idx=High(Cardinal)) then Continue;
      if page*1024<n then release_tail(SizeInt(idx)*BlockSize,n mod 1024,1023)
      else begin
        release_tail(SizeInt(idx)*BlockSize,0,1023);
        b_deall0(idx);
        Put(ref,High(Cardinal));
      end;
    end;
    if n<=8 then long2short;
  end;

begin
  if (n<0) or (n>8192) then raise EXDTooLarge.Create('File too large');
  mode := get(p+32);
  oldCount := 0;
  seen := TBits.Create;
  try
    seen.Size := V.FBlocks;
    for i:=0 to 7 do begin
      b := get(p+4*i);
      if mode and LongMode=0 then count_ref(b,i)
      else if (b<>0) and (b<>High(Cardinal)) then begin
        check_block(b);
        pageBlock := b;
        for j:=0 to 1023 do
          count_ref(get(SizeInt(pageBlock)*BlockSize+4*j),i*1024+j);
      end;
    end;
  finally seen.Free end;
  case op of
    ckPatch: Exit;  { validate references without changing the layout }
    ckCut: cut_file0;
    ckExtend: extend_file0;
  else
    if n>oldCount then extend_file0
    else if (n<oldCount) or (n=0) then cut_file0;
  end;
  Put(p+32,mode);
end;

{ osFileSystem.index, allocating branch. Writing logical block 7 can
  still use a direct reference. Only crossing into block 8 promotes it.
  Once long, a seek can skip entire index pages. }
function TExcEdit.index(p: SizeInt; logical: Integer): Cardinal;
var slot,root: SizeInt; idx: Cardinal;
begin
  if (logical<0) or (logical>=8192) then raise EXDTooLarge.Create('Invalid block index');
  if (logical>=8) and (get(p+32) and LongMode=0) then
    resize_file(p,logical,ckExtend);
  if get(p+32) and LongMode=0 then slot := p+logical*4
  else begin
    root := p+4*(logical div 1024);
    idx := get(root);
    if (idx=0) or (idx=High(Cardinal)) then begin
      idx := b_alloc0;
      FillChar(at_byte(SizeInt(idx)*BlockSize)^,BlockSize,$FF);
      Put(root,idx);
    end;
    slot := SizeInt(idx)*BlockSize+(logical mod 1024)*4;
  end;
  Result := get(slot);
  if (Result=0) or (Result=High(Cardinal)) then begin
    Result := b_alloc0;
    Put(slot,Result);
  end;
end;

procedure TExcEdit.write_range(p: SizeInt; pos: Integer; const data: TBytes);
var copied,start,count: Integer; block: Cardinal;
begin
  if (Length(data)=0) or (Length(data)>MaxFileBytes-pos) then
    raise EXDTooLarge.Create('Invalid write range');
  { Validate the maps and detect aliased data/index blocks before editing.
    Untouched data blocks never enter the transaction. }
  resize_file(p,0,ckPatch);
  copied := 0;
  while copied<Length(data) do begin
    block := index(p,pos div BlockSize);
    start := pos mod BlockSize;
    count := BlockSize-start;
    if count>Length(data)-copied then count := Length(data)-copied;
    Move(data[copied],at_byte(SizeInt(block)*BlockSize+start)^,count);
    Inc(pos,count);
    Inc(copied,count);
  end;
  if pos>get(p+40) then Put(p+40,pos);
end;

procedure TExcEdit.Release(p: SizeInt);
begin resize_file(p,0) end;

procedure TExcEdit.Store(p: SizeInt; const data: TBytes);
var i,n,count: Integer; block: Cardinal; dest: SizeInt;
begin
  n := CeilDiv(Length(data),BlockSize);
  resize_file(p,n);
  Put(p+40,Length(data));
  Put(p+48,Stamp);
  for i:=0 to n-1 do begin
    block := index(p,i);
    dest := SizeInt(block)*BlockSize;
    count := Length(data)-i*BlockSize;
    if count>BlockSize then count := BlockSize;
    Move(data[i*BlockSize],at_byte(dest)^,count);
    if count<BlockSize then FillChar(at_byte(dest+count)^,BlockSize-count,0);
  end;
end;
