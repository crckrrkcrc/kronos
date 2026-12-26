function TFileSystem.find_system(const name: string): TRegistration;
var i: Integer;
begin
  for i:=0 to systems.Count-1 do
    if TRegistration(systems[i]).name=name then Exit(TRegistration(systems[i]));
  Result := nil;
end;

function TFileSystem.define_filesys(const name: string; const fs: fsdesc0): Cardinal;
var r: TRegistration;
begin
  if (name='') or (Length(name)>7) then Exit(K_bad_name);
  if find_system(name)<>nil then Exit(K_duplicate);
  if not Assigned(fs.mount) or not Assigned(fs.unmount) or
     not Assigned(fs.openfh) or not Assigned(fs.makefs) then Exit(K_bad_parm);
  r := TRegistration.Create; r.name := name; r.fsd := fs;
  if (name<>'EXC') and (k.self_task<>k.task0) then begin
    r.ownerTask := k.self_task;
    Result := k.final(r.ownerTask,@final_filesys);
    if Result<>K_ok then begin r.Free; Exit end;
  end;
  systems.Add(r); Result := K_ok;
end;

procedure TFileSystem.close_filesys(r: TRegistration);
begin
  Dec(r.opens);
  if not r.dead or (r.opens>0) then Exit;
  systems.Remove(r);
  if r.fsd.halt<>nil then k.send(r.fsd.halt^);
  if r.waiter<>nil then k.send(r.waiter^);
  r.Free;
end;

function TFileSystem.remove_filesys(const name: string): Cardinal;
var r: TRegistration;
begin
  if (name='') or (name='EXC') then Exit(K_bad_name);
  r := find_system(name);
  if r=nil then Exit(K_no_entry);
  Inc(r.opens);
  r.dead := True;
  close_filesys(r);
  Result := K_ok;
end;

procedure TFileSystem.final_filesys;
var i: Integer; r: TRegistration; done: signal_rec;
begin
  for i:=0 to systems.Count-1 do begin
    r := TRegistration(systems[i]);
    if r.ownerTask<>k.self_task then Continue;
    r.dead := True;
    r.ownerTask := nil;
    { Each registration has a finalizer. Keep the owner alive for
      outstanding mounts without consuming an external halt signal. }
    k.ini_signal(done,0,0);
    r.waiter := @done;
    Inc(r.opens);
    close_filesys(r);
    k.wait(done);
    Exit;
  end;
end;

function TFileSystem.find_port(const name: string): TPort;
var i: Integer;
begin
  for i:=0 to ports.Count-1 do
    if not TPort(ports[i]).dead and (TPort(ports[i]).name=name) then Exit(TPort(ports[i]));
  Result := nil;
end;

function TFileSystem.define_driver(const name,host: string; drn: Integer;
                                   mode: Cardinal; io: TDriverIO): Cardinal;
begin
  Result := register_port(name,host,drn,mode,io,nil);
end;

function TFileSystem.define_disk_driver(const name,host: string; drn: Integer; io: TRequestIO): Cardinal;
begin
  if not Assigned(io) then Exit(K_bad_parm);
  Result := register_port(name,host,drn,disk,nil,io);
end;

function TFileSystem.register_port(const name,host: string; drn: Integer; mode: Cardinal;
                                   io: TDriverIO; request: TRequestIO): Cardinal;
