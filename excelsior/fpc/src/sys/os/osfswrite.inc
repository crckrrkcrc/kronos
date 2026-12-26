{ Changes are built in private blocks. All reads via V see the previous image
  until the complete operation, including both directories, succeeds. }
type
  PEditPage = ^TEditPage;
  TEditPage = record
    number: Cardinal;
    original,data: TBytes;
    changed: Boolean;
    next: PEditPage;
  end;
  TExcEdit = class
    V: TExcDisk;
    pages: array[0..255] of PEditPage;
    function page(pos: SizeInt): PEditPage;
    function at_byte(pos: SizeInt): PByte;
    function get(pos: SizeInt): Cardinal;
    procedure commit;
    destructor Destroy; override;
  public
    Stamp: Cardinal;
    sb_b,sb_i: Integer;
    available: Cardinal;
    function Inode(Id: Cardinal): SizeInt;
    procedure Put(P: SizeInt; Value: Cardinal);
    function take_bit(map: SizeInt; limit: Cardinal; var cursor: Integer; direction: Integer): Cardinal;
    procedure free_bit(map: SizeInt; number: Cardinal);
    function i_alloc0: Cardinal;
    procedure i_deall0(id: Cardinal);
    function b_alloc0: Cardinal;
    procedure b_deall0(b: Cardinal);
    procedure resize_file(p: SizeInt; n: Integer; op: TChangeKind=ckRewrite);
    function index(p: SizeInt; logical: Integer): Cardinal;
    procedure write_range(p: SizeInt; pos: Integer; const data: TBytes);
    procedure Release(P: SizeInt);
    procedure Store(P: SizeInt; const Data: TBytes);
    procedure Change(var C: TFileChange);
  end;

function TExcEdit.Inode(Id: Cardinal): SizeInt;
begin
  if Id >= V.FInodes then raise EXDError.Create('Invalid inode');
  Result := Int64(V.FInodeStart)*BlockSize + Int64(Id)*NodeSize;
end;

procedure WriteLE32(var Data: TBytes; P: SizeInt; Value: Cardinal);
var J: Integer;
begin
  for J := 0 to 3 do Data[P+J] := (Value shr (J*8)) and 255;
end;

{$I osfsedit.inc}
{$I osfsblocks.inc}

function EncodeName(const Name: UTF8String): RawByteString;
var I: Integer;
begin
  Result := Name;
  SetCodePage(Result,20866,True);
  if (Length(Result) = 0) or (Length(Result)>32) or (Name = '.') or (Name = '..')
     or (UTF8Encode(UnicodeString(Result)) <> Name) then
    raise EXDBadPath.Create('Invalid KOI8-R name');
  for I := 1 to Length(Result) do
    if (Ord(Result[I]) <= 32) or (Result[I] in ['/',':']) then
      raise EXDBadPath.Create('Invalid character');
end;

procedure TExcEdit.Change(var C: TFileChange);
var Src,Dst,Data: TBytes;
    NewName: RawByteString;
    Item: TFileNode;
    Id,Flags,Links: Cardinal;
    P,Slot: SizeInt;
    Same: Boolean;

  { Preserve the generation in a free slot, advance it on reuse. }
  procedure ClearInode(At: SizeInt; Reuse: Boolean);
  var Gen: Cardinal;
  begin
    Gen := get(At+56);
    if Reuse then
      if Gen=High(Cardinal) then Gen := 1 else Inc(Gen);
    FillChar(at_byte(At)^,NodeSize,0);
    Put(At+56,Gen);
  end;

  procedure SaveDir(Number: Cardinal; const Rows: TBytes);
  begin
    Store(Inode(Number),Rows);
  end;

  procedure DropLink(const node: TFileNode; keep: Boolean);
  var pos: SizeInt; n: Cardinal;
  begin
    if (node.Number<3) or node.IsSystem then raise EXDBusy.Create('Reserved entry');
    pos := Inode(node.Number);
    n := get(pos+36);
    if (n=0) or (n<>node.Links) or (get(pos+56)<>node.Generation) then
      raise EXDError.Create('Stale directory entry');
    if (n>1) or keep then Put(pos+36,n-1)
    else begin
      if node.Kind<>nkEscape then Release(pos);
      ClearInode(pos,False);
      i_deall0(node.Number);
    end;
  end;

  function Locate(const Rows: TBytes): SizeInt;
  var I: SizeInt;
      L: Integer;
  begin
    for I := 0 to Length(Rows) div NodeSize-1 do
    begin
      Result := I*NodeSize;
      if (LE32(Rows,Result+52) and (DiskEntryMask or 1) <> EntryFlags[C.Source.Kind]) or
         (LE32(Rows,Result+48) <> C.Source.Number) then Continue;
      L := 0;
      while (L < 32) and (Rows[Result+L] <> 0) do Inc(L);
      if DecodeKOI8(Rows,Result,L) = C.Source.Name then Exit;
    end;
    raise EXDError.Create('Directory entry missing');
  end;

