{ osFiles creates the inode first. Only link publishes a directory entry. }
function TFileTable.CreateAnonymous(Dir: TExHandle; Kind: TNodeKind; Size: Integer;
  Flags: Cardinal; const Ref: RawByteString; out H: TExHandle): Cardinal;
var C: TFileChange;
    Parent,Node: TFileNode;
    Chain: TDirectory;
    Volume: IExVolume;
    I: Integer;
begin
  H := 0;
  Result := Describe(Dir,Parent);
  if Result<>K_ok then Exit;
  if Parent.Kind<>nkDirectory then Exit(K_not_dir);
  I := Find(Dir);
  if FOpen[I].State.Unlinked then Exit(K_busy);
  if not CanWrite(FUser,Parent.Protection) then Exit(K_sec_vio);
  Volume := FVolume.Device(Parent.Device);
  if not Volume.Writable then Exit(K_write_pro);
  C := Default(TFileChange);
  C.Unlinked := True;
  C.ToDir := Parent.Number;
  C.Protection := Cardinal(FUser and $7F7F) shl 16;
  case Kind of
    nkFile: begin
      C.Kind := ckCreate;
      if Size>MaxFileBytes then Exit(K_too_large);
      if Size>0 then SetLength(C.Data,Size);
    end;
    nkDirectory: C.Kind := ckMkdir;
    nkEscape: begin
      if (Length(Ref)>31) or (Pos(#0,Ref)>0) then Exit(K_bad_name);
      C.Kind := ckNode;
      SetLength(C.Data,Length(Ref));
      if Ref<>'' then Move(Ref[1],C.Data[0],Length(Ref));
    end;
  end;
  Result := ApplyChange(Volume,C);
  if (Result<>K_ok) and not C.Applied then Exit;
  try
    if Result<>K_ok then Exit;
    Result := Volume.Attributes(C.Source.Number,Node);
    if Result<>K_ok then Exit;
    Node.Device := Parent.Device;
    Chain := Copy(FOpen[I].Chain);
    SetLength(Chain,Length(Chain)+1);
    Chain[High(Chain)] := Node;
    Result := PinChain(Chain,False,Flags,H);
    if Result<>K_ok then Exit;
    FOpen[High(FOpen)].State.Unlinked := True;
    FOpen[High(FOpen)].State.Reserved := Length(C.Data);
  finally
    if H=0 then
    begin
      C.Kind := ckDiscard;
      ApplyChange(Volume,C);
    end;
  end;
end;

function TFileTable.ResizeFile(H: TExHandle; Size: Integer; Kind: TResizeKind): Cardinal;
var Node: TFileNode;
    V: IExVolume;
    Pin: TOpenState;
    C: TFileChange;
begin
  Result := Describe(H,Node);
  if Result<>K_ok then Exit;
  if Node.Kind=nkDirectory then Exit(K_is_dir);
  if Node.Kind<>nkFile then Exit(K_unsuitable);
  if (Node.Number<3) or Node.IsSystem or not CanWrite(FUser,Node.Protection) then Exit(K_sec_vio);
  { cut_file clamps its upper bound. extend_file rejects oversized requests. }
  if (Kind=rsCut) and (Size>MaxFileBytes) then Size := MaxFileBytes;
  if Size>MaxFileBytes then Exit(K_too_large);
  if Size<0 then Size := 0;
  V := FVolume.Device(Node.Device);
  Result := V.Pin(Node,True,Pin);
  if Result<>K_ok then Exit;
  try
    C := Default(TFileChange);
    C.Source := Node;
    case Kind of
      rsEOF: C.Kind := ckSetEOF;
      rsExtend: C.Kind := ckExtend;
      rsCut: begin
        C.Kind := ckCut;
        Size := ((Size+4095) div 4096)*4096;
      end;
    end;
    C.Position := Size;
    Result := ApplyChange(V,C);
    if (Result=K_ok) or C.Applied then begin
      if (Kind=rsCut) and (Pin.Reserved>Cardinal(Size)) then Pin.Reserved := Size;
      if (Kind<>rsCut) and (Pin.Reserved<Cardinal(Size)) then Pin.Reserved := Size;
      Inc(Pin.Revision);
    end;
  finally V.Unpin(Pin,True) end;
end;

function TFileTable.SetAttr(H: TExHandle; Attr: Integer; Value: Cardinal): Cardinal;
var Node: TFileNode;
    C: TFileChange;
    Pin: TOpenState;
begin
  Result := Describe(H,Node);
  if Result<>K_ok then Exit;
  case Attr of
    0: Result := ResizeFile(H,LongInt(Value),rsEOF);
    1: begin
      if not SuperUser(FUser) then
      begin
        if (Value and $FFFF0000)<>(Node.Protection and $FFFF0000) then Exit(K_sec_vio);
        Result := Protect(Node,Value,False);
      end else begin
        C := Default(TFileChange);
        C.Kind := ckProtect;
        C.Source := Node;
        C.Protection := Value;
        Result := ApplyChange(FVolume.Device(Node.Device),C);
      end;
    end;
    2,3: Result := SetTime(Node,Attr=2,Value);
    4,5: Exit(K_ok);
  else Result := K_bad_parm end;
  if Result<>K_ok then Exit;
  Pin := PinnedInode(H);
  if Pin=nil then Exit(K_bad_desc);
  Inc(Pin.attrRevision);
end;
