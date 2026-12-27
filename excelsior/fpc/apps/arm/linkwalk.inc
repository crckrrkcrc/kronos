{ Shared by ln and rm.mx. All paths here are UTF-8. Directory walks export
  the complete path and name in a scratch area reused by later operations. }
type
  TPath = array[0..8191] of AnsiChar;
const
  TimesHelp =
    '    [after=time] [before=time] [cafter=time] [cbefore=time]'#10+
    '    time = [dd/mm/yy,][hh:mm[.s]]'#10+
    '         | [yy#dd#mm,][hh:mm[.s]]'#10+
    'query:'#10+
    '       (y|n|q|a|A|i|^X) = (Yes|No|Quit|all|All|skIp|IPR)'#10#10;
var
  R: TCopyRequest;
  Source,Name,Message: TPath;
  Prompt,Verbose,All,Skip,SystemFiles: Boolean;
  FirstWrite,LastWrite,FirstCreate,LastCreate: Integer;

  function CopyOp(Op: Integer; Value: Integer=0): Integer;
  begin
    Result := Api.CopyOp(Api.Context,Op,Value,@R)
  end;

  procedure Text(S: PAnsiChar);
  begin
    Api.Write(Api.Context,S,-1)
  end;

  procedure Stop(Code: Integer);
  begin
    CopyOp(cmStop,Code)
  end;

  function LengthOf(S: PAnsiChar): Integer;
  begin
    Result := 0;
    while S[Result]<>#0 do Inc(Result)
  end;

  function Same(A,B: PAnsiChar): Boolean;
  begin
    while (A^<>#0) and (A^=B^) do begin Inc(A); Inc(B) end;
    Result := A^=B^
  end;

  procedure Append(var Dest: TPath; S: PAnsiChar);
  var J: Integer;
  begin
    J := LengthOf(Dest);
    while S^<>#0 do begin
      if J>=High(Dest) then begin Text('too long arg'#10); Stop(BadArgument) end;
      Dest[J] := S^;
      Inc(J); Inc(S)
    end;
    Dest[J] := #0
  end;

  procedure Save(var Dest: TPath; S: PAnsiChar);
  begin
    Dest[0] := #0;
    Append(Dest,S)
  end;

  function EncodedLength(S: PAnsiChar): Integer;
  begin
    R.Source := S;
    CopyOp(cmEncode);
    Result := LengthOf(R.Target)
  end;

  procedure CheckName(S: PAnsiChar);
  begin
    { The translated programs use STR32. Reject overflow before any change. }
    if EncodedLength(S)>32 then Api.Fail(Api.Context,'String too long',nil)
  end;

  procedure Error(Code: Integer; Operation,Path: PAnsiChar; Position: Integer=-1);
  var J: Integer;
  begin
    Message[0] := #0;
    if Operation<>nil then begin Append(Message,Operation); Append(Message,'(') end;
    Append(Message,'"'); Append(Message,Path); Append(Message,'"');
    if Operation<>nil then Append(Message,')');
    if Position>=0 then begin
      Append(Message,#10);
      J := LengthOf(Message);
      if Position>High(Message)-J-3 then Stop(BadArgument);
      while Position>0 do begin Message[J] := ' '; Inc(J); Dec(Position) end;
      Message[J] := #0;
      Append(Message,'^')
    end;
    Append(Message,' ');
    R.Source := Message;
    R.Target := '';
    CopyOp(cmFileError,Code)
  end;

  procedure Start(Path: PAnsiChar; ReportStatus: Boolean);
  var Code: Integer;
  begin
    R.Source := Path;
    Code := CopyOp(cmStart);
    if Code=0 then Exit;
    if Code=copyBadParam then Error(Code,nil,Path,R.Mode+1)
    else Error(Code,nil,Path);
    if ReportStatus then Stop(Code) else Stop(0)
  end;

  function Stat(Path: PAnsiChar): Integer;
  begin
    R.Source := Path;
    Result := CopyOp(cmStat)
  end;

  function Limit(Key: PAnsiChar; Night: Boolean): Integer;
  var Value: PAnsiChar;
      Size: LongInt;
  begin
    if not Api.ArgumentValue(Api.Context,Key,Value,Size) then begin
      if Night then Exit(High(Integer));
      Exit(0)
    end;
    R.Source := Value;
    Result := CopyOp(cmLimit,Ord(Night));
    if Result<0 then begin Text('illegal time specification'#10); Stop(BadArgument) end
  end;

  procedure Times;
  begin
    FirstWrite := Limit('after',False);
    LastWrite := Limit('before',True);
    FirstCreate := Limit('cafter',False);
    LastCreate := Limit('cbefore',True);
    if (LastWrite<FirstWrite) or (LastCreate<FirstCreate) then begin
      Text('invalid time range'); Stop(BadArgument)
    end
  end;

  function InRange: Boolean;
  begin
    Result := (R.Modified>=FirstWrite) and (R.Modified<=LastWrite) and
              (R.Created>=FirstCreate) and (R.Created<=LastCreate)
  end;

  {$I confirmkey.inc}

  function Answer(ConfirmAll: Boolean): AnsiChar;
  var Key: Integer;
  begin
    repeat
      CopyOp(cmFlush);
      Key := ConfirmationKey;
      Result := AnsiChar(Key);
      if Result in ['y','Y','n','N'] then Break;
      if not ConfirmAll and (Result in ['q','Q','a','A','i','I',#24]) then Break;
      Text(#7)
    until False;
    if Result=#24 then Text('^X'#10)
    else begin
      Api.Write(Api.Context,@Result,1);
      Text(#10)
    end
  end;

  function Query(Path,Base: PAnsiChar): AnsiChar;
  var Width: Integer;
  begin
    Text(Path);
    Width := EncodedLength(Base);
    if Width<16 then Width := 16-Width else Width := 32-Width;
    while Width>0 do begin Text(' '); Dec(Width) end;
    Text('?');
    Result := Answer(False);
    if Result in ['q','Q'] then Stop(0);
    if Result in ['i','I'] then Skip := True;
    if Result='a' then All := True
  end;
