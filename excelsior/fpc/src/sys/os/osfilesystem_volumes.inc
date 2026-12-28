var LastGeneration: Cardinal;

function TExcVolume.Generation: Cardinal;
begin
  Result := FGeneration;
end;

function TExcVolume.RawDeviceKey(const Name: string): IInterface;
var I: Integer;
begin
  for I:=0 to High(FDevices) do
    if (FDevices[I].Driver.Data<>nil) and
       ((Name=FDevices[I].Name) or (Name='/dev/'+FDevices[I].Name)) then
      Exit(FDevices[I].LockKey);
  Result:=nil
end;

function TExcVolume.PublishMessages(const Name: string; const Data: RawByteString; Owner: TObject): Cardinal;
var I: Integer;
    Previous: RawByteString;
begin
  if (Owner=nil) or (Name='') or (Length(Name)>7) or (Pos('/',Name)>0) then Exit(K_bad_name);
  if DevicePresent(Name) or ReadMessages(Name,Previous) then Exit(K_duplicate);
  I:=Length(FCatalogs);
  SetLength(FCatalogs,I+1);
  FCatalogs[I].Name:=Name;
  FCatalogs[I].Data:=Data;
  FCatalogs[I].Owner:=Owner;
  Result:=K_ok
end;

procedure TExcVolume.RemoveMessages(Owner: TObject);
var I: Integer;
begin
  for I:=High(FCatalogs) downto 0 do
    if FCatalogs[I].Owner=Owner then Delete(FCatalogs,I,1)
end;

function TExcVolume.ReadMessages(const Name: string; out Data: RawByteString): Boolean;
var I: Integer;
begin
  for I:=0 to High(FCatalogs) do
    if (Name=FCatalogs[I].Name) or (Name='/dev/'+FCatalogs[I].Name) then begin
      Data:=FCatalogs[I].Data;
      Exit(True)
    end;
  Result:=False
end;

function TExcVolume.DevicePresent(const Name: string): Boolean;
var I: Integer;
begin
  for I := 0 to High(FDevices) do
    if (Name<>'') and (FDevices[I].Name=Name) then Exit(True);
  Result := False;
end;

function TExcVolume.PublishDisk(const Name: string; const Media: ILiveDisk): Cardinal;
var I: Integer;
begin
  if (Media=nil) or (Name='') or (Length(Name)>7) or (Pos('/',Name)>0) then Exit(K_bad_name);
  if DevicePresent(Name) then Exit(K_duplicate);
  I:=0;
  while (I<Length(FDevices)) and ((FDevices[I].Name<>'') or FDevices[I].Mounted) do Inc(I);
  if I=Length(FDevices) then SetLength(FDevices,I+1);
  FDevices[I].Name:=Name;
  FDevices[I].Live:=Media;
  Result:=K_ok
end;

function TExcVolume.WithdrawDisk(const Media: ILiveDisk): Cardinal;
var I: Integer; Point: TFileNode;
begin
  if Media=nil then Exit(K_bad_desc);
  for I:=0 to High(FDevices) do
    if FDevices[I].Live=Media then begin
      Result:=K_ok;
      if FDevices[I].Mounted then begin
        Point:=Default(TFileNode); Point.Device:=I+1;
        Result:=Detach(Point);
        if FDevices[I].Mounted then begin
          { Open files still pin the mount. Freeze it until final detach. }
          FDevices[I].Disk.FWritable:=False;
          Result:=FDevices[I].Disk.FlushVolume;
          FDevices[I].Disk.FBacking:=nil
        end
      end;
      FDevices[I].Live:=nil;
      FDevices[I].Name:='';
      Exit
    end;
  Result:=K_no_entry
end;

constructor TExcVolume.Create(const Image: string; AllowWrites: Boolean);
begin
  Create(TXDImage.Create(Image),AllowWrites);
end;

constructor TExcVolume.Create(const Device: IBlockDevice; AllowWrites: Boolean; slots: Integer;
                              WriteThrough: Boolean);
