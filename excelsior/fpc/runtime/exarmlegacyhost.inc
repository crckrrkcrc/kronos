{ The stream stays with this invocation. Cancellation frees an unpublished
  inode or discards uncommitted changes to an existing file. }
procedure LegacyService(var Call: TInvocation);
var Stream: TExBIO;
    Operation,Value,Reply: LongInt;
    Address: PtrUInt;
    Path: UTF8String;
    Data: TBytes;
    Status: Cardinal;
begin
  Operation:=LongInt(Call.Space.R[1]);
  Value:=LongInt(Call.Space.R[2]);
  Address:=Call.Space.R[3];
  Stream:=TExBIO(Call.LegacyState);
  Reply:=0;
  Status:=K_ok;
  if Operation in [lgCreate,lgUpdate] then begin
    if Stream<>nil then InvalidBuffer;
    Path:=ReadText(Call.Space,Address);
    { Opening a device with write access would also expose raw sectors. }
    if Copy(Path,1,5)='/dev/' then Status:=K_sec_vio
    else begin
      Stream:=TExBIO.Create(Call.Task.Files);
      try
        Status:=Stream.Open(Path,'rw',Operation=lgCreate);
        if Status=K_ok then begin
          Call.LegacyState:=Stream;
          Stream:=nil
        end
      finally Stream.Free end
    end
  end else begin
    if Stream=nil then InvalidBuffer;
    case Operation of
      lgSize: Reply:=Stream.Eof;
      lgPosition: Reply:=Stream.Position;
      lgReserve,lgSetSize,lgSeek,lgCut: begin
        if (Value<0) or (Value>MaxFileBytes) then InvalidBuffer;
        case Operation of
          lgReserve: Status:=Stream.Extend(Value);
          lgSetSize: Status:=Stream.SetEnd(Value);
          lgSeek: Status:=Stream.Seek(Value,0);
          lgCut: Status:=Stream.Cut(Value)
        end
      end;
      lgLine,lgRead,lgWrite: begin
        if (Value<1) or (Value>MaxTransfer) then InvalidBuffer;
        SetLength(Data,Value);
        if Operation in [lgLine,lgRead] then begin
          CheckWords(Call.Space,Address,Value);
          if Operation=lgLine then begin
            Status:=Stream.GetStr(Data,0);
            if Status=K_ok then System.Move(Data[0],Pointer(Address)^,Value)
          end else begin
            Status:=Stream.Read(Data,Value);
            if Status=K_ok then begin
              if (Stream.IoLen<0) or (Stream.IoLen>Value) then InvalidBuffer;
              if Stream.IoLen>0 then System.Move(Data[0],Pointer(Address)^,Stream.IoLen)
            end
          end
        end else begin
          if Readable(Call.Space,Address)<Cardinal(Value) then InvalidBuffer;
          System.Move(Pointer(Address)^,Data[0],Value);
          Status:=Stream.Write(Data,Value)
        end;
        if Status<>K_ok then Reply:=-LongInt(Status)
        else Reply:=Stream.IoLen;
        Status:=K_ok
      end;
      lgPublish: begin
        Path:=ReadText(Call.Space,Address);
        Status:=Stream.PublishLegacy(Path);
        if Status=K_ok then FreeAndNil(Call.LegacyState)
      end;
      lgClose: begin
        Status:=Stream.Close;
        FreeAndNil(Call.LegacyState)
      end;
    else InvalidBuffer end
  end;
  if Status<>K_ok then Reply:=LongInt(Status);
  Call.Space.R[0]:=Cardinal(Reply)
end;
