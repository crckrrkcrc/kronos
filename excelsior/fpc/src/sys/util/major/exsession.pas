unit ExSession;
{$mode objfpc}{$H+}{$B-}
interface
uses ExLoader;

procedure Shell(T: TExTask);
procedure MxShell(T: TExTask);
procedure Login(T: TExTask);
procedure RegisterLoginPrograms(L: TExLoader);

implementation
uses {$ifdef EX_RPI_BARE}ExCode, ExArmShell, ExArmShellTools, ExTskEnv,{$endif}
     SysUtils, ExTerminal, ExKernel, ExKronos, ExCommand, ExPrograms, ExUsers, ExFiles,
     ExStdIO, ExMxRuntime, ExShellLib, ExDefErrors, ExXD;

type
  TScreen = record
    m_lines,m_columns: Integer;
  end;
  TEditor = record
    m_ins,m_bel: Boolean;
    m_last: AnsiChar;
  end;
  TLoginInfo = record
    m_usr,m_gro: Integer;
    m_name,m_pass,Command: RawByteString;
    m_done,m_priv: Boolean;
  end;
  TSession = class(TExShellLib)
  private
    AccountCount: Integer;
    Bump,EchoMode: RawByteString;
    Screen: TScreen;
    Editor: TEditor;
    Interactive,Failed: Boolean;
    {$ifdef EX_RPI_BARE}
    HomeRequested: Boolean;
    LoginUser: TLoginInfo;
    LoginState,Attempts: Integer;
    {$endif}
    procedure PrintText(const Fmt: RawByteString; const Args: array of const);
    procedure NewLine;
    procedure DelayMs(N: Integer);
    function ReadField(var S: RawByteString; IsName: Boolean; var Len: Integer): Boolean;
    procedure FindUser(var U: TLoginInfo);
    procedure GetUser(var U: TLoginInfo);
    procedure GetShell(const U: TLoginInfo; var S: RawByteString);
    procedure PutEnv(const Key,Value: RawByteString; Exported: Boolean);
    procedure GetEnv(const Key: RawByteString; var Value: RawByteString);
    function ArgString(const Key: RawByteString; var Value: RawByteString): Boolean;
    procedure EditLine(const Text: RawByteString; var Cmd: RawByteString;
                       Row,Col,Width: Integer; var State: TEditor; Sep: AnsiChar);
    {$ifdef EX_RPI_BARE}
    function HomeService(Op,Value: LongInt; const Text: RawByteString): LongInt;
    function LoginService(Op,Value: LongInt; const Text: RawByteString): LongInt;
    function MonitorService(Op,Value: LongInt; const Text: RawByteString): LongInt;
    {$else}
    {$ifdef ultibo}
    function ReadTerminalLine(out Line: RawByteString): Boolean;
    {$endif}
    procedure HostMonitor;
    {$endif}
    procedure StartShell(Original: Boolean);
    procedure RunLoginShell(Code: Integer; Command: RawByteString);
    procedure LoginLoop;
    {$I session_api.inc}
  protected
    procedure ChangePrivilege(Enabled: Boolean); override;
    procedure DispatchLine(Line: RawByteString); override;
  end;