begin
  sb_b := V.FBlockCursor; sb_i := V.FInodeCursor;
  available := V.FFreeBlocks;
  Stamp := DateTimeToUnix(Now,False) - 504921600; { 1986-01-01 UTC }
  if C.Kind in [ckCreate,ckInstall,ckRewrite] then
    if (C.DataSize < 0) or (C.DataSize > Length(C.Data)) then
      raise EXDError.Create('Invalid logical size');
  if C.Kind=ckDiscard then
  begin
    Id := C.Source.Number;
    P := Inode(Id);
    if (Id<3) or (get(P+36)<>0) then raise EXDBusy.Create('Not an anonymous inode');
    if get(P+32) and EscapeMode=0 then Release(P);
    ClearInode(P,False);
    i_deall0(Id);
    Exit;
  end;
  if C.Kind in [ckProtect,ckTimes] then
  begin
    if C.Source.Number in [1,2] then raise EXDBusy.Create('Reserved inode');
    P := Inode(C.Source.Number);
    if (get(P+36)<>C.Source.Links) or (get(P+52)<>C.Source.Protection) or
       (get(P+44)<>C.Source.Created) then raise EXDBusy.Create('Stale inode');
    if C.Kind=ckProtect then Put(P+52,C.Protection)
    else
    begin
      if get(P+48)<>C.Source.Modified then raise EXDBusy.Create('Stale timestamp');
      Put(P+44,C.Created);
      Put(P+48,C.Modified);
    end;
    Exit;
  end;
  if C.Kind = ckInstall then
  begin
    { Commit data, timestamps and the replacement directory entry together.
      A normal copy detaches this name from other links. -c keeps the inode. }
    Id := C.Source.Number;
    if (Id<3) or C.Source.IsSystem then
      raise EXDBusy.Create('Invalid replacement target');
    P := Inode(Id);
    Links := get(P+36);
    if Links=0 then raise EXDError.Create('Invalid link count');
    if not (coInPlace in C.CopyOptions) then
    begin
      Dst := V.Contents(C.ToDir,nkDirectory);
      Slot := Locate(Dst);
      if Links=1 then Release(P)
      else
      begin
        Put(P+36,Links-1);
        Id := i_alloc0;
        P := Inode(Id);
      end;
      ClearInode(P,True);
      Put(P+36,1);
      Put(P+44,Stamp);
      WriteLE32(Dst,Slot+48,Id);
      WriteLE32(Dst,Slot+52,EntryFlags[nkFile] or (Ord(C.Hidden) shl 3));
      SaveDir(C.ToDir,Dst);
    end;
    Store(P,C.Data);
    Put(P+52,C.Protection);
    if coCreated in C.CopyOptions then Put(P+44,C.Created);
    if coModified in C.CopyOptions then Put(P+48,C.Modified);
    Exit;
  end;
  if C.Kind in [ckPatch,ckExtend,ckCut,ckSetEOF] then begin
    if (C.Source.Number<3) or (C.Source.Kind<>nkFile) or C.Source.IsSystem then
      raise EXDBusy.Create('Invalid range target');
    P := Inode(C.Source.Number);
    if (get(P+56)<>C.Source.Generation) or (get(P+40)<>C.Source.Size) then
      raise EXDBusy.Create('Stale range target');
    if (C.Position<0) or (C.Position>MaxFileBytes) then raise EXDTooLarge.Create('Invalid position');
    if C.Kind=ckPatch then write_range(P,C.Position,C.Data)
    else if C.Kind=ckSetEOF then begin
      if (C.Position>8*BlockSize) and (get(P+32) and LongMode=0) then
        resize_file(P,8,ckExtend);
      Put(P+40,C.Position);
    end else begin
      resize_file(P,CeilDiv(C.Position,BlockSize),C.Kind);
      if (C.Kind=ckCut) and (C.Source.Size>C.Position) then Put(P+40,C.Position);
    end;
    if C.Kind<>ckSetEOF then Put(P+48,Stamp);
    Exit;
  end;
  if C.Kind = ckRewrite then
  begin
    if (C.Source.Number < 3) or (C.Source.Kind <> nkFile) then
      raise EXDError.Create('Invalid write target');
    P := Inode(C.Source.Number);
    Store(P,C.Data);
    Put(P+40,C.DataSize);
    Exit;
  end;
  Same := (C.Kind in [ckMove,ckRename]) and (C.FromDir = C.ToDir);
  Flags := EntryFlags[nkFile];
  if (C.Kind in [ckCreate,ckLink]) and C.Hidden then Flags := Flags or 8;
  if (C.DstRows<>nil) and (C.Replaced.Number<>0) and (C.Replaced.Number<>C.Source.Number) then
    DropLink(C.Replaced,V.FOpen.find(C.Replaced.Number)<>nil);
  if (C.DstRows=nil) and (C.Kind <> ckRemove) and not C.Unlinked then
  begin
    NewName := EncodeName(C.NewName);
    for Item in V.List(C.ToDir) do
      if Item.Name = C.NewName then raise EXDDuplicate.Create('Destination exists');
    Dst := V.Contents(C.ToDir,nkDirectory);
  end;
  if C.Kind=ckLink then
  begin
    Id := C.Source.Number;
    if (Id<3) or C.Source.IsSystem then
      raise EXDBusy.Create('Invalid link source');
    P := Inode(Id);
    Links := get(P+36);
    if (Links<>C.Source.Links) or (Links>=High(LongInt)) then raise EXDError.Create('Invalid link count');
    if (Links>0) and (C.Source.Kind<>nkFile) then raise EXDBusy.Create('Invalid hard link');
    Flags := EntryFlags[C.Source.Kind] or (Ord(C.Hidden) shl 3);
    if (C.DstRows=nil) or (C.Replaced.Number<>Id) then Put(P+36,Links+1);
  end
  else if C.Kind in [ckMove,ckRename,ckRemove] then
  begin
    Id := C.Source.Number;
    if Id < 3 then raise EXDError.Create('Reserved inode');
    if C.SrcRows<>nil then SaveDir(C.FromDir,C.SrcRows)
    else if C.DstRows=nil then begin
      Src := V.Contents(C.FromDir,nkDirectory);
      Slot := Locate(Src);
      Flags := LE32(Src,Slot+52);
      if C.Kind=ckRename then Flags := (Flags and not Cardinal(8)) or (Ord(C.Hidden) shl 3);
      if Flags and 32 <> 0 then raise EXDBusy.Create('System entry');
      if not Same then begin
        Delete(Src,Slot,NodeSize);
        SaveDir(C.FromDir,Src);
      end;
    end;
    P := Inode(Id);
    Links := get(P+36);
    if Links = 0 then raise EXDError.Create('Invalid link count');
    if C.Source.Kind = nkDirectory then
    begin
      Data := V.Contents(Id,nkDirectory);
      if (Links <> 1) or (Length(Data)<NodeSize) or (Data[0]<>46) or
         (Data[1]<>46) or (Data[2]<>0) or (LE32(Data,48)<>C.FromDir) then
        raise EXDError.Create('Invalid parent');
      if C.Kind = ckRemove then
      begin
        if Length(V.List(Id)) <> 0 then raise EXDBusy.Create('Directory not empty');
      end
      else if not Same then
      begin
        WriteLE32(Data,48,C.ToDir);
        SaveDir(Id,Data);
      end;
    end;
    if C.Kind = ckRemove then
    begin
      DropLink(C.Source,C.Unlinked);
      Exit;
    end;
  end
  else
  begin
    Id := i_alloc0;
    P := Inode(Id);
    ClearInode(P,True);
    Put(P+36,Ord(not C.Unlinked));
    Put(P+44,Stamp);
    Put(P+52,C.Protection);
    if C.Kind=ckNode then
    begin
      if Length(C.Data)>31 then raise EXDBadPath.Create('Invalid device name');
      Flags := EntryFlags[nkEscape];
      if Length(C.Data)>0 then Move(C.Data[0],at_byte(P)^,Length(C.Data));
      Put(P+32,EscapeMode);
      Put(P+48,Stamp);
    end
    else if C.Kind = ckMkdir then
    begin
      Flags := EntryFlags[nkDirectory] or (Ord(C.Hidden) shl 3);
      Put(P+32,DirMode);
      SetLength(Data,NodeSize);
      Data[0] := 46;
      Data[1] := 46;
      Data[52] := 4 or 8;
      WriteLE32(Data,48,C.ToDir);
      Store(P,Data);
    end
    else if C.Kind = ckCreate then
    begin
      Store(P,C.Data);
      Put(P+40,C.DataSize);
      if coCreated in C.CopyOptions then Put(P+44,C.Created);
      if coModified in C.CopyOptions then Put(P+48,C.Modified);
    end
    else Store(P,V.ReadFile(C.Source.Number));
    if C.Unlinked then
    begin
      C.Source.Number := Id;
      Exit;
    end;
  end;
  if C.DstRows<>nil then begin
    SaveDir(C.ToDir,C.DstRows);
    Exit;
  end;
  if not Same then
  begin
    Slot := Length(Dst);
    SetLength(Dst,Slot+NodeSize);
  end;
  FillChar(Dst[Slot],32,0);
  Move(NewName[1],Dst[Slot],Length(NewName));
  WriteLE32(Dst,Slot+48,Id);
  WriteLE32(Dst,Slot+52,Flags);
  SaveDir(C.ToDir,Dst);
