{ The caller supplies an exclusively owned file buffer. The image stays at a
  fixed address from relocation until the task's graph is destroyed. }
class function TLoader.load_arm(var image: TBytes; kind: Cardinal): TArmImage;
begin
  Result := TArmImage.Create;
  try
    Result.Data := image;
    image := nil;
    Result.Relocate(kind);
  except
    Result.Free;
    raise;
  end;
end;

destructor TArmImage.Destroy;
begin
  Space.Free;
  inherited Destroy;
end;

function TArmImage.Bytes: Integer;
begin
  Result := Length(Data);
end;

procedure TArmImage.Relocate(Kind: Cardinal);
begin
  try
    ParseArm(Data,Kind,Layout);
    if (Kind=ArmLibrary) or (Layout.Header^.ImageSize>UserCodeLimit) then
      raise ELoadError.Create('invalid .cod section or entry');
    Space := TUserSpace.Create;
    RelocateArm(Data,Layout,Space.CodeBase);
    Entry := Pointer(Space.CodeBase+Layout.Header^.Entry);
  except
    on E: EArmFormat do raise ELoadError.Create(E.Message);
  end;
end;

procedure TArmImage.InitModule(const Name: string;
  var M: TCodeModule; const ExpectedImports: array of Integer);
var I,TableSize: Integer;
begin
  if (Layout.Name<>Name) or (Length(Layout.Imports)<>Length(ExpectedImports)) then
    raise ELoadError.Create('invalid .cod module name or imports');
  M.Name := Name;
  M.Path := Name+'.cod';
  M.Stamp := Layout.Stamp;
  M.Pool := Layout.Code^.f_str_size;
  M.Code := Layout.Code^.f_no_proc;
  M.Procs := M.Code;
  M.Multi := Layout.Code^.f_no_mg;
  M.Extra := Layout.Extra;
  M.Globals := Layout.Code^.f_glo_size;
  SetLength(M.Imports,Length(ExpectedImports));
  for I := 0 to High(ExpectedImports) do M.Imports[I].Target := ExpectedImports[I];
  { Reconstruct the MX data view. Native text and relocation slots are kept
    out of the MX pool, whose offsets are relative to the 64-byte prefix. }
  TableSize := 4*M.Procs;
  SetLength(M.Data,Layout.ImageOffset+TableSize+8*M.Multi);
  Move(Data[0],M.Data[0],Layout.ImageOffset);
  Move(Data[Layout.MetaOffset],M.Data[Layout.ImageOffset],TableSize);
  if M.Multi<>0 then
    Move(Data[Layout.ImageOffset+Layout.Header^.ImageSize],
         M.Data[Layout.ImageOffset+TableSize],8*M.Multi);
end;
