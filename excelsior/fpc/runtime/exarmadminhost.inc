{ Stat and Protect always resolve a pathname with the invoking task's
  credentials. The caller cannot supply an inode or any permission evidence. }
procedure AdminService(var Call: TInvocation);
var Request: TAdminRequest;
    Address,Cursor,Limit: PtrUInt;
    Op,Value,Reply: Cardinal;
    Path,Name: UTF8String;
    LabelText: string;
    Media: ILiveDisk;

  function InstallAccounts: Cardinal;
  type
    TEntries=array[0..255] of TArmAccount;
  var
    Batch: ^TEntries;
    I,J: Integer;
    Item: TUserRecord;
    Seen: array[0..1,0..127] of Boolean;
    Caller: TUserCode;
    CommandText: RawByteString;
  begin
    Caller:=Call.Task.Files.User;
    if not SuperUser(Caller) then Exit(K_sec_vio);
    if (Value=0) or (Value>256) then InvalidBuffer;
    CheckWords(Call.Space,Address,Value*SizeOf(TArmAccount));
    Batch:=Pointer(Address);
    FillChar(Seen,SizeOf(Seen),0);
    { Validate the whole batch before the first assignment. The account
      service does not wait or read any more data during this update. }
    for I:=0 to Integer(Value)-1 do with Batch^[I] do begin
      if not (Kind in ['G','U']) or (Id>127) or (Group>127) or (Priv>1) or
         (Name[0]=#0) or (Name[7]<>#0) or (Password[7]<>#0) or
         (Command[255]<>#0) then Exit(K_bad_parm);
      if (Kind='G') and (Id<>Group) then Exit(K_bad_parm);
      if (Kind='U') and (Command[0]=#0) then Exit(K_bad_parm);
      if Seen[Ord(Kind='U'),Id] then Exit(K_bad_parm);
      Seen[Ord(Kind='U'),Id]:=True;
      for J:=0 to I-1 do
        if (Batch^[J].Kind=Kind) and (StrComp(@Batch^[J].Name,@Name)=0) then Exit(K_duplicate);
      if Kind='U' then
        for J:=0 to 127 do
          if (J<>Id) and (Accounts.UserName(J)=UTF8String(PAnsiChar(@Name))) then Exit(K_duplicate)
    end;
    for I:=0 to Integer(Value)-1 do with Batch^[I] do begin
      Item.Uid:=Id; Item.Gid:=Group; Item.Name:=PAnsiChar(@Name);
      Item.Privileged:=Priv<>0;
      if Kind='G' then Accounts.SetGroup(Caller,Item)
      else begin
        Item.Password:=PAnsiChar(@Password);
        CommandText:=PAnsiChar(@Command);
        Accounts.SetUser(Caller,Item,CommandText);
        if Length(Item.Password)>0 then FillChar(Item.Password[1],Length(Item.Password),0)
      end;
      if not Item.Done then Exit(K_bad_parm)
    end;
    Result:=K_ok
  end;

  function Export(const S: UTF8String): PAnsiChar;
  begin
    Result := PutText(Cursor,Limit,S)
  end;

  procedure RequireConsole;
  begin
    if Call.Task.Background or Call.Task.Independent or
       ((Call.Task.IO.Input<>nil) and not Call.Task.IO.Input.IsTty) or
       ((Call.Task.IO.Output<>nil) and not Call.Task.IO.Output.IsTty) or
       not TerminalHandle(StdInputHandle) or not TerminalHandle(StdOutputHandle) then
      raise ECommandError.Create('mkfs requires interactive confirmation')
  end;

  { Keep the prompt, response and commit in one call. The same private
    device name and label reach both checks even if reading a key blocks. }
  function ConfirmFormat: Boolean;
  var Key: array[0..0] of Byte;
      Old: TTerminalState;
      Prompt: UTF8String;
      I: Integer;
  begin
    Result := False;
    for I:=1 to Length(Path) do if Ord(Path[I])<32 then Exit;
    for I:=1 to Length(Name) do if Ord(Name[I])<32 then Exit;
    if Value=1 then Prompt := 'Excelsior' else Prompt := 'MSDOS';
    Prompt := 'make "'+Prompt+'" file system at "'+Path+'"';
    if (Name<>'') and (Name<>'UL') then Prompt := Prompt+', label "'+Name+'"; '
    else Prompt := Prompt+';';
    Call.Task.IO.Write(Call.Pending+Prompt+' are you sure? ');
    Call.Pending := '';
    BeginKeyInput(Old);
    try
      while Call.Task.IO.Read(Key)=1 do begin
        case Key[0] of
          Ord('Y'),Ord('y'),Ord('N'),Ord('n'): begin
            Call.Task.IO.Write(AnsiChar(Key[0])+LineEnding);
            Exit(Key[0] in [Ord('Y'),Ord('y')])
          end;
          0,3,24,27,$8F,$9B: Break;
          else Call.Task.IO.Write(#7)
        end
      end;
      Call.Task.IO.Write(LineEnding)
    finally
      EndKeyInput(Old)
    end
  end;

begin
  with Call.Space do begin
    Op := R[1];
    Value := R[2];
    Address := R[3];
    Cursor := DataBase+ValueLimit;
    Limit := DataBase+NodeLimit
  end;
  if Op=amCanEditAccounts then begin
    if (Value<>0) or (Address<>0) then InvalidBuffer;
    if not SuperUser(Call.Task.Files.User) then Reply:=K_sec_vio;
    Call.Space.R[0]:=Reply;
    Exit
  end;
  if Op=amAccounts then begin
    Call.Space.R[0]:=InstallAccounts;
    Exit
  end;
  if Op in [amKeyboardRead,amKeyboardWrite] then begin
    if Value<>0 then InvalidBuffer;
    CheckWords(Call.Space,Address,SizeOf(Call.Task.Kernel.KeyboardMap));
    if Op=amKeyboardRead then
      System.Move(Call.Task.Kernel.KeyboardMap,Pointer(Address)^,256)
    else if not SuperUser(Call.Task.Files.User) then Reply:=K_sec_vio
    else System.Move(Pointer(Address)^,Call.Task.Kernel.KeyboardMap,256);
    Call.Space.R[0]:=Reply;
    Exit
  end;
  CheckWords(Call.Space,Address,SizeOf(Request));
  System.Move(Pointer(Address)^,Request,SizeOf(Request));
  Path := ReadText(Call.Space,PtrUInt(Request.Path));
  case Op of
    amStat,amAccess,amOwner: begin
      if ((Op=amAccess) and (Value and not Cardinal($CFFF)<>0)) or
         ((Op=amOwner) and (Value and not Cardinal($7F7F)<>0)) then InvalidBuffer;
      if (Op<>amStat) and not Call.AdminValid then Reply := K_busy
      else Reply := Call.Task.Files.StatForChange(Path,Call.AdminNode,Call.AdminVolumeGeneration,Op<>amStat);
      if (Reply=K_ok) and (Op<>amStat) then
        Reply := Call.Task.Files.Protect(Call.AdminNode,Value,Op=amOwner);
      Call.AdminValid := Reply=K_ok;
      if Call.AdminValid then begin
        Request.Mode := Call.AdminNode.Protection and $FFFF;
        Request.Owner := (Call.AdminNode.Protection shr 16) and $7F7F
      end
    end;
    amMakeNode: begin
      if Value and not Cardinal($CFFF)<>0 then InvalidBuffer;
      Name := ReadText(Call.Space,PtrUInt(Request.Name));
      Reply := Call.Task.Files.MakeNode(Path,EncodePath(Name),Value)
    end;
    amMount: begin
      if Value>1 then InvalidBuffer;
      Name := ReadText(Call.Space,PtrUInt(Request.Name));
      Reply := Call.Task.Files.Mount(Path,Name,Value<>0,LabelText);
      if Reply=K_ok then Request.Name := Export(LabelText)
    end;
    amUnmount: Reply := Call.Task.Files.Unmount(Path);
    amCheckDevice,amFormat: begin
      RequireConsole;
      Reply := Call.Task.Files.FormatDevice(Path,'',0,False,Media);
      if (Op=amFormat) and (Reply=K_ok) then begin
        if not (Value in [1,2]) then InvalidBuffer;
        Name := ReadText(Call.Space,PtrUInt(Request.Name));
        if Length(EncodePath(Name))>7 then Reply := K_too_large
        else if ConfirmFormat then begin
          if Value<>1 then Reply := K_bad_fsys
          else Reply := Call.Task.Files.FormatDevice(Path,Name,ExTime.Time(Call.Task.Kernel),True,Media)
        end
      end
    end;
  else InvalidBuffer end;
  System.Move(Request,Pointer(Address)^,SizeOf(Request));
  Call.Space.R[0] := Reply
end;
