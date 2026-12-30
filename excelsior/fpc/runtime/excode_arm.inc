{ Commands moved out of the registry must fail visibly on a stale boot disk.
  Aliases and original .cod programs outside /bin/arm keep their own loader. }
function RequiredArmCommand(const Name: string): Boolean;
begin
  Result := (Name='pwd') or (Name='whoami') or (Name='env') or
            (Name='echo') or (Name='ls') or (Name='ls.mx') or
            (Name='cat') or (Name='rm') or (Name='mkdir') or (Name='cp') or
            (Name='mv') or (Name='cp.mx') or (Name='mv.mx') or
            (Name='ln') or (Name='rm.mx') or (Name='find') or (Name='diff') or
            (Name='ascii') or (Name='txc') or (Name='unpkr') or
            (Name='sethost') or (Name='confignet') or (Name='mkfs') or
            (Name='mknode') or (Name='chmode') or (Name='tmspo') or
            (Name='patch') or (Name='dt') or (Name='mou') or
            (Name='time') or (Name='du') or (Name='cd') or (Name='help')
            {$ifdef EX_BARE_GUI}or (Name='desktop') or (Name='ped') or (Name='xonix')
            or ({$I exrequiredoptional.inc}){$endif};
end;

{ Registered commands select their own package even with an alias for its .cod file. }
procedure TCodeGraph.ExecuteArmCLI(Context: TObject; const Name: string);
begin
  if not OpenArm(Name,ArmCLI,True) then raise ECommandError.Create('invalid ARM command: '+Name);
  Execute(Context);
end;

class procedure TCodeGraph.RunShellArm(Context: TObject; const Name: string; const Args: TStringArray;
                                      Overrides: TExEnvironment; const LastError: string; Monitor: TShellMonitor);
var Graph: TCodeGraph;
    Task: TExTask;
begin
  Task := Context as TExTask;
  Graph := TCodeGraph.Create(Task.Files,nil,nil,nil);
  try
    if not Graph.OpenArm(Name,ArmShell,True) then raise ECommandError.Create('invalid shell command');
    RunShellPackage(Task,Graph.ArmImage.Space,Graph.ArmImage.Entry,Name,Args,Overrides,LastError,Monitor);
  finally
    Graph.Free;
  end;
end;

function TCodeGraph.OpenArm(const Name: string; Kind: Cardinal; Required: Boolean): Boolean;
var Path: string;
    H: TExHandle;
    Status: Cardinal;
    Node: TFileNode;
    Image: TBytes;
    N,I: Integer;
    Header: TArmHeader;
begin
  Result := False;
  if (Name='') or (Length(Name)>255) then Exit;
  for I := 1 to Length(Name) do
    if not (Name[I] in ['a'..'z','A'..'Z','0'..'9','_','-','.']) then Exit;
  { The shared library is loaded only during GUI startup. Leave an
    unqualified name available to the original module search. }
  if Name='exuserlib' then
  begin
    if Required then raise ECommandError.Create('not a command: /bin/arm/exuserlib.cod');
    Exit;
  end;
  {$ifdef EX_BARE_GUI}
  { Keep the unqualified stem available to the original BIN search. }
  if not Required and (Kind=ArmCLI) and ({$I exdirectcommands.inc}) then Exit;
  {$endif}
  if ArmImage<>nil then raise ECommandError.Create('duplicate ARM root');
  Status := TFileLookup.open_program(Files,['/bin/arm'],Name+'.cod',Path,H);
  if Status=K_no_entry then
  begin
    if Required then raise ECommandError.Create('missing program: '+Path);
    Exit;
  end;
  Check(Status,Path);
  try
    { Keep the installed program set under the control of the administrator.
      Check the opened inode, including on privileged launches. }
    Check(Files.Describe(H,Node),Path);
    if (Node.Kind<>nkFile) or (Node.Protection shr 16<>0) or
       (Node.Protection and $0333<>$0222) then Check(K_sec_vio,Path);
    Check(Files.Size(H,N),Path);
    if (N<SizeOf(TArmHeader)) or (N>MaxGraphBytes-FBytes) then
      raise ECommandError.Create('invalid .cod size: '+Path);
    SetLength(Image,N);
    Check(Files.Read(H,0,Image,0,N),Path);
    if N<>Length(Image) then raise ECommandError.Create('short read: '+Path);
  finally
    Files.Close(H);
  end;
  { AOT images are launched only by their registered slot. A command with
    the same stem may still name an independent .cod program. }
  System.Move(Image[N-SizeOf(Header)],Header,SizeOf(Header));
  if not Required and (Kind=ArmCLI) and (WordAt(Image,0)=ArmVersion) and
     (Header.Magic=ArmMagic) and (Header.ABI=ArmABI) and (Header.Kind=ArmAOT) then Exit;
  try
    ArmImage := osLoader.TLoader.load_arm(Image,Kind);
  except
    on E: ELoadError do raise ECommandError.Create(Path+': '+E.Message);
  end;
  ArmPath := Path;
  Inc(FBytes,ArmImage.Bytes);
  Result := True;
end;
