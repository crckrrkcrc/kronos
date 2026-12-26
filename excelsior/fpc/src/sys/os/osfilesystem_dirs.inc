{ osFileSystem.m find, link.insert and unlink.delete. Each 4 KiB block is
  probed independently from hash_name, wrapping once within that block. }
const
  deleted = 1;
  entryMask = 2+4+16;
  entryFlag: array[TNodeKind] of Cardinal = (2,4,16);
type
  PDNode = ^dnode;

function row_at(var rows: TBytes; slot: Integer): PDNode;
begin Result := PDNode(@rows[slot*SizeOf(dnode)]) end;

function live(kind: Cardinal): Boolean;
begin Result := (kind and deleted=0) and (kind and entryMask<>0) end;

function TFileSystem.find(dir: _FILE; const name: RawByteString; writing: Boolean;
                          out scan: TDirScan): Cardinal;
var h,base,count,limit,start,j,slot: Integer; kind: Cardinal;
    row: PDNode; handle: TExHandle; vol: IExVolume;
begin
  scan := Default(TDirScan);
  scan.slot := -1; scan.vacant := -1;
  h := hash_name(scan.raw,name);
  if h<0 then Exit(K_bad_name);
  if writing and ((scan.raw='.') or (scan.raw='..')) then Exit(K_is_dir);
  handle := regular(dir);
  Result := table.Describe(handle,scan.parent);
  if Result<>K_ok then Exit;
  if scan.parent.DosNames then scan.raw:=LowerCase(scan.raw);
  if scan.parent.Kind<>nkDirectory then Exit(K_not_dir);
  if table.PinnedInode(handle).unlinked then Exit(K_busy);
  vol := volumes.Device(scan.parent.Device);
  if writing then begin
    if not vol.Writable then Exit(K_write_pro);
    if not CanWrite(table.User,scan.parent.Protection) then Exit(K_sec_vio);
  end;
  Result := table.ReadDirBytes(handle,scan.rows);
  if Result<>K_ok then Exit;
  if (Length(scan.rows)<64) or (Length(scan.rows) mod 64<>0) then Exit(K_bad_fsys);
  count := Length(scan.rows) div 64;
  base := 0;
  while base<count do begin
    limit := count-base;
    if limit>64 then limit := 64;
    start := h;
    if writing and (limit<64) then begin
      Inc(limit);
      if limit<=h then limit := h+1;
    end;
    if start>=limit then start := 0;
    for j:=0 to limit-1 do begin
      slot := base+(start+j) mod limit;
      if slot>=count then begin
        if scan.vacant<0 then scan.vacant := slot;
        Continue;
      end;
      row := row_at(scan.rows,slot);
      kind := LEtoN(row^.kind);
      if not live(kind) then begin
        if (scan.vacant<0) and ((kind=0) or (kind and deleted<>0)) then scan.vacant := slot;
        Continue;
      end;
      if (row^.name[Length(scan.raw)]<>#0) or
         not CompareMem(@row^.name[0],@scan.raw[1],Length(scan.raw)) then Continue;
      scan.slot := slot;
      Result := vol.Attributes(LEtoN(Cardinal(row^.inod)),scan.node);
      if Result<>K_ok then Exit;
      if kind and entryMask<>entryFlag[scan.node.Kind] then Exit(K_bad_fsys);
      scan.node.Device := scan.parent.Device;
      scan.node.Name := decode_name(scan.raw);
      scan.node.SortKey := scan.raw;
      scan.node.Hidden := kind and 8<>0;
      scan.node.IsSystem := kind and 32<>0;
      Result := volumes.ResolveMount(scan.node);
      if Result<>K_ok then Exit;
      if writing then begin
        if scan.node.Device<>scan.parent.Device then Exit(K_xcross);
        if (scan.node.Number<3) or scan.node.IsSystem then Exit(K_sec_vio);
      end;
      Exit(K_ok);
    end;
    Inc(base,64);
  end;
  if scan.vacant<0 then scan.vacant := base+h;
  Result := K_no_entry;
end;

procedure delete_entry(var rows: TBytes; slot: Integer);
var row: PDNode;
begin
  row := row_at(rows,slot);
  row^.kind := row^.kind or NtoLE(Cardinal(deleted));
  row^.name[31] := row^.name[0];
  row^.name[0] := #0;
  if slot=Length(rows) div 64-1 then begin
    while (slot>1) and not live(LEtoN(row_at(rows,slot-1)^.kind)) do Dec(slot);
    SetLength(rows,slot*64);
  end;
end;

function insert_entry(var dest: TDirScan; var change: TFileChange): Cardinal;
var slot: Integer; row: PDNode;
begin
  slot := dest.vacant;
  if dest.slot>=0 then begin
    if (dest.node.Kind=nkDirectory) and (dest.node.Size>64) then Exit(K_is_dir);
    change.Replaced := dest.node;
    if slot<0 then slot := dest.slot;
  end;
  if (slot<0) or (slot>=MaxFileBytes div 64) then Exit(K_too_large);
  if slot*64>=Length(dest.rows) then SetLength(dest.rows,(slot+1)*64);
  row := row_at(dest.rows,slot);
  Move(dest.raw[1],row^.name[0],Length(dest.raw));
  row^.name[Length(dest.raw)] := #0;
  row^.inod := NtoLE(LongInt(change.Source.Number));
  row^.kind := NtoLE(Cardinal(entryFlag[change.Source.Kind] or (Ord(change.Hidden) shl 3)));
  if (dest.slot>=0) and (slot<>dest.slot) then delete_entry(dest.rows,dest.slot);
  change.DstRows := dest.rows;
  change.ToDir := dest.parent.Number;
  if dest.parent.DosNames then change.NewName:=dest.raw;
  Result := K_ok;
end;

function TFileSystem.commit_dir(var change: TFileChange): Cardinal;
var vol: IExVolume;
begin
  vol := volumes.Device(change.Source.Device);
  Result := vol.Apply(change);
  if Result=K_ok then send_dirty(vol);
end;

function TFileSystem.link_entry(dir,f: _FILE; const name: RawByteString; hidden: Boolean): Cardinal;
var dest: TDirScan; change: TFileChange; h: TExHandle;
begin
  check_p_stack(128);
  change := Default(TFileChange);
  h := regular(f);
  Result := table.Describe(h,change.Source);
  if Result<>K_ok then Exit;
  if (change.Source.Number<3) or change.Source.IsSystem then Exit(K_sec_vio);
  if (change.Source.Kind<>nkFile) and (change.Source.Links<>0) then Exit(K_is_dir);
  Result := find(dir,name,True,dest);
  if (Result<>K_ok) and (Result<>K_no_entry) then Exit;
  if dest.parent.Device<>change.Source.Device then Exit(K_xcross);
  if (change.Source.Kind=nkDirectory) and
     not table.HasAncestor(h,dest.parent,True) then Exit(K_bad_parm);
  change.Kind := ckLink;
  change.Hidden := hidden;
  Result := insert_entry(dest,change);
  if Result<>K_ok then Exit;
  Result := commit_dir(change);
  if (Result=K_ok) or change.Applied then table.MarkLinked(h,decode_name(dest.raw),hidden);
end;

function TFileSystem.unlink_entry(dir: _FILE; const name: RawByteString): Cardinal;
var src: TDirScan; change: TFileChange;
begin
  check_p_stack(128);
  Result := find(dir,name,True,src);
  if Result<>K_ok then Exit;
  if (src.node.Kind=nkDirectory) and (src.node.Size>64) then Exit(K_is_dir);
  change := Default(TFileChange);
  change.Kind := ckRemove;
  change.Source := src.node;
  change.Unlinked := src.node.Kind=nkFile;
  change.FromDir := src.parent.Number;
  delete_entry(src.rows,src.slot);
  change.SrcRows := src.rows;
  Result := commit_dir(change);
end;

function TFileSystem.move_dir(src: _FILE; const fname: RawByteString; dst: _FILE;
                              const tname: RawByteString; hid: Boolean): Cardinal;
var fromDir,toDir: TDirScan; change: TFileChange;
begin
  check_p_stack(256);
  if fname='..' then Exit(K_bad_name);
  Result := find(src,fname,True,fromDir);
  if Result<>K_ok then Exit;
  if fromDir.node.Kind<>nkDirectory then Exit(K_not_dir);
  Result := find(dst,tname,True,toDir);
  if (Result<>K_ok) and (Result<>K_no_entry) then Exit;
  if fromDir.parent.Device<>toDir.parent.Device then Exit(K_xcross);
  if table.HasAncestor(regular(dst),fromDir.node) then Exit(K_bad_parm);
  if (fromDir.parent.Number=toDir.parent.Number) and (fromDir.raw=toDir.raw) then Exit(K_ok);
  change := Default(TFileChange);
  change.Kind := ckRename;
  change.Hidden := hid;
  change.Source := fromDir.node;
  change.FromDir := fromDir.parent.Number;
  Result := insert_entry(toDir,change);
  if Result<>K_ok then Exit;
  if change.FromDir=change.ToDir then delete_entry(change.DstRows,fromDir.slot)
  else begin
    delete_entry(fromDir.rows,fromDir.slot);
    change.SrcRows := fromDir.rows;
  end;
  Result := commit_dir(change);
end;
