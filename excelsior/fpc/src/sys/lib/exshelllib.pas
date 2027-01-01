unit ExShellLib;
{$mode objfpc}{$H+}{$B-}
interface

uses SysUtils, ExLoader, ExMxRuntime, ExStdIO, ExTskEnv;

type
  TEchoFlag = (efScript,efBreak,efTrap,efAwake,efHistory);
  TEchoFlags = set of TEchoFlag;

  { Native implementation of sys/lib/Shell.m. Each shell owns its command stack. }
  TExShellLib = class(TMxRuntime)
  private
    Depth,Cursor,Available: Integer;
    InputBuffer: array[0..4095] of Byte;
    CancelScripts: Boolean;
    LastError: string;
    EchoFlags: TEchoFlags;
    procedure ReportChild(const Info: TTaskInfo);
    procedure ExecuteLine(const Line: string; Background: Boolean; Overrides: TExEnvironment);
    {$ifndef EX_RPI_BARE}procedure ShowTasks(const Args: TStringArray);{$endif}
    {$ifndef EX_RPI_BARE}procedure ShowEnvironment(const Pattern: string);{$endif}
    function CommandFile(const Args: TStringArray; Implicit,Silent: Boolean): Boolean;
    function ScriptLine(var Line: string): Boolean;
  protected
    ShellResult: Integer;
    {$ifdef EX_RPI_BARE}
    function SessionService(Op,Value: LongInt; const Text: RawByteString): LongInt;
    {$endif}
    procedure ExecuteTokens(const Full: TStringArray; const Redirect: TRedirect;
                            Background: Boolean; Overrides: TExEnvironment);
    function ReadShellLine(out Line: RawByteString): Boolean;
    procedure ChangePrivilege(Enabled: Boolean); virtual; abstract;
    procedure DispatchLine(Line: RawByteString); virtual; abstract;
    procedure SystemCommand(const Cmd,CommandEcho: RawByteString);
    procedure SubmitFile(const Cmd: RawByteString; Silent: Boolean);
    procedure GetPrompt(out Text: RawByteString; out InsertMode,Bell: Boolean);
    procedure HoldBreak(Enabled: Boolean);
    procedure GetEcho(out Value: RawByteString);
  end;

{$ifdef EX_RPI_BARE}
procedure CheckShellName(const Name: string);
{$endif}
function SplitCommand(const Line: string; out Redirect: TRedirect): TStringArray;
function Prompt(T: TExTask): string;
procedure ReadPrompt(Env: TExEnvironment; out Text: RawByteString; out InsertMode,Bell: Boolean);

implementation
uses {$ifdef EX_RPI_BARE}ExCode, ExArmShellTools,{$endif} ExFileTypes, ExProgramImports, ExCommand, ExFiles, ExUsers, ExKernel, ExXD, ExDefErrors, ExFsWalk, ExKronos;

function SplitCommand(const Line: string; out Redirect: TRedirect): TStringArray;
var I,Used: Integer;
    Quote,C,Pending: Char;
    Active: Boolean;
    Token: string;

  procedure Finish;
  begin
    if not Active then Exit;
    if Pending <> #0 then
    begin
      if Used = 0 then raise ECommandError.Create('empty redirection path');
      if Pending = '<' then Redirect.Input := Copy(Token,1,Used)
      else Redirect.Output := Copy(Token,1,Used);
      Pending := #0;
    end
    else
    begin
      SetLength(Result,Length(Result)+1);
      Result[High(Result)] := Copy(Token,1,Used);
    end;
    Active := False;
    Used := 0;
  end;