end;

procedure TExcDisk.Apply(var C: TFileChange);
var Edit: TExcEdit;
begin
  Edit := TExcEdit.Create;
  try
    Edit.V := Self;
    Edit.Change(C);
    Edit.commit;
    FFreeBlocks := Edit.available;
    FBlockCursor := Edit.sb_b;
    FInodeCursor := Edit.sb_i;
  finally
    Edit.Free;
  end;
end;

{ Build a new CXE layout with the device's current geometry in memory.
  SaveNew is the only path to a host file. }
procedure TExcDisk.MakeFS(const LabelText: UTF8String; Stamp: Cardinal);
var Image: TBytes;
    Lab: RawByteString;
    I: SizeInt;

  procedure FreeRange(Map,First,Limit: SizeInt);
  var N: SizeInt;
  begin
    for N := First to Limit-1 do
      Image[Map+N div 8] := Image[Map+N div 8] or (1 shl (N mod 8));
  end;

  procedure Reserved(Id: Integer; const Name: RawByteString; Flags: Cardinal);
  var P: SizeInt;
  begin
    P := FInodeStart*BlockSize+Id*NodeSize;
    if Id=0 then
    begin
      WriteLE32(Image,P,FDataStart);
      WriteLE32(Image,P+32,DirMode);
      WriteLE32(Image,P+40,3*NodeSize);
    end;
    WriteLE32(Image,P+36,1);
    WriteLE32(Image,P+44,Stamp);
    WriteLE32(Image,P+48,Stamp);
    P := FDataStart*BlockSize+Id*NodeSize;
    Move(Name[1],Image[P],Length(Name));
    WriteLE32(Image,P+48,Id);
    WriteLE32(Image,P+52,Flags);
  end;

