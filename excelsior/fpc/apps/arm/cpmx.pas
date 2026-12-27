unit CpMx;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy;

type
  TPath = array[0..8191] of AnsiChar;

function Size(P: PAnsiChar): Integer;
begin
  Result := 0;
  while P[Result]<>#0 do Inc(Result)
end;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var R: TCopyRequest;
    Model,Source,Target,Detail: TPath;
    Base,Owner,AfterTime,BeforeTime,CAfter,CBefore,Failures: Integer;
    Query,Verbose,AllHere,Remove: Boolean;
    I,Last,Status,N: Integer;
    Value: PAnsiChar;

  function Flag(C: AnsiChar): Boolean;
  begin
    Result := Api.HasFlag(Api.Context,'-',C)
  end;

  procedure Text(S: PAnsiChar);
  begin
    Api.Write(Api.Context,S,-1)
  end;

  function Service(Operation: LongInt; Path: PAnsiChar=nil; Value: LongInt=0): LongInt;
  begin
    R.Source := Path;
    Result := Api.CopyOp(Api.Context,Operation,Value,@R)
  end;

  procedure Check(Code: LongInt; Path: PAnsiChar);
  begin
    if Code<>0 then Service(cmCheck,Path,Code)
  end;

  procedure Append(var Path: TPath; S: PAnsiChar);
  var J: Integer;
  begin
    J := Size(@Path);
    while S^<>#0 do begin
      if J>=High(Path) then Check(copyTooLarge,@Path);
      Path[J] := S^;
      Inc(J);
      Path[J] := #0;
      Inc(S)
    end
  end;

  procedure Save(var Path: TPath; S: PAnsiChar);
  begin
    Path[0] := #0;
    Append(Path,S)
  end;

  procedure Number(var Path: TPath; Code: Cardinal);
  var Digits: array[0..10] of AnsiChar;
      P: Integer;
      Q: Cardinal;
  begin
    P := High(Digits);
    Digits[P] := #0;
    repeat
      Q := Code div 10;
      Dec(P);
      Digits[P] := AnsiChar(48+Code-Q*10);
      Code := Q
    until Code=0;
    Append(Path,@Digits[P])
  end;

  function Limit(Key: PAnsiChar; Night: Boolean): Integer;
  var S: PAnsiChar; Count: LongInt;
  begin
    if not Api.ArgumentValue(Api.Context,Key,S,Count) then begin
      if Night then Exit(High(Integer)) else Exit(0)
    end;
    Result := Service(cmLimit,S,Ord(Night));
    if Result<0 then Api.Fail(Api.Context,'illegal time specification',nil)
  end;

  procedure SelectTarget;
  var J: Integer; ConstantPath: Boolean;
  begin
    if Last=0 then Save(Model,'.')
    else begin
      Save(Model,Api.Words[Last]);
      Dec(Last)
    end;
    if Model[0]=#0 then Check(copyBadName,'cp.mx');
    if Model[Size(@Model)-1]='/' then Append(Model,'$.');
    ConstantPath := True;
    J := 0;
    while Model[J]<>#0 do begin
      if (Model[J]='\') and (Model[J+1]='$') then Inc(J)
      else if Model[J]='$' then begin
        Inc(J);
        if not (Model[J] in ['0'..'9','@','.']) then
          Api.Fail(Api.Context,'illegal use of $ sign',nil);
        ConstantPath := False
      end;
      Inc(J)
    end;
    if ConstantPath and (Flag('d') or
       ((Service(cmStat,@Model)=0) and R.Directory)) then begin
      if (Model[0]='.') and (Model[1]=#0) then Save(Model,'$.')
      else if (Model[0]='/') and (Model[1]=#0) then Save(Model,'/$.')
      else Append(Model,'/$.')
    end
  end;

  procedure MakePath;
  var P,Code: Integer;
  begin
    P := 1;
    while Target[P]<>#0 do begin
      if Target[P]='/' then begin
        Target[P] := #0;
        Code := Service(cmStat,@Target);
        if Code=copyMissing then Check(Service(cmMakeDir,@Target),@Target)
        else begin
          Check(Code,@Target);
          if not R.Directory then Check(copyNotDir,@Target)
        end;
        Target[P] := '/'
      end;
      Inc(P)
    end
  end;

  {$I confirmkey.inc}

  function Answer: AnsiChar;
  begin
    Text(@Target);
    Text(' ?');
    Service(cmFlush);
    repeat
      Result := AnsiChar(ConfirmationKey)
    until Result in ['y','Y','n','N','q','Q','a','A','i','I',#24];
    if Result=#24 then Text('^X'#10)
    else begin
      Api.Write(Api.Context,@Result,1);
      Text(#10)
    end
  end;

  procedure CopyDirectory;
  var SrcTime,Code: Integer;
      Hidden,Exists: Boolean;
  begin
    AllHere := False;
    while Service(cmNext)=1 do begin
      if (R.Mode and 4<>0) or ((R.Mode and 8<>0) and not Flag('y')) then Continue;
      Save(Source,R.Source);
      Service(cmSubstitute,@Model);
      Save(Target,R.Target);
      if (Target[0]=#0) or (Target[Size(@Target)-1]='/') then Check(copyBadName,@Target);
      Check(Service(cmStat,@Source),@Source);
      SrcTime := R.Modified;
      Hidden := R.Hidden;
      if (SrcTime<AfterTime) or (SrcTime>BeforeTime) or
         (R.Created<CAfter) or (R.Created>CBefore) then Continue;
      Code := Service(cmStat,@Target);
      if (Code<>0) and (Code<>copyMissing) then Check(Code,@Target);
      Exists := Code=0;
      if (Flag('x') and Exists) or (Flag('o') and not Exists) then Continue;
      if Exists and ((Flag('b') and (SrcTime=R.Modified)) or
         (Flag('A') and (SrcTime<=R.Modified)) or (Flag('B') and (SrcTime>=R.Modified))) then Continue;
      if Query and not AllHere then begin
        case Answer of
          'n','N': Continue;
          'i','I': Break;
          'q','Q': begin Last := -1; Exit end;
          'a': AllHere := True;
          'A': Query := False;
          #24: begin Query := False; Verbose := False end
        end
      end
      else if Verbose then begin Text(@Target); Text(#10) end;
      R.Flags := Base;
      if not Flag('H') and (Hidden or Api.HasFlag(Api.Context,'+','H')) then
        R.Flags := R.Flags or copyHidden;
      if Flag('d') and not Exists then MakePath;
      R.Owner := Owner;
      R.Target := @Target;
      Code := Service(cmTransfer,@Source);
      if Code<>0 then begin
        Save(Detail,@Source);
        Append(Detail,' -> ');
        Append(Detail,@Target);
        if not Flag('i') then Check(Code,@Detail);
        Inc(Failures);
        Service(cmDiagnostic,@Detail,Code)
      end
      else if R.Copied and Remove then Check(Service(cmUnlink,@Source),@Source)
    end
  end;

  {$I ../../runtime/exarmcopyroll.inc}

begin
  Last := Api.WordCount-1;
  if (Last<0) or Flag('h') then begin
    Text('cp.mx [-qvicmrdoxUbABylWC] [+H|-H] SOURCE ... [DEST]'#10+
         'cp.mx -R[v] FILE /dev/fd0[,/dev/fd1]   reverse arguments to restore, -z for raw data'#10+
         '[after=TIME] [before=TIME] [cafter=TIME] [cbefore=TIME] [owner=USER]'#10);
    Exit
  end;
  if Flag('R') or (Flag('z') and (IsDevice(Api.Words[0]) or IsDevice(Api.Words[Last]))) then begin
    MediaCopy(Flag('R'),Flag('v'));
    Exit
  end;
  if (Flag('o') and Flag('x')) or (Flag('H') and Api.HasFlag(Api.Context,'+','H')) then
    Api.Fail(Api.Context,'invalid flag combination',nil);
  Base := 0;
  if Flag('c') or Flag('m') or Flag('z') then Base := Base or copyInPlace;
  if Flag('v') then Base := Base or copyVerify;
  if not Flag('C') then Base := Base or copyCreated;
  if not Flag('W') then Base := Base or copyModified;
  if Flag('U') then Base := Base or copyRights;
  if Flag('o') then Base := Base or copyExisting;
  if Flag('x') then Base := Base or copyExclusive;
  Remove := Flag('r') or Flag('m');
  Owner := -1;
  if Api.ArgumentValue(Api.Context,'owner',Value,N) then begin
    if Flag('U') then Api.Fail(Api.Context,'invalid combination -U owner=',nil);
    Owner := Service(cmOwner,Value);
    if Owner<0 then Api.Fail(Api.Context,'unknown user ',Value)
  end;
  AfterTime := Limit('after',False);
  BeforeTime := Limit('before',True);
  CAfter := Limit('cafter',False);
  CBefore := Limit('cbefore',True);
  if (BeforeTime<AfterTime) or (CBefore<CAfter) then Api.Fail(Api.Context,'invalid time range',nil);
  Verbose := Service(cmInteractive)<>0;
  Query := Verbose and not Flag('q');
  if Flag('l') then Verbose := Query;
  Failures := 0;
  SelectTarget;
  I := 0;
  while I<=Last do begin
    Status := Service(cmStart,Api.Words[I],1);
    if Status<>0 then begin
      Save(Detail,Api.Words[I]);
      Append(Detail,' at ');
      Number(Detail,R.Mode);
      Check(Status,@Detail)
    end;
    repeat
      Status := Service(cmAdvance);
      if Status<>1 then Break;
      CopyDirectory;
      if Last<0 then Exit
    until False;
    Check(Status,Api.Words[I]);
    Inc(I)
  end;
  if Failures>0 then begin
    Text('copy: i/o errors total ');
    Api.WriteNumber(Api.Context,Failures);
    Text(#10)
  end
end;
end.