begin
  Result := nil;
  Redirect := Default(TRedirect);
  Pending := #0;
  Quote := #0;
  Active := False;
  Used := 0;
  SetLength(Token,Length(Line));
  I := 0;
  while I < Length(Line) do
  begin
    Inc(I);
    C := Line[I];
    if (Quote = #0) and (C in [' ',#9,#13]) then
    begin
      Finish;
      Continue;
    end;
    if (Quote = #0) and (C in ['<','>']) then
    begin
      Finish;
      if Pending <> #0 then raise ECommandError.Create('missing redirection path');
      {$if defined(EX_HOSTED_APPS) or defined(EX_BARE_GUI)}
      { mshell.m expects a literal leading '<' on the script name. }
      if (C='<') and (Length(Result)=1) and
         ((Result[0]='mshell.pas') or (Result[0]='mshell.295.pas')
          {$ifdef EX_BARE_GUI}
          or (Result[0]='mshell.cod') or (Result[0]='mshell.295.cod')
          or (Result[0]='/bin/arm/mshell.cod') or (Result[0]='/bin/arm/mshell.295.cod')
          {$endif}) and
         (I<Length(Line)) and not (Line[I+1] in [' ',#9]) then begin
        Active:=True;
        Used:=1;
        Token[1]:='<';
        Continue
      end;
      {$endif}
      if ((C = '<') and (Redirect.Input <> '')) or
         ((C = '>') and (Redirect.Output <> '')) then
        raise ECommandError.Create('duplicate redirection');
      Pending := C;
      if (C = '>') and (I < Length(Line)) and (Line[I+1] = '>') then
      begin
        Inc(I);
        Redirect.Append := True;
      end;
      Continue;
    end;
    Active := True;
    if (Quote = #0) and (C in ['"',#39]) then
    begin
      Quote := C;
      Continue;
    end;
    if (Quote <> #0) and (C = Quote) then
    begin
      Quote := #0;
      Continue;
    end;
    if (C = '\') and (Quote <> #39) then
    begin
      if I = Length(Line) then raise ECommandError.Create('unfinished escape');
      Inc(I);
      C := Line[I];
    end;
    Inc(Used);
    Token[Used] := C;
  end;
  if Quote <> #0 then raise ECommandError.Create('unclosed quote');
  Finish;
  if Pending <> #0 then raise ECommandError.Create('missing redirection path');
  if (Length(Result) = 0) and ((Redirect.Input <> '') or (Redirect.Output <> '')) then
    raise ECommandError.Create('missing command');
end;

function ExpandPrompt(Env: TExEnvironment; const S: string): string;
var UserName,Dir,Leaf: string;
    I: Integer;
  function Suffix(const Name: UnicodeString): UnicodeString;
  begin
    if Length(Name)<=31 then Exit(Name);
    Result := Copy(Name,Length(Name)-30,31);
  end;
begin
  Env.Get('USER',UserName);
  Env.Get('CD',Dir);
  Result := '';
  I := 1;
  while I <= Length(S) do
  begin
    if (S[I] = '%') and (I < Length(S)) then
    begin
      Inc(I);
      case S[I] of
        '?': Result := Result + UserName;
        'p': Result := Result + Dir;
        '/': begin
          if Dir='/' then Leaf := Dir else Leaf := ExtractFileName(Dir);
          { scan_dir uses the last 31 characters of the directory name. }
          Result += UTF8Encode(Suffix(UTF8Decode(Leaf)));
        end;
        't': Result := Result + FormatDateTime('hh:nn',Now);
        'T': Result := Result + FormatDateTime('hh:nn.ss',Now);
        '%': Result := Result + '%';
      else Result := Result + '%' + S[I];
      end;
    end
    else Result := Result + S[I];
    Inc(I);
  end;
end;

function Prompt(T: TExTask): string;
var S,UserName: string;
begin
  if T.Env.Get('PROMPT',S) then Exit(ExpandPrompt(T.Env,S));
  { Keep an interactive prompt for the host shell without a profile. }
  T.Env.Get('USER',UserName);
  Result := UserName+' '+T.Files.Cwd+' ! ';
end;

procedure ReadPrompt(Env: TExEnvironment; out Text: RawByteString; out InsertMode,Bell: Boolean);
var Value: string;
begin
  if Env.Get('PROMPT',Value) then Text := ExpandPrompt(Env,Value) else Text := '';
  InsertMode := not Env.Get('INSERT',Value) or (Value <> '0');
  Bell := not Env.Get('BELL',Value) or (Value <> '0');
end;

procedure TExShellLib.GetPrompt(out Text: RawByteString; out InsertMode,Bell: Boolean);
begin
  ReadPrompt(Task.Env,Text,InsertMode,Bell);
end;

procedure TExShellLib.HoldBreak(Enabled: Boolean);
begin
  Task.HoldBreak(Enabled);
end;

function PackEcho(const S: string): TEchoFlags;
var C: Char;
begin
  Result := [];
  for C in S do
    case UpCase(C) of
      #0: Exit;
      '0': Result := [];
      '1': Result := [efScript..efHistory];
      '@': Include(Result,efScript);
      'B': Include(Result,efBreak);
      'T': Include(Result,efTrap);
      'I': Include(Result,efAwake);
      'H': Include(Result,efHistory);
    end;
end;

procedure TExShellLib.ReportChild(const Info: TTaskInfo);
var Message: string;
begin
  if Info.Id=0 then Exit;
  if not Info.Completed then begin
    if (efAwake in EchoFlags) and not Task.Background then Task.IO.WriteLn('#AWAKE '+IntToStr(Info.Id));
    Exit;
  end;
  if Info.Cause=K_break then begin
    ShellResult := K_break;
    if efBreak in EchoFlags then begin
      Task.IO.WriteLn('#BREAK');
      if Info.CommandBreak then CancelScripts := True;
    end;
  end else if Info.Halted then begin
    ShellResult := Info.ExitCode;
    if efBreak in EchoFlags then Task.IO.WriteLn(Format('#TASK %d:  HALT(%s)',[Info.Id,IntToHex(Info.ExitCode,2)]));
  end else if Info.Failure<>'' then begin
    ShellResult := Info.Cause;
    if efTrap in EchoFlags then Task.IO.WriteLn(Format('#TASK %d:  TRAP(%s)',[Info.Id,IntToHex(Info.Cause,2)]));
  end else Exit;
  Message := Task.History(Info.Id);
  Task.Env.Put('HISTORY',Message);
  if efHistory in EchoFlags then Task.IO.WriteLn(Message);
end;

procedure TExShellLib.GetEcho(out Value: RawByteString);
var S: string;
begin
  Task.Env.Get('ECHO',S);
  Value := S;
end;

function Substitute(const Line: string; const Args: TStringArray): string;
var I,N: Integer;
begin
  Result := '';
  I := 1;
  while I <= Length(Line) do
  begin
    if (Line[I] = '$') and (I < Length(Line)) and (Line[I+1] in ['1'..'9']) then
    begin
      Inc(I);
      N := Ord(Line[I])-48;
      if N <= High(Args) then Result := Result + Args[N];
    end
    else
    begin
      if (Line[I] = '\') and (I < Length(Line)) and (Line[I+1] in ['\','$']) then Inc(I);
      Result := Result + Line[I];
    end;
    Inc(I);
  end;
end;

{ Shell.substitute expands each command just before execution. Values are
  copied once and never scanned again for separators or more dollar signs. }
function NextCommand(const S: string; var P: Integer; Env: TExEnvironment;
                     out Background: Boolean): string;
var Start,Best: Integer;
    Quote,C: Char;
    Names: TStringArray;
    Entry,Name,Value: string;
begin
  Result := '';
  Background := False;
  Quote := #0;
  Start := P;
  Names := nil;
  while P <= Length(S) do
  begin
    C := S[P];
    if (C = '\') and (Quote <> #39) and (P < Length(S)) then
    begin
      Inc(P,2);
      Continue;
    end;
    if C in [#39,'"'] then
    begin
      if Quote = C then Quote := #0 else if Quote = #0 then Quote := C;
    end;
    if (Quote = #0) and (C in [';','&']) and (P > 1) and (S[P-1] = ' ') and
       ((P = Length(S)) or (S[P+1] in [' ',#13])) then
    begin
      Background := C = '&';
      Break;
    end;
    if C <> '$' then
    begin
      Inc(P);
      Continue;
    end;
    Result += Copy(S,Start,P-Start);
    Inc(P);
    if (P <= Length(S)) and (S[P] = '$') then
    begin
      Result += '$';
      Inc(P);
    end
    else
    begin
      if Names = nil then Names := Env.Entries;
      Best := 0;
      for Entry in Names do
      begin
        Name := Copy(Entry,1,Pos('=',Entry)-1);
        if (Length(Name) > Best) and (Copy(S,P,Length(Name)) = Name) then
        begin
          Best := Length(Name);
          Value := Copy(Entry,Best+2,Length(Entry));
        end;
      end;
      if Best = 0 then Result += '$' else Result += Value;
      Inc(P,Best);
    end;
    Start := P;
  end;
  Result := Trim(Result+Copy(S,Start,P-Start));
  Inc(P);
end;

{ Session commands and temporary environment prefixes share the same
  restrictions. Package code may parse a name but cannot relax this check. }
procedure CheckShellName(const Name: string);
begin
  if (Name = '') or (Pos('=',Name) <> 0) or (Pos(' ',Name) <> 0) or (Pos(#0,Name) <> 0) then
    raise ECommandError.Create('invalid variable name');
  case Name of
    'NAME','ARGS','CD','USER','TASK','FATHER','STDIN','STDOUT':
      raise ECommandError.Create('reserved variable: ' + Name);
  end;
end;

procedure ChangeEnvironment(Env: TExEnvironment; const Cmd: string; const Args: TStringArray);
var Name,Value: string;
    P: Integer;
    PrivateEntry: Boolean;
begin
  if Length(Args) <> 1 then raise ECommandError.Create('usage: set NAME=VALUE or unset NAME');
  Name := Args[0];
  if Cmd = 'set' then
  begin
    P := Pos('=',Name);
    if P < 2 then raise ECommandError.Create('usage: set NAME=VALUE');
    Value := Copy(Name,P+1,Length(Name));
    SetLength(Name,P-1);
  end;
  PrivateEntry := Copy(Name,1,1) = '.';
  if PrivateEntry then Delete(Name,1,1);
  CheckShellName(Name);
  if Cmd = 'set' then Env.Put(Name,Value,PrivateEntry) else Env.Remove(Name);
end;

{$ifdef EX_RPI_BARE}
function TExShellLib.SessionService(Op,Value: LongInt; const Text: RawByteString): LongInt;
begin
  Result := 0;
  case Op of
    shPrivilege: ChangePrivilege(Value<>0);
    shEndSession: Stop(0);
  else raise ECommandError.Create('user fault: unknown session service') end;
end;
{$else}
procedure TExShellLib.ShowEnvironment(const Pattern: string);
const Keys = 'USER HOME NAME SHELL TASK FATHER BASE SON STK CEMETRY ALIAS CD BIN SYM ETC REF TTY KEY PROMPT INSERT ECHO BELL';
var Entries: TStringArray;
    I: Integer;
    Name: string;

  procedure Show(const Key: string);
  var Value,Prefix: string;
      J: Integer;
  begin
    if not Task.Env.Get(Key,Value) then
      case Key of
        'STK': Value := '4';
        'CEMETRY','INSERT','BELL': Value := '1';
        'ECHO': Value := '0';
      else Exit;
      end;
    if Task.Env.IsPrivate(Key) then Prefix := '.' else Prefix := ' ';
    Value := Copy(Value,1,59);
    for J := 1 to Length(Value) do if Value[J] < ' ' then Value[J] := '?';
    Task.IO.WriteLn(Prefix+Copy(Key+StringOfChar(' ',16),1,16)+'  "'+Value+'"');
  end;

begin
  if Pattern = '' then
  begin
    Entries := string(Keys).Split([' ']);
    for Name in Entries do Show(Name);
  end
  else
  begin
    Entries := Task.Env.Entries;
    for I := High(Entries) downto 0 do
    begin
      Name := Copy(Entries[I],1,Pos('=',Entries[I])-1);
      if Matches(Pattern,Name) then Show(Name);
    end;
  end;
end;

{$endif}

procedure TExShellLib.SystemCommand(const Cmd,CommandEcho: RawByteString);
var P,Fin,K: Integer;
    Line,Entry: string;
    Background: Boolean;
    Overrides: TExEnvironment;
    Prefix: TStringArray;
    Redirect: TRedirect;
    SavedEcho: TEchoFlags;
begin
  SavedEcho := EchoFlags;
  EchoFlags := PackEcho(CommandEcho);
  ShellResult := 0;
  Overrides := nil;
  P := 1;
  try
    try
      while P <= Length(Cmd) do
      begin
        Line := NextCommand(Cmd,P,Task.Env,Background);
        if Line = '' then Continue;
        if Line[1] = '{' then
        begin
          Fin := Pos('}',Line);
          if Fin = 0 then raise ECommandError.Create('bracket "}" missed');
          FreeAndNil(Overrides);
          Overrides := TExEnvironment.Create;
          Prefix := SplitCommand(Copy(Line,2,Fin-2),Redirect);
          if (Redirect.Input <> '') or (Redirect.Output <> '') then
            raise ECommandError.Create('invalid environment prefix');
          K := 0;
          while (K < Length(Prefix)) and (Pos('=',Prefix[K]) > 1) do
          begin
            Entry := Prefix[K];
            Inc(K);
            ChangeEnvironment(Overrides,'set',TStringArray.Create(Entry));
          end;
          if K < Length(Prefix) then Overrides.Put('ALIAS',string.Join(' ',Copy(Prefix,K,Length(Prefix))));
          Line := TrimLeft(Copy(Line,Fin+1,Length(Line)));
          if Line = '' then raise ECommandError.Create('empty name');
        end;
        ExecuteLine(Line,Background,Overrides);
        if CancelScripts and (Depth > 0) then Break;
      end;
    except
      on E: ECommandError do
      begin
        if ShellResult=0 then ShellResult := 1;
        LastError := E.Message;
        raise;
      end;
    end;
  finally
    EchoFlags := SavedEcho;
    Overrides.Free;
  end;
end;

{$ifndef EX_RPI_BARE}
procedure TExShellLib.ShowTasks(const Args: TStringArray);
var Users,Memory,Terminal,All: Boolean;
    List: TTaskList;
    Entry: TTaskInfo;
    Arg,Line,U,G: string;
    I,N: Integer;
    Found: Boolean;

  procedure Show(const T: TTaskInfo);
  begin
    Line := Format('%d %s %s',[T.Id,T.Name,T.State]);
    if Users then
    begin
      U := IntToStr(UserId(T.User));
      G := IntToStr(GroupId(T.User));
      try
        U := Accounts.UserName(UserId(T.User));
        G := Accounts.GroupName(GroupId(T.User));
      except
        on ECommandError do ; { images without PASS.WD use numeric codes }
      end;
      Line += ' user='+U+' group='+G;
      if SuperUser(T.User) then Line += ' +';
    end;
    if Memory then Line += Format(' stack=%d code=%d files=%d',[T.StackBytes,T.CodeBytes,T.OpenFiles]);
    if Terminal then
    begin
      if T.Tty then Line += ' tty=terminal' else Line += ' tty=-';
    end;
    if Users or Memory or Terminal then
    begin
      Line += Format(' parent=%d elapsed=%dms',[T.Parent,T.Elapsed]);
      if T.Info <> '' then Line += ' info='+T.Info;
    end;
    Task.IO.WriteLn(Line);
  end;

begin
  Users := False; Memory := False; Terminal := False; All := False;
  I := 0;
  while (I < Length(Args)) and (Copy(Args[I],1,1) = '-') do
  begin
    Arg := Args[I];
    case Arg of
      '-usr': Users := True;
      '-mem': Memory := True;
      '-tty': Terminal := True;
      '-l': begin Users := True; Memory := True; Terminal := True end;
      '-all': All := True;
    else raise ECommandError.Create('unknown ps option: '+Arg);
    end;
    Inc(I);
  end;
  List := Task.Tasks;
  if I = Length(Args) then
    for Entry in List do
    begin
      if All or (UserId(Entry.User) = UserId(Task.Files.User)) then Show(Entry);
    end
  else while I < Length(Args) do
  begin
    N := StrToIntDef(Args[I],-1);
    Found := False;
    for Entry in List do
      if Entry.Id = N then begin Show(Entry); Found := True end;
    if not Found then raise ECommandError.Create('unknown task: '+Args[I]);
    Inc(I);
  end;
end;
{$endif}

procedure TExShellLib.ExecuteLine(const Line: string; Background: Boolean; Overrides: TExEnvironment);
var Full: TStringArray;
    Redirect: TRedirect;
begin
  Full := SplitCommand(Line,Redirect);
  ExecuteTokens(Full,Redirect,Background,Overrides);
end;

procedure TExShellLib.ExecuteTokens(const Full: TStringArray; const Redirect: TRedirect;
                                    Background: Boolean; Overrides: TExEnvironment);
var Args: TStringArray;
    {$ifndef EX_RPI_BARE}
    N: Integer;
    S: string;
    {$endif}
    Cmd: string;
    Info: TTaskInfo;
    T: TExTask;
begin
  T := Task;
  Args := Copy(Full);
  if Length(Args) = 0 then Exit;
  Cmd := Args[0];
  Delete(Args,0,1);
  { Child tasks own their redirected descriptors. Commands handled in
    this shell have no child context and must not discard a redirect. }
  if (Redirect.Input<>'') or (Redirect.Output<>'') then begin
    if ((Length(Args)=0) and (Pos('=',Cmd)>1)) or
       ((Cmd='cd') and (Length(Args)>0)) then
      raise ECommandError.Create('unsupported shell redirection');
    case Cmd of
      'exit','set','unset','su','us','load','mount','unmount','version',
      'delay','wait','stop','kill','ps','his','mem':
        raise ECommandError.Create('unsupported shell redirection');
    end;
    if (Redirect.Input<>'') and (ExtractFileExt(Cmd)<>'.cod') and
       {$ifdef EX_BARE_GUI}(Cmd<>'lrk.pas') and{$endif}
       ((Cmd<>'cat') or (Length(Args)<>0)) then
      raise ECommandError.Create('usage: cat < FILE');
  end;
  if (Length(Args) = 0) and (Pos('=',Cmd) > 1) then
  begin
    if Copy(Cmd,1,3) = 'CD=' then
    begin
      SetLength(Args,1);
      Args[0] := Copy(Cmd,4,Length(Cmd));
      Cmd := 'cd';
    end
    else
    begin
      {$ifdef EX_RPI_BARE}
      Args := TStringArray.Create(Cmd);
      Cmd := 'set';
      {$else}
      ChangeEnvironment(T.Env,'set',TStringArray.Create(Cmd));
      Exit;
      {$endif}
    end;
  end;
  {$ifdef EX_RPI_BARE}
  { cd without a path prints the directory via the existing CLI image.
    A directory change must instead run in the current session. }
  if (Cmd='cd') and (Length(Args)<>0) then
    TCodeGraph.RunShellArm(T,'chdir',Args,Overrides,LastError,nil)
  else if (Cmd='exit') or (Cmd='su') or (Cmd='us') or
          (Cmd='set') or (Cmd='unset') then
    TCodeGraph.RunShellArm(T,Cmd,Args,Overrides,LastError,@SessionService)
  {$else}
  if Cmd = 'exit' then
  begin
    if Length(Args) <> 0 then raise ECommandError.Create('exit: unexpected argument');
    Stop(0);
  end;
  if (Cmd = 'cd') and (Length(Args) <> 0) then
  begin
    if Length(Args) <> 1 then raise ECommandError.Create('usage: cd [DIR]');
    Check(T.Files.ChDir(Args[0]),Args[0]);
    T.Env.Put('CD',T.Files.Cwd);
  end
  else if (Cmd = 'set') and ((Length(Args) = 0) or
          ((Length(Args) = 1) and (Pos('=',Args[0]) = 0))) then
  begin
    if Length(Args) = 0 then ShowEnvironment('') else ShowEnvironment(Args[0]);
  end
  else if (Cmd = 'set') or (Cmd = 'unset') then ChangeEnvironment(T.Env,Cmd,Args)
  else if (Cmd = 'su') or (Cmd = 'us') then
  begin
    if Length(Args) <> 0 then raise ECommandError.Create(Cmd+': unexpected argument');
    ChangePrivilege(Cmd = 'su');
  end
  {$endif}
  {$ifdef EX_RPI_BARE}
  { Run in the session so commands see its jobs and module cache and
    never replace SON with an auxiliary child. }
  else if (Cmd='load') or (Cmd='mount') or (Cmd='unmount') or (Cmd='version') or
          (Cmd='delay') or (Cmd='wait') or (Cmd='stop') or (Cmd='kill') or
          (Cmd='ps') or (Cmd='his') or (Cmd='mem') then
    TCodeGraph.RunShellArm(T,Cmd,Args,Overrides,LastError,nil)
  {$else}
  else if Cmd = 'load' then LoadCommand(T,Args,Overrides)
  else if Cmd = 'mount' then
  begin
    if (Length(Args) = 3) and ((Args[0] = '-ro') or (Args[0] = '-rw')) then
      Args := TStringArray.Create(Args[1],Args[2],Args[0]);
    if (Length(Args) = 2) then Args := TStringArray.Create(Args[0],Args[1],'-ro');
    if (Length(Args) <> 3) or ((Args[2] <> '-ro') and (Args[2] <> '-rw')) then
      raise ECommandError.Create('usage: mount DIR DEVICE [-ro|-rw]');
    Check(T.Files.Mount(Args[0],Args[1],Args[2]='-ro',S),Args[0]);
    T.IO.WriteLn('#"'+Args[1]+'" ['+S+'] mounted at "'+Args[0]+'"');
  end
  else if Cmd = 'unmount' then
  begin
    if Length(Args) <> 1 then raise ECommandError.Create('usage: unmount DIR');
    Check(T.Files.Unmount(Args[0]),Args[0]);
  end
  else if Cmd = 'version' then T.IO.WriteLn('Excelsior iV  v1.310  (c) 1990 KRONOS')
  else if Cmd = 'delay' then
  begin
    N := 1;
    if Length(Args) > 0 then N := StrToIntDef(Args[0],-1);
    if (Length(Args) > 1) or (N < 0) or (N > High(Integer) div (1000 div TickMilliseconds)) then
      raise ECommandError.Create('usage: delay [SECONDS]');
    T.Kernel.Delay(N*(1000 div TickMilliseconds));
  end
  else if (Cmd = 'wait') or (Cmd = 'stop') or (Cmd = 'kill') then
  begin
    if Length(Args) = 0 then
    begin
      if Cmd <> 'wait' then raise ECommandError.Create('usage: '+Cmd+' TASK ...');
      T.WaitJob;
    end;
    for S in Args do
    begin
      N := StrToIntDef(S,0);
      if N <= 0 then raise ECommandError.Create('invalid task: '+S);
      if Cmd = 'wait' then T.WaitJob(N) else T.StopJob(N,Cmd = 'kill');
    end;
  end
  else if Cmd = 'ps' then
  begin
    if Length(Args) = 0 then
    begin
      T.IO.WriteLn(IntToStr(T.Id)+' shell running');
      for S in T.JobList do T.IO.WriteLn(S);
    end
    else ShowTasks(Args);
  end
  else if Cmd = 'his' then
  begin
    if Length(Args) > 1 then raise ECommandError.Create('usage: his [TASK]');
    if Length(Args) = 1 then T.IO.WriteLn(T.History(StrToIntDef(Args[0],-1)))
    else if LastError <> '' then T.IO.WriteLn(LastError);
  end
  else if Cmd = 'mem' then
  begin
    T.IO.WriteLn('Free Pascal heap (bytes)');
    with GetFPCHeapStatus do
      T.IO.WriteLn(Format('total %d  free %d  busy %d',[CurrHeapSize,CurrHeapFree,CurrHeapUsed]));
  end
  {$endif}
  else if (Cmd = 'shell') or (Cmd = 'login') then raise ECommandError.Create('unknown command: ' + Cmd)
  else
  begin
    if (Redirect.Input = '') and (Redirect.Output = '') and CommandFile(Full,True,False) then Exit;
    Info := Default(TTaskInfo);
    try
      T.RunChild(Cmd,Args,Redirect,Overrides,Background,@Info);
    finally
      ReportChild(Info);
    end;
  end;
end;

{ Command files and the batch monitor share read-ahead, including answers
  already received in the same pipe read as the command. }
function TExShellLib.ReadShellLine(out Line: RawByteString): Boolean;
var First,Count,Old: Integer;
begin
  Line := '';
  repeat
    if Cursor = Available then
    begin
      Cursor := 0;
      Available := Task.IO.Read(InputBuffer);
      if Available = 0 then Exit(Line <> '');
    end;
    First := Cursor;
    while (Cursor < Available) and (InputBuffer[Cursor] <> 10) do Inc(Cursor);
    Count := Cursor-First;
    if Count > 0 then
    begin
      Old := Length(Line);
      SetLength(Line,Old+Count);
      Move(InputBuffer[First],Line[Old+1],Count);
    end;
  until Cursor < Available;
  Inc(Cursor);
  Result := True;
end;

function TExShellLib.ScriptLine(var Line: string): Boolean;
var Value: string;
    C: Char;
    Echo: Boolean;
    Answer: RawByteString;
begin
  Result := True;
  Task.Env.Get('ECHO',Value);
  Echo := efScript in PackEcho(Value);
  if Line[1] = '?' then
  begin
    Delete(Line,1,1);
    Task.IO.Error(Line+' ? ');
    repeat
      if not ReadShellLine(Answer) then raise ECommandError.Create('EOF at command file query');
      if Answer = '' then C := #0 else C := UpCase(Answer[1]);
    until C in ['Y','N',#21];
    if C = #21 then
    begin
      CancelScripts := True;
      Task.IO.Error('^U'+#10);
    end;
    Exit(C = 'Y');
  end;
  if Line[1] = '^' then Delete(Line,1,1)
  else
  begin
    if Echo then Task.IO.WriteLn(Line);
    Result := Line[1] <> '%';
  end;
end;

procedure TExShellLib.SubmitFile(const Cmd: RawByteString; Silent: Boolean);
var Args: TStringArray;
    Redirect: TRedirect;
begin
  if Silent then Args := TStringArray.Create(Cmd)
  else
  begin
    Args := SplitCommand(Cmd,Redirect);
    if (Redirect.Input <> '') or (Redirect.Output <> '') then
      raise ECommandError.Create('invalid command file arguments');
  end;
  if (Length(Args) = 0) or (Args[0] = '') then raise ECommandError.Create('missing command file');
  CommandFile(Args,False,Silent);
end;

function TExShellLib.CommandFile(const Args: TStringArray; Implicit,Silent: Boolean): Boolean;
var H: TExHandle;
    Bits,Code: Cardinal;
    Data: TBytes;
    I,N,First: Integer;
    Name,Path,Paths,Dir,Line: string;
    ExplicitExt: Boolean;
begin
  Result := False;
  Name := Args[0];
  ExplicitExt := ExtractFileExt(Name) = '.@';
  if Implicit and not ExplicitExt then
  begin
    if ExtractFileExt(Name) <> '' then Exit;
    Name += '.@';
  end;
  if (Copy(Name,1,1) = '/') or not Task.Env.Get('ETC',Paths) then Paths := '.';
  Code := K_no_entry;
  for Dir in Paths.Split([' '],TStringSplitOptions.ExcludeEmpty) do
  begin
    if Dir = '.' then Path := Name else Path := XDDirectoryPrefix(Dir)+Name;
    Code := Task.Files.Open(Path,H);
    if (Code <> K_no_entry) and (Code <> K_sec_vio) then Break;
  end;
  if (Code = K_no_entry) and (Silent or (Implicit and not ExplicitExt)) then Exit;
  Check(Code,Name);
  try
    if Depth >= 16 then raise ECommandError.Create('command file nesting limit');
    Check(Task.Files.Protection(H,Bits),Name);
    if not CanExecute(Task.Files.User,Bits) then Check(K_sec_vio,Name);
    Check(Task.Files.Size(H,N),Name);
    SetLength(Data,N);
    Check(Task.Files.Read(H,0,Data,0,N),Name);
  finally
    Task.Files.Close(H);
  end;
  Result := True;
  Inc(Depth);
  try
    First := 0;
    for I := 0 to N do
      if (I = N) or (Data[I] in [0,10,13,30]) then
      begin
        Line := Trim(DecodeKOI8(Data,First,I-First));
        First := I+1;
        if Line = '' then Continue;
        ExCheckpoint;
        Line := Substitute(Line,Args);
        if (Line <> '') and ScriptLine(Line) then DispatchLine(Line);
        if CancelScripts then Break;
      end;
  finally
    Dec(Depth);
    if Depth = 0 then CancelScripts := False;
  end;
end;

end.
