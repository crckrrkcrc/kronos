unit Ln;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy, ExArmMove;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const
  BadArgument = 1;
  IsDirectory = $A0;
  Unsuitable = $8E;

  {$I linkwalk.inc}

var
  Home,Pattern,Directory,NewName,Target: TPath;
  Existing,Exclusive,Hidden,Visible,FixedHome: Boolean;
  I,Last: Integer;

  procedure Check(Code: Integer; Operation,Path: PAnsiChar);
  begin
    if Code=0 then Exit;
    Error(Code,Operation,Path);
    Stop(0)
  end;

  procedure CheckDirectory(Path: PAnsiChar);
  begin
    Check(Stat(Path),'open',Path);
    if not R.Directory then Check(copyNotDir,nil,Path)
  end;

  function ConstantPath(S: PAnsiChar): Boolean;
  var J: Integer;
      C: AnsiChar;
  begin
    J := 0;
    while S[J]<>#0 do begin
      if (S[J]='$') and ((J=0) or (S[J-1]<>'\')) then begin
        C := S[J+1];
        if not (C in ['@','.','0'..'9']) then begin
          { The translated BITSET membership test first checks its bit index. }
          if (C<'0') or (C>'O') then Api.Fail(Api.Context,'Bit number outside 0..31',nil);
          Text('illegal use of $ sign'#10);
          Stop(BadArgument)
        end;
        Exit(False)
      end;
      Inc(J)
    end;
    Result := True
  end;

  procedure SetHome(Path: PAnsiChar);
  var J,K: Integer;
      FixedName: Boolean;
  begin
    if EncodedLength(Path)>=252 then begin Text('too long arg'#10); Stop(BadArgument) end;
    Save(Home,Path);
    J := LengthOf(Home);
    if (J>0) and (Home[J-1]='/') then Append(Home,'$.');
    J := LengthOf(Home);
    while (J>0) and (Home[J-1]<>'/') do Dec(J);
    Save(Pattern,@Home[J]);
    CheckName(Pattern);
    K := J;
    if (K>1) and (Home[K-2]<>'/') then Dec(K);
    Home[K] := #0;
    if K=0 then Save(Home,'.');
    FixedHome := ConstantPath(Home);
    FixedName := ConstantPath(Pattern);
    if FixedHome then begin
      CheckDirectory(Home);
      if FixedName and (Stat(Path)=0) and R.Directory then begin
        Save(Home,Path);
        Pattern[0] := #0
      end
    end
  end;

  procedure Destination;
  begin
    R.Source := Home;
    CopyOp(cmSubstitute);
    Save(Directory,R.Target);
    if Directory[0]=#0 then Check(copyBadName,nil,Home)
  end;

  procedure MakeTarget(Parent: PAnsiChar);
  begin
    Target[0] := #0;
    if not Same(Parent,'.') then begin
      Append(Target,Parent);
      if not Same(Parent,'/') then Append(Target,'/')
    end;
    Append(Target,NewName)
  end;

  function Accept: Boolean;
  var C: AnsiChar;
  begin
    if CopyOp(cmIpr)<>0 then begin Prompt := False; Verbose := False end;
    if Prompt and not All and Verbose then begin
      C := Query(Target,NewName);
      if C='A' then Prompt := False;
      if C=#24 then begin Prompt := False; Verbose := False end;
      if not (C in ['y','Y','a','A',#24]) then Exit(False)
    end;
    if Verbose and (All or not Prompt) then begin Text(Target); Text(#10) end;
    Result := True
  end;

  procedure LinkEntry;
  var Mode,Code,Modified,Created: Integer;
      Hide: Boolean;
  begin
    Mode := R.Mode;
    if (Mode and 4<>0) or (SystemFiles<>(Mode and 8<>0)) or Same(R.Name,'..') then Exit;
    Save(Source,R.Source);
    Save(Name,R.Name);
    CheckName(Name);
    Hide := not Visible and (Hidden or (Mode and 2<>0));
    if Pattern[0]=#0 then Save(NewName,Name)
    else begin
      R.Source := Pattern;
      CopyOp(cmSubstitute);
      Save(NewName,R.Target);
      CheckName(NewName);
      if NewName[0]=#0 then Check(copyBadName,nil,Pattern)
    end;
    Check(Stat(Source),'open',Name);
    if R.Special then Check(Unsuitable,nil,Name);
    if R.Directory then Exit;
    Modified := R.Modified;
    Created := R.Created;
    Destination;
    MakeTarget(Directory);
    if Existing or Exclusive then begin
      CheckDirectory(Directory);
      Code := Stat(Target);
      if (Code<>0) and (Code<>copyMissing) then Check(Code,'open',NewName);
      if (Code=0) and R.Directory then Check(IsDirectory,nil,NewName);
      if (Exclusive and (Code=0)) or (Existing and (Code<>0)) then Exit
    end;
    R.Modified := Modified;
    R.Created := Created;
    if not InRange or not Accept then Exit;
    R.Source := Target;
    Api.MoveOp(Api.Context,mmInfo,0,@R);
    if not (Existing or Exclusive) then CheckDirectory(Directory);
    { BIO.flink accepts one directory entry, never another path. }
    for Code:=0 to LengthOf(NewName)-1 do
      if NewName[Code]='/' then Check(copyBadName,'link',Name);
    if Same(NewName,'.') or Same(NewName,'..') then Check(copyBadName,'link',Name);
    R.Source := Source;
    R.Target := Target;
    Check(Api.MoveOp(Api.Context,mmLink,Ord(Hide),@R),'link',Name)
  end;

  procedure Walk(Path: PAnsiChar);
  var Code: Integer;
  begin
    Start(Path,False);
    repeat
      Code := CopyOp(cmAdvance);
      if Code=0 then Exit;
      if Code<>1 then Check(Code,nil,Path);
      All := not Prompt;
      Skip := False;
      while not Skip and (CopyOp(cmNext)=1) do LinkEntry
    until False
  end;

begin
  if Api.WordCount=0 then begin
    Text('   "ln"   files link utility program    (c) KRONOS'#10+
         'usage:'#10+
         '    ln [-qoxy] [+H|-H] { source_tree } dest_tree [times]'#10+
         '    ln [-qoxy] [+H|-H]   source_tree [times]'#10+
         'times:'#10+TimesHelp+
         '                                         Ned, Jan 17 90'#10);
    Exit
  end;
  Existing := Api.HasFlag(Api.Context,'-','o');
  Exclusive := Api.HasFlag(Api.Context,'-','x');
  Hidden := Api.HasFlag(Api.Context,'+','H');
  Visible := Api.HasFlag(Api.Context,'-','H');
  SystemFiles := Api.HasFlag(Api.Context,'-','y');
  if Existing and Exclusive then begin
    Text('invalid flag''s combination -o -x'#10); Stop(BadArgument)
  end;
  if Visible and Hidden then begin
    Text('invalid flag''s combination +H -H'#10); Stop(BadArgument)
  end;
  Times;
  Verbose := (CopyOp(cmInteractive)<>0) and (CopyOp(cmIpr)=0);
  Prompt := Verbose and not Api.HasFlag(Api.Context,'-','q');
  Last := Api.WordCount-1;
  if Last=0 then SetHome('.')
  else begin SetHome(Api.Words[Last]); Dec(Last) end;
  for I:=0 to Last do Walk(Api.Words[I])
end;
end.