var p,h: TPort;
begin
  if name='' then Exit(K_bad_name);
  if (mode<>disk) and (mode<>tty) and (mode<>spec) then Exit(K_bad_parm);
  if find_port(name)<>nil then Exit(K_duplicate);
  if not Assigned(request) and not Assigned(io) and ((mode<>disk) or not table.DevicePresent(name)) then Exit(K_bad_parm);
  h := nil;
  if (host<>'') and (host<>name) then begin
    h := find_port(host);
    if h=nil then Exit(K_no_entry);
    h := h.host;
  end;
  p := TPort.Create; p.name := name; p.drn := drn; p.mode := mode;
  if h=nil then begin p.host := p; k.ini_mutex(p.lock) end else p.host := h;
  if Assigned(request) then begin
    p.requestIO := request;
    p.io := @p.dispatch_disk;
  end else p.io := io;
  { Automatically discovered XD images belong to the service. }
  if (Assigned(io) or Assigned(request)) and (k.self_task<>k.task0) then begin
    p.ownerTask := k.self_task;
    Result := k.final(p.ownerTask,@final_driver);
    if Result<>K_ok then begin p.Free; Exit end;
  end;
  ports.Add(p);
  if (mode=tty) and (Copy(name,1,6)='SYSLOG') then k.set_debug(@syslog_write);
  Result := K_ok;
end;

procedure TFileSystem.collect_port(p: TPort);
var i: Integer; host: TPort;
begin
  if not p.dead or (p.opens<>0) or p.mounted then Exit;
  host := p.host;
  if host=p then
    for i:=0 to ports.Count-1 do
      if (ports[i]<>Pointer(p)) and (TPort(ports[i]).host=p) then Exit;
  ports.Remove(p);
  p.Free;
  if host<>p then collect_port(host);
end;

procedure TFileSystem.retire_port(p: TPort);
begin
  p.dead := True;
  p.ownerTask := nil;
  p.io := nil;
  p.requestIO := nil;
  collect_port(p);
end;

procedure TFileSystem.final_driver;
var i: Integer; p: TPort;
begin
  { Retiring an alias may free its host as well. Restart the scan. }
  i := 0;
  while i<ports.Count do begin
    p := TPort(ports[i]);
    if p.ownerTask=k.self_task then begin retire_port(p); i := 0 end
    else Inc(i);
  end;
end;

function TFileSystem.remove_driver(const name: string): Cardinal;
var p: TPort;
begin
  if name='' then Exit(K_bad_name);
  p := find_port(name);
  if p=nil then Exit(K_no_entry);
  { Once retired the driver can no longer drain dirty EXC sectors.
    Pin it through the flush, which can yield to another process. }
  Inc(p.opens);
  try
    if p.attached<>nil then
      try
        p.attached.Flush;
      except
        on EXDBusy do Exit(K_busy);
        on EStreamError do Exit(K_io_error);
        on EInOutError do Exit(K_io_error);
      end;
    retire_port(p);
    Result := K_ok;
  finally
    Dec(p.opens);
    collect_port(p);
  end;
end;

procedure TFileSystem.syslog_write(const text: RawByteString);
var targets: array of TPort; i,n: Integer; p: TPort; r: TXDRequest; data: TBytes;
begin
  if text='' then Exit;
  { Pin the snapshot across driver calls, which may yield or unregister. }
  SetLength(targets,ports.Count);
  n := 0;
  try
    for i:=0 to ports.Count-1 do begin
      p := TPort(ports[i]);
      { A driver may itself issue diagnostics while holding the host. }
      if (p.host.lock.prs=k.active) or p.dead or (p.mode<>tty) or (Copy(p.name,1,6)<>'SYSLOG') then Continue;
      targets[n] := p;
      Inc(p.opens); Inc(n);
    end;
    SetLength(data,Length(text));
    for i:=0 to n-1 do begin
      Move(text[1],data[0],Length(text));
      r := Default(TXDRequest);
      r.Op := rqWrite; r.Len := Length(data);
      port_io(targets[i],r,data,nil);
    end;
  finally
    for i:=0 to n-1 do begin
      Dec(targets[i].opens);
      collect_port(targets[i]);
    end;
  end;
end;

