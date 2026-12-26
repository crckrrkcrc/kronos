{ A private page is materialized on first access. Reads through V still
  see the previous version, including dirty sectors in the volume cache. }
function TExcEdit.page(pos: SizeInt): PEditPage;
var blk,bucket: Cardinal;
begin
  if (pos<0) or (pos div BlockSize>=V.FBlocks) then
    raise EXDError.Create('Invalid edit offset');
  blk := pos div BlockSize;
  bucket := blk mod Length(pages);
  Result := pages[bucket];
  while Result<>nil do begin
    if Result^.number=blk then Exit;
    Result := Result^.next;
  end;
  New(Result);
  Result^.next := pages[bucket];
  pages[bucket] := Result;
  Result^.number := blk;
  SetLength(Result^.original,BlockSize);
  V.cached_read(SizeInt(blk)*BlockSize,Result^.original[0],BlockSize);
  Result^.data := Copy(Result^.original);
end;

function TExcEdit.at_byte(pos: SizeInt): PByte;
begin
  Result := @page(pos)^.data[pos mod BlockSize];
end;

function TExcEdit.get(pos: SizeInt): Cardinal;
begin
  Result := LE32(page(pos)^.data,pos mod BlockSize);
end;

procedure TExcEdit.Put(P: SizeInt; Value: Cardinal);
begin
  WriteLE32(page(P)^.data,P mod BlockSize,Value);
end;

procedure TExcEdit.commit;
var i: Integer; item: PEditPage;
begin
  { Reserve all backing pages before publishing anything. Until cash_write
    each new page is identical to the input. No I/O or allocation is
    required on eviction during the second pass. }
  for i:=0 to High(pages) do begin
    item := pages[i];
    while item<>nil do begin
      with item^ do begin
        changed := not CompareMem(@original[0],@data[0],BlockSize);
        if changed then V.FDevice.Reserve(number,original);
      end;
      item := item^.next;
    end;
  end;
  for i:=0 to High(pages) do begin
    item := pages[i];
    while item<>nil do begin
      with item^ do if changed then begin
        V.cash_write(number,original,data);
        if (number>=V.FInodeStart) and (number<V.FDataStart) then
          V.FOpen.update_page((number-V.FInodeStart)*(BlockSize div NodeSize),data);
      end;
      item := item^.next;
    end;
  end;
end;

destructor TExcEdit.Destroy;
var i: Integer; item: PEditPage;
begin
  for i:=0 to High(pages) do
    while pages[i]<>nil do begin
      item := pages[i];
      pages[i] := item^.next;
      Dispose(item);
    end;
  inherited Destroy;
end;
