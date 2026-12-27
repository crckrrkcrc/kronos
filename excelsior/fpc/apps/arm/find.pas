unit Find;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy, ExArmMove;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var
  R: TCopyRequest;
  AfterTime,BeforeTime,CAfter,CBefore,Index,Count: Integer;
  Query,Verbose,All,Skip,Files,Dirs,Devices,Sys,Times,Exec: Boolean;
  Template,Echo: PAnsiChar;
  Command: array[0..131071] of AnsiChar;

  function Op(Code: Integer; Value: Integer=0): Integer;
  begin
    Result := Api.CopyOp(Api.Context,Code,Value,@R)
  end;

  {$I confirmkey.inc}

  procedure Text(S: PAnsiChar);
  begin
    Api.Write(Api.Context,S,-1)
  end;

  procedure WalkError(Path: PAnsiChar; Code,Position: Integer; Opening: Boolean=False);
  var N: Integer;

    procedure Append(S: PAnsiChar);
    begin
      while S^<>#0 do begin
        if N=High(Command) then Api.Fail(Api.Context,'find: diagnostic too long',nil);
        Command[N] := S^; Inc(N); Inc(S)
      end
    end;

  begin
    N := 0;
    if Opening then Append('open(');
    Append('"'); Append(Path); Append('"');
    if Opening then Append(')')
    else if Code=copyBadParam then begin
      Append(#10);
      while Position>=0 do begin Append(' '); Dec(Position) end;
      Append('^')
    end;
    Append(' '); Command[N] := #0;
    R.Source := Command; R.Target := '';
    Op(cmFileError,Code); Op(cmStop)
  end;

  function Flag(C: AnsiChar): Boolean;
  begin
    Result := Api.HasFlag(Api.Context,'-',C)
  end;

  function Limit(Key: PAnsiChar; Night: Boolean): Integer;
  var N: LongInt;
  begin
    if not Api.ArgumentValue(Api.Context,Key,R.Source,N) then begin
      if Night then Exit(High(Integer));
      Exit(0)
    end;
    Result := Op(cmLimit,Ord(Night));
    if Result<0 then begin Text('illegal time specification'#10); Op(cmStop,1) end;
    Times := True
  end;

  function Accept(N: Integer): Boolean;
  var Key,Upper,Width: Integer;
      CharKey: AnsiChar;
  begin
    if All or not Query or not Verbose then Exit(True);
    Text(Command);
    if N<16 then Width := 16 else Width := 32;
    while N<Width do begin Text(' '); Inc(N) end;
    Text('?');
    Op(cmFlush);
    repeat
      Key := ConfirmationKey;
      Upper := Key;
      if Upper in [97..122] then Dec(Upper,32);
      if AnsiChar(Upper) in ['Y','N','Q','A','I',#24] then Break;
      Text(#7); Op(cmFlush)
    until False;
    if Key=24 then Text('^X'#10)
    else begin
      CharKey := AnsiChar(Key);
      Api.Write(Api.Context,@CharKey,1);
      Text(#10)
    end;
    if Upper=Ord('Q') then Op(cmStop);
    if Upper=Ord('I') then Skip := True;
    if Key=Ord('A') then Query := False;
    if Key=Ord('a') then All := True;
    if Key=24 then begin Query := False; Verbose := False end;
    Result := (Upper=Ord('Y')) or (Upper=Ord('A')) or (Key=24)
  end;

  procedure Process;
  var P,S: PAnsiChar;
      N: Integer;

    procedure Append(C: AnsiChar);
    begin
      if N=High(Command) then Api.Fail(Api.Context,'find: command too long',nil);
      Command[N] := C; Inc(N)
    end;

  begin
    P := Template;
    N := 0;
    while P^<>#0 do begin
      if (P^='%') and (P[1]='s') then begin
        S := R.Source;
        while S^<>#0 do begin Append(S^); Inc(S) end;
        Inc(P,2)
      end else begin Append(P^); Inc(P) end
    end;
    Command[N] := #0;
    R.Source := Command;
    Api.MoveOp(Api.Context,mmInfo,0,@R);
    if not Accept(N) then Exit;
    if Verbose and (All or not Query) then begin Text(Command); Text(#10) end;
    Op(cmRunTemplate)
  end;

  procedure Entry;
  var Code: Integer;
  begin
    if (R.Name[0]='.') and (R.Name[1]='.') and (R.Name[2]=#0) then Exit;
    if not ((Files and (R.Mode and 13=0)) or (Dirs and (R.Mode and 1<>0)) or
            (Devices and (R.Mode and 4<>0)) or (Sys and (R.Mode and 8<>0))) then Exit;
    if Times then begin
      Code := Op(cmStat);
      if Code<>0 then WalkError(R.Source,Code,0,True);
      if (R.Modified<AfterTime) or (R.Modified>BeforeTime) or
         (R.Created<CAfter) or (R.Created>CBefore) then Exit
    end;
    if Exec then Process else begin Text(R.Source); Text(#10) end
  end;

  procedure Walk(Path: PAnsiChar);
  var Code: Integer;
  begin
    R.Source := Path;
    Code := Op(cmStart);
    if Code=0 then repeat
      Code := Op(cmAdvance);
      if Code<>1 then Break;
      All := not Query;
      Skip := False;
      while not Skip and (Op(cmNext)=1) do Entry
    until False;
    if Code<>0 then WalkError(Path,Code,R.Mode)
  end;

begin
  Query := not Flag('q');
  Files := not Flag('f');
  Dirs := not Flag('d');
  Devices := not Flag('z');
  Sys := not Flag('y');
  Verbose := False;
  if not Flag('v') and Api.GetEnv(Api.Context,'ECHO',Echo,Count) then
    for Index:=0 to Count-1 do if Echo[Index]='@' then Verbose := True;
  Times := False;
  AfterTime := Limit('after',False);
  BeforeTime := Limit('before',True);
  CAfter := Limit('cafter',False);
  CBefore := Limit('cbefore',True);
  if (BeforeTime<AfterTime) or (CBefore<CAfter) then begin
    Text('invalid time range'); Exit
  end;
  Exec := Api.ArgumentValue(Api.Context,'cmd',Template,Count);
  if Exec then begin
    Index := 0;
    while (Index+1<Count) and not ((Template[Index]='%') and (Template[Index+1]='s')) do Inc(Index);
    if Index+1>=Count then begin
      Text('Command string without "%s"'#10); Op(cmStop,1)
    end
  end;
  if Op(cmIpr)<>0 then begin
    if not Exec then Exit;
    Query := False; Verbose := False
  end;
  if (Api.WordCount=0) or Flag('h') then begin
    Text('  "find"  find & processing files utility program (c) KRONOS'#10+
         'usage:'#10'   find [-qvfdzy] {file_tree} [times] [cmd=command]'#10+
         '  times:'#10'      [after=time] [before=time] [cafter=time] [cbefore=time]'#10+
         '      time = [dd/mm/yy,][hh:mm[.s]]'#10'           | [yy#dd#mm,][hh:mm[.s]]'#10+
         '  command:'#10'      any string containing some times "%s"'#10#10+
         '   -q  no query                -v  no messages & query'#10+
         '   -f  no conventional files   -d  no directories'#10+
         '   -z  no nodes                -y  no system files'#10#10+
         '                                            Leg, Nov 22 90'#10);
    Exit
  end;
  for Index:=0 to Api.WordCount-1 do Walk(Api.Words[Index])
end;
end.