function TFileSystem.opendev(out f: _FILE; const dev: string; mode: Cardinal): Cardinal;
var p: TPort;
begin
  check_p_stack(128);
  f := 0; p := find_port(dev);
  if (p=nil) and table.DevicePresent(dev) then begin
    Result := define_driver(dev,'',XDNumber(dev),disk,nil);
    if Result<>K_ok then Exit;
    p := find_port(dev);
  end;
  if p=nil then Exit(K_no_entry);
  if p.mounted then Exit(K_busy);
  f := publish(0,p,(mode and $38) or p.mode);
  Result := K_ok;
end;

function TFileSystem.doio(f: _FILE; var r: TXDRequest; var data: array of Byte): Cardinal;
var d: TDescriptor; p: TPort;
begin
  check_p_stack(128);
  d := descriptor(f);
  if d=nil then Exit(K_bad_desc);
  p := d.port;
  if p=nil then Exit(K_unsuitable);
  if p.mounted then Exit(K_busy);
  Result := port_io(p,r,data,nil);
end;

function TFileSystem.port_io(p: TPort; var r: TXDRequest; var data: array of Byte;
                             link: TPortDisk): Cardinal;
begin
  r.Drn := p.drn; r.Res := K_ok;
  Inc(p.opens);
  try
    k.acquire(p.host.lock);
    try
      if p.dead then r.Res := K_undef
      else if Assigned(p.io) then p.io(r,data)
      else if link=nil then r.Res := table.DoIO(p.name,r,data)
      else if link.backing<>nil then link.imageIO(r,data)
      else r.Res := volumes.DoIO(p.name,r,data,link);
      Result := r.Res;
    finally k.release(p.host.lock) end;
  finally Dec(p.opens); collect_port(p) end;
end;

function TFileSystem.mountdev(dev: _FILE): Cardinal;
var d: TDescriptor;
begin
  d := descriptor(dev);
  if d=nil then Exit(K_bad_desc);
  if (d.port=nil) or (d.port.mode<>disk) then Exit(K_unsuitable);
  if d.port.dead then Exit(K_undef);
  if d.port.mounted or (d.port.opens<>1) then Exit(K_busy);
  d.port.mounted := True; Result := K_ok;
end;

function TFileSystem.umountdev(dev: _FILE): Cardinal;
var d: TDescriptor; i: Integer;
begin
  d := descriptor(dev);
  if d=nil then Exit(K_bad_desc);
  if (d.port=nil) or not d.port.mounted then Exit(K_unsuitable);
  for i:=0 to mounts.Count-1 do
    if TMount(mounts[i]).port=d.port then Exit(K_busy);
  d.port.mounted := False; Result := K_ok;
end;

function TFileSystem.excmount(const path,device,info: string; ro: Boolean; out lab: string): Cardinal;
var chain: TDirectory; link: TPortDisk; hold: IBlockDevice;
begin
  check_p_stack(128);
  if not SuperUser(table.User) then Exit(K_sec_vio);
  Result := table.Resolve(path,chain);
  if Result<>K_ok then Exit;
  link := TPortDisk.Create;
  hold := link;  { Retain through rollback, including failed volume construction. }
  link.owner := Self;
  link.port := find_port(device);
  if link.port=nil then Exit(K_no_entry);
  link.info := info;
  Result := K_io_error;
  try
    Result := volumes.Attach(chain,device,ro,lab,link);
  finally
    if (Result<>K_ok) and link.active then link.stop;
  end;
end;

{ Only a failed last close leaves a bad EXC descriptor. Drop its pin
  on an explicit forced unmount. Never discard a live, healthy open. }
function TFileSystem.release_bad_files(device,flush: Integer): Cardinal;
var j,i: Integer; d: TDescriptor; removed: Boolean;
begin
  removed := False;
  for j:=files.Count-1 downto 0 do begin
    d := TDescriptor(files[j]);
    if d.port<>nil then Continue;
    i := table.Find(d.h,True);
    if (i<0) or (table.FOpen[i].Node.Device<>device) or
       (table.FOpen[i].Flags and badFile=0) then Continue;
    if (flush=0) or (table.FOpen[i].Opens>1) or (d.pending<>0) or
       (d.latch.ulock.prs<>nil) then Exit(K_busy);
    table.DropPin(i);
    files.Delete(j);
    d.magic := 0;
    d.Free;
    removed := True;
  end;
  if removed and (flush=1) then Exit(K_busy);
  Result := K_ok;
