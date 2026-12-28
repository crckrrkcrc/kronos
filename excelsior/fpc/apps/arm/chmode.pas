unit Chmode;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy, ExArmAdmin, ExArmLs, ExArmMove;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const InvalidMode = copyBadParam;
var Path,Spec,UserName: PAnsiChar;
    NewOwner,Mask,I,Size: Integer;
    Directories,Query,Verbose,Tree,All,Skip,SetMode,ChangeMode: Boolean;

  {$I adminio.inc}
  {$I protection.inc}
  {$I confirmkey.inc}

  procedure Usage;
  begin
    Text('  "chmode"  change file protection utility program  (c) KRONOS'#10+
         'run'#10+
         '   chmode  tree ["pro="pro0 | {pro1}] [-dqvT] [ "owner="user ]'#10#10+
         RightsHelp+
         'query:'#10+
         '       (y|n|q|a|A|i|^X) = (Yes|No|Quit|all|All|skIp|IPR)'#10#10+
         '                                         Leg, 28-Mar-90'#10)
  end;

  procedure FileError(Code: Integer; Operation,Name: PAnsiChar; Position: Integer=-1);
  begin
    BeginMessage('');
    if Operation<>nil then begin Add(Operation); Add('(') end;
    Quoted(Name);
    if Operation<>nil then Add(')')
    else if (Code=copyBadParam) and (Position>=0) then begin
      Add(#10);
      while Position>=0 do begin Add(' '); Dec(Position) end;
      Add('^')
    end;
    Add(' ');
    Report(Code,Operation<>nil)
  end;

  function Accept: Boolean;
  var N,Width,Key: Integer;
      C: AnsiChar;
  begin
    if not Query or All then Exit(True);
    Text(R.Source);
    N := 0;
    while R.Name[N]<>#0 do Inc(N);
    if N<16 then Width := 16 else Width := 32;
    while N<Width do begin Text(' '); Inc(N) end;
    Text('?');
    repeat
      CopyOp(cmFlush);
      Key := ConfirmationKey;
      C := AnsiChar(Key);
      if C in ['y','Y','n','N','q','Q','a','A','i','I',#24] then Break;
      Text(#7)
    until False;
    if C=#24 then Text('^X'#10) else Api.Write(Api.Context,@C,1);
    case C of
      'q','Q': Stop(0);
      'i','I': begin Skip := True; Text(#10); Exit(False) end;
      'n','N': begin Text(#10); Exit(False) end;
      'a': All := True;
      'A': Query := False;
      #24: begin Query := False; Verbose := False end
    end;
    Text(#13#27'[0K');
    Result := True
  end;

  procedure ShowName(Operation,Id: Integer);
  var Name: PAnsiChar;
      N: Integer;
  begin
    Name := PAnsiChar(Api.ListMx(Api.Context,Operation,Id,nil));
    if Name=nil then begin
      Text(' ');
      if Id<100 then Text('0');
      if Id<10 then Text('0');
      Api.WriteNumber(Api.Context,Id);
      Text(' ')
    end else begin
      Text(Name);
      N := 0;
      while Name[N]<>#0 do Inc(N);
      while N<5 do begin Text(' '); Inc(N) end
    end
  end;

  procedure Show(Mode,Owner: Integer);
  var J: Integer;
      Printed: array[0..10] of AnsiChar;
      FullPath: array[0..8191] of AnsiChar;
  begin
    { Account names reuse the user-space directory walk scratch area. }
    J := 0;
    while R.Source[J]<>#0 do begin
      if J=High(FullPath) then Api.Fail(Api.Context,'path too long',nil);
      FullPath[J] := R.Source[J];
      Inc(J)
    end;
    FullPath[J] := #0;
    for J:=0 to 10 do begin
      if (Mode and Rights[J]<>0)=(J<2) then Printed[J] := Pattern[J+1]
      else Printed[J] := '-'
    end;
    Text('|'); Api.Write(Api.Context,@Printed,Length(Printed)); Text('|  ');
    ShowName(lmUser,(Owner shr 8) and $7F); Text(' ');
    ShowName(lmGroup,Owner and $7F); Text('  ');
    Text(FullPath); Text(#10)
  end;

  procedure Change;
  var Code,Mode,Owner: Integer;
  begin
    Request.Path := R.Source;
    Code := Service(amStat);
    if Code<>0 then FileError(Code,'open',R.Name);
    if not ChangeMode then Mode := Request.Mode
    else if SetMode then Mode := Mask
    else Mode := (Request.Mode or IncludeBits) and not ExcludeBits;
    if NewOwner>=0 then Owner := NewOwner else Owner := Request.Owner;
    if (Mode=Request.Mode) and (Owner=Request.Owner) then Exit;
    if CopyOp(cmIpr)<>0 then begin Query := False; Verbose := False end;
    if not Accept then Exit;
    Api.MoveOp(Api.Context,mmInfo,0,@R);
    if Mode<>Request.Mode then begin
      Code := Service(amAccess,Mode);
      if Code<>0 then FileError(Code,'change_mode',R.Name)
    end;
    if Owner<>Request.Owner then begin
      Code := Service(amOwner,Owner);
      if Code<>0 then FileError(Code,'change_owner',R.Name)
    end;
    if Verbose then Show(Request.Mode,Request.Owner)
  end;

  procedure Walk;
  var Code: Integer;
  begin
    if Same(Path,'/') then begin
      if Directories then begin R.Source := Path; R.Name := Path; Change end;
      Exit
    end;
    R.Source := Path;
    Code := CopyOp(cmStart);
    if Code<>0 then begin FileError(Code,nil,Path,R.Mode); Stop(Code) end;
    repeat
      Code := CopyOp(cmAdvance);
      if Code<>1 then Break;
      All := False; Skip := False;
      while not Skip and (CopyOp(cmNext)=1) do
        if (R.Mode and 4=0) and not Same(R.Name,'..') and
           (Tree or (Directories=(R.Mode and 1<>0))) then Change
    until False;
    if Code<>0 then FileError(Code,nil,Path,R.Mode)
  end;

begin
  if (Api.WordCount=0) or Api.HasFlag(Api.Context,'-','h') then begin Usage; Exit end;
  Path := Api.Words[0];
  IncludeBits := 0; ExcludeBits := 0;
  SetMode := Api.ArgumentValue(Api.Context,'pro',Spec,Size);
  ChangeMode := SetMode;
  if SetMode then Mask := AbsoluteMode(Spec)
  else for I:=1 to Api.WordCount-1 do
    if RelativeMode(Api.Words[I],False) then ChangeMode := True;
  NewOwner := -1;
  if Api.ArgumentValue(Api.Context,'owner',UserName,Size) then begin
    R.Source := UserName;
    NewOwner := CopyOp(cmOwner);
    if NewOwner<0 then begin
      Text('No such user: "'); Text(UserName); Text('"'#10); Stop(copyMissing)
    end
  end;
  Directories := Api.HasFlag(Api.Context,'-','d');
  Query := not Api.HasFlag(Api.Context,'-','q');
  Verbose := not Api.HasFlag(Api.Context,'-','v');
  Tree := Api.HasFlag(Api.Context,'-','T');
  if CopyOp(cmIpr)<>0 then begin
    if Query then begin
      Text(#10'rm: -q key can not be ommited in independent run mode'#10);
      Stop(copyBadParam)
    end;
    Verbose := False
  end;
  if ChangeMode or (NewOwner<>-1) then Walk else Usage
end;
end.