begin
  if not FOpen.empty then raise EXDBusy.Create('Volume still in use');
  if FDevice.Size>High(LongInt) then raise EXDTooLarge.Create('Image too large for snapshot');
  Lab := EncodeName(LabelText);
  if Length(Lab)>7 then raise EXDBadPath.Create('Invalid XD label');
  SetLength(Image,FDevice.Size);
  Move(Lab[1],Image[BlockSize],Length(Lab));
  WriteLE32(Image,BlockSize+16,FInodes);
  WriteLE32(Image,BlockSize+20,FBlocks);
  WriteLE32(Image,BlockSize+24,$00455843);
  WriteLE32(Image,BlockSize+28,Stamp);
  FreeRange(BlockMap,FDataStart+1,FBlocks);
  FreeRange(FInodeMap,3,FInodes);
  Reserved(0,'..',4 or 8);
  Reserved(1,'SYSTEM.BOOT',2 or 8 or 32);
  Reserved(2,'BAD.BLOCKS',2 or 8 or 32);
  for I := Int64(FBlocks)*BlockSize to High(Image) do Image[I] := $E5;
  FDevice.Replace(Image);
  { Formatting replaces the medium, including any cached allocation maps. }
  FSuper := nil;
  FillChar(FCache[0],Length(FCache)*SizeOf(TCashItem),0);
  LoadSuper;
  Inc(FWrites,(FDevice.Size+511) div 512);
end;
