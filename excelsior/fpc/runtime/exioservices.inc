  { Keep task-owned streams and catalogs out of guest address space.
    Guest strings cross the boundary as MX word offsets and byte counts. }
  function IOService(Op,A,B: Integer): Integer;
  var Lex: TLexicon;
      Path,EnvText: string;
      Octet: array[0..0] of Byte;
      Data,MessageText: RawByteString;
      Dest,Last,Offset,Count: Integer;

    function Emit(var Text: RawByteString): Integer;
    var I: Integer;
    begin
      if Length(Text)>8388608-OutputBytes then Trap('output limit');
      for I := 1 to Length(Text) do if Text[I]=#30 then Text[I] := #10;
      Inc(OutputBytes,Length(Text));
      IO.Write(DecodePath(Text));
      Result := Length(Text);
    end;

    function Scratch(const Text: RawByteString): Integer;
    begin
      Result := Reserve(2+Length(Text) div 4);
      Mem[Result] := Length(Text);
      Mem[Result+1+Length(Text) div 4] := 0;
      if Length(Text)>0 then System.Move(Text[1],Mem[Result+1],Length(Text));
    end;

  begin
    Result := 0;
    case Op of
      ioReadByte,ioWriteBytes,ioIsTTY:
        if Current<>41 then Trap('invalid stream service');
      ioOpenCatalog,ioSelectCatalog,ioCloseCatalog,ioGetSetting,ioPublish:
        if Current<>38 then Trap('invalid catalog service');
      ioCatalogStatus,ioCatalogError,ioReadCatalog: begin
        if (Current<>38) and ((Current<>41) or (A<>0)) then Trap('invalid dictionary');
      end;
      ioImage: if Current<>846 then Trap('invalid image service');
      ioRandom: if Current<>864 then Trap('invalid random service');
      ioSysTime: if (Current<>861) and ((Current<>863) or (A<>Ord(tuMilisec))) then
        Trap('invalid timer service');
      ioTime: if Current<>863 then Trap('invalid clock service');
      ioEnvData: if Current<>842 then Trap('invalid environment service');
      ioFileDiagnostic: if Current<>844 then Trap('invalid file diagnostic service');
      ioFormat,ioCheckFormat: if (Current<>38) and (Current<>41) then Trap('invalid format service');
    else Trap('invalid IO service') end;
    case Op of
      ioReadByte: begin
        if IO.Read(Octet)=0 then Exit(-1);
        Result := Octet[0];
      end;
      ioWriteBytes: begin
        if (B<0) or (B>8388608-OutputBytes) then Trap('output limit');
        if B=0 then Exit;
        if (A<=0) or (A>=Length(Mem)) or (B>(Length(Mem)-A)*4) then Trap('output bounds');
        SetString(Data,PAnsiChar(@Mem[A]),B);
        Result := Emit(Data);
      end;
      ioIsTTY: begin
        if A=0 then Result := Ord((IO.Input<>nil) and IO.Input.IsTTY)
        else Result := Ord((A=1) and (IO.Output<>nil) and IO.Output.IsTTY);
      end;
      ioGetSetting: begin
        if Task.Env.Get('MSG',Path) and (Path<>'') then Result := Scratch(EncodePath(Path));
      end;
      ioOpenCatalog: begin
        if (B< -1) or (B>1048576) then Trap('catalog path bounds');
        if B>=0 then Path := DecodePath(TextAt(A,B+1)) else Path := '';
        if Length(Lexicons)>=Length(Mem) then Trap('catalog table full');
        SetLength(Lexicons,Length(Lexicons)+1);
        Lex := TLexicon.Create;
        Lexicons[High(Lexicons)] := Lex;
        Lex.Open(Task.Files,Path);
        Result := Length(Lexicons);
      end;
      ioCatalogStatus,ioCatalogError,ioReadCatalog: begin
        if A=0 then Lex := SystemMessages else Lex := GuestLexicon(A);
        case Op of
          ioCatalogStatus: if B=0 then Result := Ord(Lex.IsOpen) else Result := Ord(Lex.Success);
          ioCatalogError: Result := LongInt(Lex.Error);
          ioReadCatalog: Result := Scratch(Lex.Get(Cardinal(B)));
        end;
      end;
      ioCloseCatalog: begin
        Lex := GuestLexicon(A);
        Lex.Close;
        FreeAndNil(Lexicons[A-1]);
      end;
      ioSelectCatalog: begin
        if A=GuestNil then SystemMessages.Close
        else SystemMessages.ChangeSysMsg(GuestLexicon(A));
      end;
      ioRandom: Exit(Random(High(Integer)));
      ioSysTime: Exit(ExTime.SysTime(Task.Kernel,TimeUnitOf(A)));
      ioTime: Exit(ExTime.Time(Task.Kernel));
      ioEnvData: begin
        if (A<=0) or (A>Length(Mem)-2) then Trap('environment descriptor bounds');
        Dest := Addr(B);
        Addr(Int64(Dest)+1);
        Last := Mem[A+1];
        if Last>1048576 then Trap('string length');
        if Last<0 then Path := '' else Path := DecodePath(TextAt(Mem[A],Last+1));
        if Task.Env.Get(Path,EnvText) then begin
          Result := K_ok;
          StoreEnvData(Result,Dest,EncodePath(EnvText)+#0);
        end else begin
          Result := K_no_entry;
          StoreEnvData(Result,Dest,'');
        end;
      end;
      ioFileDiagnostic: begin
        if not LegacyBufferFits(A,B,Length(Mem)) then Trap('file diagnostic bounds');
        PutText(A,B,EncodePath(FileDiagnostic(LegacyError,'')));
      end;
      ioFormat,ioCheckFormat,ioImage: begin
        if (Op=ioFormat) and (Current=38) and (B=0) then Trap('format destination missing');
        if (A<=0) or (A>Length(Mem)-4) then Trap('format descriptor bounds');
        if (Mem[A+1]< -1) or (Mem[A+1]>1048576) then Trap('format bounds');
        if Mem[A+1]>=0 then Data := TextAt(Mem[A],Mem[A+1]+1) else Data := '';
        Data := Formatted(Data,Mem[A+2],Mem[A+3],True);
        if Op=ioCheckFormat then Exit;
        if Op=ioImage then begin
          { (HIGH,address) is spilled under the frame. Snapshot the descriptor
            before writing, as the destination can alias the arguments. }
          if (B<=0) or (B>Length(Mem)-2) or (A>Length(Mem)-5) then Trap('image descriptor bounds');
          Last := Mem[B];
          Dest := Mem[B+1];
          Offset := Mem[A+4];
          if (Last< -1) or (Last>1048576) then Trap('image bounds');
          if Last<0 then Exit;
          if (Dest<=0) or (Dest>=Length(Mem)) or (Last>=(Length(Mem)-Dest)*4) then
            Trap('image buffer bounds');
          if (Offset<0) or (Offset>Last) then Trap('image offset');
          Count := Length(Data);
          if Count>Last-Offset then Count := Last-Offset;
          if Count>0 then System.Move(Data[1],PByte(@Mem[Dest])[Offset],Count);
          PByte(@Mem[Dest])[Offset+Count] := 0;
          Exit;
        end;
        if B<>0 then begin
          if (B<=0) or (B>Length(Mem)-4) then Trap('format argument bounds');
          if Mem[B]<>0 then begin
            if (Mem[B]<=0) or (Mem[B]>=Length(Mem)) then Trap('format text bounds');
            if (Mem[B+1]<0) or (Mem[B+1]>(Length(Mem)-Mem[B])*4) then Trap('message bounds');
            SetString(MessageText,PAnsiChar(@Mem[Mem[B]]),Mem[B+1]);
            Data := ExFormats.FormatBytes(Data,[MessageText]);
          end;
        end;
        if Current=41 then Exit(Emit(Data));
        if Mem[B+2]>=0 then begin
          if (Mem[B+3]<=0) or (Mem[B+3]>=Length(Mem)) then Trap('format destination bounds');
          PutText(Mem[B+3],Mem[B+2],Data);
        end;
        Result := Length(Data);
      end;
      ioPublish: begin
        if (B<=0) or (B>=Length(Mem)-1) then Trap('catalog descriptor bounds');
        if (Mem[B+1]<=0) or (Mem[B+1]>=Length(Mem)-1) then Trap('catalog destination bounds');
        PutString(Mem[B+1],GuestLexicon(A).Get(Cardinal(Mem[B])));
      end;
    end;
  end;
