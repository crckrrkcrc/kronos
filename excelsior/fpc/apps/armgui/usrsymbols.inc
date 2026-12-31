{ Shared coSym.d stream reader for sk and sk86. The offset may lie
  beyond the first page. All reads are forward, including skipped bytes. }
  function ReadByte: Integer;
  begin
    if Pos>=Size then Invalid('truncated symbol file');
    while Pos>=Stop do begin
      Start:=Stop;
      Stop:=Size;
      if Stop-Start>MaxTransfer then Stop:=Start+MaxTransfer;
      Request.Buffer:=@Page;
      Request.Count:=Stop-Start;
      if BIO.FileOp(agRead,0,@Request)<>Request.Count then
        StdIO.Fail('Short read: ',Path)
    end;
    Result:=PByte(@Page)[Pos-Start];
    Inc(Pos)
  end;

  function ReadWord: Integer;
  begin
    Result:=ReadByte;
    Inc(Result,ReadByte shl 8)
  end;

  function ReadInt: LongInt;
  var V: Cardinal;
  begin
    if Size-Pos<4 then Invalid('truncated word');
    V:=ReadWord;
    Result:=LongInt(V or (Cardinal(ReadWord) shl 16))
  end;

  function PackedInt: LongInt;
  var Prefix: Integer;
  begin
    Prefix:=ReadByte;
    case Prefix of
      0: Result:=ReadByte;
      1: Result:=-ReadByte;
      2: Result:=ReadWord;
      3: Result:=ReadInt;
      4..7: Invalid('reserved integer encoding')
    else Result:=Prefix-128 end
  end;

  procedure Identifier(out Dest: TIdentifier);
  var Raw: array[0..255] of AnsiChar;
      R: TCopyRequest;
      J: Integer;
  begin
    J:=0;
    repeat
      Raw[J]:=Chr(ReadByte);
      if Raw[J]=#0 then Break;
      if J=High(Raw) then Invalid('identifier too long');
      Inc(J)
    until False;
    R.Source:=@Raw;
    BIO.CopyOp(cmDecode,0,@R);
    J:=0;
    while R.Target[J]<>#0 do begin
      if J=High(Dest) then Invalid('identifier too long');
      Dest[J]:=R.Target[J];
      Inc(J)
    end;
    Dest[J]:=#0
  end;

  procedure Hex(Value: Cardinal; Width: Integer);
  var Shift: Integer;
  begin
    Shift:=28;
    while (Shift>(Width-1)*4) and (Value shr Shift=0) do Dec(Shift,4);
    while Shift>=0 do begin
      Put('0123456789ABCDEF'[1+((Value shr Shift) and 15)]);
      Dec(Shift,4)
    end
  end;

  procedure Pad(Width: Integer);
  begin
    while Used<Width do Put(' ')
  end;
