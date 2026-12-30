{ Request arguments are MX addresses or scalar values, never host handles.
    The task keeps the original shell token boundaries, file cursors and BIO
    resources even when a user module returns early or raises a guest trap. }
  function WalkService(Op,A,B: Integer): Integer;
  var I,Last,Posn: Integer;
      Value,Name: RawByteString; ArgData: AnsiString;
      Mode: TExBits;
      Code: Cardinal;
      Found: Boolean;

    function Input(At: Integer): RawByteString;
    var MaxLen: Integer;
    begin
      MaxLen := Mem[Addr(Int64(At)+1)];
      if (MaxLen< -1) or (MaxLen>1048576) then Trap('string length');
      if MaxLen<0 then Exit('');
      Result := TextAt(Mem[Addr(At)],MaxLen+1);
    end;

  begin
    Result := 0;
    if (Current=45) or (Current=845) then begin
      if (Current=845) and not (Op in [ArgCount,ArgFlag,ArgTakeWord,ArgNumber,ArgTakeNumber]) then
        Trap('invalid legacy argument service');
      if (Current=45) and (Op in [ArgTakeWord,ArgNumber,ArgTakeNumber]) then
        Trap('invalid argument service');
      case Op of
        ArgCount: Result := Length(Task.Args.Words);
        ArgTakeWord: begin
          if A<0 then Trap('negative argument cursor');
          if (B<=0) or (B>Length(Mem)-2) then Trap('argument descriptor bounds');
          I := Mem[B];
          Last := Mem[B+1];
          if not LegacyBufferFits(I,Last,Length(Mem)) then Trap('legacy argument bounds');
          Result := A;
          PutText(I,Last,EncodePath(Task.Args.TakeWord(Result)));
        end;
        ArgNumber,ArgTakeNumber: begin
          I := Addr(B);
          if Op=ArgNumber then Found := Task.Args.Number(AnsiChar(A and 255),Posn)
          else begin
            if A<0 then Trap('negative argument cursor');
            Found := Task.Args.TakeNumber(A,Posn);
          end;
          if Found then Mem[I] := Posn;
          Result := Ord(not Found);
        end;
        ArgSpace: begin
          if (A<0) or (A>Length(Mem)) then Trap('argument table size');
          Result := Allocate(A);
        end;
        ArgWord: begin
          if (A<0) or (A>=Length(Task.Args.Words)) then Trap('argument index');
          PutString(B,EncodePath(Task.Args.Words[A]));
        end;
        ArgRange: begin
          if (A<0) or (A>B) or (B>=Length(Task.Args.Words)) then Trap('argument range');
          if A=B then Task.Args.DelWord(A) else Task.Args.PackWords(A,B);
          Words := 0;
        end;
        ArgFlag: Result := Ord(Task.Args.Flag(AnsiChar(A and 255),AnsiChar(B and 255)));
        ArgLength,ArgValue,ArgText: begin
          Found := Task.Args.Value(Input(A),ArgData);
          if not Found then begin
            if Op=ArgValue then Exit(0) else Exit(-1);
          end;
          if Op=ArgValue then begin
            PutString(B,EncodePath(ArgData));
            Exit(1);
          end;
          Value := EncodePath(ArgData);
          Result := Length(Value);
          if Op=ArgText then begin
            if (B<=0) or (B>Length(Mem)-1-Result div 4) then Trap('argument buffer');
            PutText(B,Result,Value);
          end;
        end;
        ArgReset: begin
          Task.Args.Dispose;
          Words := 0;
        end;
        ArgScan: begin
          Last := Mem[Addr(A)];
          if (Last< -1) or (Last>1048576) then Trap('argument length');
          if Last<0 then Value := '' else Value := TextAt(Mem[Addr(Int64(A)+1)],Last+1);
          Task.Args.ScanString(DecodePath(Value),Mem[Addr(Int64(A)+2)]<>0,
            Mem[Addr(Int64(A)+3)]<>0,Mem[Addr(Int64(B)+4)]<>0,
            DecodePath(Input(B)),DecodePath(Input(Addr(Int64(B)+2))));
          Words := 0;
        end;
      else Trap('invalid argument service') end;
      Exit;
    end;
    if Current<>76 then Trap('invalid walk service');
    if Op=WalkCreate then begin
      Name := Input(A);
      I := 0;
      while (I<Length(Walks)) and Walks[I].Live do Inc(I);
      if I>=Length(Mem) then Trap('walk table full');
      if I=Length(Walks) then SetLength(Walks,I+1);
      Code := Walks[I].Cursor.Start(Name,Mem[Addr(Int64(A)+2)]<>0,Posn);
      Walks[I].Live := Code=K_ok;
      Walks[I].InDir := False;
      Mem[Addr(Int64(A)+2)] := Posn;
      Mem[Addr(B)] := Integer(Code);
      Exit(I+1);
    end;
    if (A<=0) or (A>Length(Walks)) or not Walks[A-1].Live then Trap('TRAP 79');
    with Walks[A-1] do begin
      case Op of
        WalkAdvance: begin
          InDir := Cursor.Advance(Task.Files,Code);
          Mem[Addr(B)] := Integer(Code);
          Result := Ord(InDir);
        end;
        WalkClose: begin
          if Handle<>nil then begin
            ImportsAPI.Call('BIO.close',[Handle]);
            Handle := nil;
          end;
        end;
        WalkSize: Result := Length(Cursor.Path);
        WalkPath,WalkFile,WalkBase,WalkRelative: begin
          case Op of
            WalkPath: Value := Cursor.Path;
            WalkFile: Value := Cursor.EntryName;
            WalkBase: Value := ExtractFileName(Cursor.Path);
            WalkRelative: begin
              Posn := Mem[Addr(Int64(B)+3)];
              if (Posn<0) or (Posn>255) then Trap('walk group');
              Value := Cursor.Substitute('$'+AnsiChar(Posn));
            end;
          end;
          Last := Mem[Addr(Int64(B)+1)];
          Posn := Mem[Addr(Int64(B)+2)];
          if Posn<0 then Trap('position out of range');
          if Last<0 then Exit(0);
          if Posn>Last then Trap('directory bounds');
          Result := Mem[Addr(B)];
          if (Result<=0) or (Result>=Length(Mem)) then Trap('directory destination');
          if Last-Posn>Length(Value) then Last := Posn+Length(Value);
          if Last div 4>=Length(Mem)-Result then Trap('directory buffer');

          if Last>Posn then System.Move(Value[1],PByte(@Mem[Result])[Posn],Last-Posn);
          PByte(@Mem[Result])[Last] := 0;
          Result := Last;
        end;
        WalkMode: Result := Integer(Cursor.EntryMode);
        WalkRead: begin
          Found := Cursor.Next(Value,Mode);
          if Found then begin
            Last := Mem[Addr(Int64(B)+1)];
            Posn := Mem[Addr(B)];
            if Last>=0 then begin
              if Last>Length(Value) then Last := Length(Value);
              if (Posn<=0) or (Posn>=Length(Mem)) or (Last div 4>=Length(Mem)-Posn) then Trap('directory buffer');
              PutText(Posn,Last,Value);
            end;
          end;
          Result := Ord(Found);
        end;
        WalkReset: begin
          if B=0 then Cursor.RestartDir
          else begin Cursor.RestartWalk; InDir := False end;
        end;
        WalkFree: begin
          if Handle<>nil then Trap('walk directory still open');
          Cursor := Default(TWalkTree);
          Live := False;
        end;
        WalkDir: begin
          if not InDir then Exit(GuestNil);
          if Handle=nil then begin
            Handle := Num(-1);
            ImportsAPI.Call('BIO.open',[Handle,TextValue(DecodePath(Cursor.Path)),TextValue('r')]);
          end;
          if Handle.V.N<0 then Result := GuestNil else Result := Handle.V.N;
        end;
      else Trap('invalid directory service') end;
    end;
  end;
