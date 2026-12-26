function TFileTable.Find(H: TExHandle; Closing: Boolean): Integer;
begin
  for Result := 0 to High(FOpen) do
    if (FOpen[Result].Handle=H) and (Closing or not FOpen[Result].State.discarded) then Exit;
  Result := -1;
end;

function TFileTable.References(H: TExHandle): Integer;
var i: Integer;
begin
  i := Find(H);
  if i<0 then Exit(0);
  Result := FOpen[i].Opens;
end;

procedure TFileTable.CloseAll;
var i: Integer;
begin
  while Length(FOpen)>0 do begin
    i := High(FOpen);
    FOpen[i].Opens := 1;
    { During teardown there is no caller left to retry a failed discard. }
    if Close(FOpen[i].Handle)<>K_ok then DropPin(i);
  end;
end;

function TFileTable.PinChain(const Chain: TDirectory; Writer: Boolean; Flags: Cardinal; out H: TExHandle): Cardinal;
var Node: TFileNode;
    I: Integer;
begin
  H := 0;
  if FLast = High(TExHandle) then Exit(K_not_enough);
  Node := Chain[High(Chain)];
  if (Node.Kind=nkEscape) and (Node.Links<>0) then Exit(K_inv_op);
  if Writer and ((Node.Number < 3) or not CanWrite(FUser,Node.Protection)) then Exit(K_sec_vio);
  I := Length(FOpen);
  SetLength(FOpen,I+1);
  Result := FVolume.Device(Node.Device).Pin(Node,Writer,FOpen[I].State);
  if Result <> K_ok then
  begin
    SetLength(FOpen,I);
    Exit;
  end;
  FOpen[I].Writer := Writer;
  FOpen[I].Opens := 1;
  FOpen[I].Flags := (Flags and $238) or (Ord(Node.Hidden) shl 10);
  if Node.Kind=nkDirectory then
  begin
    FOpen[I].Chain := Chain;
    FVolume.Track(Chain,1);
  end;
  Inc(FLast);
  H := FLast;
  FOpen[I].Handle := H;
  FOpen[I].Node := Node;
end;

function TFileTable.Reopen(H: TExHandle): Cardinal;
var I: Integer;
begin
  I := Find(H);
  if I<0 then Exit(K_bad_desc);
  if FOpen[I].Opens=High(Integer) then Exit(K_not_enough);
  Inc(FOpen[I].Opens);
  Result := K_ok;
end;

function TFileTable.State(H: TExHandle): Cardinal;
var I: Integer;
begin
  I := Find(H,True);
  if I<0 then Exit(0);
  Result := FOpen[I].Flags;
  with FOpen[I].State do
    if attrRevision<>flushedRevision then Result := Result or 1;
end;

function TFileTable.PinnedInode(H: TExHandle): TOpenState;
var i: Integer;
begin
  i := Find(H);
  if i<0 then Exit(nil);
  Result := FOpen[i].State;
end;

function TFileTable.GetAttr(H: TExHandle; Attr: Integer; out Value: Cardinal): Cardinal;
var f: TOpenState;
begin
  f := PinnedInode(H);
  if f=nil then Exit(K_bad_desc);
  Result := f.getattr(Attr,Value);
end;

function TFileTable.Close(H: TExHandle): Cardinal;
var I: Integer;
    C: TFileChange;
begin
  I := Find(H,True);
  if I < 0 then Exit(K_bad_desc);
  if FOpen[I].Opens>1 then begin
    Dec(FOpen[I].Opens);
    FOpen[I].State.flushedRevision := FOpen[I].State.attrRevision;
    Exit(K_ok);
  end;
  Result := K_ok;
  if FOpen[I].State.Unlinked and (FOpen[I].State.opens=1) then
  begin
    if FOpen[I].State.discarded then
      Result := FVolume.Device(FOpen[I].Node.Device).FlushVolume
    else begin
      C := Default(TFileChange);
      C.Kind := ckDiscard;
      C.Source := FOpen[I].Node;
      Result := ApplyChange(FVolume.Device(C.Source.Device),C);
    end;
    I := Find(H,True);
    if I<0 then Exit(K_bad_desc);
    if Result<>K_ok then begin
      if Result=K_io_error then FOpen[I].Flags := FOpen[I].Flags or badFile;
      Exit;
    end;
  end;
  DropPin(I);
end;

procedure TFileTable.DropPin(I: Integer);
begin
  FVolume.Track(FOpen[I].Chain,-1);
  FVolume.Device(FOpen[I].Node.Device).Unpin(FOpen[I].State,FOpen[I].Writer);
  FOpen[I] := FOpen[High(FOpen)];
  SetLength(FOpen,High(FOpen));
end;

function TFileTable.Describe(H: TExHandle; out Node: TFileNode): Cardinal;
var I: Integer;
begin
  I := Find(H);
  if I<0 then Exit(K_bad_desc);
  { Refresh inode fields while retaining the entry that published the handle. }
  Result := FVolume.Device(FOpen[I].Node.Device).Attributes(FOpen[I].Node.Number,Node);
  if Result<>K_ok then Exit;
  Node.Device := FOpen[I].Node.Device;
  Node.Name := FOpen[I].Node.Name;
  Node.SortKey := FOpen[I].Node.SortKey;
  Node.Hidden := FOpen[I].Node.Hidden;
  Node.IsSystem := FOpen[I].Node.IsSystem;
end;

