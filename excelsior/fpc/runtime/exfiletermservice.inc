{ Kernel-owned state for the old BIO, StdIO and terminal interfaces.
    No descriptor contains a host pointer. Validate the whole range again
    here, including when a guest bypasses the Pascal library. }
  function FileTermService(Op,A,B: Integer): Integer;
  var F,W,H,Code,Capacity: Integer;
      Path: UTF8String;
      Value: RawByteString;
      Handle: TExHandle;
      Entries: ExFileTypes.TDirectory;
      Copied: Boolean;

    procedure WordsAt(P,Size: Integer);
    begin
      if (P<=0) or (P>Length(Mem)-Size) then Trap('legacy descriptor bounds');
    end;

    procedure CheckBuffer(P,Bound: Integer);
    begin
      if not LegacyBufferFits(P,Bound,Length(Mem)) then Trap('legacy text size');
    end;

    function Input(P,Bound: Integer): RawByteString;
    begin
      if Bound<0 then Exit('');
      if (Bound>1048576) or (P<=0) or (P>=Length(Mem)) then Trap('string length');
      Result := TextAt(P,Bound+1);
    end;

    { Path triples are (name,HIGH,archive directory number). }
    function FilePath(P: Integer): UTF8String;
    var Dir: Integer;
    begin
      WordsAt(P,3);
      Dir := Mem[P+2];
      if (Dir<0) or (Dir>Length(LegacyDirs)) then Trap('legacy directory');
      Result := DecodePath(Input(Mem[P],Mem[P+1]));
      if Dir>0 then Result := LegacyDirs[Dir-1]+Result;
    end;

    function FreeSlot: Integer;
    begin
      Result := 0;
      while (Result<Length(LegacyFiles)) and
            (LegacyFiles[Result].Pending or (LegacyFiles[Result].Stream<>nil)) do Inc(Result);
      if Result=Length(LegacyFiles) then begin
        if Result>=256 then Trap('legacy file table exhausted');
        SetLength(LegacyFiles,Result+1);
      end;
    end;

    function Kind(Index: Integer): Integer;
    begin
      if (Index<0) or (Index>=Length(LegacyFiles)) then Exit(0);
      if LegacyFiles[Index].Pending then Exit(ftTemporary);
      Result := Ord(LegacyFiles[Index].Stream<>nil);
    end;

    function OpenStream(Index: Integer; const FileName: UTF8String; NewFile: Boolean): Integer;
    var Temp: TExBIO;
    begin
      Temp := TExBIO.Create(Task.Files);
      try
        if NewFile then Result := LongInt(Temp.Open(FileName,'m',True))
        else Result := LongInt(Temp.Open(FileName,'r'));
        if Result=K_ok then begin
          LegacyFiles[Index].Stream := Temp;
          Temp := nil;
        end;
      finally Temp.Free end;
    end;

    function Transfer: Integer;
    var DataAddr,BytesToMove,Posn: Integer;
        Buffer: TBytes;
        One: array[0..0] of Byte;
    begin
      { A selects a file, B points at (MX address, byte count, byte offset).
        A live stream already has a position. The offset is for pending data. }
      WordsAt(B,3);
      DataAddr := Mem[B];
      BytesToMove := Mem[B+1];
      Posn := Mem[B+2];
      if (BytesToMove<0) or (BytesToMove>Length(Mem)*4) then Trap('legacy transfer length');
      if BytesToMove>0 then begin
        if (DataAddr<=0) or (DataAddr>=Length(Mem)) or
           (BytesToMove>(Length(Mem)-DataAddr)*4) then Trap('legacy transfer bounds');
      end;
      Result := K_ok;
      with LegacyFiles[A] do begin
        if Pending then begin
          if (Posn<0) or (Posn>ExFileTypes.MaxFileBytes-BytesToMove) then Exit(K_too_large);
          if BytesToMove=0 then Exit;
          if Op=ftWrite then begin
            if Posn+BytesToMove>Length(Data) then SetLength(Data,Posn+BytesToMove);
            System.Move(Mem[DataAddr],Data[Posn],BytesToMove);
          end else begin
            if Posn>=Length(Data) then BytesToMove := 0
            else if BytesToMove>Length(Data)-Posn then BytesToMove := Length(Data)-Posn;
            if BytesToMove>0 then System.Move(Data[Posn],Mem[DataAddr],BytesToMove);
            Mem[B+1] := BytesToMove;
          end;
          Exit;
        end;
        if BytesToMove=1 then begin
          if Op=ftRead then begin
            One[0] := 0;
            Result := LongInt(Stream.Read(One,1));
            if (Stream.IoLen=1) and ((Current=849) or (Result=K_ok) or (Result=K_no_data)) then
              PByte(@Mem[DataAddr])^ := One[0];
          end else begin
            One[0] := PByte(@Mem[DataAddr])^;
            Result := LongInt(Stream.Write(One,1));
          end;
          Mem[B+1] := Stream.IoLen;
          Exit;
        end;
        SetLength(Buffer,BytesToMove);
        if Op=ftRead then begin
          Result := LongInt(Stream.Read(Buffer,BytesToMove));
          if (BytesToMove>0) and (Stream.IoLen>0) and ((Current=849) or (Result=K_ok) or (Result=K_no_data)) then
            System.Move(Buffer[0],Mem[DataAddr],Stream.IoLen);
        end else begin
          if BytesToMove>0 then System.Move(Mem[DataAddr],Buffer[0],BytesToMove);
          Result := LongInt(Stream.Write(Buffer,BytesToMove));
        end;
        Mem[B+1] := Stream.IoLen;
      end;
    end;

  begin
    Result := 0;
    if (Op=ftLineByte) or (Op=ftLineCopy) then begin
      if (Current<>848) and (Current<>849) and (Current<>872) then Trap('invalid line service');
      if Op=ftLineByte then begin
        if (A<0) or (A>=1048576) or (B<0) or (B>255) then Trap('legacy line byte');
        if A>=Length(LegacyLine) then begin
          Capacity := 64;
          while Capacity<=A do Capacity := Capacity*2;
          SetLength(LegacyLine,Capacity);
        end;
        LegacyLine[A] := Byte(B);
      end else begin
        if (B<0) or (B>Length(LegacyLine)) then Trap('legacy line length');
        if A<>0 then begin
          CheckBuffer(A,B);
          if B>0 then System.Move(LegacyLine[0],Mem[A],B);
          PByte(@Mem[A])[B] := 0;
        end else if B<>0 then Trap('legacy line destination');
        LegacyLine := nil;
      end;
      Exit;
    end;
    case Current of
      843: if not (Op in [ftDescriptor,ftOpenRead,ftPending..ftSeek,ftModify..ftOpenPending,
                           ftError..ftFatalPath,ftBeginCallback,ftEndCallback,ftFault,ftSession]) then Trap('invalid BIO service');
      847: if not (Op in [ftReadChar..ftCursor,ftFault]) then Trap('invalid terminal service');
      848,872: if not (Op in [ftReadChar,ftSession,ftEmit,ftStop,ftFault]) and
        ((Current<>872) or not (Op in [ftDescriptor,ftSaveNew,ftRewrite,ftBackup..ftAllocate])) then
        Trap('invalid editor service');
      849: if not (Op in [ftReadChar..ftOpenNew,ftClose..ftWrite,ftSeek,ftPosition,
                          ftModify,ftDiagnostic,ftFatalStream,ftFault]) then Trap('invalid StdIO service');
      860: if Op<>ftFormat then Trap('invalid terminal format service');
    else Trap('invalid file operation') end;
    case Op of
      ftReadChar: Result := LegacyReadChar;
      ftInputReady: Result := Ord((IO.Input<>nil) and (IO.Input.Position<IO.Input.Eof));
      ftSession: begin
        if EntryName='wm' then Result := ftEditor
        else if EntryName='ped' then Result := ftQuitOnEOF
        else if (EntryName='brd') or (EntryName='gph') then Result := ftNeedInput
        else if EntryName='ve' then Result := ftOverwrite;
      end;
      ftStop: Finished := True;
      ftResetCounters: begin Steps:=0; LocalSteps:=0; OutputBytes:=0 end;
      ftEmit: begin
        if (B<0) or (B>8388608-OutputBytes) then Trap('output limit');
        if B=0 then Exit;
        if (A<=0) or (A>=Length(Mem)) or (B>(Length(Mem)-A)*4) then Trap('output bounds');
        SetString(Value,PAnsiChar(@Mem[A]),B);
        LegacyEmit(Value);
      end;
      ftFormat: begin
        WordsAt(A,4);
        Value := Input(Mem[A],Mem[A+1]);
        LegacyEmit(Formatted(Value,Mem[A+2],Mem[A+3],True));
      end;
      ftTerm: LegacyTerm := A;
      ftTransparent: LegacyTransparent := A<>0;
      ftCursor: begin Result := LegacyCursor; LegacyCursor := A end;
      ftDescriptor: Result := Kind(A);
      ftOpenRead,ftOpenNew: begin
        WordsAt(B,1);
        Path := FilePath(A);
        F := FreeSlot;
        Result := OpenStream(F,Path,Op=ftOpenNew);
        if Result=K_ok then Mem[B] := F;
      end;
      ftPending: begin
        Result := FreeSlot;
        LegacyFiles[Result].Pending := True;
      end;
      ftDirCount: Result := Length(LegacyDirs);
      ftInsertDir: begin
        CheckBuffer(A,B);
        Path := DecodePath(Input(A,B));
        if Length(LegacyDirs)>255 then Trap('legacy directory limit');
        SetLength(LegacyDirs,Length(LegacyDirs)+1);
        LegacyDirs[High(LegacyDirs)] := ExtractFilePath(Path);
        Result := Length(LegacyDirs);
      end;
      ftBackup: begin
        Path := FilePath(A);
        Result := LongInt(Task.Files.CopyFile(Path,Path+'.b',[coVerify],-1,Copied));
      end;
      ftUnlink: Result := LongInt(Task.Files.Unlink(FilePath(A)));
      ftDirName: begin
        WordsAt(A,5);
        Path := FilePath(A);
        W := Mem[A+3]; H := Mem[A+4];
        CheckBuffer(W,H);
        Code := LongInt(Task.Files.OpenDir(Path,Handle));
        if Code=K_ok then
          try Code := LongInt(Task.Files.ReadDir(Handle,Entries))
          finally Task.Files.Close(Handle) end;
        if (Code<>K_ok) or (B<0) then Exit(-1);
        if B>=Length(Entries) then Exit(0);
        PutText(W,H,EncodePath(Entries[B].Name));
        Result := 1;
      end;
      ftAllocate: begin
        if A<>131072 then Trap('legacy editor allocation');
        Result := Allocate(A);
      end;
      ftError: Result := LongInt(LegacyError);
      ftSetError: LegacyError := Cardinal(A);
      ftBeginCallback: begin
        if CallbackDepth>=32 then Trap('callback nesting');
        Inc(CallbackDepth);
        Result := SP;
      end;
      ftEndCallback: begin
        if (CallbackDepth<=0) or (SP<>A) then Trap('callback stack');
        Dec(CallbackDepth);
      end;
      ftDiagnostic,ftFatalPath: begin
        if B=0 then Path := 'BIO'
        else begin
          WordsAt(B,5);
          W := Mem[B+3]; H := Mem[B+4];
          CheckBuffer(W,H);
          Path := FilePath(B);
        end;
        if Op=ftFatalPath then Trap(FileDiagnostic(Cardinal(A),Path));
        if B=0 then Trap('legacy diagnostic destination');
        PutText(W,H,EncodePath(FileDiagnostic(Cardinal(A),Path)));
      end;
      ftFault: case A of
        ftBadLength: if Current=849 then Trap('legacy stream length') else Trap('legacy transfer length');
        ftBadBlock: Trap('legacy block');
        ftBadStream: Trap('legacy stream descriptor');
        ftBadOutput: Trap('invalid WordMaker output stream');
        ftMissingInput: Trap('input required');
        ftBadTerminal: Trap('legacy terminal slot');
        ftBadCallback: Trap('callback stack');
      else Trap('legacy service error') end;
    else
      if Kind(A)=0 then Exit(K_bad_desc);
      with LegacyFiles[A] do case Op of
        ftClose: begin
          if Stream<>nil then Result := LongInt(Stream.Close);
          FreeAndNil(Stream); Pending := False; Data := nil;
        end;
        ftRead,ftWrite: Result := Transfer;
        ftEof: if Pending then Result := Length(Data) else Result := Stream.Eof;
        ftSetEnd,ftExtend,ftCut: begin
          if (B<0) or (B>ExFileTypes.MaxFileBytes) then Exit(K_too_large);
          if Pending then begin
            if Op=ftSetEnd then SetLength(Data,B);
          end else case Op of
            ftSetEnd: Result := LongInt(Stream.SetEnd(B));
            ftExtend: Result := LongInt(Stream.Extend(B));
            ftCut: Result := LongInt(Stream.Cut(B));
          end;
        end;
        ftSaveNew,ftRewrite,ftOpenPending: begin
          if not Pending or (Stream<>nil) then Exit(K_bad_desc);
          Path := FilePath(B);
          case Op of
            ftSaveNew: Result := LongInt(Task.Files.CreateData(Path,Data,Length(Data)));
            ftRewrite: begin
              Result := LongInt(Task.Files.OpenWriter(Path,Handle));
              if Result=K_ok then
                try Result := LongInt(Task.Files.Rewrite(Handle,Data,Length(Data)))
                finally Task.Files.Close(Handle) end;
            end;
            ftOpenPending: begin
              Result := OpenStream(A,Path,False);
              if Result=K_ok then begin Pending := False; Data := nil end;
            end;
          end;
        end;
      else
        if Stream=nil then Exit(K_bad_desc);
        case Op of
          ftSeek: begin WordsAt(B,2); Result := LongInt(Stream.Seek(Mem[B],Mem[B+1])) end;
          ftPosition: Result := Stream.Position;
          ftModify: Result := LongInt(Stream.ChangeMode('m'));
          ftLink: Result := LongInt(Stream.Link(FilePath(B),False));
          ftFatalStream: Trap(FileDiagnostic(Cardinal(B),Stream.FileName));
        else Trap('invalid legacy stream operation') end;
      end;
    end;
  end;
