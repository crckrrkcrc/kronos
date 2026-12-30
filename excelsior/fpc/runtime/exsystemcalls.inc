  procedure NativeUsers;
  var N: Integer;
  begin
    N := NativeEntry;
    UsersCall(N);
    if N in [0,2,4] then begin
      Mem[Global(2)] := Accounts.Count;
      Mem[Global(3)] := Accounts.GroupCount;
    end;
    ReturnFrame;
  end;

  function GuestLexicon(Id: Integer): TLexicon;
  begin
    if (Id<=0) or (Id>Length(Lexicons)) or (Lexicons[Id-1]=nil) then
      Trap('invalid lexicon');
    Result := Lexicons[Id-1];
  end;

  {$ifdef EX_RPI_BARE}
  {$I exioservices.inc}
  {$else}
  procedure NativeLexicon;
  var N,Dest,Last,W,Id,Code,Arg,Limit: Integer;
      Lex: TLexicon;
      Text,Fmt: RawByteString;
      Dictionary: string;
  begin
    N := NativeEntry;
    Lex := nil;
    case N of
      0: begin
        Mem[Global(2)] := GuestNil;
        Mem[Global(4)] := 0;
        if not Task.Env.Get('MSG',Dictionary) or (Dictionary='') then Dictionary:='/etc/SYSERR.ENG';
        SystemMessages.Open(Task.Files,Dictionary);
        Mem[Global(5)] := GuestNil;
        if SystemMessages.Success then begin
          SetLength(Lexicons,1);
          Lexicons[0] := TLexicon.Create;
          Lexicons[0].ChangeSysMsg(SystemMessages);
          Mem[Global(5)] := 1;
        end;
        Push(0);
      end;
      1: begin
        Text := PopText; W := Addr(Pop);
        if Length(Lexicons)>=Length(Mem) then Trap('lexicon table full');
        SetLength(Lexicons,Length(Lexicons)+1);
        Lex := TLexicon.Create;
        Lexicons[High(Lexicons)] := Lex;
        Lex.Open(Task.Files,DecodePath(Text));
        if Lex.Success then Mem[W] := Length(Lexicons) else Mem[W] := GuestNil;
      end;
      2: begin
        W := Addr(Pop); Code := Pop; Lex := GuestLexicon(Pop);
        PutString(W,Lex.Get(Cardinal(Code)));
      end;
      3: begin
        W := Addr(Pop); Mem[W] := GuestNil; Mem[Addr(W+1)] := -1;
      end;
      4,6: begin
        Limit := Pop; Arg := Pop; Fmt := PopText; Code := Pop;
        Text := Formatted(Fmt,Arg,Limit,True);
        if N=4 then begin
          Lex := GuestLexicon(Mem[Addr(L-1)]);
          Dest := Mem[Addr(L-2)]; Last := Mem[Addr(L-3)];
          Text := Lex.Sprint(Cardinal(Code),'%s',[Text]);
        end else begin
          Lex := SystemMessages;
          Dest := Mem[Addr(L-1)]; Last := Mem[Addr(L-2)];
          Text := Lex.PError(Cardinal(Code),'%s',[Text]);
        end;
        PutText(Dest,Last,Text);
      end;
      5: begin
        W := Addr(Pop); Id := Mem[W];
        if Id<>GuestNil then begin
          GuestLexicon(Id).Close;
          FreeAndNil(Lexicons[Id-1]);
          if Mem[Global(5)]=Id then begin
            Mem[Global(5)] := GuestNil; SystemMessages.Close;
          end;
          Mem[W] := GuestNil;
        end;
      end;
      7: begin
        Id := Pop;
        if Id=GuestNil then SystemMessages.Close
        else SystemMessages.ChangeSysMsg(GuestLexicon(Id));
        Mem[Global(5)] := Id;
      end;
    else Trap('Lexicon private procedure') end;
    Mem[Global(3)] := Ord((Lex=nil) or Lex.Success);
    if (Lex<>nil) and not Lex.Success then Mem[Global(4)] := LongInt(Lex.Error);
    ReturnFrame;
  end;

  procedure NativeStdIO;
  var N,Dest,Last,Arg,Limit,Code,Count,Handle: Integer;
      ByteBuf: array[0..0] of Byte;
      Text,Fmt: RawByteString;
    procedure Emit;
    begin
      Inc(OutputBytes,Length(Text));
      if OutputBytes>8388608 then Trap('output limit');
      IO.Write(DecodePath(StringReplace(Text,#30,#10,[rfReplaceAll])));
      Mem[Global(4)] := Length(Text);
    end;
  begin
    N := NativeEntry;
    Mem[Global(2)] := 1;
    case N of
      0: begin
        Mem[Global(3)] := 0; Mem[Global(4)] := 0;
        Mem[Global(5)] := 28;
        Mem[Global(6)] := 0; Mem[Global(7)] := 1;
        Push(0);
      end;
      1,9: begin Text := Chr(Pop); Emit end;
      2,7: begin
        Dest := Addr(Pop); Count := IO.Read(ByteBuf);
        Mem[Global(4)] := Count;
        if Count=0 then begin
          Mem[Dest] := 28; Mem[Global(2)] := 0; Mem[Global(3)] := K_no_data;
        end else begin
          if ByteBuf[0]=10 then ByteBuf[0] := 30;
          Mem[Dest] := ByteBuf[0];
        end;
      end;
      3,10: begin Text := PopText; Emit end;
      4,11: begin
        Count := Mem[Global(4)];
        Text := #30; Emit;
        Mem[Global(4)] := Count;
      end;
      5,8: begin
        Last := Pop; Dest := Pop; Count := 0;
        if Last>=0 then begin
          ByteIndex(Dest,Last);
          while Count<=Last do begin
            if IO.Read(ByteBuf)=0 then Break;
            Inc(Count);
            if ByteBuf[0] in [10,30] then begin
              PByte(@Mem[Dest])[Count-1] := 0;
              Break;
            end;
            PByte(@Mem[Dest])[Count-1] := ByteBuf[0];
          end;
          if Count<=Last then PByte(@Mem[Dest])[Count] := 0;
          if Count=0 then PByte(@Mem[Dest])[0] := 28;
        end;
        Mem[Global(4)] := Count;
      end;
      6: begin
        Handle := Pop;
        if Handle=0 then Push(Ord((IO.Input<>nil) and IO.Input.IsTty))
        else Push(Ord((Handle=1) and (IO.Output<>nil) and IO.Output.IsTty));
      end;
      12,13: begin
        Limit := Pop; Arg := Pop; Fmt := PopText;
        Text := Formatted(Fmt,Arg,Limit,True);
        if N=13 then begin
          Code := Pop;
          Text := SystemMessages.PError(Cardinal(Code),'%s',[Text]);
          Mem[Global(2)] := Ord(SystemMessages.Success);
          if not SystemMessages.Success then Mem[Global(3)] := LongInt(SystemMessages.Error);
        end;
        Emit;
      end;
    else Trap('StdIO private procedure') end;
    ReturnFrame;
  end;
  {$endif}