begin
  inherited Create;
  FDisk := TExcDisk.Create(Device,slots);
  Inc(LastGeneration);
  FGeneration := LastGeneration;
  FWritable := AllowWrites;
  FWriteThrough := WriteThrough and AllowWrites;
  if FWriteThrough then FDisk.FWriteSlots := slots;
end;

constructor TExcVolume.CreateFat(const bytes: TBytes; writableAccess: Boolean);
begin
  inherited Create;
  FDisk:=TExcDisk.CreateFat(bytes,writableAccess);
  Inc(LastGeneration); FGeneration:=LastGeneration;
  FWritable:=writableAccess
end;

procedure TExcVolume.AddDevice(const Name,Image,SaveAs: string; Raw: Boolean);
var I: Integer;
    Kind: TMediumKind;
begin
  if (Name = '') or (Pos('/',Name) <> 0) then raise EXDError.Create('invalid device name');
  for I := 0 to High(FDevices) do
    if FDevices[I].Name = Name then raise EXDError.Create('duplicate device: '+Name);
  I := Length(FDevices);
  SetLength(FDevices,I+1);
  try
    FDevices[I].Name := Name;
    FDevices[I].SaveAs := SaveAs;
    if Raw then
    begin
      Kind:=mkXD;
      if RawDiskNumber(Name)>=0 then
        case Copy(Name,1,2) of
          'fd': Kind:=mkFloppy;
          'dk','do': Kind:=mkDisk
        end;
      FDevices[I].LockKey:=TInterfacedObject.Create;
      FDevices[I].Driver.Define(RawDiskNumber(Name),Image,SaveAs<>'',Kind);
      Exit;
    end;
    FDevices[I].Disk := TExcVolume.Create(Image);
    FDevices[I].Ref := FDevices[I].Disk;
  except
    SetLength(FDevices,I);
    raise;
  end;
end;

function TExcVolume.DoIO(const Name: string; var R: TXDRequest; var Bytes: array of Byte;
                          sender: TPortDisk): Cardinal;
var I: Integer;
begin
  if (Name='') or (Name='/dev/') then Exit(K_no_entry);
  for I := 0 to High(FDevices) do
    if (Name=FDevices[I].Name) or (Name='/dev/'+FDevices[I].Name) then
    begin
      if FDevices[I].Driver.Data=nil then Exit(K_unsuitable);
      if FDevices[I].Mounted and ((sender=nil) or (sender<>FDevices[I].LinkDevice)) then Exit(K_busy);
      Exit(FDevices[I].Driver.DoIO(R,Bytes));
    end;
  Result := K_no_entry;
end;

function TExcVolume.Medium(const Name: string; var Data: TBytes; Op: TMediaOp): Cardinal;
var I: Integer;
begin
  for I := 0 to High(FDevices) do
    if (Name='/dev/'+FDevices[I].Name) and (FDevices[I].Driver.Data<>nil) then
    begin
      if FDevices[I].Mounted then Exit(K_busy);
      Exit(FDevices[I].Driver.Medium(Data,Op));
    end;
  Result := K_no_entry;
end;

procedure TExcVolume.SaveDevices;
var I: Integer;
    Stream: TBytesStream;
begin
  for I := 0 to High(FDevices) do
    if FDevices[I].SaveAs <> '' then
    begin
      if FDevices[I].Driver.Data=nil then FDevices[I].Disk.SaveNew(FDevices[I].SaveAs)
      else
      begin
        Stream := TBytesStream.Create(FDevices[I].Driver.Data);
        try SaveNewImage(Stream,FDevices[I].SaveAs) finally Stream.Free end;
      end;
    end;
end;

function TExcVolume.Device(Index: Integer): IExVolume;
begin
  if Index = 0 then Result := Self else Result := FDevices[Index-1].Ref;
end;

procedure TExcVolume.Track(const Chain: TDirectory; Delta: Integer);
var Node: TFileNode;
    D: TExcVolume;
    I: Integer;
