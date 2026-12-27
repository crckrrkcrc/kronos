{ Kronos addresses and unsuffixed counts are expressed in words.
  Validate segment layout without dereferencing guest addresses on the host. }
procedure TFileSystem.system_cash;
type TSpan = record first,limit: Int64 end;
var spans: array of TSpan; line: RawByteString; index: Integer;
  function token: RawByteString;
  var n: Integer;
  begin
    line := TrimLeft(line);
    n := Pos(' ',line);
    if n=0 then n := Length(line)+1;
    Result := Copy(line,1,n-1);
    Delete(line,1,n);
  end;
  function number(s: RawByteString; out value: Int64): Boolean;
  begin
    if (s<>'') and (s[Length(s)] in ['H','h']) then s := '$'+Copy(s,1,Length(s)-1);
    Result := TryStrToInt64(s,value) and (value>=0) and (value<=High(Cardinal));
  end;
  procedure cash_def;
  var arg: RawByteString; base,words,slots: Int64; i: Integer; kilo: Boolean;
  begin
    arg := token;
    if arg='SYNC' then begin table.SyncWrites := True; Exit end;
    if arg='MEM' then base := 0 else if not number(arg,base) then Exit;
    arg := token;
    kilo := (arg<>'') and (arg[Length(arg)]='K');
    if kilo then Delete(arg,Length(arg),1);
    if not number(arg,words) then Exit;
    if kilo then words := words*256;
    slots := words div 1024;
    if (slots=0) or (base+words>Int64(High(Cardinal))+1) then Exit;
    { Bound host allocation by the configured kernel arena. }
    if (cacheSlots+slots>High(Integer) div 4096) or
       not k.memory.ValidBytes(1,0,(cacheSlots+slots)*4096) then Exit;
    if base<>0 then begin
      for i:=0 to High(spans) do
        if (base<spans[i].limit) and (spans[i].first<base+words) then Exit;
      i := Length(spans);
      SetLength(spans,i+1);
      spans[i].first := base;
      spans[i].limit := base+slots*1024;
    end;
    Inc(cacheSlots,Integer(slots));
  end;
  procedure root_def;
  var name: RawByteString;
  begin
    name := token;
    if name<>'' then rootName := name;
  end;
begin
  index := 0;
  while k.get_sys_parm(index,line) do begin
    Delete(line,1,1);
    case token of
      'CASH': cash_def;
      'ROOT': root_def;
    end;
  end;
  if cacheSlots<3 then Inc(cacheSlots,4);
end;

procedure TFileSystem.configured_root;
begin
  if (volumes=nil) and (rootName<>'') then open_root(rootName,'',False);
end;

{ osFileSystem.m _open_root / _root. No host directory is needed for
  the first volume. Only publish it after validating inode zero. }
function TFileSystem.open_root(const name,info: string; ro: Boolean): Cardinal;
var p: TPort;
begin
  if volumes<>nil then Exit(K_busy);
  if not SuperUser(Word(k.self_task.user)) then Exit(K_sec_vio);
  p := find_port(name);
  if p=nil then Exit(K_no_entry);
  if (p.mode<>disk) or not Assigned(p.io) then Exit(K_unsuitable);
  if p.mounted or (p.opens<>0) then Exit(K_busy);
  Result := bind_root(p,info,ro,nil);
end;

{ Boot a physical or RAM XD through a named port before reading the superblock.
  Hold the driver until its registration is either rolled back or owned by rootHold. }
function TFileSystem.open_block_root(const name: string; const device: IBlockDevice;
                                     writable: Boolean; out volume: IExVolume; out detail: string): Cardinal;
var link: TPortDisk; hold: IBlockDevice; p: TPort; drn: Integer;
begin
  detail := '';
  if volumes<>nil then Exit(K_busy);
  if k.self_task<>k.task0 then Exit(K_sec_vio);
  drn := XDNumber(name);
  if (drn<0) or (device=nil) then Exit(K_bad_parm);
  if (device.Size<=0) or (device.Size mod xdSectorSize<>0) or
     (device.Size div xdSectorSize>High(Integer)) then Exit(K_bad_parm);
  link := TPortDisk.Create;
  hold := link;
  link.backing := device;
  Result := define_driver(name,'',drn,disk,@link.imageIO);
  if Result<>K_ok then Exit;
  p := find_port(name);
  try
    Result := bind_root(p,'',not writable,nil,link,@detail);
    if Result=K_ok then volume := volumes;
  finally
    if rootLink=nil then retire_port(p);
  end;
end;

function TFileSystem.bind_root(p: TPort; const info: string; ro: Boolean;
                               target: TExcDisk; link: TPortDisk; detail: PString): Cardinal;
var hold,image: IBlockDevice; candidate: TExcVolume;
begin
  if link=nil then link := TPortDisk.Create;
  hold := link;
  link.owner := Self;
  link.port := p;
  link.info := info;
  p.mounted := True;
  try
    try
      image := link.backing;
      if target<>nil then begin
        target.EraseCache;
        target.configure_cache(cacheSlots);
        image := target.FDevice;
      end;
      Result := link.start(image,not ro,ro);
      if Result<>K_ok then Exit;
      if target=nil then begin
        candidate := TExcVolume.Create(hold,not ro,cacheSlots,image<>nil);
        candidate.FDisk.bind_cache(link);
        if image<>nil then begin
          target := candidate.FDisk;
          target.FRootBound := True;
        end;
        volumes := candidate;
        table.FVolume := candidate;
      end else begin
        target.FDevice := hold;
        try target.LoadSuper
        except target.FDevice := image; raise end;
        target.bind_cache(link);
        target.FRootBound := True;
      end;
      rootDisk := target;
      rootHold := hold;
      rootLink := link;
    except
      on E: EXDError do begin
        if detail<>nil then detail^ := E.Message;
        Result := K_bad_fsys;
      end;
      on EStreamError do Result := K_io_error;
      on EInOutError do Result := K_io_error;
    end;
  finally
    if rootLink=nil then begin
      try link.stop finally p.mounted := False end;
    end;
  end;
