{ osFiles reports its status directly. It must not change BIO.done or BIO.iolen. }
function TTaskImports.OSFileCall(const Name: string; const A: array of ICell): ICell;
var H,Opened,Offset,N,FreeBlocks,Used: Integer;
    Code,Bits: Cardinal;
    Child: RawByteString;
    Source,Target: UTF8String;
    Node: TFileNode;
    Key: TFileKey;
    KeyData: array[0..SizeOf(TFileKey)-1] of Byte absolute Key;
    Data: TBytes;
    Address: TCell;
    Memory: IHeapBlock;
    Snapshot: TSystemSnapshot;
    CacheWords,Writes,Reads,Hits: Integer;

  function Transfer(Writing: Boolean): Cardinal;
  var P,Dev,Done,Chunk,Got: Integer;
      Raw: TExBIO;
      {$ifdef EX_RPI_PORTS}Request: TXDRequest; Start,Size: Integer;{$endif}
  begin
    P := A[1].V.N;
    Address := A[2].V;
    Offset := A[3].V.N;
    N := A[4].V.N;
    if (P<0) or (N<0) or (Offset<0) then Exit(K_bad_parm);
    if N>MaxFileBytes then Exit(K_too_large);
    if H<0 then
    begin
      Dev := DeviceIndex(H);
      if Dev<0 then Exit(K_bad_desc);
      {$ifdef EX_RPI_PORTS}
      if Devices[Dev].Port<>0 then begin
        A[4].V.N := 0;
        { Screen geometry and mouse packets need an explicit doio request. }
        if Devices[Dev].Flags and PortSpecial<>0 then Exit(K_unsuitable);
        if RpiFiles=nil then Exit(K_not_ready);
        Request := Default(TXDRequest);
        if Writing then Request.Op := rqWrite else Request.Op := rqRead;
        Request.Ofs := P;
        Request.Len := N;
        Request.Pos := Offset;
        Result := RpiRequestBuffer(Devices[Dev].Name,Request,Start,Size);
        if Result<>K_ok then Exit;
        if (Size<0) or (Size>N) or (Start<0) or
           ((Size>0) and not Address.AddressRange(Start,Size)) then Exit(K_bad_parm);
        SetLength(Data,Size);
        if Writing and (Size>0) then Address.TransferBytes(Start,Data,Size,False);
        Result := RpiFiles.doio(Devices[Dev].Port,Request,Data);
        if (Request.Len<0) or (Request.Len>Size) then Exit(K_io_error);
        if (Result=K_ok) and not Writing and (Request.Len>0) then
          Address.TransferBytes(Start,Data,Request.Len,True);
        if (Result=K_ok) or (Result=K_not_ready) then A[4].V.N := Request.Len;
        Exit;
      end;
      {$endif}
      if (N>0) and not Address.AddressRange(Offset,N) then Exit(K_bad_parm);
      Raw := Devices[Dev].RawFile;
      if Raw=nil then Exit(K_unsuitable);
      SetLength(Data,N);
      Result := Raw.Seek(P,0);
      if Result<>K_ok then Exit;
      if Writing then
      begin
        if N=0 then Exit(K_bad_parm);
        Address.TransferBytes(Offset,Data,N,False);
        Result := Raw.Write(Data,N);
      end
      else
      begin
        Result := Raw.Read(Data,N);
        if (Result=K_no_data) and (P<=Raw.Eof) then Result := K_ok;
        if Raw.IoLen>0 then Address.TransferBytes(Offset,Data,Raw.IoLen,True);
      end;
      A[4].V.N := Raw.IoLen;
      Exit;
    end;
    if N=0 then begin
      if Writing then Exit(K_bad_parm);
      Exit(OSFiles.Read(H,P,Data,0,N));
    end;
    if not Address.AddressRange(Offset,N) then Exit(K_bad_parm);
    Done := 0;
    Result := K_ok;
    while Done<N do begin
      if Writing then Chunk := 4096-P mod 4096 else Chunk := 16384;
      if Chunk>N-Done then Chunk := N-Done;
      SetLength(Data,Chunk);
      if Writing then begin
        Address.TransferBytes(Offset+Done,Data,Chunk,False);
        Result := OSFiles.WriteAt(H,P,Data);
        if Result<>K_ok then Break;
        Got := Chunk;
      end else begin
        Got := Chunk;
        Result := OSFiles.Read(H,P,Data,0,Got);
        if (Result<>K_ok) and (Result<>K_no_data) and (Result<>K_bad_fsys) then Break;
        if Got>0 then Address.TransferBytes(Offset+Done,Data,Got,True);
      end;
      Inc(Done,Got);
      Inc(P,Got);
      if (Result<>K_ok) or (Got<Chunk) then Break;
    end;
    A[4].V.N := Done;
  end;

