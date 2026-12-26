constructor TModuleData.Create(Words: Integer);
begin
  inherited Create;
  SetLength(FSlots, Words);
end;

function TModuleData.Slot(Index: Integer): PGlobalSlot;
begin
  if (Index < 0) or (Index >= Length(FSlots)) then
    raise ELoadError.CreateFmt('Global word %d out of bounds', [Index]);
  Result := @FSlots[Index];
end;

procedure TNativeRegistry.CheckName(const Name: string);
begin
  if Name = '' then raise ELoadError.Create('Empty module name');
  if SameText(ExtractFileExt(Name), '.cod') then
    raise ELoadError.Create('Reserved .cod extension for binary modules: ' + Name);
end;

function TNativeRegistry.Find(const Name: string): Integer;
var I: Integer;
begin
  for I := 0 to High(FRegistry) do
    if FRegistry[I].Name = Name then Exit(I);
  Result := -1;
end;

procedure TNativeRegistry.Add(const Def: TModuleDef);
begin
  CheckName(Def.Name);
  if Find(Def.Name) >= 0 then raise ELoadError.Create('Duplicate module: ' + Def.Name);
  if Def.WordCount < 0 then raise ELoadError.Create('Negative global size');
  SetLength(FRegistry, Length(FRegistry)+1);
  FRegistry[High(FRegistry)] := Def;
end;

procedure TNativeRegistry.RegisterModule(const Name: string; const Imports: array of string;
                                   Words: Integer; Init, Fini, Main: TModuleProc);
var Def: TModuleDef;
    I: Integer;
begin
  Def := Default(TModuleDef);
  Def.Name := Name;
  Def.WordCount := Words;
  SetLength(Def.Imports, Length(Imports));
  for I := 0 to High(Imports) do Def.Imports[I] := Imports[I];
  Def.Init := Init;
  Def.Fini := Fini;
  Def.Main := Main;
  Add(Def);
end;

procedure TNativeRegistry.RegisterShared(const Name: string; Words: Integer);
begin
  RegisterModule(Name, [], Words);
  FRegistry[High(FRegistry)].Shared := TModuleData.Create(Words);
end;

procedure TNativeRegistry.CopyRegistry(Source: TNativeRegistry);
begin
  { Definitions are immutable after registration. Appending a definition
    detaches the dynamic array, while shared globals keep their identity. }
  FRegistry := Source.FRegistry;
end;

function TNativeRegistry.Link(const Root: string): TImage;
var Bound: array of Boolean;
    RootIndex: Integer;
    Image: TImage;

  procedure Visit(I: Integer);
  var J,Child,B: Integer;
      Def: TModuleDef;
  begin
    if Bound[I] then Exit;
    { Mark before following imports to break cycles. Append after imports
      so the binding array itself gives the initialization order. }
    Bound[I] := True;
    Def := FRegistry[I];
    for J := 0 to High(Def.Imports) do begin
      CheckName(Def.Imports[J]);
      Child := Find(Def.Imports[J]);
      if Child<0 then
        raise ELoadError.Create(Def.Name+' imports missing module '+Def.Imports[J]);
      Visit(Child);
    end;
    B := Length(Image.FBindings);
    SetLength(Image.FBindings,B+1);
    Image.FBindings[B].Name := Def.Name;
    Image.FBindings[B].Init := Def.Init;
    Image.FBindings[B].Fini := Def.Fini;
    if Def.Shared<>nil then Image.FBindings[B].Data := Def.Shared
    else Image.FBindings[B].Data := TModuleData.Create(Def.WordCount);
  end;

begin
  CheckName(Root);
  RootIndex := Find(Root);
  if RootIndex<0 then raise ELoadError.Create('Unknown command: '+Root);
  if not Assigned(FRegistry[RootIndex].Main) then
    raise ELoadError.Create('Not a command: '+Root);
  SetLength(Bound,Length(FRegistry));
  Image := TImage.Create;
  try
    Image.FMain := FRegistry[RootIndex].Main;
    Visit(RootIndex);
    Result := Image;
  except
    Image.Free;
    raise;
  end;
end;

function TNativeRegistry.TImage.Find(const Name: string): Integer;
var I: Integer;
begin
  for I := 0 to High(FBindings) do
    if FBindings[I].Name=Name then Exit(I);
  Result := -1;
end;

function TNativeRegistry.TImage.HasModule(const Name: string): Boolean;
begin
  Result := Find(Name)>=0;
end;

function TNativeRegistry.TImage.Slot(const Name: string; Index: Integer): PGlobalSlot;
var I: Integer;
begin
  I := Find(Name);
  if I<0 then raise ELoadError.Create('Module absent from task: '+Name);
  Result := FBindings[I].Data.Slot(Index);
end;

procedure TNativeRegistry.TImage.Run(Task: TContext);
var Initialized: Integer;
    CleanupError: string;
begin
  Initialized := 0;
  CleanupError := '';
  try
    while Initialized < Length(FBindings) do
    begin
      if Assigned(FBindings[Initialized].Init) then FBindings[Initialized].Init(Task);
      Inc(Initialized);
    end;
    FMain(Task);
  finally
    { Always unwind the initialized prefix. Preserve an earlier exception. }
    while Initialized > 0 do
    begin
      Dec(Initialized);
      if Assigned(FBindings[Initialized].Fini) then
        try
          FBindings[Initialized].Fini(Task);
        except
          on E: Exception do
            if CleanupError = '' then CleanupError := FBindings[Initialized].Name + ': ' + E.Message;
        end;
    end;
  end;
  if CleanupError <> '' then raise ELoadError.Create(CleanupError);
end;
