{ The caller owns selection, ordering and presentation. Tree and directory
  descriptors stay in the task and are never supplied by a user pointer. }
procedure InitListing(var Call: TInvocation);
begin
  Call.MxList := nil;
  Call.MxActive := False;
  Call.MxReady := False
end;

procedure FreeListing(var Call: TInvocation);
begin
  Call.MxList.Free
end;

procedure ListService(var Call: TInvocation);
var Op,Value,Reply: Integer;
    Buffer,Cursor,Limit: PtrUInt;
    Mx: TMxListing;
    Text,Key: RawByteString;
    User: TMxUser;
    Date: TListDate;
    Mode: TExBits;

  function ExportText(const S: RawByteString): Integer;
  begin
    Cursor := Call.Space.DataBase+ValueLimit;
    Limit := Call.Space.DataBase+NodeLimit;
    Result := PtrInt(PutText(Cursor,Limit,S))
  end;

  procedure WalkError;
  begin
    if Mx.LastError=K_bad_parm then
      Mx.Report(Mx.LastError,'"%s"\n%*c^ %%s\n',[Call.MxPattern,Mx.ErrorPos+1,#32])
    else Mx.Report(Mx.LastError,'"%s" %%s "%s"\n',[Call.MxPattern,Mx.EName])
  end;

  procedure Attributes;
  var FileNode: TWalkNode;
      Item: TListAttrs;
      Flags: TExBits;
      N,MaxName: Integer;
  begin
    CheckWords(Call.Space,Buffer,SizeOf(Item));
    MaxName := Readable(Call.Space,PtrUInt(Value));
    if MaxName>1024 then MaxName := 1024;
    N := 0;
    while (N<MaxName) and (PAnsiChar(Value)[N]<>#0) do Inc(N);
    if N=MaxName then InvalidBuffer;
    SetString(Text,PAnsiChar(Value),N);
    Item := Default(TListAttrs);
    Item.Stamp := ExTime.Clock;
    Mx.OpenNode(Call.MxDir,FileNode,Text,'');
    Item.Error := Mx.LastError;
    if Mx.Done then
    begin
      Flags := Mx.NodeKind(FileNode);
      if Flags and 8<>0 then Item.Kind := 1
      else if Flags and 16<>0 then Item.Kind := 2
      else if Flags and 32<>0 then Item.Kind := 3;
      Mx.GetAttr(FileNode,attr_links,Item.Links);
      Mx.GetAttr(FileNode,attr_inode,Item.Inode);
      Mx.GetAttr(FileNode,attr_uid,Item.UserId);
      Mx.GetAttr(FileNode,attr_gid,Item.GroupId);
      Mx.GetAttr(FileNode,attr_pro,Flags);
      Item.Protection := Flags;
      if Op=lmCreated then Mx.GetAttr(FileNode,attr_ctime,Item.Stamp)
      else Mx.GetAttr(FileNode,attr_wtime,Item.Stamp);
      if Item.Kind in [0,2] then Item.Bytes := Mx.NodeSize(FileNode);
      Mx.CloseNode(FileNode)
    end;
    System.Move(Item,Pointer(Buffer)^,SizeOf(Item))
  end;

begin
  with Call.Space do begin
    Op := LongInt(R[1]);
    Value := LongInt(R[2]);
    Buffer := R[3]
  end;
  if Call.MxList=nil then Call.MxList := TMxListing.Create(Call.Task);
  Mx := Call.MxList;
  Reply := 0;
  case Op of
    lmIsTty: Reply := Ord(Mx.IsTty(Mx.StdOut));
    lmAfter,lmBefore: begin
      if Op=lmAfter then Key := 'after' else Key := 'before';
      if Mx.ArgString(Key,Text) then ExTime.ScanDate(Reply,Text,Op=lmBefore)
      else Reply := Low(Integer)
    end;
    lmClock: Reply := ExTime.Clock;
    lmStart: begin
      if Value=-1 then Call.MxPattern := '*'
      else begin
        if (Value<0) or (Value>=Length(Call.Task.Args.Words)) then InvalidBuffer;
        Call.MxPattern := Mx.EncodeName(Call.Task.Args.Words[Value])
      end;
      Call.MxReady := False;
      Call.MxDir := Default(TWalkNode);
      Mx.Walk(Call.MxWalk,Call.MxPattern,False);
      if not Mx.Done then WalkError;
      Call.MxActive := True
    end;
    lmDirectory: begin
      if not Call.MxActive then InvalidBuffer;
      Call.MxReady := Mx.NextDir(Call.MxWalk);
      if not Mx.Done then WalkError;
      if Call.MxReady then begin
        Mx.DirPath(Call.MxWalk,Text);
        Call.MxDir := Mx.Directory(Call.MxWalk);
        Reply := ExportText(Text)
      end
    end;
    lmEntry: begin
      if not Call.MxReady then InvalidBuffer;
      CheckWords(Call.Space,Buffer,SizeOf(Mode));
      if Mx.NextEntry(Call.MxWalk,Text,Mode) then begin
        Reply := ExportText(Text);
        PCardinal(Buffer)^ := Cardinal(Mode)
      end;
      if not Mx.Done then WalkError
    end;
    lmAttr,lmCreated: begin
      if not Call.MxReady then InvalidBuffer;
      Attributes
    end;
    lmUser,lmGroup: begin
      if (Value<0) or (Value>$FFFF) then InvalidBuffer;
      if Op=lmUser then begin User.m_usr := Value; Mx.GetUser(User) end
      else begin User.m_gro := Value; Mx.GetGroup(User) end;
      if User.m_done then Reply := ExportText(User.m_name)
    end;
    lmCalendar: begin
      CheckWords(Call.Space,Buffer,SizeOf(Date));
      with Date do ExTime.Unpack(Value,Year,Month,Day,Hour,Minute,Second);
      System.Move(Date,Pointer(Buffer)^,SizeOf(Date))
    end;
    lmWrite: begin
      if (Value<0) or (Value>4096) then InvalidBuffer;
      Text := ReadText(Call.Space,Buffer,Value);
      WriteOutput(Call,DecodePath(Text))
    end;
    lmFinish: begin
      Call.MxDir := Default(TWalkNode);
      Call.MxReady := False;
      Call.MxActive := False;
      Mx.FinishWalk(Call.MxWalk)
    end;
    lmStop: begin
      if Call.Pending<>'' then begin Call.Task.IO.Write(Call.Pending); Call.Pending := '' end;
      Mx.Stop(K_bad_parm)
    end;
    lmError: begin
      Mx.MessageText(Text,Value,' *** (%%|32.32s) ***   ');
      Reply := ExportText(Text)
    end;
  else InvalidBuffer end;
  Call.Space.R[0] := Cardinal(Reply)
end;