end;

procedure TFileSystem.release_root;
var p: TPort;
begin
  if rootLink=nil then Exit;
  p := rootLink.port;
  try
    volumes.FlushVolume;
    rootLink.stop;
  finally
    p.mounted := False;
    if rootDisk<>nil then begin
      rootDisk.bind_cache(nil);
      rootDisk.FDevice := rootLink.backing;
      rootDisk.FRootBound := False;
      { A preloaded image has a private port. A registered boot driver
        must leave the registry before its method receiver is released. }
      if p.name='' then p.Free else retire_port(p);
    end;
    rootLink := nil;
    rootHold := nil;
  end;
end;

{ make_volume works on an unmounted driver, including blank media.
  Block zero and unallocated file data are left untouched. }
function TPortDisk.make_volume(const labelText: string): Cardinal;
var lab: RawByteString; blocks,inodes,inoStart,rootBlock,imap,i,j,pos: Integer;
    generation,stamp: Cardinal; maps,page: TBytes;

  procedure freeRange(base,first,limit: Integer);
  var n: Integer;
  begin
    for n:=first to limit-1 do
      maps[base+n div 8] := maps[base+n div 8] or (1 shl (n mod 8));
  end;

  procedure storePage(number: Integer);
  var old: TBytes;
  begin
    if backing<>nil then begin
      SetLength(old,BlockSize);
      transfer(rqRead,Int64(number)*BlockSize,old);
      backing.Reserve(number,old);
    end;
    transfer(rqWrite,Int64(number)*BlockSize,page);
  end;

  procedure entry(id: Integer; const name: RawByteString; flags: Cardinal);
  var at: Integer;
  begin
    at := id*NodeSize;
    Move(name[1],page[at],Length(name));
    WriteLE32(page,at+48,id);
    WriteLE32(page,at+52,flags);
  end;

begin
  lab := '';
  if labelText<>'' then lab := EncodeName(labelText);
  if (Length(lab)>7) or (System.Pos('\',lab)<>0) then Exit(K_bad_name);
  Result := spec;
  if Result<>K_ok then Exit;
  if protectedMedia then Exit(K_write_pro);
  if capacity<4*BlockSize then Exit(K_bad_fsys);
  if capacity div BlockSize>High(Integer) div 2 then Exit(K_too_large);
  blocks := capacity div BlockSize;
  inodes := CeilDiv(blocks-blocks div 64-2,64)*64;
  imap := 64+CeilDiv(blocks,32)*4;
  inoStart := 1+CeilDiv(imap+CeilDiv(inodes,32)*4,BlockSize);
  rootBlock := inoStart+inodes div 64;
  if rootBlock>=blocks then Exit(K_bad_fsys);
  stamp := Cardinal(owner.k.time);
  generation := (stamp and $3fffffff)+(Cardinal(owner.k.timer) and $3fffffff);
  SetLength(maps,(inoStart-1)*BlockSize);
  if lab<>'' then Move(lab[1],maps[0],Length(lab));
  WriteLE32(maps,16,inodes);
  WriteLE32(maps,20,blocks);
  WriteLE32(maps,24,$00455843);
  WriteLE32(maps,28,(stamp mod $4fffffff)+(Cardinal(owner.k.timer) mod $4fffffff));
  freeRange(64,rootBlock+1,blocks);
  freeRange(imap,3,inodes);
  SetLength(page,BlockSize);
  active := True;
  for i:=1 to inoStart-1 do begin
    Move(maps[(i-1)*BlockSize],page[0],BlockSize);
    storePage(i);
  end;
  FillChar(page[0],BlockSize,0);
  for j:=0 to 63 do begin
    pos := j*NodeSize;
    FillChar(page[pos],32,$FF);
    WriteLE32(page,pos+56,generation);
  end;
  for i:=inoStart to rootBlock-1 do begin
    if i=inoStart then begin
      WriteLE32(page,0,rootBlock);
      WriteLE32(page,32,DirMode);
      WriteLE32(page,40,3*NodeSize);
      for j:=0 to 2 do begin
        pos := j*NodeSize;
        WriteLE32(page,pos+36,1);
        WriteLE32(page,pos+44,stamp);
        WriteLE32(page,pos+48,stamp);
        WriteLE32(page,pos+56,generation div (j+1));
      end;
    end;
    storePage(i);
    if i=inoStart then
      for j:=0 to 2 do Move(page[3*NodeSize],page[j*NodeSize],NodeSize);
  end;
  FillChar(page[0],BlockSize,0);
  entry(0,'..',4 or 8);
  entry(1,'SYSTEM.BOOT',2 or 8 or 32);
  entry(2,'BAD.BLOCKS',2 or 8 or 32);
  storePage(rootBlock);
  Result := K_ok;
end;
