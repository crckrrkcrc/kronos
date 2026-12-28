{ Stat and Protect always resolve a pathname with the invoking task's
  credentials. The caller cannot supply an inode or any permission evidence. }
procedure AdminService(var Call: TInvocation);
var Request: TAdminRequest;
    Address,Cursor,Limit: PtrUInt;
    Op,Value,Reply: Cardinal;
    Path,Name: UTF8String;
    LabelText: string;
    Media: ILiveDisk;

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