begin
  if OSFiles=nil then OSFiles := Task.Files.IndependentTable;
  OSFiles.SetPrivilege(SuperUser(Task.Files.User));
  case Name of
    'osFiles.open_dev','osFiles.make_fs','osFiles.mount','osFiles.unmount',
    'osFiles.define_driver','osFiles.remove_driver': Exit(DriverCall(Name,A));
    'osFiles.root': begin
      if OSFiles.OpenDir('/',Opened)<>K_ok then Opened := 0;
      Exit(Num(Opened));
    end;
    'osFiles.statistic': begin
      Snapshot.Disk := OSFiles.DiskStats;
      Snapshot.Statistic(CacheWords,Writes,Reads,Hits);
      A[0].V.N := CacheWords;
      A[1].V.N := Writes;
      A[2].V.N := Reads;
      A[3].V.N := Hits;
      Exit(nil);
    end;
    'osFiles.copy_fname': begin
      Code := CopyFileName(A[1].V.AsText,A[0].V.Count,Child);
      if Code=K_ok then A[0].V.Put(TextValue(Child));
      Exit(Num(Code));
    end;
  end;
  H := A[0].V.N;
  if H<0 then
    case Name of
      'osFiles.getattr','osFiles.setattr','osFiles.du','osFiles.cut','osFiles.extend',
      'osFiles.close','osFiles.reopen','osFiles.flush','osFiles.state','osFiles.doio':
        Exit(DriverCall(Name,A));
    end;
  case Name of
    'osFiles.doio': begin
      Code := OSFiles.Describe(H,Node);
      if Code=K_ok then Code := K_unsuitable;
    end;
    'osFiles.getfhandle': begin
      if OSFiles.GetFileKey(H,Key)=K_ok then
      begin
        A[1].V.Field('fsys').V.Put(TextValue('EXC'));
        for N := 0 to High(KeyData) do A[1].V.Field('file').V.Item(N).V.N := KeyData[N];
      end;
      Exit(nil);
    end;
    'osFiles.openfh': begin
      A[0].V.N := 0;
      if A[1].V.Field('fsys').V.AsText<>'EXC' then Exit(Num(K_bad_fsys));
      for N := 0 to High(KeyData) do KeyData[N] := A[1].V.Field('file').V.Item(N).V.N;
      Code := OSFiles.OpenFileKey(Key,Opened);
      A[0].V.N := Opened;
    end;
    'osFiles.create': begin
      Code := OSFiles.CreateAnonymous(H,nkFile,A[2].V.N,A[3].V.N,'',Opened);
      A[1].V.N := Opened;
    end;
    'osFiles.make_dir': begin
      Code := OSFiles.CreateAnonymous(A[1].V.N,nkDirectory,0,0,'',Opened);
      A[0].V.N := Opened;
    end;
    'osFiles.make_node': begin
      Code := OSFiles.CreateAnonymous(H,nkEscape,0,0,A[2].V.AsText,Opened);
      A[1].V.N := Opened;
    end;
    'osFiles.move_dir': begin
      Code := CopyFileName(A[1].V.AsText,32,Child);
      if Code=K_ok then Code := OSFiles.ChildPath(H,DecodePath(Child),Source);
      if Code=K_ok then Code := CopyFileName(A[3].V.AsText,32,Child);
      if Code=K_ok then Code := OSFiles.ChildPath(A[2].V.N,DecodePath(Child),Target);
      if Code=K_ok then Code := OSFiles.Stat(Source,Node);
      if (Code=K_ok) and (Node.Kind<>nkDirectory) then Code := K_not_dir;
      if Code=K_ok then Code := OSFiles.Change(ckRename,Source,Target,A[4].V.Truth);
    end;
    'osFiles.setattr': begin
      OSFiles.SetAttr(H,A[1].V.N,Cardinal(A[2].V.N));
      Exit(nil);
    end;
    'osFiles.cut': Code := OSFiles.ResizeFile(H,A[1].V.N,rsCut);
    'osFiles.extend': Code := OSFiles.ResizeFile(H,A[1].V.N,rsExtend);
    'osFiles.open': begin
      Code := CopyFileName(A[2].V.AsText,32,Child);
      Opened := 0;
      if Code=K_ok then Code := OSFiles.OpenAt(H,DecodePath(Child),A[3].V.N,Opened);
      if Code=K_inv_op then
      begin
        Code := OSFiles.ChildPath(H,DecodePath(Child),Target);
        if Code=K_ok then Code := OSFiles.Stat(Target,Node);
        if Code=K_ok then Code := OpenDevice(Node.DeviceRef,A[3].V.N,Opened);
        if Code=K_ok then Devices[DeviceIndex(Opened)].Attributes.inheritNode(Node);
      end;
      A[1].V.N := Opened;
    end;
    'osFiles.close': Code := OSFiles.Close(H);
    'osFiles.reopen': Code := OSFiles.Reopen(H);
    'osFiles.flush': Code := OSFiles.Flush(H);
    'osFiles.isdir': Exit(Bool((OSFiles.Describe(H,Node)=K_ok) and (Node.Kind=nkDirectory)));
    'osFiles.state': Exit(Builtin('BITSET',[Num(OSFiles.State(H))]));
    'osFiles.getattr': begin
      if OSFiles.GetAttr(H,A[1].V.N,Bits)=K_ok then A[2].V.N := LongInt(Bits);
      Exit(nil);
    end;
    'osFiles.usrlock': Code := OSFiles.UserLock(H,Task.Kernel,A[1].V.N);
    'osFiles.usrunlock': begin OSFiles.UserUnlock(H,Task.Kernel); Exit(nil) end;
    'osFiles.read_dir': begin
      A[1].V.Put(HeapAddress(nil));
      A[2].V.N := 0;
      Code := OSFiles.ReadDirBytes(H,Data);
      if Code=K_ok then
      begin
        N := Length(Data) div 64;
        if N=0 then Exit(Num(K_ok));
        Heap.TryAllocate(Memory,N*16);
        if not Heap.Done then Exit(Num(K_no_memory));
        Memory.Block.Transfer(0,Data,N*64,True);
        A[1].V.Put(HeapAddress(Memory));
        A[2].V.N := N;
      end;
    end;
    'osFiles.read','osFiles.write': Code := Transfer(Name='osFiles.write');
    'osFiles.du': begin
      Code := OSFiles.DiskUsage(H,FreeBlocks,Used);
      if Code=K_ok then
      begin
        A[1].V.N := FreeBlocks;
        A[2].V.N := Used;
      end;
    end;
    'osFiles.link','osFiles.unlink': begin
      N := 1+Ord(Name='osFiles.link');
      Code := CopyFileName(A[N].V.AsText,32,Child);
      if Code=K_ok then Code := OSFiles.ChildPath(H,DecodePath(Child),Target);
      if Code=K_ok then
        if Name='osFiles.link' then Code := OSFiles.LinkOpen(A[1].V.N,Target,A[3].V.Truth)
        else Code := OSFiles.Unlink(Target);
    end;
  else raise EMxFault.Create('Unknown osFiles call '+Name) end;
  Result := Num(Code);
end;
