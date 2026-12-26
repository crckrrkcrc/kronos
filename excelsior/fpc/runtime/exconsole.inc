  { STATUS in MX uses word fields, including the two individual CHARs.
    Each row of the packed BARS matrix occupies a separate word. }
  procedure NativeTerminal;
  const
    Commands: array[8..33] of Integer = (
      $1b,$15,$16,$1a,$17,$18,$19,$1d,$1c,$1f,$1e,$11,$13,$12,$14,
      $20,$22,$21,$23,$24,$25,$26,$27,$28,$29,$2c);
    Fields: array[$24..$2c] of Integer = (16,22,24,20,18,23,11,9,13);
    Attributes: array[$24..$2b] of string = ('cursor','reverse','underline',
      'blinking','reverse','','color','back');
    Bars: array[0..2] of LongInt = ($bfa28a,$b4a5a3,$89a1a0);
  var N,W,Op,X,Y,Arg,Last,Count,Offset,Dest,Q: Integer;
      Text,Fmt: RawByteString;
      ErrorCode: Cardinal;

    procedure Emit(const Data: RawByteString);
    var Bytes: TBytes;
    begin
      if Length(Data)>8388608-OutputBytes then Trap('output limit');
      Inc(OutputBytes,Length(Data));
      if Mem[W+19]<>0 then begin
        SetLength(Bytes,Length(Data));
        if Data<>'' then System.Move(Data[1],Bytes[0],Length(Data));
        IO.WriteBytes(Bytes,Length(Bytes));
      end else IO.Write(DecodePath(StringReplace(Data,#30,#10,[rfReplaceAll])));
      Mem[Global(4)] := Length(Data);
    end;

    procedure AutoWrap(Enable: Boolean);
    begin
      Mem[W+17]:=Ord(Enable);
      if (IO.Output=nil) or not IO.Output.IsTty then Exit;
      if Enable<>WrapDisabled then Exit;
      if Enable then Emit(#27'[?7h') else Emit(#27'[?7l');
      WrapDisabled:=not Enable
    end;

    procedure ResetState;
    var K: Integer;
    begin
      FillDWord(Mem[W],25,0);
      if Serial<>nil then Serial.RawOutput := False;
      Mem[W] := 52; Mem[W+1] := $a4; Mem[W+3] := $b3;
      for K := 0 to 2 do Mem[W+5+K] := Bars[K];
      Mem[W+2] := ImportsAPI.Lookup('Terminal.state').V.Deref.V.Field('lines').V.N;
      Mem[W+4] := ImportsAPI.Lookup('Terminal.state').V.Deref.V.Field('columns').V.N;
      Mem[W+10] := 7; Mem[W+11] := 7;
      AutoWrap(True);
      Mem[W+12] := 1; Mem[W+14] := 1; Mem[W+16] := 1; Mem[W+23] := 1;
    end;

    procedure SetAttribute(Code,Value: Integer);
    begin
      if (Code in [$2a,$2b]) and ((Value<0) or (Value>7)) then begin
        ErrorCode := K_bad_parm; Exit
      end;
      if Code in [$24..$29] then Value := Ord(Value>0);
      if (Code=$2c) and (Value<>0) then begin ErrorCode := K_inv_op; Exit end;
      if (Code<=$2b) and (Attributes[Code]<>'') then
        ImportsAPI.Call('Terminal.set_'+Attributes[Code],[Num(Value)]);
      Mem[W+Fields[Code]] := Value;
      if Code in [$25,$28] then begin Mem[W+18] := Value; Mem[W+22] := Value end;
    end;

    procedure Control(Code,V,U: Integer);
    var K: Integer;
    begin
      case Code of
        0: Mem[Addr(V)] := W;
        1: begin
          ImportsAPI.Call('Terminal.reset',[]);
          ImportsAPI.Call('Terminal.set_cursor',[Num(1)]);
          ResetState;
        end;
        2: begin
          Addr(V); Addr(Int64(V)+24);
          if (Cardinal(Mem[V+9])>7) or (Cardinal(Mem[V+11])>7) then begin
            ErrorCode := K_bad_parm; Exit
          end;
          for K := $24 to $2b do if K<>$28 then SetAttribute(K,Mem[V+Fields[K]]);
          AutoWrap(Mem[V+17]<>0);
          Mem[W+19] := Mem[V+19];
          if Serial<>nil then Serial.RawOutput := Mem[W+19]<>0;
        end;
        8: begin
          Mem[W+19] := V;
          if Serial<>nil then Serial.RawOutput := V<>0;
        end;
        9: AutoWrap(V<>0);
        $11..$23: case Code of
          $15,$16: ImportsAPI.Call('Terminal.ioctl',[Num(Code)]);
          $1a: begin
            if (U<0) or (U>8388608-OutputBytes) then begin ErrorCode := K_bad_parm; Exit end;
            Emit(StringOfChar(AnsiChar(V),U));
          end;
          $1b: if (V<0) or (U<0) or (V>=Mem[W+2]) or (U>=Mem[W+4]) then ErrorCode := K_bad_parm
               else ImportsAPI.Call('Terminal.ioctl',[Num(Code),Num(V),Num(U)]);
        else ImportsAPI.Call('Terminal.ioctl',[Num(Code),Num(V)]) end;
        $24..$2c: SetAttribute(Code,V);
      else ErrorCode := K_inv_op end;
    end;
  begin
    N := NativeEntry; ErrorCode := K_ok;
    if N=0 then begin
      W := Allocate(25); Mem[Global(5)] := W; Mem[Global(4)] := 0;
      ResetState; Push(0);
    end else begin
      W := Mem[Global(5)]; Addr(W); Addr(Int64(W)+24);
      case N of
        1: Emit(AnsiChar(Pop));
        2: begin
          Text := PopText;
          if Text<>'' then Emit(Text);
        end;
        3,4: begin
          if N=4 then Text := PopText else Text := '';
          if (IO.Output<>nil) and IO.Output.IsTty then Emit(Text+#10)
          else Emit(Text+#13#10);
          Mem[Global(4)] := 2;
        end;
        5,7: begin
          Last := Pop; Arg := Pop; Fmt := PopText;
          Text := Formatted(Fmt,Arg,Last,True);
          if N=7 then begin
            Text := SystemMessages.PError(Cardinal(Pop),'%s',[Text]);
            if not SystemMessages.Success then ErrorCode := SystemMessages.Error;
          end;
          Emit(Text);
        end;
        6: begin
          Count := Pop; Offset := Pop; Last := Pop; Dest := Pop;
          if (Count<0) or (Offset<0) or (Int64(Offset)+Count>Int64(Last)+1) then ErrorCode := K_bad_parm
          else begin
            Text := '';
            if Count>0 then begin
              if Int64(Offset)+Count>Length(Mem)*4 then Trap('terminal slice');
              ByteIndex(Dest,Offset+Count-1);
              SetString(Text,PAnsiChar(@Mem[Dest])+Offset,Count);
            end;
            Emit(Text);
          end;
        end;
        8..33: begin
          X := 0; Y := 0;
          if N in [8,11] then Y := Pop;
          if not (N in [9,10]) then X := Pop;
          Control(Commands[N],X,Y);
        end;
        34: begin for Q := 1 to 5 do Pop; ErrorCode := K_inv_op end;
        35: begin Pop; Pop; ErrorCode := K_inv_op end;
        36: begin Pop; Push(0); ErrorCode := K_inv_op end;
        37,38: Control($2a+N-37,Pop,0);
        39: Control(1,0,0);
        40: Control(2,Pop,0);
        41: ;
        42..45: Control(8+N-42,Pop,0);
        46: begin
          Last := Pop; Arg := Pop; Op := Pop;
          X := 0; Y := 0;
          if Last>=0 then X := Mem[Addr(Arg)];
          if Last>=1 then Y := Mem[Addr(Int64(Arg)+1)];
          if ((Last<0) and not (Op in [1,$15,$16])) or ((Op in [$1a,$1b]) and (Last<1)) then
            ErrorCode := K_bad_parm
          else Control(Op,X,Y);
        end;
        47: begin
          Text := PopText;
          if (Text='tty0') or (Text='/dev/tty0') or (Text='SYSLOG0') then Control(1,0,0)
          else ErrorCode := K_no_entry;
        end;
      else Trap('Terminal entry') end;
    end;
    Mem[Global(2)] := Ord(ErrorCode=K_ok);
    if (N=0) or (ErrorCode<>K_ok) then Mem[Global(3)] := LongInt(ErrorCode);
    ReturnFrame;
  end;

  procedure NativeKeyboard;
  const
    Commands: array[7..16] of Integer = (7,6,8,3,4,10,9,11,5,12);
  var N,W,Dest,Togs,Last,Arg,Op,X,Y,Ticks: Integer;
      Key: ICell;
      Device: RawByteString;
      ErrorCode: Cardinal;
    function HasWindow: Boolean;
    begin
      Result := Assigned(GraphPump) and (GraphBitmap<>0) and
                ((EntryIndex>=0){$ifdef EX_RPI_CAD} or (EntryName='bcad'){$endif});
    end;
    procedure PollWindow(WaitForKey: Boolean; Timeout: Integer = 0);
    var DX,DY,Buttons,Code: Integer;
    begin
      if not HasWindow then Exit;
      if WaitForKey then Timeout:=16;
      while (GraphKey=0) and not Finished do begin
        if not GraphPump(Mem,GraphBitmap,GraphPalette,GraphCursor,Timeout,
                         DX,DY,Buttons,Code) then begin Finished:=True; Exit end;
        if (Buttons>=0) and (Mouse<>nil) then Mouse.Inject(DX,DY,Buttons);
        if (EntryName='lr') or (EntryName='tetris') then begin
          Steps:=0; LocalSteps:=0
        end;
        GraphKey:=Code;
        if not WaitForKey then Break
      end
    end;
    function Ready: Boolean;
    begin
      PollWindow(False);
      Result := (GraphKey<>0) or (Mem[W+15]<>0) or ((Serial<>nil) and (Serial.Ready>0)) or
        (not Assigned(GraphPump) and ImportsAPI.Call('Keyboard.ready',[]).V.Truth);
    end;
    procedure ResetState;
    var I: Integer;
    begin
      for I := Low(KeyDefaults) to High(KeyDefaults) do
        if I<>4 then Mem[W+I] := KeyDefaults[I];
      Mem[W+15] := 0;
      ImportsAPI.Call('Keyboard.set_raw',[Num(0)]);
    end;
    procedure ReadOne(Scan: Boolean);
    var Ch,Reason: Integer;
        Queued: Byte;
    begin
      Mem[W+3] := 0;
      if Scan and (Mem[W+15]<>0) then begin
        Mem[W+15] := 0; Exit
      end;
      Mem[W+15] := 0;
      { A monitor may enqueue input while the terminal is idle. In raw
        mode ReadKey first configures the descriptor for single bytes. }
      if not HasWindow and
         (Serial<>nil) and (Mem[W+11]=0) and not Ready and
         (IO.Input<>nil) and IO.Input.IsTty then begin
        ErrorCode := Serial.Wait(0,True);
        if ErrorCode<>K_ok then begin Mem[W+2] := 0; Exit end;
      end;
      PollWindow(True);
      if Finished then begin Mem[W+2]:=0; Exit end;
      if GraphKey<>0 then begin Ch:=GraphKey; GraphKey:=0 end
      else if (Serial<>nil) and Serial.Take(Queued) then Ch := Queued
      else begin
        Key := Character(0);
        try
          ImportsAPI.Call('Keyboard.read',[Key]);
        except
          on E: EMxHalt do begin
            if E.Message<>'EOF' then raise;
            { Return the usual error once. A hosted interactive command
              retrying a closed input would otherwise spin indefinitely. }
            if (EntryIndex>=0) and KeyboardEOF then Trap('keyboard input closed');
            KeyboardEOF:=True;
            ErrorCode := K_no_data; Mem[W+2] := 0; Exit
          end;
        end;
        Ch := Key.V.N;
        if (Mem[W+11]=0) and (Mem[W+9]<>0) and (Ch in [97..122]) then Dec(Ch,32);
        if (Mem[W+11]=0) and (Mem[W+8]<>0) then Ch := ForeignKey(Ch);
      end;
      KeyboardEOF:=False;
      if SerialCoder<>0 then Ch := PByte(@Mem[SerialCoder])[Ch];
      Mem[W+2] := Ch;
      if Scan then begin Mem[W+3] := 64; Mem[W+15] := 1 end;
      if (Mem[W+11]=0) and (Mem[W+7]<>0) and (Mem[W+4]<>GuestNil) and (Mem[W+4]<>0) then begin
        case Ch of
          3: Reason := 0;
          21: Reason := 1;
          24: Reason := 2;
        else Exit end;
        Push(Reason); GuestCallback(Mem[W+4],1,0);
      end;
    end;
    procedure Control(Code,V,U: Integer);
    var Field: Integer;
    begin
      case Code of
        0: Mem[Addr(V)] := W;
        1: ResetState;
        2: begin
          Addr(V); Addr(Int64(V)+14);
          System.Move(Mem[V],Mem[W],15*SizeOf(LongInt));
          Mem[W+15] := 0;
          ImportsAPI.Call('Keyboard.set_raw',[Num(Mem[W+11])]);
        end;
        3: Mem[W+4] := V;
        13,14: begin
          if SerialCoder=0 then begin ErrorCode := K_not_ready; Exit end;
          ByteIndex(V,255);
          if Code=13 then System.Move(Mem[V],Task.Kernel.KeyboardMap,256);
          System.Move(Task.Kernel.KeyboardMap,Mem[SerialCoder],256);
          if Code=14 then System.Move(Mem[SerialCoder],Mem[V],256);
        end;
        7: begin
          if V<=0 then V := 1;
          if V>8388608-OutputBytes then Trap('output limit');
          Inc(OutputBytes,V);
          ImportsAPI.Call('Keyboard.bell',[Num(V)]);
        end;
        4..6,8..12: begin
          Field := KeySetting(Code,V);
          if Field<0 then begin ErrorCode := K_inv_op; Exit end;
          Mem[W+Field] := V;
          if Code=8 then ImportsAPI.Call('Keyboard.set_raw',[Num(V)]);
        end;
        15: begin
          Addr(V); ReadOne(True);
          Mem[V] := Mem[W+2] or (Mem[W+3] shl 8);
        end;
      else ErrorCode := K_inv_op end;
    end;
  begin
    N := NativeEntry; ErrorCode := K_ok;
    if N=0 then begin
      W := Allocate(16); Mem[Global(4)] := W;
      Mem[W+4] := GuestNil; ResetState; Push(0);
    end else begin
      W := Mem[Global(4)]; Addr(W); Addr(Int64(W)+15);
      case N of
        1,2: begin
          if N=2 then Togs := Addr(Pop);
          Dest := Addr(Pop); ReadOne(N=2);
          Mem[Dest] := Mem[W+2];
          if N=2 then Mem[Togs] := Mem[W+3];
        end;
        3: ReadOne(False);
        4: while (ErrorCode=K_ok) and Ready do begin ReadOne(False); ExCheckpoint end;
        5: if (Serial<>nil) and (Serial.Ready>0) then Push(Serial.Ready) else Push(Ord(Ready));
        6: begin
          Ticks := Pop;
          if (Ticks>0) and not Ready and not Task.Background and
             ((IO.Input=nil) or IO.Input.IsTty) then begin
            {$ifdef EX_RPI_CAD}
            { The USB events belong to the graphics window until it closes.
              A serial wait would move the next key into the shell buffer. }
            if HasWindow then PollWindow(False,Ticks)
            else
            {$endif}
            if Serial<>nil then ErrorCode := Serial.Wait(Ticks,True)
            else Task.Kernel.WaitIODel(StdInputHandle,ioReadable,
              (Int64(Ticks)+TickMilliseconds-1) div TickMilliseconds);
          end;
          if (ErrorCode=K_ok) and not Ready then ErrorCode := K_time_out;
        end;
        7..16: begin
          Y := 0;
          if N=8 then Y := Pop;
          Control(Commands[N],Pop,Y);
        end;
        17: begin
          Last := Pop; Arg := Pop; Op := Pop;
          X := 0; Y := 0;
          if Last>=0 then X := Mem[Addr(Arg)];
          if Last>=1 then Y := Mem[Addr(Int64(Arg)+1)];
          if (Last<0) and (Op<>1) then ErrorCode := K_bad_parm
          else Control(Op,X,Y);
        end;
        18: begin
          Device := PopText;
          if (Device='key0') or (Device='/dev/key0') then ResetState
          else ErrorCode := K_no_entry;
        end;
        19: ResetState;
        20: Control(2,Pop,0);
        21: ;
      else Trap('Keyboard entry') end;
    end;
    Mem[Global(2)] := Ord(ErrorCode=K_ok);
    if (N=0) or (ErrorCode<>K_ok) then Mem[Global(3)] := LongInt(ErrorCode);
    ReturnFrame;
  end;
