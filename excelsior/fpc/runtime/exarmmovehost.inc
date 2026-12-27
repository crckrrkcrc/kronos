{ The caller chooses the filesystem primitive. Never accept a file handle,
  traversal state or a pointer to a managed object from the process. }
procedure MoveService(var Call: TInvocation);
var Request: TCopyRequest;
    Source,Target: UTF8String;
    Op,Hidden: Cardinal;
    Kind: TChangeKind;
begin
  with Call.Space do begin
    CheckWords(Call.Space,R[3],SizeOf(Request));
    System.Move(Pointer(R[3])^,Request,SizeOf(Request));
    Op := R[1];
    Hidden := R[2]
  end;
  Source := ReadText(Call.Space,PtrUInt(Request.Source));
  case Op of
    mmRename,mmLink: begin
      if Hidden>1 then InvalidBuffer;
      Target := ReadText(Call.Space,PtrUInt(Request.Target));
      if Op=mmRename then Kind := ckRename else Kind := ckLink;
      Call.Space.R[0] := Call.Task.Files.Change(Kind,Source,Target,Hidden<>0)
    end;
    mmInfo: begin
      Call.Task.Env.Put('INFO',Source,True);
      Call.Space.R[0] := 0
    end;
  else InvalidBuffer end
end;