end;

function TFileSystem.excunmount(const path: string; flush: Integer): Cardinal;
var point: TFileNode;
begin
  check_p_stack(128);
  if not SuperUser(table.User) then Exit(K_sec_vio);
  Result := table.Stat(path,point);
  if Result<>K_ok then Exit;
  if (point.Device<=0) or (point.Number<>0) then Exit(K_bad_parm);
  Result := release_bad_files(point.Device,flush);
  if Result=K_ok then Result := volumes.Detach(point);
end;

function TFileSystem.excmakefs(const device,labelText: string; const bads: array of Integer): Cardinal;
var p: TPort; target: TExcDisk; writable: Boolean; link: TPortDisk;
begin
  check_p_stack(128);
  if not SuperUser(table.User) then Exit(K_sec_vio);
  { EXC make_volume accepts bads but never consults it. Other filesystems receive it unchanged. }
  p := find_port(device);
  if p=nil then Exit(K_no_entry);
  target := nil;
  if not Assigned(p.io) then begin
    if volumes=nil then Exit(K_not_ready);
    Result := volumes.DiskTarget(device,target,writable);
    if Result<>K_ok then Exit;
    if not writable then Exit(K_write_pro);
  end;
  link := TPortDisk.Create;
  try
    try
      link.owner := Self;
      link.port := p;
      if target<>nil then begin
        target.EraseCache;
        link.backing := target.FDevice;
      end;
      Result := link.make_volume(labelText);
      if (Result=K_ok) and (target<>nil) then target.LoadSuper;
    except
      on EXDBadPath do Result := K_bad_name;
      on EXDError do Result := K_bad_fsys;
      on EStreamError do Result := K_io_error;
      on EInOutError do Result := K_io_error;
    end;
  finally link.Free end;
end;

function TFileSystem.excopenfh(const key: TFileKey; out h: TExHandle): Cardinal;
begin Result := table.OpenFileKey(key,h) end;

function TFileSystem.openfhandle(out f: _FILE; const fh: FHANDLE): Cardinal;
var h: TExHandle; r: TRegistration; name: string; i: Integer;
begin
  f := 0; name := '';
  for i:=0 to High(fh.fsys) do begin
    if fh.fsys[i]=#0 then Break;
    name := name+fh.fsys[i];
  end;
  r := find_system(name);
  if r=nil then Exit(K_no_entry);
  table.User := Word(k.self_task.user);
  Inc(r.opens);
  try Result := r.fsd.openfh(fh.key,h) finally close_filesys(r) end;
  if Result=K_ok then f := publish(h,nil,0);
end;

function TFileSystem.makefs(dev: _FILE; const fsname,labelText: string; const bads: array of Integer): Cardinal;
var r: TRegistration; d: TDescriptor;
begin
  d := descriptor(dev);
  if d=nil then Exit(K_bad_desc);
  if (d.port=nil) or (d.port.mode<>disk) then Exit(K_unsuitable);
  if d.port.dead then Exit(K_undef);
  if d.port.mounted or (d.port.opens<>1) or (d.portRefs<>1) then Exit(K_busy);
  r := find_system(fsname);
  if r=nil then Exit(K_no_entry);
  Inc(r.opens);
  d.port.mounted := True;
  Inc(d.pending);
  try Result := r.fsd.makefs(d.port.name,labelText,bads)
  finally Dec(d.pending); d.port.mounted := False; close_filesys(r) end;
end;

function TFileSystem.mount_path(const path: UTF8String; dev: _FILE; const fsname,info: string;
                                out lab: string; ro: Boolean): Cardinal;
