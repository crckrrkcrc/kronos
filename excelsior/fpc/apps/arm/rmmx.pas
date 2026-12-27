unit RmMx;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const
  BadArgument = copyBadParam;
  EmptyDirectorySize = 64; { Two 32-byte XD entries, . and .. }
var
  Dirs,Devices,Tree,CheckTime: Boolean;
  I: Integer;

  {$I linkwalk.inc}

  function Accept: Boolean;
  var AnswerKey: AnsiChar;
  begin
    if Prompt and not All then begin
      AnswerKey := Query(Source,Name);
      case AnswerKey of
        'A': begin
          Text('All files at All directories; are you realy sure?');
          Prompt := Answer(True) in ['n','N'];
          if Prompt then Exit(False)
        end;
        #24: begin
          Text('remove stopped; available only with -q flag'#10);
          Stop(0)
        end;
        'y','Y','a': ;
        else Exit(False)
      end;
      Exit(True)
    end;
    if Verbose then begin Text(Source); Text(#10) end;
    Result := True
  end;

  procedure Remove;
  var Mode,Code: Integer;
  begin
    Mode := R.Mode;
    if Same(R.Name,'..') or (not Tree and (Dirs<>(Mode and 1<>0))) or
       (SystemFiles<>(Mode and 8<>0)) or (Devices<>(Mode and 4<>0)) then Exit;
    { Never remove a truncated prefix of the path returned by cmNext. }
    Save(Name,R.Name);
    Save(Source,R.Source);
    CheckName(Name);
    if Dirs or CheckTime then begin
      if Stat(Source)<>0 then Exit;
      if Dirs and (not R.Directory or (R.Size<>EmptyDirectorySize)) then Exit;
      if not InRange then Exit
    end;
    if CopyOp(cmIpr)<>0 then begin Prompt := False; Verbose := False end;
    if not Accept then Exit;
    R.Source := Source;
    Code := CopyOp(cmUnlink);
    if Code<>0 then Error(Code,nil,Name)
  end;

  procedure Walk(Path: PAnsiChar);
  var Code: Integer;
  begin
    Start(Path,True);
    repeat
      Code := CopyOp(cmAdvance);
      if Code=0 then Exit;
      if Code<>1 then begin Error(Code,nil,Path); Exit end;
      All := False;
      Skip := False;
      while not Skip and (CopyOp(cmNext)=1) do Remove
    until False
  end;

begin
  if (Api.WordCount=0) or Api.HasFlag(Api.Context,'-','h') then begin
    Text('  "rm"  remove files tree utility program (c) KRONOS'#10+
         'usage:'#10+
         '   rm [-qTdyzl] {file_tree} [times]'#10+
         'times:'#10+TimesHelp+
         '                                    Leopold, Dec 18 89'#10);
    Exit
  end;
  Dirs := Api.HasFlag(Api.Context,'-','d');
  Prompt := not Api.HasFlag(Api.Context,'-','q');
  Verbose := not Api.HasFlag(Api.Context,'-','l');
  SystemFiles := Api.HasFlag(Api.Context,'-','y');
  Devices := Api.HasFlag(Api.Context,'-','z');
  Tree := Api.HasFlag(Api.Context,'-','T');
  Times;
  CheckTime := (FirstWrite<>0) or (FirstCreate<>0) or
               (LastWrite<>High(Integer)) or (LastCreate<>High(Integer));
  { Redirection does not grant consent. Independent jobs require -q. }
  if CopyOp(cmIpr)<>0 then begin
    if Prompt then begin
      Text(#10'rm: -q key can not be ommited in independent run mode'#10);
      Exit
    end;
    Verbose := False
  end;
  for I:=0 to Api.WordCount-1 do Walk(Api.Words[I])
end;
end.
