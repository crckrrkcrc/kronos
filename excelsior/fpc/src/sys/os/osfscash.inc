{ One cache per volume. A driver call can yield to another task.
  Keep the selected slot pinned until the write completes. }
function TExcDisk.cash_find(blk: Cardinal; limit: Integer): PCashItem;
var i: Integer;
begin
  for i:=0 to limit-1 do
    if (FCache[i].age<>0) and (FCache[i].number=blk) then Exit(@FCache[i]);
  Result := nil;
end;

procedure TExcDisk.bind_cache(link: TPortDisk);
begin
  if cachePort<>nil then cachePort.port.attached := nil;
  cachePort := link;
  if link=nil then begin cacheKernel := nil; Exit end;
  link.port.attached := Self;
  cacheKernel := link.owner.k;
  cacheKernel.ini_signal(slotReleased,0,0);
end;

{ Model GETM / BIC 3 / SETM on the current Kronos descriptor. Native
  atomicity relies on the cooperative scheduler, not on host signals. }
function TExcDisk.di: Cardinal;
begin
  if cacheKernel=nil then Exit(0);
  Result := cacheKernel.active.pp.M;
  cacheKernel.active.pp.M := Result and not Cardinal(3);
end;

procedure TExcDisk.ei(mask: Cardinal);
begin
  if cacheKernel<>nil then cacheKernel.active.pp.M := mask;
end;

procedure TExcDisk.wait_slot(c: PCashItem);
var mask: Cardinal;
begin
  { No context switch between testing the lock and joining the queue.
    Standalone images and recursive driver calls cannot wait for themselves. }
  if (cacheKernel=nil) or (cacheKernel.active=cacheKernel.task0.prs) or
     ((c<>nil) and (c^.holder=cacheKernel.active)) then
    raise EXDBusy.Create('XD cache slot unavailable');
  mask := di;
  try cacheKernel.wait(slotReleased) finally ei(mask) end;
end;

procedure TExcDisk.pin_slot(c: PCashItem);
begin
  { The cooperative dispatcher cannot yield between selection and pinning. }
  c^.locked := True;
  if cacheKernel<>nil then c^.holder := cacheKernel.active;
end;

procedure TExcDisk.update_dirty_block(c: PCashItem);
var first,last: Integer; remaining: TSectorSet; mask: Cardinal;
begin
  while c^.writing or (c^.locked and (c^.dirty<>[])) do wait_slot(c);
  if c^.dirty=[] then Exit;
  mask := di;
  try
    pin_slot(c);
    c^.writing := True;
    { TR reads and clears the entire dirty mask before any driver can run. }
    remaining := c^.dirty;
    c^.dirty := [];
  finally ei(mask) end;
  try
    while remaining<>[] do begin
      first := 0;
      while not (first in remaining) do Inc(first);
      last := first;
      while (last<7) and ((last+1) in remaining) do Inc(last);
      FDevice.WriteSectors(c^.number,first,last-first+1,c^.data[first*512]);
      remaining := remaining-[first..last];
      Inc(FWrites,last-first+1);
    end;
  finally
    mask := di;
    try
      c^.dirty := c^.dirty+remaining;
      c^.writing := False;
      cash_unlock(c);
    finally ei(mask) end;
  end;
end;

function TExcDisk.cash_lock(blk: Cardinal; publishing: Boolean): PCashItem;
var i: Integer; waitFor: PCashItem;
begin
  repeat
    if (blk>=1) and (blk<=Cardinal(Length(FSuper))) then
      Result := @FSuper[blk-1]
    else Result := cash_find(blk,Length(FCache));
    if Result<>nil then begin
      if not Result^.locked then Break;
      wait_slot(Result);
      Continue;
    end;
    waitFor := nil;
    for i:=0 to High(FCache) do
      if FCache[i].locked then begin
        if (cacheKernel<>nil) and (FCache[i].holder<>cacheKernel.active) then
          waitFor := @FCache[i];
      end else if (not publishing or (FCache[i].dirty=[])) and
                  ((Result=nil) or (FCache[i].age<Result^.age)) then
        Result := @FCache[i];
    if Result=nil then begin
      if waitFor=nil then raise EXDBusy.Create('No free XD cache slot');
      wait_slot(waitFor);
      Continue;
    end;
    if Result^.dirty<>[] then begin
      update_dirty_block(Result);
      { A driver may have yielded while a second process loaded blk. }
      Continue;
    end;
    Result^.number := blk;
    Result^.size := 0;
    Break;
  until False;
  pin_slot(Result);
  Inc(FClock);
  Result^.age := FClock;
end;

procedure TExcDisk.cash_unlock(c: PCashItem);
begin
  c^.holder := nil;
  c^.locked := False;
  if (cacheKernel<>nil) and (slotReleased.queue<>nil) then
    cacheKernel.broadcast(slotReleased);
end;

procedure TExcDisk.cash_read(c: PCashItem; len: Integer);
var unitSize,hits: Integer;
begin
  unitSize := 512;
  if cachePort<>nil then unitSize := cachePort.sector;
  len := ((len+unitSize-1) div unitSize)*unitSize;
  hits := len;
  if hits>c^.size then hits := c^.size;
  Inc(FCacheHits,hits div 512);
  if cachePort<>nil then Inc(cachePort.owner.cachedReads,hits div unitSize);
  if len<=c^.size then Exit;
  ReadAt(Int64(c^.number)*BlockSize+c^.size,c^.data[c^.size],len-c^.size);
  c^.size := len;
end;

procedure TExcDisk.cached_read(offset: Int64; var buf; len: Integer);
var c: PCashItem; start: Integer;
begin
  start := offset mod BlockSize;
  if (len<1) or (len>BlockSize-start) then raise EXDError.Create('Invalid cached read');
  c := cash_lock(offset div BlockSize);
  try
    cash_read(c,start+len);
    Move(c^.data[start],buf,len);
  finally cash_unlock(c) end;
end;

procedure TExcDisk.Flush;
var i: Integer;
begin
  { A waiting flush may retain a slot pointer even after its holder returns. }
  if FWriteSlots>0 then Inc(FActiveFlushes);
  try
    for i:=0 to High(FCache) do update_dirty_block(@FCache[i]);
    update_super;
  finally
    if FWriteSlots>0 then Dec(FActiveFlushes);
  end;
  if (FWriteSlots>0) and (FActiveFlushes=0) and (Length(FCache)>FWriteSlots) then begin
    for i:=0 to High(FCache) do
      if FCache[i].locked or FCache[i].writing or (FCache[i].dirty<>[]) then Exit;
    SetLength(FCache,FWriteSlots);
  end;
end;

procedure TExcDisk.cash_write(blk: Cardinal; const original,data: TBytes; prior: Integer; var slot: Integer);
var c: PCashItem; s: Integer;
begin
  { Each edit page occurs once. Newly appended slots cannot hold this block. }
  if (slot<Length(FCache)) and ((blk=0) or (blk>Cardinal(Length(FSuper)))) and
     (cash_find(blk,prior)=nil) then begin
    c := @FCache[slot];
    Inc(slot);
    c^.number := blk;
    pin_slot(c);
    Inc(FClock);
    c^.age := FClock;
  end else c := cash_lock(blk,FWriteSlots>0);
  try
    for s:=0 to 7 do
      if not CompareMem(@original[s*512],@data[s*512],512) then Include(c^.dirty,s);
    Move(data[0],c^.data[0],BlockSize);
    c^.size := BlockSize;
  finally cash_unlock(c) end;
end;
