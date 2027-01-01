  { Sector drivers need a complete disk image per call. Export only
    bounded ranges to USR, which interprets and assembles the media. }
  procedure BufferIO;
  var Stream: TExBIO;
      Data: TBytes;
      Addr: PtrUInt;
      IO: TMediaOp;

    procedure LoadFile(var Bytes: TBytes);
    begin
      Stream := TExBIO.Create(Call.Task.Files);
      try
        Check(Stream.Open(Text,'r'),Text);
        if (Stream.Eof<0) or (Stream.Eof>MaxFileBytes) then Check(K_too_large,Text);
        SetLength(Bytes,Stream.Eof);
        if Length(Bytes)>0 then begin
          Check(Stream.Read(Bytes,Length(Bytes)),Text);
          if Stream.IoLen<>Length(Bytes) then Check(K_io_error,Text)
        end;
        Check(Stream.Close,Text)
      finally Stream.Free end
    end;

  begin
    { Extraction may read the virtual medium while staging a file.
      Keep device writes and reads of a partial output disallowed. }
    if Session.Replacing and not (Op in [cmWrite,cmCommitReplace,cmClose,cmTryRead]) and
       not ((Op=cmRead) and (Value=1)) then InvalidBuffer;
    if Op in [cmPrepare,cmReadDevice,cmOpen,cmCanCreate,cmBeginReplace,cmTryRead,cmTryCreate] then
      Text := ReadText(Call.Space,PtrUInt(Request.Source));
    case Op of
      cmTryRead: begin
        if (Request.Count<1) or (Request.Count>copyReadChunk) or (Request.Offset<0) or
           (Request.Offset>MaxFileBytes-Request.Count) then InvalidBuffer;
        Addr := PtrUInt(Request.Data);
        CheckWords(Call.Space,Addr,Request.Count);
        Reply := -1;
        Stream := TExBIO.Create(Call.Task.Files);
        try
          Request.Mode := LongInt(Stream.Open(Text,'r'));
          if Request.Mode<>K_ok then Exit;
          if Request.Offset>=Stream.Eof then Reply := 0
          else begin
            Request.Mode := LongInt(Stream.Seek(Request.Offset,0));
            if Request.Mode<>K_ok then Exit;
            SetLength(Data,Request.Count);
            Request.Mode := LongInt(Stream.Read(Data,Request.Count));
            if Request.Mode<>K_ok then Exit;
            if (Stream.IoLen<0) or (Stream.IoLen>Request.Count) then InvalidBuffer;
            Reply := Stream.IoLen;
            if Reply>0 then System.Move(Data[0],Pointer(Addr)^,Reply)
          end;
          Request.Mode := LongInt(Stream.Close);
          if Request.Mode<>K_ok then Reply := -1
        finally Stream.Free end
      end;
      cmBeginReplace: begin
        if (Text='') or (Value<0) or (Value>16*1024*1024) then InvalidBuffer;
        Session.FileData := nil;
        SetLength(Session.FileData,Value);
        Session.Output := Text;
        Session.Written := 0;
        Session.Replacing := True
      end;
      cmCommitReplace: begin
        if not Session.Replacing or (Session.Written<>Length(Session.FileData)) then InvalidBuffer;
        Text := Session.Output;
        Stream := TExBIO.Create(Call.Task.Files);
        try
          Check(Stream.OpenRedirect(Text,'w'),Text);
          if Session.Written>0 then begin
            Check(Stream.Write(Session.FileData,Session.Written),Text);
            if Stream.IoLen<>Session.Written then Check(K_io_error,Text)
          end;
          Check(Stream.Close,Text)
        finally Stream.Free end;
        Session.Replacing := False;
        Session.Output := '';
        Session.FileData := nil
      end;
      cmOpen: begin
        Session.FileData := nil;
        LoadFile(Session.FileData);
        Request.Size := Length(Session.FileData)
      end;
      cmCanCreate,cmTryCreate: begin
        Reply := LongInt(Call.Task.Files.CheckCreate(Text));
        if Op=cmCanCreate then Check(Cardinal(Reply),Text);
        Session.Output := '';
        Session.FileData := nil;
        if Reply=K_ok then Session.Output := Text
      end;
      cmResize: begin
        if (Session.Output='') or (Value<0) or (Value>MaxFileBytes) then InvalidBuffer;
        SetLength(Session.FileData,Value)
      end;
      cmCreate: begin
        if Session.Output='' then InvalidBuffer;
        Check(Call.Task.Files.CreateData(Session.Output,Session.FileData,Length(Session.FileData)),Session.Output)
      end;
      cmPrepare,cmReadDevice: begin
        Session.Writable := False;
        if Op=cmPrepare then IO := mediaPrepare else IO := mediaRead;
        Status:=Call.Task.Files.Medium(Text,Session.DeviceData,IO);
        if (Op=cmReadDevice) and (Value=1) and (Status=K_no_entry) then begin
          Reply:=LongInt(Status); Exit
        end;
        Check(Status,Text);
        Session.Device := Text;
        Session.Writable := Op=cmPrepare;
        Request.Size := Length(Session.DeviceData)
      end;
      cmWriteDevice: begin
        if not Session.Writable then InvalidBuffer;
        Check(Call.Task.Files.Medium(Session.Device,Session.DeviceData,mediaWrite),Session.Device);
        Session.Writable := False
      end;
      cmRead,cmWrite: begin
        if Session.Replacing and (Op=cmWrite) and ((Value<>0) or (Request.Offset<>Session.Written)) then InvalidBuffer;
        case Value of
          0: Data := Session.FileData;
          1: Data := Session.DeviceData;
        else InvalidBuffer end;
        if (Request.Count<1) or (Request.Count>copyChunk) or
           (Request.Offset<0) or (Request.Offset>Length(Data)-Request.Count) then InvalidBuffer;
        Addr := PtrUInt(Request.Data);
        CheckWords(Call.Space,Addr,Request.Count);
        if Op=cmRead then System.Move(Data[Request.Offset],Pointer(Addr)^,Request.Count)
        else System.Move(Pointer(Addr)^,Data[Request.Offset],Request.Count);
        if Session.Replacing and (Op=cmWrite) then Inc(Session.Written,Request.Count)
      end;
      cmVerify: begin
        if Value=0 then begin
          if Session.Output='' then InvalidBuffer;
          Text := Session.Output;
          LoadFile(Data);
          if (Length(Data)<>Length(Session.FileData)) or ((Length(Data)>0) and
             not CompareMem(@Data[0],@Session.FileData[0],Length(Data))) then Check(K_chk_err,Text)
        end else begin
          Text := Session.Device;
          Check(Call.Task.Files.Medium(Text,Data,mediaRead),Text);
          if (Length(Data)<>Length(Session.DeviceData)) or ((Length(Data)>0) and
             not CompareMem(@Data[0],@Session.DeviceData[0],Length(Data))) then Check(K_chk_err,Text)
        end
      end;
      cmClose: begin
        Session.Replacing := False;
        Session.FileData := nil;
        Session.DeviceData := nil;
        Session.Writable := False;
        Session.Output := '';
        Session.Device := ''
      end
    end
  end;