function CharAt(const S: RawByteString; Index: Integer): AnsiChar;
begin
  if (Index < 0) or (Index >= Length(S)) then Exit(#0);
  Result := S[Index+1];
end;

procedure Wipe(var S: RawByteString);
begin
  if Length(S) > 0 then FillChar(S[1],Length(S),0);
  S := '';
end;

procedure SkipChar(const S: RawByteString; var I: Integer; Ch: AnsiChar);
begin
  while (I < Length(S)) and (S[I+1] = Ch) do Inc(I);
end;

procedure SubText(var Dest: RawByteString; const S: RawByteString; I,N: Integer);
begin
  Dest := Copy(S,I+1,N);
end;

procedure FormatText(var Dest: RawByteString; const Fmt: RawByteString; const Args: array of const);
begin
  Dest := Render(MxChars(Fmt),Args);
end;

function MemoryReady: Boolean;
begin
  { Managed strings report allocation failure by exception. }
  Result := True;
end;

procedure ResetInput;
begin
  { Unix line discipline is reset once per login, before the first prompt. }
end;

{$I session_impl.inc}

procedure TSession.PrintText(const Fmt: RawByteString; const Args: array of const);
var S: string;
begin
  { The first usage format in shell.m has an unbound version placeholder. }
  if (Length(Args) = 0) and (Copy(Fmt,1,2) = '%s') then
    S := Render(MxChars(Fmt),[RawByteString(ShellVersion)])
  else S := Render(MxChars(Fmt),Args);
  if AccountCount > 0 then Task.IO.Error(S) else Task.IO.Write(S);
end;

procedure TSession.NewLine;
begin
  Task.IO.Error(#10);
end;

procedure TSession.DelayMs(N: Integer);
begin
  NewLine;
  Task.Kernel.Delay((N+TickMilliseconds-1) div TickMilliseconds);
end;

function TSession.ReadField(var S: RawByteString; IsName: Boolean; var Len: Integer): Boolean;
var Buf: array[0..0] of Byte;
    Code: Cardinal;
    Ticks: Integer;
begin
  Wipe(S);
  SetLength(S,8);
  Len := 0;
  repeat
    Code := Task.IO.Input.Read(Buf,1);
    if Code = K_not_ready then
    begin
      if IsName and (Len = 0) then Ticks := 0 else Ticks := 4000 div TickMilliseconds;
      if Task.Kernel.WaitIODel(StdInputHandle,ioReadable,Ticks) = WaitTimeout then Exit(True);
      Continue;
    end;
    if Code = K_no_data then Stop(0);
    Check(Code,'login input');
    case Buf[0] of
      4: Stop(0);
      3,27: Exit(True);
      10,13: Break;
      8,127: if (Len > 0) and IsName then
        begin
          Dec(Len);
          Task.IO.Error(#8' '#8);
        end;
      33..126:
        begin
          if Len < Length(S) then S[Len+1] := Chr(Buf[0]);
          Inc(Len);
          if IsName then Task.IO.Error(Chr(Buf[0]));
        end;
    end;
  until False;
  if Len > 7 then Exit(True);
  SetLength(S,Len);
  Result := False;
end;

procedure TSession.FindUser(var U: TLoginInfo);
var Code: TUserCode;
begin
  U.m_done := Accounts.TryFind(U.m_name,Code);
  if U.m_done then UnpackUser(Code,U.m_usr,U.m_gro,U.m_priv);
end;

procedure TSession.GetUser(var U: TLoginInfo);
begin
  U.m_done := Accounts.LoginFields(Task.Files,U.m_usr,U.m_pass,U.Command);
end;

procedure TSession.GetShell(const U: TLoginInfo; var S: RawByteString);
begin
  S := U.Command;
end;

procedure TSession.PutEnv(const Key,Value: RawByteString; Exported: Boolean);
begin
  Task.Env.Put(Key,Value);
end;

procedure TSession.GetEnv(const Key: RawByteString; var Value: RawByteString);
var S: string;
begin
  EnvDone := Task.Env.Get(Key,S);
  Value := S;
end;

function TSession.ArgString(const Key: RawByteString; var Value: RawByteString): Boolean;
var S: string;
begin
  Result := Task.Args.Value(Key,S);
  Value := S;
end;

{$ifdef EX_RPI_BARE}
function TSession.HomeService(Op,Value: LongInt; const Text: RawByteString): LongInt;
begin
  Result := 0;
  case Op of
    shHomeText: PrintText('%s',[Text]);
    shUseHome: HomeRequested := True;
  else raise ECommandError.Create('user fault: unknown home service') end;
end;
{$endif}

procedure TSession.DispatchLine(Line: RawByteString);
var Echo: string;
    {$ifdef EX_RPI_BARE}
    I,J: TExInteger;
    Args: TStringArray;
    {$endif}
begin
  if Pos(#0,Line) <> 0 then raise ECommandError.Create('invalid command');
  Task.Env.Get('ECHO',Echo);
  {$ifdef EX_RPI_BARE}
  { Like session.m, recognise these two words before expansion and use
    only the first space-delimited parameter, even in a command file. }
  I := 0;
  local_skip(Line,I);
  if CharAt(Line,I)=#0 then Exit;
  J := I;
  local_skipn(Line,J);
  if local_comp('bye',Line,I,J-1) then
    TCodeGraph.RunShellArm(Task,'bye',nil,nil,'',@SessionService)
  else if local_comp('home',Line,I,J-1) then begin
    I := J;
    local_skip(Line,I);
    J := I;
    local_skipn(Line,J);
    if J>I then Args := TStringArray.Create(Copy(Line,I+1,J-I));
    HomeRequested := False;
    TCodeGraph.RunShellArm(Task,'home',Args,nil,'',@HomeService);
    { Release the image before profile.@ can submit another home command.
      Use only the original argument, never a path supplied by the package. }
    if HomeRequested then local_home(Args[0])
  end
  else SystemCommand(Line,Echo);
  {$else}
  local_execute(Line,Echo);
  {$endif}
end;

procedure TSession.EditLine(const Text: RawByteString; var Cmd: RawByteString;
                            Row,Col,Width: Integer; var State: TEditor; Sep: AnsiChar);
var Buf: array[0..0] of Byte;
    N: Integer;
    Template: string;
begin
  { The interactive host supplies a fallback only for a missing profile.
    An explicitly empty PROMPT still suppresses the prompt. }
  if (Text='') and not Task.Env.Get('PROMPT',Template) then Task.IO.Error(Prompt(Task))
  else Task.IO.Error(Text);
  State.m_last := #10;
  SetLength(Cmd,255);
  N := 0;
  repeat
    if Task.IO.Read(Buf) = 0 then begin State.m_last := Sep; Break end;
    if Buf[0] = 10 then Break;
    if N < Length(Cmd) then Cmd[N+1] := AnsiChar(Buf[0]);
    Inc(N);
  until False;
  if N > Length(Cmd) then raise ECommandError.Create('command exceeds 255 bytes');
  SetLength(Cmd,N);
  if Cmd = Sep then State.m_last := Sep;
  if Pos(#0,Cmd) <> 0 then raise ECommandError.Create('invalid command');
end;

{$ifdef EX_RPI_BARE}
function TSession.MonitorService(Op,Value: LongInt; const Text: RawByteString): LongInt;
var Buf: array[0..0] of Byte;
    Line: RawByteString;
begin
  Result := 0;
  case Op of
    shInteractive: Exit(Ord(Interactive));
    shPrompt: Task.IO.Error(Prompt(Task));
    shKey:
      begin
        { Read exactly one byte. A child may want the next one, e.g. a password. }
        if Task.IO.Read(Buf)=0 then Exit(-1);
        {$ifndef EX_RPI_UART}
        if Buf[0]=27 then DiscardKeySuffix;
        {$endif}
        Exit(Buf[0]);
      end;
    shEcho: Task.IO.Error(Text);
    shBatch,shDispatch:
      begin
        if Op=shBatch then
        begin
          { Command files must see the same read-ahead as their caller. }
          if Interactive or not ReadShellLine(Line) then Exit(0);
        end
        else Line := Text;
        try
          DispatchLine(Line);
        except
          on E: ECommandError do
          begin
            Task.IO.Error('exshell: ' + E.Message + #10);
            Failed := True;
          end;
        end;
        Result := 1;
      end;
  else raise ECommandError.Create('user fault: unknown shell service') end;
end;
{$else}
{$ifdef ultibo}
{ The Raspberry Pi terminal has no line discipline. Read only the current command so the
  next program can handle its own input, including a password. }
function TSession.ReadTerminalLine(out Line: RawByteString): Boolean;
var Buf: array[0..0] of Byte;
    Echo: UTF8String;
    Overflow: Boolean;

  procedure EraseLast;
  var First: SizeInt;
  begin
    First := Length(Line);
    if First = 0 then Exit;
    while (First > 1) and ((Ord(Line[First]) and $C0) = $80) do Dec(First);
    if (First < Length(Line)) and (Ord(Line[First]) < $C0) then First := Length(Line);
    SetLength(Line,First-1);
    Task.IO.Error(#8' '#8);
  end;

begin
  Line := '';
  Overflow := False;
  SetLength(Echo,1);
  while Task.IO.Read(Buf) <> 0 do
    case Buf[0] of
      10,13:
        begin
          NewLine;
          if not Overflow then Exit(True);
          Task.IO.Error('exshell: command exceeds 4096 bytes'#10);
          Task.IO.Error(Prompt(Task));
          Line := '';
          Overflow := False;
        end;
      8,127: if not Overflow then EraseLast;
      {$ifndef EX_RPI_UART}
      { Special keys are decoded by applications, not echoed as shell text. }
      27: DiscardKeySuffix;
      {$endif}
      21:
        begin
          while Line <> '' do EraseLast;
          Overflow := False;
        end;
      9,32..126,128..255:
        begin
          if Length(Line) >= 4096 then
          begin
            Overflow := True;
            Continue;
          end;
          if Buf[0]=9 then Buf[0] := 32;
          Echo[1] := AnsiChar(Buf[0]);
          Task.IO.Error(Echo);
          Line := Line + AnsiChar(Buf[0]);
        end;
    end;
  Result := not Overflow and (Line <> '');
end;
{$endif}

procedure TSession.HostMonitor;
var Line: RawByteString;
begin
  repeat
    if Interactive then Task.IO.Error(Prompt(Task));
    {$ifdef ultibo}
    if Interactive then
    begin
      if not ReadTerminalLine(Line) then Break;
    end
    else
    {$endif}
      if not ReadShellLine(Line) then Break;
    try
      DispatchLine(Line);
    except
      on E: ECommandError do
      begin
        Task.IO.Error('exshell: ' + E.Message + #10);
        Failed := True;
      end;
    end;
  until False;
  if Interactive then NewLine;
end;
{$endif}

procedure TSession.StartShell(Original: Boolean);
var UserName: string;
    Dir: RawByteString;
    HasHome: Boolean;
begin
  Interactive := (Task.IO.Input <> nil) and Task.IO.Input.IsTty;
  try
    UserName := Accounts.UserName(UserId(Task.Files.User));
  except
    on ECommandError do UserName := IntToStr(UserId(Task.Files.User));
  end;
  Task.Env.Put('USER',UserName);
  Task.Env.Put('INFO',UserName);
  HoldBreak(Interactive);
  try
    try
      if Task.Args.Flag('-','h') then begin local_usage; Exit end;
      if Task.Args.Flag('-','#') then begin Task.IO.WriteLn(ShellVersion); Exit end;
      if ArgString('root',Dir) then begin local_home(Dir); Exit end;
      HasHome := ArgString('home',Dir);
      if HasHome then
      begin
        try
          local_home(Dir);
        except
          on E: ECommandError do
          begin
            Task.IO.Error('exshell: ' + E.Message + #10);
            Failed := True;
          end;
        end;
      end
      else if Length(Task.Args.Words) <> 0 then
      begin
        if Copy(Task.Args.Words[0],1,1) = '<' then local_submit
        else local_usage;
        Exit;
      end;
      {$ifdef EX_RPI_BARE}
      TCodeGraph.RunShellArm(Task,'shell',nil,nil,'',@MonitorService);
      {$else}
      if Original and Interactive then
      begin
        Screen.m_lines := 24;
        Screen.m_columns := 80;
        repeat
          try
            if HasHome then local_monitor(#255)
            else local_monitor(#27);
            Break;
          except
            on E: ECommandError do Task.IO.Error('exshell: ' + E.Message + #10);
          end;
        until False;
      end
      else HostMonitor;
      {$endif}
    except
      on EMxStop do ;
    end;
  finally
    HoldBreak(False);
    try
      Task.StopIndependent;
      Task.WaitJob;
    except
      on E: ECommandError do
      begin
        Task.IO.Error('exshell: '+E.Message+#10);
        Failed := True;
      end;
    end;
    if Failed and not Interactive then ExitCode := 1;
  end;
end;

procedure TSession.ChangePrivilege(Enabled: Boolean);
var Old: TTerminalState;
    Password: RawByteString;
    Len: Integer;
    Code: TUserCode;
    UserName: string;
begin
  if Enabled and not SuperUser(Task.Files.User) then
  begin
    Task.Env.Get('USER',UserName);
    if not Accounts.TryFind(UserName,Code) or (UserId(Code) <> UserId(Task.Files.User)) or
       not SuperUser(Code) then
    begin
      if not Interactive then raise ECommandError.Create('su requires a terminal');
      BeginKeyInput(Old);
      try
        Task.IO.Error('password: ');
        if ReadField(Password,False,Len) or not CheckRootPassword(Password) then
          raise ECommandError.Create('illegal password');
      finally
        Wipe(Password);
        EndKeyInput(Old,True);
        NewLine;
      end;
    end;
  end;
  Task.Files.SetPrivilege(Enabled);
end;

procedure TSession.RunLoginShell(Code: Integer; Command: RawByteString);
var P,Stack: Integer;
    Tokens: TStringArray;
    R: TRedirect;
begin
  NewLine;
  try
    if Copy(Command,1,1) = '+' then
    begin
      Code := PackUser(UserId(Code),GroupId(Code),True);
      Delete(Command,1,1);
    end;
    if Copy(Command,1,1) = '[' then
    begin
      P := Pos(']',Command);
      if (P < 3) or not TryStrToInt(Copy(Command,2,P-2),Stack) or (Stack <= 0) then
        raise ECommandError.Create('illegal shell syntax');
      Delete(Command,1,P);
    end;
    Tokens := SplitCommand(Command,R);
    if (Length(Tokens) = 0) or (Tokens[0] <> 'shell') or
       (R.Input <> '') or (R.Output <> '') then
      raise ECommandError.Create('unsupported login shell');
    Delete(Tokens,0,1);
    Task.RunSession(Code,Tokens);
  except
    on E: ECommandError do Task.IO.Error('login: ' + E.Message + #10);
  end;
end;

{$ifdef EX_RPI_BARE}
function TSession.LoginService(Op,Value: LongInt; const Text: RawByteString): LongInt;
var Password: RawByteString;
    Len: Integer;
    Old: TTerminalState;
    Cancelled: Boolean;
begin
  { The package controls the dialogue. A successful check authorizes just
    one launch, with the identity and shell from the account database. }
  case Op of
    shLoginName:
      if LoginState<>loginRetry then raise ECommandError.Create('unexpected username');
    shLoginPassword:
      if LoginState<>loginChallenge then raise ECommandError.Create('unexpected password');
    shLoginStart:
      begin
        if LoginState<>loginReady then raise ECommandError.Create('login required');
        LoginState := loginRetry;
        RunLoginShell(PackUser(LoginUser.m_usr,LoginUser.m_gro,False),LoginUser.Command);
        Exit(loginRetry);
      end;
    else raise ECommandError.Create('user fault: unknown login service');
  end;
  BeginKeyInput(Old);
  try
    if Op=shLoginName then
    begin
      LoginUser := Default(TLoginInfo);
      Attempts := 3;
      Cancelled := ReadField(LoginUser.m_name,True,Len);
      if not Cancelled and (Len=0) then DelayMs(500)
      else if not Cancelled then
      begin
        FindUser(LoginUser);
        if LoginUser.m_done then GetUser(LoginUser);
        if LoginUser.m_done and (LoginUser.m_pass='') then LoginState := loginReady
        else LoginState := loginChallenge;
      end;
    end
    else
    begin
      Cancelled := ReadField(Password,False,Len);
      { Fetch the secret only while comparing it. The package can suspend
        or exit between prompts, including after a failed attempt. }
      if not Cancelled and LoginUser.m_done then GetUser(LoginUser);
      if Cancelled then LoginState := loginRetry
      else if LoginUser.m_done and (CharAt(LoginUser.m_pass,0)<>#255) and
              (Password=LoginUser.m_pass) then LoginState := loginReady
      else
      begin
        Dec(Attempts);
        if Attempts=0 then
        begin
          LoginState := loginRetry;
          DelayMs(4000);
        end;
      end;
    end;
    if Cancelled then NewLine;
  finally
    Wipe(Password);
    Wipe(LoginUser.m_pass);
    EndKeyInput(Old,LoginState<>loginChallenge);
  end;
  Result := LoginState;
end;
{$endif}

procedure TSession.LoginLoop;
{$ifndef EX_RPI_BARE}
var Old: TTerminalState;
    Code: Integer;
    Command: RawByteString;
{$endif}
begin
  if (Task.IO.Input = nil) or not Task.IO.Input.IsTty then
    raise ECommandError.Create('login requires a terminal');
  AccountCount := Accounts.Count;
  if AccountCount = 0 then raise ECommandError.Create('empty account database');
  {$ifdef EX_RPI_BARE}
  TCodeGraph.RunShellArm(Task,'login',nil,nil,'',@LoginService);
  {$else}
  repeat
    BeginKeyInput(Old);
    try
      local_log_in(Code,Command);
    finally
      EndKeyInput(Old,True);
    end;
    if Code >= 0 then RunLoginShell(Code,Command);
  until False;
  {$endif}
end;

procedure RunShell(T: TExTask; Original: Boolean);
var Session: TSession;
begin
  Session := TSession.Create(T);
  try
    Session.StartShell(Original);
  finally
    Session.Free;
  end;
end;

procedure Shell(T: TExTask);
begin
  RunShell(T,False);
end;

procedure MxShell(T: TExTask);
begin
  RunShell(T,True);
end;

procedure Login(T: TExTask);
var Session: TSession;
begin
  Session := TSession.Create(T);
  try
    try
      Session.LoginLoop;
    except
      on EMxStop do ;
    end;
  finally
    Session.Free;
  end;
end;

procedure RegisterLoginPrograms(L: TExLoader);
begin
  RegisterPrograms(L);
  {$ifdef EX_RPI_BARE}
  L.RegisterModule('shell',[],0,nil,nil,@Shell);
  {$else}
  L.RegisterModule('shell',[],0,nil,nil,@MxShell);
  {$endif}
end;
end.
