{ Positive ids belong to TExFiles. Negative ids are device opens, never
  reused, so removing a driver cannot redirect a stale descriptor. }
function TTaskImports.DeviceIndex(H: Integer): Integer;
begin
  if (H>=0) or (H < -Length(Devices)) then Exit(-1);
  Result := -H-1;
  if Devices[Result].Refs=0 then Result := -1;
end;

function TTaskImports.DriverIndex(const Name: string): Integer;
var I: Integer;
begin
  for I := 0 to High(Drivers) do
    if (Drivers[I].Name=Name) and (Drivers[I].Handler<>nil) then Exit(I);
  Result := -1;
end;

function TTaskImports.ReleaseDevice(I: Integer): Cardinal;
begin
  {$ifdef EX_RPI_PORTS}
  if (Devices[I].Port<>0) and (RpiFiles<>nil) then begin
    Result := RpiFiles.close(Devices[I].Port);
    if Result<>K_ok then Exit;
    Devices[I].Port := 0;
  end;
  {$endif}
  FreeAndNil(Devices[I].RawFile);
  FreeAndNil(Devices[I].Attributes);
  Devices[I].Refs := 0;
  Result := K_ok;
end;

procedure TTaskImports.RunFinals;
var I: Integer;
begin
  try inherited RunFinals
  finally
    FreeAndNil(ThreadGroup);
    FreeAndNil(TaskAPI);
    { A translated procedure has a static link into the module's Main. }
    for I := 0 to High(Drivers) do Drivers[I].Handler := nil;
  end;
end;

function TTaskImports.OpenDevice(const Name: string; Flags: Integer; out H: Integer): Cardinal;
var D,I: Integer;
    F: TExBIO;
    {$ifdef EX_RPI_PORTS}Port: Integer;{$endif}
begin
  H := 0;
  D := DriverIndex(Name);
  F := nil;
  {$ifdef EX_RPI_PORTS}
  Port := 0;
  { Task-local handlers, including the static serial console, have priority.
    Never reopen the mounted boot volume through the raw image API. }
  if (D<0) and RpiPortPresent(Name) then
  begin
    Result := RpiFiles.open_dev(Port,Name,Flags);
    if Result<>K_ok then Exit;
  end
  else
  {$endif}
  if D<0 then
  begin
    if not OSFiles.DevicePresent(Name) then Exit(K_no_entry);
    if not SuperUser(Task.Files.User) then Exit(K_sec_vio);
    F := TExBIO.Create(OSFiles);
    Result := F.OpenDevice(Name,'m');
    if Result=K_write_pro then Result := F.OpenDevice(Name,'r');
    if Result<>K_ok then
    begin
      F.Free;
      F := nil;
      { A filesystem image supports mount and make_fs, not sector I/O. }
      if Result<>K_unsuitable then Exit;
    end;
  end;
  I := Length(Devices);
  try
    SetLength(Devices,I+1);
    Devices[I].Name := Name;
    Devices[I].Driver := D;
    Devices[I].Attributes := TFileDesc.CreatePort;
    if F<>nil then Devices[I].Attributes.i.eof := NtoLE(Cardinal(F.Eof));
    Devices[I].Flags := Flags and $38;
    {$ifdef EX_RPI_PORTS}
    Devices[I].Port := Port;
    if Port<>0 then Devices[I].Flags := RpiFiles.state(Port)
    else
    {$endif}
    if D<0 then Devices[I].Flags := Devices[I].Flags or 64
    else Devices[I].Flags := Devices[I].Flags or Drivers[D].Mode;
    Devices[I].RawFile := F;
    Devices[I].Refs := 1;
  except
    if I<Length(Devices) then begin
      Devices[I].Attributes.Free;
      SetLength(Devices,I);
    end;
    {$ifdef EX_RPI_PORTS}
    if Port<>0 then RpiFiles.close(Port);
    {$endif}
    F.Free;
    raise;
  end;
  H := -I-1;
  Result := K_ok;
end;

function TTaskImports.DriverCall(const Name: string; const A: array of ICell): ICell;
var S,Host,LabelText: string;
    Target: UTF8String;
    Child: RawByteString;
    H,I,D,Mode,J: Integer;
    Code,Bits: Cardinal;
    Req,RequestWords,Handler: ICell;
    {$ifdef EX_RPI_PORTS}NoGuest: array of LongInt;{$endif}
begin
  case Name of
    'osFiles.define_driver','osFiles.remove_driver': begin
      if not SuperUser(Task.Files.User) then Exit(Num(K_sec_vio));
      S := A[0].V.AsText;
      if (S='') or (Length(S)>7) or (Pos('/',S)>0) then Exit(Num(K_bad_name));
      D := DriverIndex(S);
      if Name='osFiles.remove_driver' then
      begin
        if D<0 then Exit(Num(K_no_entry));
        Drivers[D].Handler := nil;
        Exit(Num(K_ok));
      end;
      {$ifdef EX_RPI_PORTS}
      if RpiPortPresent(S) then Exit(Num(K_duplicate));
      {$endif}
      if (D>=0) or OSFiles.DevicePresent(S) then Exit(Num(K_duplicate));
      Host := A[1].V.AsText;
      if (Host<>'') and (Host<>S) and (DriverIndex(Host)<0) and
         not OSFiles.DevicePresent(Host) then Exit(Num(K_no_entry));
      Mode := A[3].V.N;
      if (Mode<>64) and (Mode<>128) and (Mode<>256) then Exit(Num(K_bad_parm));
      if (Mode=64) and (A[4]<>nil) and A[4].V.TryField('diskFile',Handler) then begin
        I:=HandleIndex(Handler.V.N);
        if I<0 then Exit(Num(K_bad_desc));
        Code:=Handles[I].PublishDisk(S,A[4].V.Field('diskSectors').V.N);
        if Code<>K_ok then Exit(Num(LongInt(Code)))
      end;
      if (Mode=256) and (A[4]<>nil) and A[4].V.TryField('messageError',Handler) then
        Exit(Num(Handler.V.N));
      if (Mode=256) and (A[4]<>nil) and A[4].V.TryField('messages',Handler) then begin
        Code:=Task.Files.PublishMessages(S,RawByteString(Handler.V.AsText),Self);
        if Code<>K_ok then Exit(Num(LongInt(Code)))
      end;
      D := Length(Drivers);
      SetLength(Drivers,D+1);
      Drivers[D].Name := S;
      Drivers[D].Number := A[2].V.N;
      Drivers[D].Mode := Mode;
      Drivers[D].Handler := A[4];
      Exit(Num(K_ok));
    end;
    'osFiles.open_dev': begin
      Code := OpenDevice(A[1].V.AsText,A[2].V.N,H);
      A[0].V.N := H;
      Exit(Num(Code));
    end;
    'osFiles.mount','osFiles.unmount': begin
      Code := CopyFileName(A[1].V.AsText,32,Child);
      if Code=K_ok then Code := OSFiles.ChildPath(A[0].V.N,DecodePath(Child),Target);
      if Code<>K_ok then Exit(Num(Code));
      if Name='osFiles.unmount' then Exit(Num(OSFiles.Unmount(Target)));
      I := DeviceIndex(A[2].V.N);
      if I<0 then Exit(Num(K_bad_desc));
      if (A[3].V.AsText<>'EXC') or (A[4].V.AsText<>'') then Exit(Num(K_bad_fsys));
      {$ifdef EX_RPI_PORTS}
      if Devices[I].Port<>0 then Exit(Num(K_unsuitable));
      {$endif}
      if Devices[I].Driver>=0 then Exit(Num(K_unsuitable));
      Code := OSFiles.Mount(Target,Devices[I].Name,A[6].V.Truth,LabelText);
      if Code=K_ok then A[5].V.Put(TextValue(System.Copy(LabelText,1,A[5].V.Count-1)));
      Exit(Num(Code));
    end;
  end;
  I := DeviceIndex(A[0].V.N);
  if I<0 then begin
    if (Name='osFiles.getattr') or (Name='osFiles.setattr') then Exit(nil);
    if Name='osFiles.state' then Exit(Builtin('BITSET',[Num(0)]));
    Exit(Num(K_bad_desc));
  end;
  D := Devices[I].Driver;
  case Name of
    'osFiles.make_fs': begin
      {$ifdef EX_RPI_PORTS}
      if Devices[I].Port<>0 then Exit(Num(K_unsuitable));
      {$endif}
      if D>=0 then Exit(Num(K_unsuitable));
      if A[1].V.AsText<>'EXC' then Exit(Num(K_bad_fsys));
      if A[3].V.Count<>0 then Exit(Num(K_bad_parm));
      Code := OSFiles.FormatDevice(Devices[I].Name,A[2].V.AsText,ExTime.Time(Task.Kernel),True);
    end;
    'osFiles.close': begin
      if Devices[I].Refs=1 then Code := ReleaseDevice(I)
      else begin Dec(Devices[I].Refs); Code := K_ok end;
    end;
    'osFiles.reopen': begin
      if Devices[I].Refs=High(Integer) then Exit(Num(K_not_enough));
      Inc(Devices[I].Refs);
      Code := K_ok;
    end;
    'osFiles.getattr': begin
      if Devices[I].Attributes.getattr(A[1].V.N,Bits)=K_ok then A[2].V.N := LongInt(Bits);
      Exit(nil);
    end;
    'osFiles.setattr': begin
      Devices[I].Attributes.setPortAttr(A[1].V.N,Cardinal(A[2].V.N));
      if Devices[I].Attributes.attrRevision<>0 then Devices[I].Flags := Devices[I].Flags or 1;
      Exit(nil);
    end;
    'osFiles.du': Code := K_not_dir;
    'osFiles.cut','osFiles.extend': Code := K_unsuitable;
    'osFiles.flush': Code := K_ok;
    'osFiles.state': Exit(Builtin('BITSET',[Num(Devices[I].Flags)]));
    'osFiles.doio': begin
      Req := A[1];
      {$ifdef EX_RPI_PORTS}
      if Devices[I].Port<>0 then begin
        NoGuest := nil;
        Exit(Num(LongInt(PortRequest(I,Req.V,NoGuest))));
      end;
      {$endif}
      Req.V.Field('res').V.N := 0;
      if D>=0 then
      begin
        Handler := Drivers[D].Handler;
        if Handler=nil then Code := K_not_ready
        else
        begin
          Req.V.Field('drn').V.N := Drivers[D].Number;
          Handler.V.Invoke([Req]);
          Code := Cardinal(Req.V.Field('res').V.N);
        end;
      end
      else if Devices[I].RawFile=nil then Code := K_unsuitable
      else
      begin
        RequestWords := Vector(14,Num(0));
        for J := 0 to 2 do RequestWords.V.Item(J).V.Put(Req.V.Item(J));
        if Req.V.Field('op').V.N in [rqGetSpec,rqSetSpec] then
          for J := 3 to 13 do RequestWords.V.Item(J).V.Put(Req.V.Item(J+4))
        else
          for J := 3 to 6 do RequestWords.V.Item(J).V.Put(Req.V.Item(J));
        Code := DeviceRequest(Devices[I].RawFile,RequestWords.V);
        Req.V.Field('drn').V.N := RequestWords.V.Item(1).V.N;
        if (Code=K_ok) and (Req.V.Field('op').V.N=rqGetSpec) then
          for J := 3 to 13 do Req.V.Item(J+4).V.Put(RequestWords.V.Item(J));
      end;
      Req.V.Field('res').V.N := LongInt(Code);
    end;
  else Code := K_unsuitable end;
  Result := Num(LongInt(Code));
end;