begin
  for Node in Chain do
  begin
    D := Self;
    if Node.Device > 0 then D := FDevices[Node.Device-1].Disk;
    if Delta > 0 then
    begin
      I := Length(D.FCwdRefs);
      SetLength(D.FCwdRefs,I+1);
      D.FCwdRefs[I] := Node.Number;
    end
    else for I := High(D.FCwdRefs) downto 0 do
      if D.FCwdRefs[I] = Node.Number then
      begin
        Delete(D.FCwdRefs,I,1);
        Break;
      end;
  end;
end;

function TExcVolume.InUse(Number: Cardinal): Boolean;
var N: Cardinal;
begin
  if FDisk.OpenInodes.find(Number)<>nil then Exit(True);
  for N in FCwdRefs do if N = Number then Exit(True);
  Result := False;
end;

function TExcVolume.DiskTarget(const name: string; out target: TExcDisk;
                               out canWrite: Boolean): Cardinal;
var i: Integer;
begin
  target := nil;
  canWrite := False;
  if name='' then begin
    target := FDisk;
    canWrite := FWritable;
  end else begin
    i := 0;
    while (i<Length(FDevices)) and (FDevices[i].Name<>name) do Inc(i);
    if i=Length(FDevices) then Exit(K_no_entry);
    if FDevices[i].Mounted then Exit(K_busy);
    canWrite := FDevices[i].SaveAs<>'';
    if FDevices[i].Disk<>nil then target := FDevices[i].Disk.FDisk;
  end;
  if (target<>nil) and (target.FRootBound or not target.OpenInodes.empty) then Exit(K_busy);
  Result := K_ok;
end;

function TExcVolume.FormatDevice(const Name,LabelText: string; Stamp: Cardinal; Confirmed: Boolean): Cardinal;
var Media: ILiveDisk;
begin
  if Confirmed then begin
    Result := FormatDevice(Name,LabelText,Stamp,False,Media);
    if Result<>K_ok then Exit
  end;
  Result := FormatDevice(Name,LabelText,Stamp,Confirmed,Media)
end;

function TExcVolume.FormatDevice(const Name,LabelText: string; Stamp: Cardinal; Confirmed: Boolean; var Media: ILiveDisk): Cardinal;
var I: Integer; Fresh: TExcDisk;
begin
  if (Name='') or (Name='/dev/') then Exit(K_no_entry);
  for I := 0 to High(FDevices) do
    if (Name=FDevices[I].Name) or (Name='/dev/'+FDevices[I].Name) then
    begin
      if FDevices[I].Driver.Data<>nil then Exit(K_unsuitable);
      if FDevices[I].Mounted then Exit(K_busy);
      if (FDevices[I].Live=nil) and (FDevices[I].SaveAs='') then Exit(K_write_pro);
      { Keep the original media alive until the prompt has been answered.
        A detached device can be replaced under the same name while waiting. }
      if not Confirmed then Media := FDevices[I].Live
      else if Media<>FDevices[I].Live then Exit(K_not_ready);
      if Confirmed then
        try
          if Media<>nil then begin
            Fresh:=TExcDisk.Create(Media,16,True);
            try Fresh.MakeFS(LabelText,Stamp) finally Fresh.Free end;
            Exit(Media.Sync)
          end else FDevices[I].Disk.FDisk.MakeFS(LabelText,Stamp);
        except
          on EXDBadPath do Exit(K_bad_name);
          on EXDBusy do Exit(K_busy);
          on EStreamError do Exit(K_io_error);
          on EInOutError do Exit(K_io_error);
          on EXDTooLarge do Exit(K_too_large);
          on EOutOfMemory do Exit(K_no_memory);
        end;
      Exit(K_ok);
    end;
  Result := K_no_entry;
end;

{ EXC mount lifecycle. Raw device I/O stays in the XD driver. The
  generation in file handles identifies this attachment, not the host path. }