var r: TRegistration; m: TMount; p: TPort;
begin
  lab := ''; r := find_system(fsname);
  if r=nil then Exit(K_no_entry);
  Result := mountdev(dev);
  if Result<>K_ok then Exit;
  p := descriptor(dev).port;
  Inc(r.opens);
  try
    Result := r.fsd.mount(path,p.name,info,ro,lab);
    if Result<>K_ok then Exit;
    m := TMount.Create;
    m.path := path; m.port := p; m.fsname := fsname;
    mounts.Add(m);
    p := nil;
  finally
    if p<>nil then begin p.mounted := False; close_filesys(r) end;
  end;
end;

function TFileSystem.detach_path(const path: UTF8String; flush: Integer; byHandle: Boolean): Cardinal;
var r: TRegistration; m: TMount; i: Integer;
begin
  table.User := Word(k.self_task.user);
  for i:=0 to mounts.Count-1 do begin
    m := TMount(mounts[i]);
    if m.path<>path then Continue;
    { The mounted root and a live device handle are separate opens. }
    if (m.fsname='EXC') and (m.port.opens<>0) then Exit(K_busy);
    r := find_system(m.fsname);
    { excunmount0 treats every nonzero mode like a forced detach.
      Only named excunmount reports busy once for mode 1. }
    if byHandle and (m.fsname='EXC') and (flush=1) then flush := 2;
    Result := r.fsd.unmount(path,flush);
    if Result=K_ok then begin
      m.port.mounted := False;
      collect_port(m.port);
      close_filesys(r); mounts.Delete(i); m.Free;
    end;
    Exit;
  end;
  Result := K_no_entry;
end;

function TFileSystem.mount0(out root: _FILE; dev,host: _FILE; const fsname,info: string;
                            out lab: string; ro: Boolean): Cardinal;
var path: UTF8String; h: TExHandle;
begin
  root := 0;
  { XD mounts are named. The host is the parent, info the mount point. }
  if host=0 then host := getroot;
  Result := child(host,info,path);
  if Result<>K_ok then Exit;
  Result := mount_path(path,dev,fsname,'',lab,ro);
  if Result<>K_ok then Exit;
  Result := table.OpenDir(path,h);
  if Result<>K_ok then begin detach_path(path,0); Exit end;
  root := publish(h,nil,fsys);
  descriptor(root).mountPath := path;
end;

function TFileSystem.unmount0(dir: _FILE; flush: Integer): Cardinal;
var d: TDescriptor; path: UTF8String; h: TExHandle;
begin
  d := descriptor(dir);
  if d=nil then Exit(K_bad_desc);
  path := d.mountPath;
  if path='' then Exit(K_bad_parm);
  if (table.References(d.h)>1) or (d.pending<>0) or (d.latch.ulock.prs<>nil) then Exit(K_busy);
  { XD refuses detach with any live pin, including this root. Retain its
    public id if a second open file prevents the detach. }
  Result := table.Close(d.h);
  if Result<>K_ok then Exit;
  Result := detach_path(path,flush,True);
  if (Result<>K_ok) and (table.OpenDir(path,h)=K_ok) then begin
    d.h := h; d.fileDesc := table.PinnedInode(h); Exit;
  end;
  files.Remove(d); d.magic := 0; d.Free;
end;

{ osFileSystem.m _openfh. The XD device index is supplied by the caller. }
function TExcVolume._openfh(const Key: TFileKey; out Chain: TDirectory): Cardinal;
var vol: TExcVolume; node,parent: TFileNode; ancestors: TDirectory;
    up: dnode; raw: array[0..63] of Byte absolute up;
    rows: TBytes; row: PDNode; copied,i,n: Integer; kind: Cardinal;
