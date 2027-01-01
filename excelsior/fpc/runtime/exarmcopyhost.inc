{ The caller supplies file names, never file table or directory references.
  Keep the walk state private. A pattern with a capture is usable only after
  Advance has selected a directory and loaded its groups. }
procedure CopyService(var Call: TInvocation);
var
  Op,Value,Reply,Position: LongInt;
  Address,Cursor,Limit: PtrUInt;
  Request: TCopyRequest;
  Session: TCopySession;
  Text,Dest: UTF8String;
  Name: RawByteString;
  Status: Cardinal;
  Mode: TExBits;
  Item,Other: TFileNode;
  Owner: TUserCode;
  Flags: TCopyOptions;
  Copied: Boolean;
  Key: array[0..0] of Byte;
  Old: TTerminalState;
  Raw: Boolean;

  function Export(const S: RawByteString): PAnsiChar;
  begin
    Result := PutText(Cursor,Limit,S)
  end;

  function Pattern: UTF8String;
  var P: PtrUInt;
      N,Limit: Integer;
  begin
    P := PtrUInt(Request.Source);
    Limit := Readable(Call.Space,P);
    if Limit>8192 then Limit := 8192;
    N := 0;
    while (N<Limit) and (PAnsiChar(P)[N]<>#0) do Inc(N);
    if N=Limit then InvalidBuffer;
    SetString(Result,PAnsiChar(P),N)
  end;

  procedure Transfer;
  var Option: TCopyOption;
  begin
    Text := ReadText(Call.Space,PtrUInt(Request.Source));
    Dest := ReadText(Call.Space,PtrUInt(Request.Target));
    if (Request.Flags<0) or (Request.Flags>255) or (Request.Owner < -1) or
       (Request.Owner>$7F7F) or ((Request.Owner>=0) and (Request.Owner and $8080<>0)) then InvalidBuffer;
    Flags := [];
    for Option:=Low(TCopyOption) to High(TCopyOption) do
      if Request.Flags and (1 shl Ord(Option))<>0 then Include(Flags,Option);
    Reply := LongInt(Call.Task.Files.CopyFile(Text,Dest,Flags,Request.Owner,Copied));
    Request.Copied := Copied
  end;

  procedure ReadKey;
  begin
    Raw := ((Call.Task.IO.Input=nil) or Call.Task.IO.Input.IsTty) and TerminalHandle(StdInputHandle);
    if Raw then BeginKeyInput(Old);
    try
      if Call.Task.IO.Read(Key)<>0 then Reply := Key[0]
      else if Value=1 then Reply := -1
    finally
      if Raw then EndKeyInput(Old)
    end
  end;

  { Keep the writer pinned until the task exits. Opening through the
    ordinary file table applies the caller's permissions and writer lock. }
  procedure PublishDisk;
  var Stream: TExBIO;
  begin
    if Session.Backing<>nil then InvalidBuffer;
    Text:=ReadText(Call.Space,PtrUInt(Request.Source));
    Dest:=ReadText(Call.Space,PtrUInt(Request.Target));
    if (Value<48) or (Value mod 8<>0) or (Value>MaxFileBytes div 512) then InvalidBuffer;
    if not SuperUser(Call.Task.Files.User) then begin Reply:=K_sec_vio; Exit end;
    Reply:=LongInt(Call.Task.Files.Stat(Dest,Item));
    if Reply<>K_ok then Exit;
    if Item.Kind<>nkFile then begin Reply:=K_bad_parm; Exit end;
    Stream:=TExBIO.Create(Call.Task.Files);
    try
      Reply:=LongInt(Stream.Open(Dest,'rw'));
      if Reply=K_ok then Reply:=LongInt(Stream.PublishDisk(Text,Value));
      if Reply=K_ok then begin
        Session.Backing:=Stream;
        Stream:=nil
      end
    finally Stream.Free end
  end;

  {$I exarmcopyio.inc}

begin
  with Call.Space do begin
    Op := LongInt(R[1]);
    Value := LongInt(R[2]);
    Address := R[3];
    Cursor := DataBase+ValueLimit;
    Limit := DataBase+NodeLimit
  end;
  if (Op<cmStart) or (Op>cmSameFile) then InvalidBuffer;
  if Call.CopyState=nil then Call.CopyState := TCopySession.Create;
  Session := Call.CopyState;
  Reply := 0;
  if not (Op in [cmInteractive,cmFlush,cmReadKey,cmStop,cmIpr]) then begin
    CheckWords(Call.Space,Address,SizeOf(Request));
    System.Move(Pointer(Address)^,Request,SizeOf(Request))
  end;
  case Op of
    cmPublishDisk: PublishDisk;
    cmPublishMessages: begin
      if Session.Replacing then InvalidBuffer;
      if Length(Session.FileData)>1024*1024 then Reply:=K_too_large
      else begin
        Text:=ReadText(Call.Space,PtrUInt(Request.Source));
        SetString(Name,PAnsiChar(Pointer(Session.FileData)),Length(Session.FileData));
        Reply:=LongInt(Call.Task.Files.PublishMessages(Text,Name,Session))
      end
    end;
    cmReadMessages: begin
      if Session.Replacing then InvalidBuffer;
      Text:=ReadText(Call.Space,PtrUInt(Request.Source));
      if not Call.Task.Files.ReadMessages(Text,Name) then Reply:=K_no_entry
      else begin
        Request.Size:=Length(Name);
        SetLength(Session.FileData,Request.Size);
        if Request.Size>0 then System.Move(Name[1],Session.FileData[0],Request.Size)
      end
    end;
    cmCommand: Reply:=ExecuteLine(Call,Pattern);
    cmHistory: begin
      try
        Request.Target:=Export(Call.Task.History(Value));
        Reply:=1
      except on E: ECommandError do Request.Target:=nil end
    end;
    cmStart: begin
      Session.InDirectory := False;
      Session.HasEntry := False;
      Session.Active := False;
      Text := Pattern;
      Reply := LongInt(Session.Tree.Start(EncodePath(Text),Value<>0,Position));
      Request.Mode := Position;
      Session.Active := Reply=K_ok
    end;
    cmAdvance: begin
      if not Session.Active then InvalidBuffer;
      Session.HasEntry := False;
      Session.InDirectory := Session.Tree.Advance(Call.Task.Files,Status);
      if Session.InDirectory then begin
        Request.Source := Export(DecodePath(Session.Tree.Path));
        Reply := 1
      end else begin
        Session.Active := False;
        Reply := LongInt(Status)
      end
    end;
    cmNext: begin
      if not Session.InDirectory then InvalidBuffer;
      Session.HasEntry := Session.Tree.Next(Name,Mode);
      if Session.HasEntry then begin
        Request.Source := Export(DecodePath(JoinPath(Session.Tree.Path,Name)));
        Request.Name := Export(DecodePath(Name));
        Request.Target := Request.Name;
        Request.Mode := LongInt(Mode);
        Reply := 1
      end
    end;
    cmSubstitute: begin
      { Value=1 requests a directory substitution before enumerating its
        files. Clear stale captures after an exhausted directory. }
      if not Session.InDirectory or (Value<>Ord(not Session.HasEntry)) then InvalidBuffer;
      Text := Pattern;
      if not Session.HasEntry then Session.Tree.RestartDir;
      Request.Target := Export(DecodePath(Session.Tree.Substitute(EncodePath(Text))))
    end;
    cmSameFile: begin
      Text:=ReadText(Call.Space,PtrUInt(Request.Source));
      Dest:=ReadText(Call.Space,PtrUInt(Request.Target));
      Status:=Call.Task.Files.Stat(Text,Item);
      if Status<>K_no_entry then begin
        Check(Status,Text);
        Status:=Call.Task.Files.Stat(Dest,Other);
        if Status<>K_no_entry then begin
          Check(Status,Dest);
          Reply:=Ord((Item.Device=Other.Device) and (Item.Number=Other.Number))
        end
      end
    end;
    cmStat: begin
      Text := ReadText(Call.Space,PtrUInt(Request.Source));
      Reply := LongInt(Call.Task.Files.Stat(Text,Item));
      if Reply=K_ok then begin
        Request.Mode := EntryMode(Item);
        Request.Directory := Item.Kind=nkDirectory;
        Request.Special := Item.Kind=nkEscape;
        Request.Hidden := Item.Hidden;
        Request.Modified := LongInt(Item.Modified);
        Request.Created := LongInt(Item.Created);
        Request.Size := LongInt(Item.Size)
      end
    end;
    cmLimit: begin
      Text := ReadText(Call.Space,PtrUInt(Request.Source));
      ScanDate(Reply,Text,Value<>0)
    end;
    cmOwner: begin
      Text := ReadText(Call.Space,PtrUInt(Request.Source));
      if Accounts.TryFind(Text,Owner) then Reply := Owner and $7F7F else Reply := -1
    end;
    cmCheck,cmDiagnostic: begin
      Text := ReadText(Call.Space,PtrUInt(Request.Source));
      if Op=cmCheck then Check(Cardinal(Value),Text)
      else Call.Task.IO.Error(FileDiagnostic(Cardinal(Value),Text)+LineEnding)
    end;
    cmStop: begin
      if Call.Pending<>'' then Call.Task.IO.Write(Call.Pending);
      raise ETaskHalt.Create(Value)
    end;
    cmInteractive: Reply := Ord(not Call.Task.Background and
      ((Call.Task.IO.Output=nil) or Call.Task.IO.Output.IsTty) and TerminalHandle(StdOutputHandle));
    cmIpr: Reply := Ord(Call.Task.Background or Call.Task.Independent);
    cmFileError: begin
      Text := ReadText(Call.Space,PtrUInt(Request.Source));
      Dest := ReadText(Call.Space,PtrUInt(Request.Target));
      Call.Task.IO.Error(Text+FileDiagnostic(Cardinal(Value),'')+Dest+LineEnding)
    end;
    cmRunTemplate: begin
      { Derive the path from the kernel's walk, never from a caller's
        previous copy of a directory entry. }
      if not Session.HasEntry then InvalidBuffer;
      Text := ReadText(Call.Space,PtrUInt(Request.Source));
      Dest := DecodePath(JoinPath(Session.Tree.Path,Session.Tree.EntryName));
      RunTemplate(Call.Task,Dest,Text)
    end;
    cmReadKey: ReadKey;
    cmFlush: begin
      if Call.Pending<>'' then begin Call.Task.IO.Write(Call.Pending); Call.Pending := '' end
    end;
    cmTransfer: Transfer;
    cmMakeDir,cmUnlink: begin
      Text := ReadText(Call.Space,PtrUInt(Request.Source));
      if Op=cmMakeDir then Reply := LongInt(Call.Task.Files.Change(ckMkdir,'',Text))
      else Reply := LongInt(Call.Task.Files.Change(ckRemove,Text,''))
    end;
    cmEncode,cmDecode,cmBasename: begin
      Text := ReadText(Call.Space,PtrUInt(Request.Source));
      if Op=cmDecode then Request.Target := Export(DecodePath(Text))
      else begin
        if Op=cmBasename then Text := ExtractFileName(Text);
        Request.Target := Export(EncodePath(Text))
      end
    end;
    cmPrepare..cmCanCreate,cmResize,cmVerify,cmBeginReplace..cmTryRead,cmTryCreate: BufferIO;
  else InvalidBuffer end;
  if not (Op in [cmInteractive,cmFlush,cmReadKey,cmStop,cmIpr]) then
    System.Move(Request,Pointer(Address)^,SizeOf(Request));
  Call.Space.R[0] := Cardinal(Reply)
end;
