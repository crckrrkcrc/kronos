unit MvMx;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy, ExArmMove;

type
  TPath = array[0..8191] of AnsiChar;
const
  ErrIsDir = $A0;
  ErrUnsuitable = $8E;

function LengthOf(S: PAnsiChar): Integer;
begin
  Result := 0;
  while S[Result]<>#0 do Inc(Result)
end;

function Equal(A,B: PAnsiChar): Boolean;
begin
  while (A^<>#0) and (A^=B^) do begin Inc(A); Inc(B) end;
  Result := A^=B^
end;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var
  R: TCopyRequest;
  Home,Pattern,Directory,Source,Target,Name,NewName,Message: TPath;
  Old,Prompt,Terminal,Existing,Exclusive,Hidden,Visible,Dirs,Sys,
    ConstantHome,All,Skip: Boolean;
  FirstWrite,LastWrite,FirstCreate,LastCreate,Last,I,N: Integer;
  Command: PAnsiChar;

  function CopyOp(Op: Integer; Value: Integer=0): Integer;
  begin
    Result := Api.CopyOp(Api.Context,Op,Value,@R)
  end;

  procedure Text(S: PAnsiChar);
  begin
    Api.Write(Api.Context,S,-1)
  end;

  {$I confirmkey.inc}

  procedure Stop(Code: Integer);
  begin
    CopyOp(cmStop,Code)
  end;

  procedure Append(var Dest: TPath; S: PAnsiChar);
  var J: Integer;
  begin
    J := LengthOf(Dest);
    while S^<>#0 do begin
      if J>=High(Dest) then begin Text('too long arg'#10); Stop(copyTooLarge) end;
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

  procedure Join(var Dest: TPath; Folder,Base: PAnsiChar);
  var J: Integer;
  begin
    Dest[0] := #0;
    if not Equal(Folder,'.') then begin
      Append(Dest,Folder);
      J := LengthOf(Dest);
      if (J>0) and (Dest[J-1]<>'/') then Append(Dest,'/')
    end;
    Append(Dest,Base)
  end;

  procedure Error(Code: Integer; Operation,Path: PAnsiChar);
  begin
    Message[0] := #0;
    if Operation<>nil then begin Append(Message,Operation); Append(Message,'(') end;
    Append(Message,'"'); Append(Message,Path); Append(Message,'"');
    if Operation<>nil then Append(Message,')');
    Append(Message,' ');
    R.Source := Message;
    CopyOp(cmDiagnostic,Code)
  end;

  procedure Check(Code: Integer; Operation,Path: PAnsiChar);
  begin
    if Code=0 then Exit;
    Error(Code,Operation,Path);
    Stop(Code)
  end;

  function Stat(Path: PAnsiChar): Integer;
  begin
    R.Source := Path;
    Result := CopyOp(cmStat)
  end;

  procedure CheckDir(Path: PAnsiChar);
  begin
    Check(Stat(Path),'open',Path);
    if not R.Directory then Check(copyNotDir,nil,Path)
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
    if Result<0 then begin Text('illegal time specification'#10); Stop(copyBadParam) end
  end;

  function ConstantPath(S: PAnsiChar): Boolean;
  var J: Integer;
  begin
    J := 0;
    while S[J]<>#0 do begin
      if (S[J]='$') and ((J=0) or (S[J-1]<>'\')) then begin
        { The translated BITSET membership test reports a range error
          for a non-indexable bit before testing the digit set. }
        if (S[J+1]<>#0) and not (S[J+1] in ['@','.']) and
           ((S[J+1]<'0') or (S[J+1]>'O')) then
          Api.Fail(Api.Context,'Bit number outside 0..31',nil);
        if not (S[J+1] in ['0'..'9','@','.']) then begin
          Text('illegal use of $ sign'#10);
          Stop(copyBadParam)
        end;
        Exit(False)
      end;
      Inc(J)
    end;
    Result := True
  end;

  procedure SetHome(Path: PAnsiChar);
  var J,K: Integer;
      Fixed: Boolean;
  begin
    R.Source := Path;
    CopyOp(cmEncode);
    if LengthOf(R.Target)>=252 then begin Text('too long arg'#10); Stop(copyTooLarge) end;
    Save(Home,Path);
    J := LengthOf(Home);
    if (J>0) and (Home[J-1]='/') then Append(Home,'$.');
    J := LengthOf(Home);
    while (J>0) and (Home[J-1]<>'/') do Dec(J);
    Save(Pattern,@Home[J]);
    K := J;
    while (K>1) and (Home[K-1]='/') do Dec(K);
    Home[K] := #0;
    if K=0 then Save(Home,'.');
    ConstantHome := ConstantPath(Home);
    Fixed := ConstantPath(Pattern);
    if ConstantHome then begin
      CheckDir(Home);
      if Fixed and (Stat(Path)=0) and R.Directory then begin
        Save(Home,Path);
        Pattern[0] := #0
      end
    end
  end;

  function Accept: Boolean;
  var C,Upper,Width: Integer;
      Answer: AnsiChar;
  begin
    if All or not Prompt then begin
      if Terminal then begin Text(Target); Text(#10) end;
      Exit(True)
    end;
    Text(Target);
    Width := LengthOf(NewName);
    if Width<16 then Width := 16-Width else Width := 32-Width;
    while Width>0 do begin Text(' '); Dec(Width) end;
    Text('?');
    CopyOp(cmFlush);
    repeat
      C := ConfirmationKey;
      Upper := C;
      if (Upper>=97) and (Upper<=122) then Dec(Upper,32);
      if (C=24) or (AnsiChar(Upper) in ['Y','N','Q','A','I']) then Break;
      Text(#7);
      CopyOp(cmFlush)
    until False;
    if C=24 then begin
      Text('^X'#10);
      Prompt := False;
      Terminal := False;
      Exit(True)
    end;
    Answer := AnsiChar(C);
    Api.Write(Api.Context,@Answer,1);
    Text(#10);
    if Upper=Ord('Q') then Stop(0);
    if Upper=Ord('I') then Skip := True;
    if C=Ord('A') then Prompt := False;
    if C=Ord('a') then All := True;
    Result := (Upper=Ord('Y')) or (Upper=Ord('A'))
  end;

  procedure Relink(IsDir,Hide: Boolean);
  var Code: Integer;
  begin
    R.Source := Target;
    Api.MoveOp(Api.Context,mmInfo,0,@R);
    R.Source := Source;
    R.Target := Target;
    if IsDir then
      Check(Api.MoveOp(Api.Context,mmRename,Ord(Hide),@R),'move_dir',Name)
    else if Old then begin
      { major/#/mv.m links first. On a collision the source still exists. }
      Check(Api.MoveOp(Api.Context,mmLink,Ord(Hide),@R),'unlink',Name);
      Check(CopyOp(cmUnlink),'link',NewName)
    end else begin
      { major/mv.m explicitly restores a failed link. The XD rename
        primitive leaves both paths intact on failure. Continue the walk. }
      Code := Api.MoveOp(Api.Context,mmRename,Ord(Hide),@R);
      if Code<>0 then Error(Code,'link',NewName)
    end
  end;

  procedure Entry;
  var Mode,Code,Modified,Created: Integer;
      IsDir,Hide,Opened: Boolean;
  begin
    Mode := R.Mode;
    if (Mode and 4<>0) or (Sys<>(Mode and 8<>0)) or Equal(R.Name,'..') then Exit;
    { Keep the current entry across substitutions, which reuse the SVC
      result area. Paths are never truncated before linking or unlinking. }
    Save(Source,R.Source);
    Save(Name,R.Name);
    if Pattern[0]=#0 then Save(NewName,Name)
    else begin
      R.Source := Pattern;
      CopyOp(cmSubstitute);
      Save(NewName,R.Target);
      if NewName[0]=#0 then Check(copyBadName,nil,Pattern)
    end;
    if (NewName[0]='/') or Equal(NewName,'.') or Equal(NewName,'..') then
      Check(copyBadName,nil,NewName);
    Join(Target,Directory,NewName);
    Check(Stat(Source),'open',Name);
    if R.Special then Check(ErrUnsuitable,nil,Name);
    IsDir := R.Directory;
    Hide := not Visible and (Hidden or R.Hidden);
    if IsDir then begin
      if not Dirs then Exit;
      Hide := R.Hidden
    end;
    Modified := R.Modified;
    Created := R.Created;
    Opened := False;
    if Existing or Exclusive then begin
      CheckDir(Directory);
      Opened := True;
      Code := Stat(Target);
      if (Code<>0) and (Code<>copyMissing) then Check(Code,'open',NewName);
      if (Code=0) and R.Directory then Check(ErrIsDir,nil,NewName);
      if (Exclusive and (Code=0)) or (Existing and (Code<>0)) then Exit
    end;
    if (Modified<FirstWrite) or (Modified>LastWrite) or
       (Created<FirstCreate) or (Created>LastCreate) then Exit;
    if not Accept then Exit;
    if not Opened then CheckDir(Directory);
    Relink(IsDir,Hide)
  end;

  procedure Walk(Path: PAnsiChar);
  var Code,J: Integer;
  begin
    R.Source := Path;
    Code := CopyOp(cmStart);
    if Code=copyBadParam then begin
      Text(#13'"'); Text(Path); Text('"'#10);
      for J:=0 to R.Mode do Text(' ');
      Text('^  (defErrors 132)'#10);
      Stop(Code)
    end;
    Check(Code,nil,Path);
    repeat
      Code := CopyOp(cmAdvance);
      if Code=0 then Exit;
      if Code<>1 then Check(Code,nil,Path);
      All := not Prompt;
      Skip := False;
      R.Source := Home;
      CopyOp(cmSubstitute,1);
      Save(Directory,R.Target);
      if Directory[0]=#0 then Check(copyBadName,nil,Home);
      while not Skip and (CopyOp(cmNext)=1) do Entry
    until False
  end;

begin
  if Api.WordCount=0 then begin
    Text('   "mv"   files move utility program    (c) KRONOS'#10'usage:'#10+
         '    mv [-qoxdy] [+H|-H] { source_tree } dest_tree [times]'#10+
         '    mv [-qoxdy] [+H|-H]   source_tree [times]'#10'times:'#10);
    Text('    [after=time] [before=time] [cafter=time] [cbefore=time]'#10+
         '    time = [dd/mm/yy,][hh:mm[.s]]'#10'         | [yy#dd#mm,][hh:mm[.s]]'#10);
    Text('query:'#10'       (y|n|q|a|A|i|^X) = (Yes|No|Quit|all|All|skIp|IPR)'#10#10+
         '                                         Ned, Jan 17 90'#10);
    Exit
  end;
  Existing := Api.HasFlag(Api.Context,'-','o');
  Exclusive := Api.HasFlag(Api.Context,'-','x');
  Hidden := Api.HasFlag(Api.Context,'+','H');
  Visible := Api.HasFlag(Api.Context,'-','H');
  Dirs := Api.HasFlag(Api.Context,'-','d');
  Sys := Api.HasFlag(Api.Context,'-','y');
  if Existing and Exclusive then begin
    Text('invalid flag''s combination -o -x'#10); Stop(copyBadParam)
  end;
  if Visible and Hidden then begin
    Text('invalid flag''s combination +H -H'#10); Stop(copyBadParam)
  end;
  FirstWrite := Limit('after',False);
  LastWrite := Limit('before',True);
  FirstCreate := Limit('cafter',False);
  LastCreate := Limit('cbefore',True);
  if (LastWrite<FirstWrite) or (LastCreate<FirstCreate) then begin
    Text('invalid time range'); Stop(copyBadParam)
  end;
  Old := Api.GetEnv(Api.Context,'NAME',Command,N) and (N=9) and Equal(Command,'oldmv.pas');
  Terminal := CopyOp(cmInteractive)<>0;
  Prompt := Terminal and not Api.HasFlag(Api.Context,'-','q');
  Last := Api.WordCount-1;
  if Last=0 then SetHome('.')
  else begin SetHome(Api.Words[Last]); Dec(Last) end;
  for I:=0 to Last do Walk(Api.Words[I])
end;
end.
