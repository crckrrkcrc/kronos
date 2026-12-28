{ osFiles.copy_fname works on a single 32-byte Kronos name. }
function CopyFileName(const Source: RawByteString; Capacity: Integer; out Name: RawByteString): Cardinal;
var I: Integer;
begin
  Name := '';
  if Capacity<32 then Exit(K_bad_name);
  I := 1;
  while (I<=Length(Source)) and (Source[I]<>#0) do
  begin
    if (I>31) or (Source[I] in [' ','/',':','\']) then Exit(K_bad_name);
    Inc(I);
  end;
  if I=1 then Exit(K_bad_name);
  Name := Copy(Source,1,I-1);
  Result := K_ok;
end;

function TFileTable.ApplyChange(const disk: IExVolume; var change: TFileChange): Cardinal;
begin
  Result := disk.Apply(change);
  if Result<>K_ok then Exit;
  if SyncWrites then begin
    Result := disk.FlushVolume;
    if Result=K_ok then Exit;
  end;
  if Assigned(OnChange) then OnChange(disk);
end;

constructor TFileTable.Create(const Volume: IExVolume; User: TUserCode);
begin
  inherited Create;
  FVolume := Volume;
  FUser := User;
end;

procedure TFileTable.SetPrivilege(Enabled: Boolean);
begin
  FUser := PackUser(UserId(FUser),GroupId(FUser),Enabled);
end;

function TFileTable.IndependentTable: TFileTable;
begin
  Result := TFileTable.Create(FVolume,FUser);
end;

function TFileTable.Fork: TFileTable;
begin
  Result := TFileTable.Create(FVolume,FUser);
  Result.FCwd := Copy(FCwd);
  if FVolume <> nil then FVolume.Track(FCwd,1);
end;

destructor TFileTable.Destroy;
begin
  if FVolume <> nil then FVolume.Track(FCwd,-1);
  CloseAll;
  inherited Destroy;
end;

function TFileTable.GetCwd: UTF8String;
var I: Integer;
begin
  Result := '';
  for I := 1 to High(FCwd) do Result := Result + '/' + FCwd[I].Name;
  if Result = '' then Result := '/';
end;

function TFileTable.ListDir(const Node: TFileNode; out Entries: TDirectory): Cardinal;
var I: Integer;
begin
  Result := FVolume.Device(Node.Device).List(Node.Number,Entries);
  if (Result = K_ok) and (Node.Device <> 0) then
    for I := 0 to High(Entries) do begin
      Entries[I].Device := Node.Device;
      Result := FVolume.ResolveMount(Entries[I]);
      if Result<>K_ok then Exit;
    end;
end;

function TFileTable.DoIO(const Name: string; var R: TXDRequest; var Bytes: array of Byte): Cardinal;
begin
  if not SuperUser(FUser) then Result := K_sec_vio
  else if FVolume=nil then Result := K_not_ready
  else Result := FVolume.DoIO(Name,R,Bytes);
  R.Res := Result;
end;

function TFileTable.Medium(const Name: string; var Data: TBytes; Op: TMediaOp): Cardinal;
begin
  if not SuperUser(FUser) then Exit(K_sec_vio);
  if FVolume=nil then Exit(K_not_ready);
  Result := FVolume.Medium(Name,Data,Op);
end;

function TFileTable.PublishDisk(const Name: string; const Media: ILiveDisk): Cardinal;
begin
  if not SuperUser(FUser) then Exit(K_sec_vio);
  if FVolume=nil then Exit(K_not_ready);
  Result:=FVolume.PublishDisk(Name,Media)
end;

function TFileTable.WithdrawDisk(const Media: ILiveDisk): Cardinal;
begin
  if FVolume=nil then Exit(K_not_ready);
  Result:=FVolume.WithdrawDisk(Media)
end;

function TFileTable.FormatDevice(const Name,LabelText: string; Stamp: Cardinal; Confirmed: Boolean): Cardinal;
var Media: ILiveDisk;
begin
  if Confirmed then begin
    Result := FormatDevice(Name,LabelText,Stamp,False,Media);
    if Result<>K_ok then Exit
  end;
  Result := FormatDevice(Name,LabelText,Stamp,Confirmed,Media)
end;

function TFileTable.FormatDevice(const Name,LabelText: string; Stamp: Cardinal; Confirmed: Boolean; var Media: ILiveDisk): Cardinal;
begin
  if not SuperUser(FUser) then Exit(K_sec_vio);
  if FVolume=nil then Exit(K_not_ready);
  Result := FVolume.FormatDevice(Name,LabelText,Stamp,Confirmed,Media);
end;

function TFileTable.Mount(const Path,Name: string; ReadOnly: Boolean; out LabelText: string): Cardinal;
var Chain: TDirectory;
begin
  if not SuperUser(FUser) then Exit(K_sec_vio);
  Result := Resolve(Path,Chain);
  if Result <> K_ok then Exit;
  if Length(Chain) = 1 then Exit(K_busy);
  Result := FVolume.Attach(Chain,Name,ReadOnly,LabelText);
end;

function TFileTable.Unmount(const Path: string): Cardinal;
var Chain: TDirectory;
begin
  if not SuperUser(FUser) then Exit(K_sec_vio);
  Result := Resolve(Path,Chain);
  if Result = K_ok then Result := FVolume.Detach(Chain[High(Chain)]);
end;

function TFileTable.Stat(const Path: UTF8String; out Node: TFileNode): Cardinal;
var Chain: TDirectory;
begin
  Result := Resolve(Path,Chain);
  if Result=K_ok then Node := Chain[High(Chain)];
end;

function TFileTable.StatForChange(const Path: UTF8String; var Node: TFileNode;
                                  var VolumeGeneration: Cardinal; CheckPrevious: Boolean): Cardinal;
var Current: TFileNode;
    Mounted: Cardinal;
begin
  Result := Stat(Path,Current);
  if Result<>K_ok then Exit;
  { A remount can reuse the same device slot and identical inode metadata. }
  Mounted := FVolume.Device(Current.Device).Generation;
  if CheckPrevious and ((VolumeGeneration<>Mounted) or (Node.Device<>Current.Device) or
     (Node.Number<>Current.Number) or (Node.Generation<>Current.Generation) or
     (Node.Protection<>Current.Protection)) then Exit(K_busy);
  Node := Current;
  VolumeGeneration := Mounted;
end;

function TFileTable.Resolve(const Path: UTF8String; out Chain: TDirectory): Cardinal;
begin
  Result := ResolveFrom(FCwd,Path,Chain);
end;

function TFileTable.ResolveFrom(const Base: TDirectory; const Path: UTF8String; out Chain: TDirectory): Cardinal;
var Part: UTF8String;
    Entries: TDirectory;
    Item, Parent: TFileNode;
    Found: Boolean;
begin
  if FVolume = nil then Exit(K_not_ready);
  if (Path = '') or (Pos(#0,Path) <> 0) then Exit(K_bad_name);
  if (Path[1] = '/') or (Length(Base) = 0) then
  begin
    SetLength(Chain,1);
    Result := FVolume.Root(Chain[0]);
    if Result <> K_ok then Exit;
  end
  else Chain := Copy(Base);
  if not CanRead(FUser,Chain[High(Chain)].Protection) then Exit(K_sec_vio);
  for Part in string(Path).Split(['/']) do
  begin
    Parent := Chain[High(Chain)];
    if Parent.Kind <> nkDirectory then Exit(K_not_dir);
    if (Part = '') or (Part = '.') then Continue;
    if Part = '..' then
    begin
      { Follow the visited path, never an untrusted parent inode on disk. }
      if Length(Chain) > 1 then SetLength(Chain,High(Chain));
      Continue;
    end;
    Result := ListDir(Parent,Entries);
    if Result <> K_ok then Exit;
    Found := False;
    for Item in Entries do
      if (Item.Name = Part) or (Parent.DosNames and SameText(Item.Name,Part)) then
      begin
        if not CanRead(FUser,Item.Protection) then Exit(K_sec_vio);
        SetLength(Chain,Length(Chain)+1);
        Chain[High(Chain)] := Item;
        Found := True;
        Break;
      end;
    if not Found then Exit(K_no_entry);
  end;
  Result := K_ok;
end;

function TFileTable.LinkOpen(H: TExHandle; const Target: UTF8String; Hidden: Boolean): Cardinal;
var C: TFileChange;
    Parent: TFileNode;
    Dir: UTF8String;
    P,I: Integer;
    Chain: TDirectory;
begin
  C := Default(TFileChange);
  Result := Describe(H,C.Source);
  if Result<>K_ok then Exit;
  if (C.Source.Kind<>nkFile) and (C.Source.Links<>0) then Exit(K_is_dir);
  if (C.Source.Number<3) or C.Source.IsSystem then Exit(K_sec_vio);
  P := LastDelimiter('/',Target);
  C.NewName := Copy(Target,P+1,Length(Target));
  if (C.NewName='') or (C.NewName='.') or (C.NewName='..') then Exit(K_bad_name);
  if P=0 then Dir := '.' else Dir := Copy(Target,1,P);
  Result := Resolve(Dir,Chain);
  if Result<>K_ok then Exit;
  Parent := Chain[High(Chain)];
  I := Find(H);
  if FOpen[I].State.Unlinked and (C.Source.Kind=nkDirectory) and
     (FOpen[I].Chain[High(FOpen[I].Chain)-1].Number<>Parent.Number) then Exit(K_bad_parm);
  if Parent.Kind<>nkDirectory then Exit(K_not_dir);
  if Parent.Device<>C.Source.Device then Exit(K_xcross);
  if not CanWrite(FUser,Parent.Protection) then Exit(K_sec_vio);
  C.Kind := ckLink;
  C.ToDir := Parent.Number;
  C.Hidden := Hidden;
  Result := ApplyChange(FVolume.Device(Parent.Device),C);
  if (Result=K_ok) or C.Applied then MarkLinked(H,C.NewName,Hidden);
end;

procedure TFileTable.MarkLinked(h: TExHandle; const name: UTF8String; hidden: Boolean);
var i: Integer;
begin
  i := Find(h);
  if (i<0) or not FOpen[i].State.Unlinked then Exit;
  FOpen[i].State.Unlinked := False;
  FOpen[i].Node.Name := name;
  FOpen[i].Node.Hidden := hidden;
  FOpen[i].Flags := FOpen[i].Flags or (Ord(hidden) shl 10);
  if FOpen[i].Node.Kind=nkDirectory then
    FOpen[i].Chain[High(FOpen[i].Chain)] := FOpen[i].Node;
end;

function TFileTable.HasAncestor(dir: TExHandle; const node: TFileNode; immediate: Boolean): Boolean;
var i: Integer; ancestor: TFileNode;
begin
  i := Find(dir);
  if i<0 then Exit(False);
  if immediate then begin
    if Length(FOpen[i].Chain)<2 then Exit(False);
    ancestor := FOpen[i].Chain[High(FOpen[i].Chain)-1];
    Exit((ancestor.Device=node.Device) and (ancestor.Number=node.Number));
  end;
  for ancestor in FOpen[i].Chain do
    if (ancestor.Device=node.Device) and (ancestor.Number=node.Number) then Exit(True);
  Result := False;
end;

function TFileTable.PinChild(dir: TExHandle; const node: TFileNode; flags: Cardinal; out h: TExHandle): Cardinal;
var i,j: Integer; chain: TDirectory;
begin
  h := 0;
  i := Find(dir);
  if i<0 then Exit(K_bad_desc);
  if FOpen[i].Node.Kind<>nkDirectory then Exit(K_not_dir);
  if not CanRead(FUser,node.Protection) then Exit(K_sec_vio);
  { EXC _open shares the live file across hard links. Check access first.
    Keep directory chains and independent streaming writers separate. }
  if node.Kind=nkFile then
    for j:=0 to High(FOpen) do
      if not FOpen[j].State.discarded and not FOpen[j].Writer and (FOpen[j].Node.Device=node.Device) and
         (FOpen[j].Node.Number=node.Number) and
         (FOpen[j].Node.Generation=node.Generation) then begin
        Result := Reopen(FOpen[j].Handle);
        if Result=K_ok then begin
          h := FOpen[j].Handle;
          FOpen[j].Flags := FOpen[j].Flags or (flags and $238) or (Ord(node.Hidden) shl 10);
        end;
        Exit;
      end;
  chain := Copy(FOpen[i].Chain);
  SetLength(chain,Length(chain)+1);
  chain[High(chain)] := node;
  Result := PinChain(chain,False,flags,h);
end;

function TFileTable.MakeDir(const Path: UTF8String; Hidden: Boolean; Mask: Cardinal): Cardinal;
begin
  Result := Edit(ckMkdir,'',Path,nil,0,Hidden,Mask);
end;

function TFileTable.MakeNode(const Path: UTF8String; const DeviceName: RawByteString; Mask: Cardinal): Cardinal;
var Data: TBytes;
begin
  if (DeviceName='') or (Length(DeviceName)>31) or (Pos(#0,DeviceName)<>0) then Exit(K_bad_name);
  SetLength(Data,Length(DeviceName));
  Move(DeviceName[1],Data[0],Length(Data));
  if SuperUser(FUser) then Mask := Mask and $CFFF else Mask := Mask and $FFF;
  Result := Edit(ckNode,'',Path,Data,Length(Data),False,Mask);
end;

function TFileTable.Protect(var Node: TFileNode; Value: Cardinal; Owner: Boolean): Cardinal;
var C: TFileChange;
    Admin: Boolean;
begin
  if (FVolume=nil) or (Node.Kind=nkEscape) then Exit(K_bad_desc);
  Admin := SuperUser(FUser);
  if not Admin and (UserId(Node.Protection shr 16)<>UserId(FUser)) then Exit(K_sec_vio);
  C := Default(TFileChange);
  C.Kind := ckProtect;
  C.Source := Node;
  if Owner then
  begin
    Value := Value and $7F7F;
    if (Value=0) and not Admin then Exit(K_su_only);
    C.Protection := (Node.Protection and $FFFF) or (Value shl 16);
  end
  else if Admin then C.Protection := (Node.Protection and $FFFF0000) or (Value and $CFFF)
  else C.Protection := (Node.Protection and $FFFFF000) or (Value and $FFF);
  Result := ApplyChange(FVolume.Device(Node.Device),C);
  if Result=K_ok then Node.Protection := C.Protection;
end;

function TFileTable.CopyFile(const Source,Target: UTF8String; Options: TCopyOptions;
                           Owner: Integer; out Copied: Boolean): Cardinal;
var Src,Parent,Dest: TFileNode;
    C: TFileChange;
    Dir: UTF8String;
    Disk: IExVolume;
    Buf: TBytes;
    P,N,Got: Integer;
begin
  Copied := False;
  Result := Stat(Source,Src);
  if Result<>K_ok then Exit;
  if Src.Kind<>nkFile then Exit(K_inv_op);
  if Src.Size>MaxFileBytes then Exit(K_too_large);
  C := Default(TFileChange);
  P := LastDelimiter('/',Target);
  C.NewName := Copy(Target,P+1,Length(Target));
  if (C.NewName='') or (C.NewName='.') or (C.NewName='..') then Exit(K_bad_name);
  if P=0 then Dir := '.' else Dir := Copy(Target,1,P);
  Result := Stat(Dir,Parent);
  if Result<>K_ok then Exit;
  if Parent.Kind<>nkDirectory then Exit(K_not_dir);
  Disk := FVolume.Device(Parent.Device);
  C.ToDir := Parent.Number;
  C.Protection := (Cardinal(FUser and $7F7F) shl 16) or $FA0;
  Result := Stat(Target,Dest);
  case Result of
    K_ok: begin
      if coExclusive in Options then Exit(K_ok);
      if Dest.Kind<>nkFile then Exit(K_inv_op);
      if (Src.Device=Dest.Device) and (Src.Number=Dest.Number) then Exit(K_bad_parm);
      if (Dest.Device<>Parent.Device) or Dest.IsSystem or (Dest.Number<3) then Exit(K_busy);
      if not CanWrite(FUser,Dest.Protection) then Exit(K_sec_vio);
      C.Kind := ckInstall;
      C.Source := Dest;
      if coInPlace in Options then C.Protection := Dest.Protection;
    end;
    K_no_entry: begin
      if coOnlyExisting in Options then Exit(K_ok);
      C.Kind := ckCreate;
    end;
  else Exit end;
  if not Disk.Writable then Exit(K_write_pro);
  if ((C.Kind=ckCreate) or not (coInPlace in Options)) and
     not CanWrite(FUser,Parent.Protection) then Exit(K_sec_vio);
  if coRights in Options then Owner := (Src.Protection shr 16) and $7F7F;
  if Owner>=0 then
  begin
    if not SuperUser(FUser) and ((Owner<>(FUser and $7F7F)) or
       (UserId(C.Protection shr 16)<>UserId(FUser))) then Exit(K_sec_vio);
    C.Protection := (C.Protection and $FFFF) or (Cardinal(Owner and $7F7F) shl 16);
    if coRights in Options then
    begin
      C.Protection := (C.Protection and $FFFF0000) or (Src.Protection and $CFFF);
      if not SuperUser(FUser) then C.Protection := C.Protection and $FFFF0FFF;
    end;
  end;
  C.CopyOptions := Options;
  C.Hidden := coHidden in Options;
  C.Created := Src.Created;
  C.Modified := Src.Modified;
  SetLength(C.Data,Src.Size);
  Result := FVolume.Device(Src.Device).ReadAt(Src,0,C.Data,0,Length(C.Data),C.DataSize);
  if Result<>K_ok then Exit;
  if C.DataSize<>Length(C.Data) then Exit(K_io_error);
  Result := ApplyChange(Disk,C);
  if Result<>K_ok then Exit;
  if coVerify in Options then
  begin
    Result := Stat(Target,Dest);
    if Result<>K_ok then Exit;
    if Dest.Size<>Src.Size then Exit(K_chk_err);
    SetLength(Buf,65536);
    P := 0;
    while P<C.DataSize do
    begin
      N := C.DataSize-P;
      if N>Length(Buf) then N := Length(Buf);
      Result := Disk.ReadAt(Dest,P,Buf,0,N,Got);
      if Result<>K_ok then Exit;
      if (Got<>N) or not CompareMem(@Buf[0],@C.Data[P],N) then Exit(K_chk_err);
      Inc(P,N);
    end;
  end;
  Copied := True;
end;

function TFileTable.Change(Kind: TChangeKind; const Source,Target: UTF8String; Hidden: Boolean): Cardinal;
begin
  if Kind in [ckCreate,ckInstall,ckRewrite,ckProtect,ckTimes,ckNode,ckDiscard,ckPatch,ckExtend,ckCut,ckSetEOF] then Exit(K_inv_op);
  Result := Edit(Kind,Source,Target,nil,0,Hidden);
end;

function TFileTable.Unlink(const Path: UTF8String): Cardinal;
begin
  { Native osFiles allows the last directory link to disappear while
    the file is open. BIO Change(ckRemove) keeps its busy check. }
  Result := Edit(ckRemove,Path,'',nil,0,False,0,-1,-1,True);
end;

function TFileTable.CheckCreate(const Path: UTF8String): Cardinal;
begin
  Result := Edit(ckCreate,'',Path,nil,-1);
end;

function TFileTable.CreateData(const Path: UTF8String; const Data: TBytes; DataSize: Integer; Hidden: Boolean; Created,Modified: Int64; Mask: Cardinal): Cardinal;
begin
  Result := Edit(ckCreate,'',Path,Data,DataSize,Hidden,Mask,Created,Modified);
end;

function TFileTable.Edit(Kind: TChangeKind; const Source,Target: UTF8String;
                       const Data: TBytes; DataSize: Integer; Hidden: Boolean;
                       NodeMask: Cardinal; Created,Modified: Int64; DeferRemoval: Boolean): Cardinal;
var C: TFileChange;
    Chain: TDirectory;
    Item,Parent: TFileNode;
    Name,Dir: UTF8String;
    I: Integer;

  function ParentOf(const Path: UTF8String): Cardinal;
  var P: Integer;
  begin
    P := LastDelimiter('/',Path);
    Name := Copy(Path,P+1,Length(Path));
    if (Name = '') or (Name = '.') or (Name = '..') or (Pos(#0,Name) <> 0) then
      Exit(K_bad_name);
    if P = 0 then Dir := '.' else Dir := Copy(Path,1,P);
    Result := Resolve(Dir,Chain);
    if Result <> K_ok then Exit;
    Parent := Chain[High(Chain)];
    if Parent.Kind <> nkDirectory then Exit(K_not_dir);
  end;

begin
  if FVolume = nil then Exit(K_not_ready);

  C := Default(TFileChange);
  C.Kind := Kind;
  C.Hidden := Hidden;
  C.Data := Data;
  C.DataSize := DataSize;
  if (Created>High(Cardinal)) or (Modified>High(Cardinal)) then Exit(K_bad_parm);
  if Created>=0 then begin Include(C.CopyOptions,coCreated); C.Created := Created end;
  if Modified>=0 then begin Include(C.CopyOptions,coModified); C.Modified := Modified end;
  { BIO default creation mask. Never inherit the caller's privilege bit. }
  C.Protection := (Cardinal(FUser and $7F7F) shl 16) or $FA0;
  if Kind in [ckCreate,ckNode,ckMkdir] then
  begin
    if SuperUser(FUser) then NodeMask := NodeMask and $CFFF else NodeMask := NodeMask and $FFF;
    C.Protection := (C.Protection and $FFFF0000) or NodeMask;
  end;
  if not (Kind in [ckMkdir,ckCreate,ckNode]) then
  begin
    Result := ParentOf(Source);
    if Result <> K_ok then Exit;
    C.FromDir := Parent.Number;
    if (Kind <> ckCopy) and not FVolume.Device(Parent.Device).Writable then Exit(K_write_pro);
    if (Kind <> ckCopy) and not CanWrite(FUser,Parent.Protection) then Exit(K_sec_vio);
    Result := Resolve(Source,Chain);
    if Result <> K_ok then Exit;
    C.Source := Chain[High(Chain)];
    if C.Source.Device <> Parent.Device then Exit(K_busy);
    if (C.Source.Kind=nkEscape) and (Kind<>ckRemove) then Exit(K_inv_op);
    if (Kind in [ckCopy,ckLink]) and (C.Source.Kind = nkDirectory) then Exit(K_is_dir);
    if Kind <> ckCopy then
    begin
      if C.Source.Number < 3 then Exit(K_sec_vio);
      for Item in FCwd do
        if (Item.Device = C.Source.Device) and (Item.Number = C.Source.Number) then Exit(K_busy);
      C.Unlinked := DeferRemoval and (Kind=ckRemove) and (C.Source.Kind=nkFile);
      if not C.Unlinked then
        for I := 0 to High(FOpen) do
          if not FOpen[I].State.discarded and (FOpen[I].Node.Device = C.Source.Device) and
             (FOpen[I].Node.Number = C.Source.Number) then Exit(K_busy);
    end;
  end;
  if Kind <> ckRemove then
  begin
    if Target = '' then Exit(K_bad_name);
    Result := Resolve(Target,Chain);
    if Result = K_ok then
    begin
      Parent := Chain[High(Chain)];
      if (Kind in [ckMkdir,ckCreate,ckNode,ckLink,ckRename]) or (Parent.Kind <> nkDirectory) then Exit(K_duplicate);
      Name := C.Source.Name;
    end
    else if Result = K_no_entry then
    begin
      Result := ParentOf(Target);
      if Result <> K_ok then Exit;
    end
    else Exit;
    if not FVolume.Device(Parent.Device).Writable then Exit(K_write_pro);
    if (Kind in [ckLink,ckRename]) and (C.Source.Device<>Parent.Device) then Exit(K_xcross);
    if (Kind = ckMove) and (C.Source.Device <> Parent.Device) then Exit(K_inv_op);
    if not CanWrite(FUser,Parent.Protection) then Exit(K_sec_vio);
    if (Kind in [ckMove,ckRename]) and (C.Source.Kind = nkDirectory) then
      for Item in Chain do
        if (Item.Device = C.Source.Device) and (Item.Number = C.Source.Number) then Exit(K_bad_parm);
    C.ToDir := Parent.Number;
    C.NewName := Name;
  end;
  if (Kind = ckCreate) and (DataSize = -1) then Exit(K_ok);
  if (Kind = ckCopy) and (C.Source.Device <> Parent.Device) then
  begin
    if C.Source.Size > MaxFileBytes then Exit(K_too_large);
    C.Kind := ckCreate;
    SetLength(C.Data,C.Source.Size);
    Result := FVolume.Device(C.Source.Device).ReadAt(C.Source,0,C.Data,0,Length(C.Data),C.DataSize);
    if Result <> K_ok then Exit;
    if C.DataSize <> Length(C.Data) then Exit(K_io_error);
  end;
  Result := ApplyChange(FVolume.Device(Parent.Device),C);
end;

function TFileTable.ChDir(const Path: UTF8String): Cardinal;
var Chain: TDirectory;
begin
  Result := Resolve(Path,Chain);
  if Result <> K_ok then Exit;
  if Chain[High(Chain)].Kind <> nkDirectory then Exit(K_not_dir);
  FVolume.Track(FCwd,-1);
  FCwd := Chain;
  FVolume.Track(FCwd,1);
end;

function TFileTable.OpenDir(const Path: UTF8String; out H: TExHandle): Cardinal;
begin
  Result := Acquire(Path,True,False,H);
end;

function TFileTable.DiskStats: TDiskStats;
begin
  if FVolume = nil then Exit(Default(TDiskStats));
  Result := FVolume.DiskStats;
end;

function TFileTable.Flush(H: TExHandle): Cardinal;
var node: TFileNode; pin: TOpenState; savedRevision: QWord;
begin
  Result := Describe(H,node);
  if Result<>K_ok then Exit;
  pin := PinnedInode(H);
  savedRevision := pin.attrRevision;
  Result := FVolume.Device(node.Device).FlushVolume;
  if Result<>K_ok then Exit;
  if PinnedInode(H)<>pin then Exit(K_bad_desc);
  if pin.flushedRevision<savedRevision then
    pin.flushedRevision := savedRevision;
end;

function TFileTable.DiskUsage(H: TExHandle; out Available,Used: Integer): Cardinal;
var I: Integer;
begin
  I := Find(H);
  if I < 0 then Exit(K_bad_desc);
  if FOpen[I].Node.Kind <> nkDirectory then Exit(K_not_dir);
  Result := FVolume.Device(FOpen[I].Node.Device).DiskUsage(Available,Used);
end;

function TFileTable.VolumeUsage(const Name: string; out Blocks,FreeBlocks,Files,FreeFiles: Cardinal): Cardinal;
var H: TExHandle;
    Available,Used: Integer;
    Node: TFileNode;
    Disk: IExVolume;
begin
  Result := OpenDir(Name,H);
  if Result<>K_ok then Exit;
  try
    Result := Describe(H,Node);
    if Result<>K_ok then Exit;
    Disk := FVolume.Device(Node.Device);
    Result := Disk.DiskUsage(Available,Used);
    if Result<>K_ok then Exit;
    FreeBlocks := Available div BlockSize;
    Blocks := FreeBlocks+Cardinal(Used div BlockSize);
    Result := Disk.InodeUsage(FreeFiles,Files);
  finally Close(H) end;
end;

{ osFiles.read_dir returns the on-disk dnode array, including deleted
  slots and the parent. ListDir is a filtered view for path resolution. }
function TFileTable.ReadDirBytes(H: TExHandle; out Data: TBytes): Cardinal;
var Node: TFileNode;
begin
  Result := Describe(H,Node);
  if Result<>K_ok then Exit;
  if Node.Kind<>nkDirectory then Exit(K_not_dir);
  if not CanRead(FUser,Node.Protection) then Exit(K_sec_vio);
  if Node.Size>MaxFileBytes then Exit(K_too_large);
  Result := FVolume.Device(Node.Device).DirectoryBytes(Node.Number,Data);
end;

function TFileTable.ReadDir(H: TExHandle; out Entries: TDirectory): Cardinal;
var I: Integer;
begin
  I := Find(H);
  if I < 0 then Exit(K_bad_desc);
  if FOpen[I].Node.Kind <> nkDirectory then Exit(K_not_dir);
  Result := ListDir(FOpen[I].Node,Entries);
end;

function TFileTable.Open(const Path: UTF8String; out H: TExHandle): Cardinal;
begin
  Result := Acquire(Path,False,False,H);
end;

function TFileTable.OpenWriter(const Path: UTF8String; out H: TExHandle): Cardinal;
begin
  Result := Acquire(Path,False,True,H);
end;

function TFileTable.OpenRedirect(const Path: UTF8String; Mode: TRedirectMode;
    out H: TExHandle; out Data: TBytes; out Len: Integer; out Dirty: Boolean): Cardinal;
var count: Integer;
begin
  Data := nil; Len := 0; Dirty := False;
  if Mode=redirectRead then Result := Open(Path,H)
  else begin
    Result := OpenWriter(Path,H);
    if Result=K_no_entry then begin
      { A zero handle defers creation until BIO commits the command. }
      Result := CheckCreate(Path);
      Dirty := Result=K_ok;
      Exit;
    end;
  end;
  if Result<>K_ok then Exit;
  try
    Result := Size(H,Len);
    if Result<>K_ok then Exit;
    case Mode of
      redirectReplace: begin
        { Keep the writer pin, without reading the file being replaced. }
        Dirty := Len>0;
        Len := 0;
      end;
      redirectAppend: if Len>0 then begin
        SetLength(Data,Len);
        count := Len;
        Result := Read(H,0,Data,0,count);
        if (Result=K_ok) and (count<>Len) then Result := K_no_data;
      end;
    end;
  finally
    if Result<>K_ok then begin Close(H); H := 0 end;
  end;
end;

function TFileTable.Rewrite(H: TExHandle; const Data: TBytes; DataSize: Integer): Cardinal;
var I: Integer;
begin
  I := Find(H);
  if I < 0 then Exit(K_bad_desc);
  if not FOpen[I].Writer then Exit(K_sec_vio);
  Result := CommitRewrite(FOpen[I].Node,FOpen[I].State,Data,DataSize);
end;

function TFileTable.CommitRewrite(const Node: TFileNode; Pin: TOpenState; const Data: TBytes; DataSize: Integer): Cardinal;
var C: TFileChange;
begin
  C := Default(TFileChange);
  C.Kind := ckRewrite;
  C.Source := Node;
  C.Data := Data;
  C.DataSize := DataSize;
  Result := ApplyChange(FVolume.Device(C.Source.Device),C);
  if (Result=K_ok) or C.Applied then
  begin
    Pin.Reserved := Length(Data);
    Inc(Pin.Revision);
  end;
end;

function TFileTable.Acquire(const Path: UTF8String; Directory,Writer: Boolean;
                          out H: TExHandle): Cardinal;
var Chain: TDirectory;
    Node: TFileNode;
begin
  H := 0;
  Result := Resolve(Path,Chain);
  if Result <> K_ok then Exit;
  Node := Chain[High(Chain)];
  if Directory and (Node.Kind <> nkDirectory) then Exit(K_not_dir);
  if not Directory and (Node.Kind = nkDirectory) then Exit(K_is_dir);
  Result := PinChain(Chain,Writer,0,H);
end;

{$I exanonymous.inc}

function TFileTable.ChildPath(Dir: TExHandle; const Name: UTF8String; out Path: UTF8String): Cardinal;
var I,J: Integer;
    Parent: TFileNode;
begin
  I := Find(Dir);
  if I<0 then Exit(K_bad_desc);
  if FOpen[I].Node.Kind<>nkDirectory then Exit(K_not_dir);
  if FOpen[I].State.Unlinked then Exit(K_busy);
  if (Name='') or (Name='.') or (Name='..') or (Pos('/',Name)<>0) then Exit(K_bad_name);
  Path := '/';
  for J := 1 to High(FOpen[I].Chain) do Path := Path+FOpen[I].Chain[J].Name+'/';
  Result := Stat(Path,Parent);
  if Result<>K_ok then Exit;
  if (Parent.Device<>FOpen[I].Node.Device) or (Parent.Number<>FOpen[I].Node.Number) then Exit(K_busy);
  Path := Path+Name;
end;

{ Stage the whole XD replacement while holding the same writer pin as BIO.
  Readers observe the new revision only after the volume accepts the change. }
function TFileTable.WriteAt(H: TExHandle; Pos: Integer; const Data: TBytes): Cardinal;
var Node: TFileNode;
    Volume: IExVolume;
    Pin: TOpenState;
    C: TFileChange;
begin
  Result := Describe(H,Node);
  if Result<>K_ok then Exit;
  if Node.Kind=nkDirectory then Exit(K_is_dir);
  if Node.Kind<>nkFile then Exit(K_unsuitable);
  if Pos<0 then Exit(K_bad_parm);
  if Length(Data)=0 then Exit(K_bad_parm);
  if (Node.Number<3) or Node.IsSystem or not CanWrite(FUser,Node.Protection) then Exit(K_sec_vio);
  if (Node.Size>MaxFileBytes) or (Int64(Pos)+Length(Data)>MaxFileBytes) then Exit(K_too_large);
  Volume := FVolume.Device(Node.Device);
  Result := Volume.Pin(Node,True,Pin);
  if Result<>K_ok then Exit;
  try
    C := Default(TFileChange);
    C.Kind := ckPatch;
    C.Source := Node;
    C.Position := Pos;
    C.Data := Data;
    Result := ApplyChange(Volume,C);
    if (Result=K_ok) or C.Applied then begin
      if Pin.Size>Pin.Reserved then Pin.Reserved := Pin.Size;
      Inc(Pin.Revision);
      if (Result=K_ok) and (State(H) and ($10 or $20)<>0) then Result := Volume.FlushVolume;
    end;
  finally Volume.Unpin(Pin,True) end;
end;

function TFileTable.OpenAt(Dir: TExHandle; const Name: UTF8String; Flags: Cardinal; out H: TExHandle): Cardinal;
var I: Integer;
    Chain: TDirectory;
    Parent: TFileNode;
begin
  H := 0;
  I := Find(Dir);
  if I<0 then Exit(K_bad_desc);
  if FOpen[I].Node.Kind<>nkDirectory then Exit(K_not_dir);
  if FOpen[I].State.Unlinked then Exit(K_busy);
  if (Name='') or (Pos('/',Name)<>0) or (Pos(#0,Name)<>0) then Exit(K_bad_name);
  Result := Describe(Dir,Parent);
  if Result<>K_ok then Exit;
  if not CanRead(FUser,Parent.Protection) then Exit(K_sec_vio);
  { OpenAt is the single-component osFiles interface. Only the path
    resolver normalizes a standalone dot to the current directory. }
  if Name='.' then Exit(K_no_entry);
  Result := ResolveFrom(FOpen[I].Chain,Name,Chain);
  if Result<>K_ok then Exit;
  { Refresh permissions when walking back to a retained ancestor. }
  if Name='..' then
  begin
    I := High(Chain);
    Result := FVolume.Device(Chain[I].Device).Attributes(Chain[I].Number,Parent);
    if Result<>K_ok then Exit;
    if not CanRead(FUser,Parent.Protection) then Exit(K_sec_vio);
    Chain[I].Protection := Parent.Protection;
    Exit(PinChain(Chain,False,Flags,H));
  end;
  Result := PinChild(Dir,Chain[High(Chain)],Flags,H);
end;

function TFileTable.SetTime(var Node: TFileNode; Creation: Boolean; Value: Cardinal): Cardinal;
var C: TFileChange;
begin
  if (FVolume=nil) or (Node.Kind=nkEscape) then Exit(K_bad_desc);
  if not SuperUser(FUser) and (UserId(FUser)<>UserId(Node.Protection shr 16)) then Exit(K_sec_vio);
  C := Default(TFileChange);
  C.Kind := ckTimes;
  C.Source := Node;
  C.Created := Node.Created;
  C.Modified := Node.Modified;
  if Creation then C.Created := Value else C.Modified := Value;
  Result := ApplyChange(FVolume.Device(Node.Device),C);
  if Result=K_ok then
  begin
    Node.Created := C.Created;
    Node.Modified := C.Modified;
  end;
end;

function TFileTable.Protection(H: TExHandle; out Bits: Cardinal): Cardinal;
var Node: TFileNode;
begin
  Result := Describe(H,Node);
  if Result=K_ok then Bits := Node.Protection;
end;
