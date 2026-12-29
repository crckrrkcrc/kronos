var
  LibraryModules: TLibraryDirectory;
  LibraryMemory: Pointer;
  LibrarySpan: PtrUInt;

function ArmLibraryEntry(Slot: Integer): Pointer;
begin
  if (Slot<0) or (Slot>High(LibraryModules)) or not LibraryModules[Slot].Bound then
    raise EArmFormat.Create('missing ARM library module');
  Result := Pointer(LibraryBegin+LibraryModules[Slot].Offset);
end;

procedure BindArmLibrary(Slot: Integer; var Image: TCodeModule);
var I: Integer;
begin
  if (Slot<0) or (Slot>High(LibraryModules)) or not LibraryModules[Slot].Bound or
     (Length(Image.Imports)<>Length(LibraryModules[Slot].Imports)) then
    raise EArmFormat.Create('missing ARM library interface');
  for I:=0 to High(Image.Imports) do Image.Imports[I] := LibraryModules[Slot].Imports[I];
end;

procedure SetLibraryAccess(Base,Span,Access: PtrUInt);
var Index,Mask: PtrUInt;
begin
  Mask := SaveMask;
  try
    for Index:=Base shr 20 to ((Base+Span) shr 20)-1 do
      Table[Index] := (Index shl 20) or Access;
    Invalidate(Base,Base,Base,Span shr 20);
    PublishCode;
  finally
    RestoreMask(Mask);
  end;
end;

procedure LoadArmLibrary(const Data: TBytes);
var Layout: TArmLayout;
    Members: TLibraryDirectory;
    Base,Span: PtrUInt;
    Allocation: Pointer;
begin
  if LibraryMemory<>nil then raise EArmFormat.Create('ARM library already loaded');
  ParseArm(Data,ArmLibrary,Layout);
  BindLibrary(Data,Layout,Members);
  { This is the only mapping shared by all MX user tasks. Allocate full
    sections from the private kernel heap before the shell starts. Even
    the final padding must not expose any data owned by an earlier user. }
  Span := (Layout.Header^.ImageSize+UserSectionSize-1) and not PtrUInt(UserSectionSize-1);
  Allocation := GetMem(Span+UserSectionSize-1);
  if Allocation=nil then raise EOutOfMemory.Create('ARM library');
  try
    Base := (PtrUInt(Allocation)+UserSectionSize-1) and not PtrUInt(UserSectionSize-1);
    RelocateArm(Data,Layout,Base);
    FillChar(Pointer(Base+Layout.Header^.ImageSize)^,Span-Layout.Header^.ImageSize,0);
  except
    FreeMem(Allocation);
    raise;
  end;
  SetLibraryAccess(Base,Span,LibraryText);
  LibraryBegin := Base;
  LibraryEnd := Base+Layout.Header^.TextSize;
  LibrarySpan := Span;
  LibraryModules := Members;
  LibraryMemory := Allocation;
end;

procedure UnloadArmLibrary;
begin
  if LibraryMemory=nil then Exit;
  { RunMounted has already destroyed the session and its user spaces. }
  SetLibraryAccess(LibraryBegin,LibrarySpan,KernelRAM);
  LibraryBegin := 0;
  LibraryEnd := 0;
  LibrarySpan := 0;
  LibraryModules := nil;
  FreeMem(LibraryMemory);
  LibraryMemory := nil;
end;
