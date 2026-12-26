  { defRequest.REQUEST is a 14-word variant record. Serial lengths and
    offsets are bytes, unlike the sector counts of an XD device. }
  function SerialRequest(R: Integer; IsKeyboard,IsConsole: Boolean): Cardinal;
  var Op,Count,Posn,Buf,K,ModuleNo,Entry,Temp,OldS: Integer;
      Ch: Byte;
      Data: RawByteString;
      Bytes: TBytes;
    function ConsoleCall(Index,Number,Params: Integer): Cardinal;
    begin
      GuestCallback((Number shl 24) or (Index+1),Params,0);
      Result := Cardinal(Mem[Globals[Index]+3]);
    end;
  begin
    Addr(R); Addr(Int64(R)+13);
    Op := Mem[R]; Buf := Mem[R+4]; Posn := Mem[R+5]; Count := Mem[R+6];
    Result := K_ok;
    if IsConsole and ((Op and 255)=7) then begin
      if (Count<0) or (Count>Length(Mem)) then Exit(K_bad_parm);
      if (Count>0) and ((Buf<=0) or (Int64(Buf)+Count>Length(Mem))) then Exit(K_bad_parm);
      if IsKeyboard then begin ModuleNo := KeyboardIndex; Entry := 17 end
      else begin ModuleNo := TerminalIndex; Entry := 46 end;
      Push(Integer(Cardinal(Op) shr 8)); Push(Buf); Push(Count-1);
      Exit(ConsoleCall(ModuleNo,Entry,3));
    end;
    if not Serial.Active and (Op in [3,4,5]) then Exit(K_not_ready);
    case Op of
      0,10: ;
      1,2: if not IsConsole then Result := K_inv_op;
      3,4: begin
        if IsKeyboard and (Op=3) and (Count=-1) then Count := 1;
        if (Count<0) or (Posn<0) or (Int64(Posn)+Count>Length(Mem)*4) then Exit(K_bad_parm);
        if Count=0 then Exit;
        if (Buf<=0) or (Int64(Buf)*4+Posn+Count>Int64(Length(Mem))*4) then Exit(K_bad_parm);
        if Op=4 then begin
          SetString(Data,PAnsiChar(@Mem[Buf])+Posn,Count);
          Data := Serial.Encode(Data);
          if Length(Data)>8388608-OutputBytes then Trap('output limit');
          Inc(OutputBytes,Length(Data));
          SetLength(Bytes,Length(Data));
          System.Move(Data[1],Bytes[0],Length(Data));
          IO.WriteBytes(Bytes,Length(Bytes));
          Mem[R+5] := Posn+Count;
        end else begin
          Mem[R+6] := 0;
          OldS := S; Temp := Reserve(1);
          try
            for K := 0 to Count-1 do begin
              if Serial.Take(Ch) then Ch := PByte(@Mem[SerialCoder])[Ch]
              else if ConsoleOnline then begin
                Push(Temp);
                Result := ConsoleCall(KeyboardIndex,1,1);
                if Result<>K_ok then Exit;
                Ch := Byte(Mem[Temp]);
              end else begin
                repeat
                  Result := Serial.Wait(0);
                  if Result<>K_ok then Exit;
                until Serial.Take(Ch);
                Ch := PByte(@Mem[SerialCoder])[Ch];
              end;
              PByte(@Mem[Buf])[Posn+K] := Ch;
              Mem[R+5] := Posn+K+1; Mem[R+6] := K+1;
              if K mod 1024=1023 then ExCheckpoint;
            end;
          finally S := OldS end;
        end;
      end;
      5: if Serial.Ready=0 then begin
        if ConsoleOnline and ImportsAPI.Call('Keyboard.ready',[]).V.Truth then Exit;
        Result := Serial.Wait(Count,ConsoleOnline and not Task.Background and
                             ((IO.Input=nil) or IO.Input.IsTty));
      end;
      6: begin
        Mem[R+6] := Serial.Ready;
        if Serial.Active and ConsoleOnline and (Serial.Ready=0) then
          Mem[R+6] := ImportsAPI.Call('Keyboard.ready',[]).V.N;
      end;
      8: begin
        Mem[R+3] := $22; { no parity, one stop bit }
        Mem[R+4] := 19200; Mem[R+5] := 17; Mem[R+6] := 19;
        Mem[R+9] := GuestNil; Mem[R+10] := GuestNil;
      end;
    else Result := K_inv_op end;
  end;

  function ConsoleDriver(Kind: Integer; const Args: array of ICell): ICell;
  var W: Integer;
      Address: ICell;
  begin
    Result := nil;
    W := Reserve(14);
    try
      if Args[0].V.TryField('guestBuffer',Address) then Args[0].V.Field('buf').V.Put(Address);
      RequestWords(Args[0],W,True);
      Mem[W+2] := LongInt(SerialRequest(W,Kind=1,True));
      RequestWords(Args[0],W,False);
    finally S := W end;
  end;

  procedure NativeSIOqqBUS;
  var Vector,Address,Token: Integer;
      Ch: Byte;
  begin
    case NativeEntry of
      0: begin
        Serial := TSerialPort.Create(Task.Kernel);
        SerialCoder := Mem[Global(2)];
        ByteIndex(SerialCoder,255);
        System.Move(Task.Kernel.KeyboardMap,Mem[SerialCoder],256);
        Push(0);
      end;
      1: Serial.RawOutput := Pop<>0;
      2: begin
        Address := Addr(Pop);
        Addr(Int64(Address)+13);
        Mem[Address+2] := LongInt(SerialRequest(Address,False,False));
      end;
      3: begin
        if not Serial.Get(IO,Ch) then Trap('SIOqqBUS input unavailable');
        Push(Ch);
      end;
      4: Serial.Put(Byte(Pop));
      5: begin
        Vector := Pop; Address := Pop;
        Push(LongInt(Serial.Start(Address,Vector)));
      end;
      6: Serial.Stop;
      7: Serial.XInput := Pop<>0; { VM keeps XON/XOFF bytes in the input stream }
      8: begin
        Token := Pop;
        while Serial.Active and not Finished do begin
          GuestCallback(Token,0,0);
          ExCheckpoint;
        end;
      end;
    else Trap('SIOqqBUS entry') end;
    ReturnFrame;
  end;

  procedure NativeTT2ANSI;
  var UnitNo,CSR,Vector: Integer;
  begin
    if NativeEntry<>0 then Trap('TT2ANSI entry');
    if (EntryName<>'TT2ANSI') or (Length(Task.Args.Words)<3) or
       not TryStrToInt(Task.Args.Words[0],UnitNo) or
       not TryStrToInt(Task.Args.Words[1],CSR) or
       not TryStrToInt(Task.Args.Words[2],Vector) then begin
      UnitNo := 0; CSR := &177560; Vector := &60;
    end;
    if Serial.Start(CSR,Vector)<>K_ok then Trap('invalid QBUS coordinates');
    InstallTaskConsole(ImportsAPI,Serial,UnitNo,BoundCallback(@ConsoleDriver,0),
                       BoundCallback(@ConsoleDriver,1));
    { Host processes already own their terminal. Service requests lazily
      instead of starting an interrupt loop that would consume shell input. }
    ConsoleOnline := True;
    Push(0); ReturnFrame;
  end;