begin
  Chain := nil;
  if (Key.Driver<>'XD') or (Key.Device<0) or (Key.Device>Length(FDevices)) then
    Exit(K_no_entry);
  vol := Self;
  if Key.Device>0 then begin
    if not FDevices[Key.Device-1].Mounted then Exit(K_no_entry);
    vol := FDevices[Key.Device-1].Disk;
  end;
  if vol.Generation<>Key.VolumeGeneration then Exit(K_no_entry);
  if Key.Inode>=vol.FDisk.InodeCount then Exit(K_no_entry);
  try
    node := vol.FDisk.Attributes(Key.Inode);
  except
    on EXDInvalidInode do Exit(K_no_entry);
    on EXDError do Exit(K_bad_fsys);
    on EStreamError do Exit(K_io_error);
    on EInOutError do Exit(K_io_error);
  end;
  if node.Generation<>Key.InodeGeneration then Exit(K_no_entry);
  node.Device := Key.Device;
  if node.Kind<>nkDirectory then begin
    SetLength(Chain,1);
    Chain[0] := node;
    Exit(K_ok);
  end;

  { The original alias descriptor redirects a covered mount point to
    the mounted root, including keys obtained before the mount. }
  Result := ResolveMount(node);
  if Result<>K_ok then Exit;
  if node.Device<>Key.Device then begin
    Chain := Copy(FDevices[node.Device-1].HostChain);
    Chain[High(Chain)] := node;
    Exit(K_ok);
  end;
  { Only directory handles need a path for ChildPath and "..". Follow
    parent links upwards, reading names without opening sibling inodes. }
  ancestors := nil;
  while node.Number<>0 do begin
    for i:=0 to High(ancestors) do
      if ancestors[i].Number=node.Number then Exit(K_bad_fsys);
    Result := vol.ReadAt(node,0,raw,0,SizeOf(up),copied);
    if Result<>K_ok then Exit;
    if (copied<>SizeOf(up)) or (up.name<>'..') or
       (LEtoN(up.kind) and (deleted or entryMask)<>4) then Exit(K_bad_fsys);
    if LEtoN(Cardinal(up.inod))>=vol.FDisk.InodeCount then Exit(K_bad_fsys);
    Result := vol.Attributes(LEtoN(Cardinal(up.inod)),parent);
    if Result<>K_ok then Exit;
    if parent.Kind<>nkDirectory then Exit(K_bad_fsys);
    parent.Device := Key.Device;
    Result := vol.DirectoryBytes(parent.Number,rows);
    if Result<>K_ok then Exit;
    for i:=0 to Length(rows) div SizeOf(dnode)-1 do begin
      row := row_at(rows,i);
      kind := LEtoN(row^.kind);
      if (kind and (deleted or entryMask)<>4) or
         (LEtoN(Cardinal(row^.inod))<>node.Number) or (row^.name='..') then Continue;
      n := 0;
      while (n<32) and (row^.name[n]<>#0) do begin
        if (row^.name[n]<' ') or (row^.name[n]='/') then Exit(K_bad_fsys);
        Inc(n);
      end;
      if (n=0) or (n=32) or (row^.name='.') then Exit(K_bad_fsys);
      SetString(node.SortKey,PAnsiChar(@row^.name),n);
      node.Name := decode_name(node.SortKey);
      node.Hidden := kind and 8<>0;
      node.IsSystem := kind and 32<>0;
      Break;
    end;
    if node.Name='' then Exit(K_no_entry);
    SetLength(ancestors,Length(ancestors)+1);
    ancestors[High(ancestors)] := node;
    node := parent;
  end;
  if Key.Device=0 then SetLength(Chain,1)
  else begin
    Chain := Copy(FDevices[Key.Device-1].HostChain);
    node.Name := Chain[High(Chain)].Name;
    node.SortKey := Chain[High(Chain)].SortKey;
  end;
  n := High(Chain);
  Chain[n] := node;
  SetLength(Chain,Length(Chain)+Length(ancestors));
  for i:=0 to High(ancestors) do Chain[High(Chain)-i] := ancestors[i];
  Result := K_ok;
end;
