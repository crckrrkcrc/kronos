{ FileOp uses caller-relative names and task permissions. Snapshot the request
  and never give the filesystem a pointer into an application mapping. }
procedure FileService(var Call: TInvocation);
var Request: TArmFileRequest;
    Op,Index,Address: Cardinal;
    Path: UTF8String;
    H: TExHandle;
    Data: TBytes;
    Usage: TArmVolume;
    N: Integer;
    Item: PNode;
begin
  Op:=Call.Space.R[1];
  { Extension services have their own request layouts. Only the original
    operations use TArmFileRequest. }
  case Op of
    afInstallBatch: begin
      { Only the embedded public assets are addressable. Names, file data
        and target directory never come from the caller. }
      Index:=Call.Space.R[2];
      if (Index>High(Integer)) or (Index mod ExampleBatch<>0) then InvalidBuffer;
      N:=InstallExampleBatch(Call.Task,Index,ExampleBatch);
      if N<0 then InvalidBuffer;
      Call.Space.R[0]:=N;
      Exit
    end;
    100..149: begin ModelService(Call); Exit end;
    150..199: begin LegacyService(Call); Exit end;
    200..249: begin GrammarService(Call); Exit end;
    250..299: begin ArchiveService(Call); Exit end
  end;
  Index:=Call.Space.R[2];
  CheckWords(Call.Space,Call.Space.R[3],SizeOf(Request));
  Request:=PArmFileRequest(Call.Space.R[3])^;
  Address:=PtrUInt(Request.Buffer);
  Path:=ReadText(Call.Space,PtrUInt(Request.Path));
  Call.Space.R[0]:=0;
  case Op of
    afUsage: begin
      CheckWords(Call.Space,Address,SizeOf(Usage));
      Check(Call.Task.Files.VolumeUsage(Path,Usage.Blocks,Usage.FreeBlocks,
              Usage.Files,Usage.FreeFiles),Path);
      Move(Usage,Pointer(Address)^,SizeOf(Usage))
    end;
    afSize,afRead: begin
      if Op=afRead then begin
        if (Request.Count<0) or (Request.Count>MaxTransfer) or
           (Index>Cardinal(High(Integer)-Request.Count)) then InvalidBuffer;
        CheckWords(Call.Space,Address,Request.Count)
      end;
      Check(Call.Task.Files.Open(Path,H),Path);
      try
        if Op=afSize then begin
          Check(Call.Task.Files.Size(H,N),Path);
          if (N<0) or (Cardinal(N)>Index) then Check(K_too_large,Path)
        end else begin
          N:=Request.Count;
          SetLength(Data,N);
          Check(Call.Task.Files.Read(H,Index,Data,0,N),Path);
          if Cardinal(N)>Cardinal(Request.Count) then InvalidBuffer;
          if N<>0 then Move(Data[0],Pointer(Address)^,N)
        end;
        Call.Space.R[0]:=N
      finally Call.Task.Files.Close(H) end
    end;
    afCreate: begin
      if (Request.Count<0) or (Request.Count>MaxTransfer) or
         (Readable(Call.Space,Address)<Cardinal(Request.Count)) then InvalidBuffer;
      SetLength(Data,Request.Count);
      if Request.Count>0 then Move(Pointer(Address)^,Data[0],Request.Count);
      Check(Call.Task.Files.CreateData(Path,Data,Request.Count),Path)
    end;
    afMatch: begin
      if (Call.Order=nil) or (Index>=Cardinal(Call.Order.Count)) then InvalidBuffer;
      Item:=Call.Order[Index];
      Call.Space.R[0]:=Ord((Item^.Kind=nkFile) and ExFsWalk.Matches(Path,Item^.Name))
    end;
    else InvalidBuffer
  end
end;