function TFileTable.UserLock(H: TExHandle; K: TExKernel; Ticks: Integer): Cardinal;
var I: Integer;
begin
  I := Find(H);
  if I<0 then Exit(K_bad_desc);
  if K=nil then Exit(K_not_ready);
  with FOpen[I].Node do
    if K.AcquireKey(FVolume.Device(Device),Number,Ticks) then Exit(K_ok);
  Result := K_time_out;
end;

function TFileTable.UserUnlock(H: TExHandle; K: TExKernel): Cardinal;
var I: Integer;
begin
  I := Find(H);
  if I<0 then Exit(K_bad_desc);
  if K=nil then Exit(K_not_ready);
  with FOpen[I].Node do
    if K.ReleaseKey(FVolume.Device(Device),Number) then Exit(K_ok);
  Result := K_inv_op;
end;

function TFileTable.SameFile(H,Other: TExHandle): Boolean;
var I,J: Integer;
begin
  I := Find(H);
  J := Find(Other);
  Result := (I>=0) and (J>=0) and (FOpen[I].State=FOpen[J].State);
end;

function TFileTable.Revision(H: TExHandle): QWord;
var I: Integer;
begin
  I := Find(H);
  if I<0 then Exit(0);
  Result := FOpen[I].State.Revision;
end;

function TFileTable.Size(H: TExHandle; out Bytes: Integer): Cardinal;
var I: Integer;
begin
  I := Find(H);
  if I < 0 then Exit(K_bad_desc);
  Bytes := FOpen[I].State.Size;
  Result := K_ok;
end;

function TFileTable.Read(H: TExHandle; Pos: Integer; var Buf: array of Byte;
                       Offset: Integer; var Count: Integer): Cardinal;
var I, Available, Requested: Integer;
begin
  I := Find(H);
  if I < 0 then Exit(K_bad_desc);
  if FOpen[I].Node.Kind = nkDirectory then Exit(K_is_dir);
  if (Pos < 0) or (Offset < 0) or (Count < 0) then Exit(K_bad_parm);
  if Count = 0 then Exit(K_ok);
  Available := Integer(FOpen[I].State.Size) - Pos;
  if Available <= 0 then
  begin
    Count := 0;
    if Available < 0 then Exit(K_no_data);
    Exit(K_ok);
  end;
  Requested := Count;
  if Requested > Available then Requested := Available;
  if Requested > Length(Buf)-Offset then Exit(K_bad_parm);
  Result := FVolume.Device(FOpen[I].Node.Device).ReadAt(FOpen[I].Node,Pos,Buf,Offset,Requested,Count);
end;

function TFileTable.OpenCount: Integer;
begin
  Result := Length(FOpen);
end;

function TFileTable.PublishMessages(const Name: string; const Data: RawByteString; Owner: TObject): Cardinal;
begin
  if not SuperUser(FUser) then Exit(K_sec_vio);
  if FVolume=nil then Exit(K_not_ready);
  Result:=FVolume.PublishMessages(Name,Data,Owner)
end;

procedure TFileTable.RemoveMessages(Owner: TObject);
begin
  if FVolume<>nil then FVolume.RemoveMessages(Owner)
end;

function TFileTable.ReadMessages(const Name: string; out Data: RawByteString): Boolean;
begin
  Result:=(FVolume<>nil) and FVolume.ReadMessages(Name,Data)
end;

function TFileTable.RawDeviceKey(const Name: string): IInterface;
begin
  if FVolume=nil then Exit(nil);
  Result:=FVolume.RawDeviceKey(Name)
end;

function TFileTable.DevicePresent(const Name: string): Boolean;
begin
  Result := (FVolume<>nil) and FVolume.DevicePresent(Name);
end;

function TFileTable.GetFileKey(H: TExHandle; out Key: TFileKey): Cardinal;
var Node: TFileNode;
begin
  Key := Default(TFileKey);
  Result := Describe(H,Node);
  if Result<>K_ok then Exit;
  Key.Inode := Node.Number;
  Key.InodeGeneration := Node.Generation;
  Key.Device := Node.Device;
  Key.Driver[0] := 'X';
  Key.Driver[1] := 'D';
  Key.VolumeGeneration := FVolume.Device(Node.Device).Generation;
end;

function TFileTable.OpenFileKey(const Key: TFileKey; out H: TExHandle): Cardinal;
var I: Integer;
    Chain: TDirectory;
    Node: TFileNode;
begin
  H := 0;
  if (FVolume=nil) or (Key.Driver<>'XD') then Exit(K_no_entry);
  { A live pin keeps its volume mounted, even after the last unlink. }
  for I := 0 to High(FOpen) do begin
    if FOpen[I].State.discarded then Continue;
    Node := FOpen[I].Node;
    if (Node.Device<>Key.Device) or (Node.Number<>Key.Inode) then Continue;
    if (Node.Generation<>Key.InodeGeneration) or
       (FVolume.Device(Node.Device).Generation<>Key.VolumeGeneration) then Exit(K_no_entry);
    Result := Reopen(FOpen[I].Handle);
    if Result=K_ok then H := FOpen[I].Handle;
    Exit;
  end;
  Result := FVolume._openfh(Key,Chain);
  if Result<>K_ok then Exit;
  for Node in Chain do
    if not CanRead(FUser,Node.Protection) then Exit(K_no_entry);
  Result := PinChain(Chain,False,0,H);
end;