function TExcVolume.mount_super(readOnly: Boolean; out lab: string; slots: Integer): Cardinal;
begin
  if not FDisk.OpenInodes.empty or (Length(FCwdRefs)<>0) then Exit(K_busy);
  try
    FDisk.configure_cache(slots);
    FDisk.LoadSuper;
    lab := FDisk.VolumeLabel;
  except
    on EXDError do Exit(K_bad_fsys);
    on EStreamError do Exit(K_io_error);
    on EInOutError do Exit(K_io_error);
  end;
  Inc(LastGeneration);
  FGeneration := LastGeneration;
  FWritable := not readOnly;
  Result := K_ok;
end;

function TExcVolume.unmount_super: Cardinal;
begin
  if not FDisk.OpenInodes.empty or (Length(FCwdRefs)<>0) then Exit(K_busy);
  Result := FlushVolume;
end;

function TExcVolume.Attach(const Chain: TDirectory; const DeviceName: string;
                           ReadOnly: Boolean; out LabelText: string; link: TPortDisk): Cardinal;
var i: Integer; image: IBlockDevice; target,parent: TFileNode; hostVolume: TExcVolume;
    up: dnode; raw: array[0..63] of Byte absolute up; copied: Integer;
begin
  LabelText := '';
  if (DeviceName='') or (DeviceName='/dev/') then Exit(K_bad_name);
  if Length(Chain)<2 then Exit(K_busy);
  target := Chain[High(Chain)];
  parent := Chain[High(Chain)-1];
  if target.Kind<>nkDirectory then Exit(K_not_dir);
  if target.Number=0 then Exit(K_busy);
  if (target.Device<>parent.Device) or (target.Device<0) or
     (target.Device>Length(FDevices)) then Exit(K_xcross);
  hostVolume := Self;
  if target.Device>0 then begin
    if not FDevices[target.Device-1].Mounted then Exit(K_not_ready);
    hostVolume := FDevices[target.Device-1].Disk;
  end;
  if hostVolume.InUse(target.Number) then Exit(K_busy);
  { The on-disk parent of the mount point must be the directory visited
    by the caller. Do not follow an arbitrary inode supplied by the image. }
  Result := hostVolume.ReadAt(target,0,raw,0,SizeOf(up),copied);
  if Result<>K_ok then Exit;
  if (copied<>SizeOf(up)) or (up.name[0]<>'.') or (up.name[1]<>'.') or
     (up.name[2]<>#0) or (LEtoN(up.kind) and $17<>4) or
     (LEtoN(Cardinal(up.inod))<>parent.Number) then Exit(K_bad_fsys);
  i := 0;
  if (link<>nil) and Assigned(link.port.io) then begin
    { Registered drivers have no image entry. Keep device indices stable
      across detach, including when other volumes remain mounted. }
    while (i<Length(FDevices)) and
          ((FDevices[i].Name<>'') or FDevices[i].Mounted) do Inc(i);
    if i=Length(FDevices) then SetLength(FDevices,i+1);
  end else begin
    while (i<Length(FDevices)) and (FDevices[i].Name<>DeviceName) and
          ('/dev/'+FDevices[i].Name<>DeviceName) do Inc(i);
    if i=Length(FDevices) then Exit(K_no_entry);
  end;
  with FDevices[i] do begin
    if Mounted then Exit(K_busy);
    if (Driver.Data<>nil) and (link=nil) then begin
      if not ReadOnly and (SaveAs='') then Exit(K_write_pro);
      try
        Disk:=TExcVolume.CreateFat(Driver.Data,not ReadOnly)
      except
        on EXDError do Exit(K_bad_fsys)
      end;
      Ref:=Disk;
      LabelText:=Disk.FDisk.VolumeLabel
    end else if Live<>nil then begin
      if link<>nil then Exit(K_unsuitable);
      try
        Disk:=TExcVolume.Create(Live,not ReadOnly);
      except
        on EXDError do Exit(K_bad_fsys);
        on EStreamError do Exit(K_io_error);
      end;
      Ref:=Disk;
      Disk.FBacking:=Live;
      LabelText:=Disk.FDisk.VolumeLabel
    end else if link=nil then begin
      if Disk=nil then Exit(K_unsuitable);
      if not ReadOnly and (SaveAs='') then Exit(K_write_pro);
      Result := Disk.mount_super(ReadOnly,LabelText);
      if Result<>K_ok then Exit;
    end else begin
      image := nil;
      if Disk<>nil then image := Disk.FDisk.FDevice;
      Result := link.start(image,SaveAs<>'',ReadOnly);
      if Result<>K_ok then Exit;
      if Disk<>nil then begin
        Disk.FDisk.FDevice := link;
        Result := Disk.mount_super(ReadOnly,LabelText,link.owner.cacheSlots);
        if Result<>K_ok then begin Disk.FDisk.FDevice := image; Exit end;
      end else begin
        try
          Disk := TExcVolume.Create(link,not ReadOnly,link.owner.cacheSlots);
        except
          on EXDError do Exit(K_bad_fsys);
          on EStreamError do Exit(K_io_error);
          on EInOutError do Exit(K_io_error);
        end;
        Ref := Disk;
        LabelText := Disk.FDisk.VolumeLabel;
      end;
      Disk.FDisk.bind_cache(link);
      LinkDevice := link;
    end;
    HostChain := Copy(Chain);
    Track(HostChain,1);
    Mounted := True;
    Result := K_ok;
  end;
end;

function TExcVolume.Detach(const Point: TFileNode): Cardinal;
var image: IBlockDevice;
begin
  if (Point.Device<=0) or (Point.Device>Length(FDevices)) or (Point.Number<>0) then
    Exit(K_bad_parm);
  with FDevices[Point.Device-1] do begin
    if not Mounted then Exit(K_no_entry);
    Result := Disk.unmount_super;
    if Result<>K_ok then Exit;
    if LinkDevice<>nil then begin
      Result := LinkDevice.stop;
      if Result<>K_ok then Exit;
    end;
    if Disk.FDisk.FFat=nil then begin
      Disk.FDisk.EraseCache;
      Disk.FDisk.bind_cache(nil)
    end;
    Disk.FWritable := False;
    if LinkDevice<>nil then begin
      image := LinkDevice.backing;
      LinkDevice := nil;
      if image<>nil then Disk.FDisk.FDevice := image
      else begin Disk := nil; Ref := nil end;
    end;
    if (Driver.Data<>nil) or (Live<>nil) or (Name='') then begin
      if Disk<>nil then Disk.FBacking:=nil;
      Disk:=nil; Ref:=nil
    end;
    Track(HostChain,-1);
    HostChain := nil;
    Mounted := False;
  end;
end;

procedure TExcVolume.SaveNew(const Path: string);
begin
  FDisk.SaveNew(Path);
end;

function TExcVolume.DiskStats: TDiskStats;
var I: Integer;
    D: TDiskStats;
begin
  Result.CacheWords := Length(FDisk.FCache)*1024;
  Result.SectorsRead := LongInt(FDisk.SectorsRead);
  Result.SectorsWritten := LongInt(FDisk.SectorsWritten);
  Result.CachedReads := LongInt(FDisk.CacheHits);
  for I := 0 to High(FDevices) do
    if FDevices[I].Driver.Data<>nil then
    begin
      Inc(Result.SectorsRead,FDevices[I].Driver.SectorsRead);
      Inc(Result.SectorsWritten,FDevices[I].Driver.SectorsWritten);
    end
    else if FDevices[I].Mounted then
    begin
      D := FDevices[I].Disk.DiskStats;
      Inc(Result.CacheWords,D.CacheWords);
      Inc(Result.SectorsRead,D.SectorsRead);
      Inc(Result.SectorsWritten,D.SectorsWritten);
      Inc(Result.CachedReads,D.CachedReads);
    end;
end;

function TExcVolume.FlushVolume: Cardinal;
begin
  try
    if FDisk.FFat<>nil then Exit(K_ok);
    FDisk.Flush;
    if FBacking<>nil then Exit(FBacking.Sync);
    Result := K_ok;
  except
    on EXDBusy do Result := K_busy;
    on EStreamError do Result := K_io_error;
    on EInOutError do Result := K_io_error;
  end;
end;

function TExcVolume.DiskUsage(out Available,Used: Integer): Cardinal;
const BytesPerBlock = 4096;
var Blocks: Cardinal;
begin
  if FDisk.FFat<>nil then Exit(TFatImage(FDisk.FFat).usage(Available,Used));
  if FDisk.BlockCount > High(Integer) div BytesPerBlock then Exit(K_too_large);
  try
    Blocks := FDisk.FreeBlocks;
    Available := Blocks*BytesPerBlock;
    Used := (FDisk.BlockCount-Blocks)*BytesPerBlock;
    Result := K_ok;
  except
    on EXDError do Result := K_io_error;
  end;
end;

function TExcVolume.InodeUsage(out Available,Total: Cardinal): Cardinal;
var I,Bits: Cardinal;
begin
  if FDisk.FFat<>nil then Exit(K_unsuitable);
  Total := FDisk.InodeCount;
  Available := 0;
  try
    for I := 0 to CeilDiv(Total,32)-1 do begin
      FDisk.cached_read(FDisk.FInodeMap+Int64(I)*4,Bits,4);
      Bits := LEtoN(Bits);
      if (I=Total div 32) and (Total mod 32<>0) then
        Bits := Bits and ((Cardinal(1) shl (Total mod 32))-1);
      Inc(Available,PopCnt(Bits));
    end;
    Result := K_ok
  except
    on EXDError do Result := K_io_error;
  end
end;

function TExcVolume.Writable: Boolean;
begin
  Result := FWritable;
end;

function TExcVolume.Pin(const Node: TFileNode; Writer: Boolean; out State: TOpenState): Cardinal;
begin
  State := nil;
  if Writer and not FWritable then Exit(K_write_pro);
  try
    Result := FDisk.Pin(Node,Writer,State);
  except
    on EXDError do Result := K_bad_fsys;
    on EStreamError do Result := K_io_error;
  end;
end;

procedure TExcVolume.Unpin(State: TOpenState; Writer: Boolean);
begin
  FDisk.OpenInodes.close(State,Writer);
end;

function TExcVolume.Apply(var Change: TFileChange): Cardinal;
var held: TOpenState;
  procedure refresh(id: Cardinal);
  var state: TFileDesc;
  begin
    state:=FDisk.OpenInodes.find(id);
    if state<>nil then TFatImage(FDisk.FFat).inode(id,state.i)
  end;
begin
  Change.Applied := False;
  if not FWritable then Exit(K_write_pro);
  held := nil;
  if (Change.DstRows<>nil) and (Change.Replaced.Number<>0) then begin
    if Change.Replaced.Kind=nkFile then held := FDisk.OpenInodes.find(Change.Replaced.Number)
    else if InUse(Change.Replaced.Number) then Exit(K_busy);
  end;
  if (Change.Kind=ckRemove) and Change.Unlinked and (Change.Source.Kind=nkFile) then begin
    held := FDisk.OpenInodes.find(Change.Source.Number);
    Change.Unlinked := held<>nil;
  end;
  if ((held=nil) or (Change.Kind<>ckRemove)) and (Change.Kind in [ckMove,ckRename,ckRemove,ckInstall]) and InUse(Change.Source.Number) then Exit(K_busy);
  try
    if FDisk.FFat<>nil then begin
      if held<>nil then Exit(K_busy);
      Result:=TFatImage(FDisk.FFat).apply(Change);
      if Result=K_ok then begin
        if not (Change.Kind in [ckCreate,ckMkdir,ckRemove]) then refresh(Change.Source.Number);
        refresh(Change.FromDir); refresh(Change.ToDir)
      end;
      Exit
    end;
    FDisk.Apply(Change);
    Change.Applied := True;
    if held<>nil then held.unlinked := held.i.links=0;
    if FWriteThrough then begin
      { A failed flush must not repeat a committed discard on the next close.
        The inode number is already available for reuse. }
      if Change.Kind=ckDiscard then begin
        held := FDisk.OpenInodes.find(Change.Source.Number);
        if held<>nil then held.discarded := True;
      end;
      Exit(FlushVolume);
    end;
    Result := K_ok;
  except
    on EOutOfMemory do Result := K_no_memory;
    on EXDNoSpace do Result := K_no_space;
    on EXDNoInodes do Result := K_fsys_full;
    on EXDDuplicate do Result := K_duplicate;
    on EXDBadPath do Result := K_bad_name;
    on EXDBusy do Result := K_busy;
    on EXDTooLarge do Result := K_too_large;
    on EXDError do Result := K_bad_fsys;
    on EStreamError do Result := K_io_error;
    on EInOutError do Result := K_io_error;
  end;
end;

destructor TExcVolume.Destroy;
begin
  FDisk.Free;
  inherited Destroy;
end;

function TExcVolume.Attributes(Number: Cardinal; out Node: TFileNode): Cardinal;
begin
  try
    Node := FDisk.Attributes(Number);
    Result := K_ok;
  except
    on EXDError do Result := K_bad_fsys;
    on EStreamError do Result := K_io_error;
  end;
end;

function TExcVolume.Root(out Node: TFileNode): Cardinal;
begin
  try
    Node := FDisk.Find('/');
    Result := K_ok;
  except
    on EXDError do Result := K_bad_fsys;
    on EStreamError do Result := K_io_error;
    on EInOutError do Result := K_io_error;
  end;
end;

function TExcVolume.DirectoryBytes(Number: Cardinal; out Data: TBytes): Cardinal;
begin
  try
    Data := FDisk.DirectoryBytes(Number);
    Result := K_ok;
  except
    on EXDError do Result := K_bad_fsys;
    on EStreamError do Result := K_io_error;
    on EInOutError do Result := K_io_error;
  end;
end;

function TExcVolume.ResolveMount(var node: TFileNode): Cardinal;
var j: Integer; rootNode: TFileNode;
begin
  for j:=0 to High(FDevices) do
    if FDevices[j].Mounted and
       (node.Device=FDevices[j].HostChain[High(FDevices[j].HostChain)].Device) and
       (node.Number=FDevices[j].HostChain[High(FDevices[j].HostChain)].Number) then begin
      Result := FDevices[j].Ref.Root(rootNode);
      if Result<>K_ok then Exit;
      rootNode.Name := node.Name;
      rootNode.SortKey := node.SortKey;
      rootNode.Device := j+1;
      node := rootNode;
      Exit;
    end;
  Result := K_ok;
end;

function TExcVolume.List(Number: Cardinal; out Entries: TDirectory): Cardinal;
var i: Integer;
begin
  try
    Entries := FDisk.List(Number);
    for i:=0 to High(Entries) do begin
      Result := ResolveMount(Entries[i]);
      if Result<>K_ok then Exit;
    end;
    Result := K_ok;
  except
    on EXDError do Result := K_bad_fsys;
    on EStreamError do Result := K_io_error;
    on EInOutError do Result := K_io_error;
  end;
end;

function TExcVolume.ReadAt(const Node: TFileNode; Pos: Integer;
                              var Buf: array of Byte; Offset, Count: Integer;
                              out Copied: Integer): Cardinal;
begin
  try
    FDisk.ReadRange(Node.Number,Pos,Buf,Offset,Count,Copied);
    Result := K_ok;
  except
    on EXDNoData do Result := K_no_data;
    on EXDError do Result := K_bad_fsys;
    on EStreamError do Result := K_io_error;
    on EInOutError do Result := K_io_error;
  end;
end;
