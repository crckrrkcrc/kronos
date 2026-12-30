{ Device calls carry values or MX word offsets. Never accept native
    pointers or rely on the guest adapter having checked a descriptor. }
  function DeviceService(Op,A,B: Integer): Integer;
  var Buttons,DX,DY,Key,Start,Count,Offset: Integer;
      Bytes: TBytes;
      FormatText,Path: RawByteString;
      Code: Cardinal;

    procedure Span(At,WordsNeeded: Integer);
    begin
      if (At<=0) or (At>=Length(Mem)) or (WordsNeeded>Length(Mem)-At) then
        Trap('device descriptor bounds');
    end;

    procedure RequireRedirect;
    begin
      if (IO.Input=nil) or (IO.Output=nil) or IO.Input.IsTty or IO.Output.IsTty then
        Trap('Gtek requires redirected serial input and output');
    end;

    function LoadFile: Integer;
    var F: TExBIO;
    begin
      RasterInput := nil;
      RasterOutput := nil;
      RasterStem := '';
      if B>1048576 then Trap('string length');
      if B>=0 then RasterStem := DecodePath(TextAt(A,B+1));
      Path := RasterStem+'.bmp';
      F := TExBIO.Create(Task.Files);
      try
        Code := F.Open(Path,'r');
        if Code<>K_ok then Trap(FileDiagnostic(Code,Path));
        Result := F.Eof;
        if (Result<4096) or (Result>16777216) then Trap('invalid PED raster length');
        SetLength(RasterInput,Result);
        if (F.Read(RasterInput,Result)<>K_ok) or (F.IoLen<>Result) then Trap('short PED raster');
      finally
        F.Free;
      end;
    end;

  begin
    Result := 0;
    case Op of
      devFill..devTextRow: begin
        if Current<>857 then Trap('invalid video service');
        if LegacyVideo=nil then LegacyVideo := TLegacyVideo.Create;
      end;
      devReadKey: if Current<>859 then Trap('invalid keyboard service');
      devReadChar: if (Current<>859) and (Current<>869) then Trap('invalid character service');
      devTicks..devTone: if Current<>866 then Trap('invalid game service');
      devMousePending..devMouseClear: if Current<>869 then Trap('invalid mouse service');
      devSerialError,devSerialReady..devSerialWrite: if Current<>870 then Trap('invalid serial service');
      devLoadFile..devRasterError: if Current<>871 then Trap('invalid file service');
    else Trap('invalid device service') end;

    case Op of
      devFill: LegacyVideo.Fill(A);
      devLine,devRect,devCircle: begin
        Span(A,6);
        LegacyVideo.Color := Mem[A+4] and 3;
        LegacyVideo.Mode := Mem[A+5];
        case Op of
          devLine: LegacyVideo.Line(Mem[A],Mem[A+1],Mem[A+2],Mem[A+3]);
          devRect: LegacyVideo.Rect(Mem[A],Mem[A+1],Mem[A+2],Mem[A+3]);
          devCircle: LegacyVideo.Circle(Mem[A],Mem[A+1],Mem[A+2]);
        end;
      end;
      devTextRow: begin
        Span(A,4);
        if Mem[A+1]>1048576 then Trap('string length');
        if Mem[A+1]>=0 then FormatText := TextAt(Mem[A],Mem[A+1]+1);
        FormatText := Formatted(FormatText,Mem[A+2],Mem[A+3],True);
        if B in [0..3] then LegacyVideo.Rows[B] := FormatText;
      end;
      devReadKey: begin
        if not Assigned(LegacyPump) then Exit(-2);
        if LegacyVideo=nil then LegacyVideo := TLegacyVideo.Create;
        Result := LegacyPump(LegacyVideo);
        Steps := 0;
        LocalSteps := 0;
      end;
      devReadChar: Result := LegacyReadChar;
      devTicks: Result := LongInt(GetTickCount64 and $FFFFFFFF);
      devPump: begin
        if not Assigned(GraphPump) or (GraphBitmap=0) then Trap('Game requires exgraph');
        if (A< -1) or (A>16) then Trap('invalid game timeout');
        if not GraphPump(Mem,GraphBitmap,GraphPalette,GraphCursor,A,DX,DY,Buttons,Key) then Exit(-1);
        Steps := 0;
        LocalSteps := 0;
        Result := Key;
      end;
      devTone: begin
        if not Assigned(GameTone) then Trap('Piano requires SDL audio');
        GameTone(A);
      end;
      devMousePending: Result := Ord(LegacyEvent);
      devMousePoll: begin
        if (A<>0) and (A<>20) then Trap('invalid mouse timeout');
        Span(B,5);
        LegacyDX := 0;
        LegacyDY := 0;
        LegacyKey := 0;
        Buttons := -2;
        if Assigned(GraphPump) and (GraphBitmap<>0) then begin
          Buttons := -1;
          if not GraphPump(Mem,GraphBitmap,GraphPalette,GraphCursor,A,
                           LegacyDX,LegacyDY,Buttons,LegacyKey) then Exit(-3);
          if (EntryName='ped') or (EntryName='cds') then begin Steps := 0; LocalSteps := 0 end;
        end;
        Mem[B] := LegacyDX;
        Mem[B+1] := LegacyDY;
        Mem[B+2] := LegacyKey;
        Mem[B+3] := LegacyButtons;
        Mem[B+4] := Ord(EntryName='ped');
        if Buttons>=0 then LegacyButtons := Buttons;
        Result := Buttons;
      end;
      devMouseSave: begin
        if B<>0 then Trap('mouse input unavailable');
        LegacyKey := A;
        LegacyEvent := (LegacyDX<>0) or (LegacyDY<>0) or (LegacyKey<>0);
      end;
      devMouseGet: begin
        Span(A,3);
        Mem[A] := LegacyDX;
        Mem[A+1] := LegacyDY;
        Mem[A+2] := LegacyKey;
      end;
      devMouseClear: LegacyEvent := False;
      devSerialError: if A=0 then Trap('legacy text size') else Trap('serial buffer');
      devSerialReady: begin
        if A<>2 then Trap('Gtek requires redirected serial input and output');
        RequireRedirect;
      end;
      devSerialRead,devSerialWrite: begin
        { A compromised adapter must never be able to write to the console. }
        RequireRedirect;
        Span(A,2);
        Start := Mem[A];
        Offset := Mem[A+1];
        if (Start<=0) or (Start>=Length(Mem)) or (Offset<0) or (B<0) or
           (Int64(Offset)+B>1048577) or (Int64(Offset)+B>Int64(Length(Mem)-Start)*4) then
          Trap('serial buffer');
        if B=0 then Exit;
        SetLength(Bytes,B);
        if Op=devSerialRead then begin
          Result := IO.Read(Bytes);
          if Result>0 then System.Move(Bytes[0],PByte(@Mem[Start])[Offset],Result);
        end else begin
          System.Move(PByte(@Mem[Start])[Offset],Bytes[0],B);
          IO.WriteBytes(Bytes,B);
          Result := B;
        end;
      end;
      devLoadFile: Result := LoadFile;
      devReadBlock,devWriteBlock: begin
        Span(A,2);
        Offset := Mem[A];
        Start := Mem[A+1];
        if Op=devReadBlock then Count := Length(RasterInput) else Count := Length(RasterOutput);
        if (Offset<0) or (Offset>Count) or (B<1) or (B>Count-Offset) or
           (Start<=0) or (Start>=Length(Mem)) or (B>(Length(Mem)-Start)*4) then
          Trap('file block bounds');
        if Op=devReadBlock then System.Move(RasterInput[Offset],Mem[Start],B)
        else begin
          System.Move(Mem[Start],RasterOutput[Offset],B);
          ExCheckpoint;
        end;
      end;
      devBeginFile: begin
        { PBM pads each row to a byte even for packed input. Allow one
          additional byte per row and sixteen bytes for the header. }
        if (Length(RasterInput)=0) or (A<=0) or (A>Length(RasterInput)+32768+16) then
          Trap('file size bounds');
        RasterOutput := nil;
        SetLength(RasterOutput,A);
      end;
      devCreateFile: begin
        if Length(RasterOutput)=0 then Trap('no pending file');
        Path := RasterStem+'.pbm';
        Code := Task.Files.CreateData(Path,RasterOutput,Length(RasterOutput));
        RasterInput := nil;
        RasterOutput := nil;
        if Code<>K_ok then Trap(FileDiagnostic(Code,Path));
        LegacyEmit(Path+#10);
      end;
      devRasterError: case A of
        0: Trap('invalid PED raster length');
        1: Trap('invalid PED raster dimensions');
      else Trap('invalid PED raster stride') end;
    end;
  end;
