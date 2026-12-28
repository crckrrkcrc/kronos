{ The only handle is private to the invocation. BIO stages changes to XD
  files until explicit close. Freeing the handle on cancellation discards
  those changes and releases the writer pin. }
procedure PatchService(var Call: TInvocation);
var
  Operation,Value: LongInt;
  Address: PtrUInt;
  Request: TPatchRequest;
  FileIO: TExBIO;
  Buffer: array[0..patchChunk-1] of Byte;
  Path: UTF8String;
  Status: Cardinal;
begin
  Operation := LongInt(Call.Space.R[1]);
  Value := LongInt(Call.Space.R[2]);
  Address := Call.Space.R[3];
  if Operation=pmOpen then begin
    Path := ReadText(Call.Space,Address);
    if Call.PatchFile<>nil then InvalidBuffer;
    { BIO.Open on a registered /dev/ name would grant direct sector IO. }
    if Path='' then Status := K_bad_name
    else if Copy(Path,1,5)='/dev/' then Status := K_sec_vio
    else begin
      FileIO := TExBIO.Create(Call.Task.Files);
      try
        case Value of
          pmModify: Status := FileIO.Open(Path,'m');
          pmReadWrite: Status := FileIO.Open(Path,'rw');
          pmWriteOnly: Status := FileIO.Open(Path,'w');
          pmNewClock: begin
            Status := FileIO.Open(Path,'rwh',True);
            if Status=K_ok then Status := FileIO.SetEnd(4)
          end;
        else InvalidBuffer end;
        if Status=K_ok then begin
          Call.PatchFile := FileIO;
          FileIO := nil
        end
      finally FileIO.Free end
    end
  end else begin
    FileIO := Call.PatchFile;
    case Operation of
      pmRead,pmWrite: begin
        CheckWords(Call.Space,Address,SizeOf(Request));
        System.Move(Pointer(Address)^,Request,SizeOf(Request));
        if (Request.Count<1) or (Request.Count>patchChunk) or (Value<0) or
           (Value>MaxFileBytes-Request.Count) then InvalidBuffer;
        Address := PtrUInt(Request.Data);
        CheckWords(Call.Space,Address,Request.Count);
        if FileIO=nil then InvalidBuffer;
        if (Operation=pmWrite) and (Value>FileIO.Eof-Request.Count) then Status := K_bad_parm
        else Status := FileIO.Seek(Value,0);
        if Status=K_ok then begin
          if Operation=pmRead then begin
            Status := FileIO.Read(Buffer,Request.Count);
            if (Status=K_ok) and (FileIO.IoLen<>Request.Count) then Status := K_no_data;
            if Status=K_ok then System.Move(Buffer[0],Pointer(Address)^,Request.Count)
          end else begin
            System.Move(Pointer(Address)^,Buffer[0],Request.Count);
            Status := FileIO.Write(Buffer,Request.Count)
          end
        end
      end;
      pmSize: begin
        if FileIO=nil then InvalidBuffer;
        Status := Cardinal(FileIO.Eof)
      end;
      pmClose: begin
        if FileIO=nil then InvalidBuffer;
        Status := FileIO.Close;
        FreeAndNil(Call.PatchFile)
      end;
    else InvalidBuffer end
  end;
  Call.Space.R[0] := Status
end;
