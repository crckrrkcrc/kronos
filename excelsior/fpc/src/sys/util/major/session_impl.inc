const ShellVersion = 'shell  v1.020  (c) 1990 KRONOS';
procedure TSession.local_log_in(var p_uc: TExInteger; var p_shell: RawByteString);
const
  default = 'shell';
var
  v_i: TExInteger;
  v_l: TExInteger;
  v_u: TLoginInfo;
  v_psw: RawByteString;
begin
  try
    p_uc := (-1);
    p_shell := default;
    ResetInput;
    ResetInput;
    PrintText('\nusername: ', []);
    if ReadField(v_u.m_name, True, v_l) then begin
      NewLine;
      p_uc := (-1);
      Exit;
    end;
    if (v_l > 7) then begin
      DelayMs(4000);
      Exit;
    end;
    if (v_u.m_name = '') then begin
      DelayMs(500);
      Exit;
    end;
    if (AccountCount = 0) then begin
      p_uc := 0;
      p_shell := default;
      Exit;
    end;
    FindUser(v_u);
    if v_u.m_done then begin
      GetUser(v_u);
      if v_u.m_done then begin
        GetShell(v_u, p_shell);
        v_u.m_done := True;
      end;
    end;
    if (v_u.m_done and (v_u.m_pass = '')) then begin
      p_uc := PackUser(v_u.m_usr, v_u.m_gro, False);
      Exit;
    end;
    v_i := 3;
    repeat
      ExKronos.ExCheckpoint;
      PrintText('\npassword: ', []);
      if ReadField(v_psw, False, v_l) then begin
        NewLine;
        p_uc := (-1);
        Exit;
      end;
      if ((v_u.m_done and (CharAt(v_u.m_pass,0) <> #255)) and (v_psw = v_u.m_pass)) then begin
        p_uc := PackUser(v_u.m_usr, v_u.m_gro, False);
        Exit;
      end;
      v_i := (v_i - 1);
    until (v_i = 0);
    DelayMs(4000);
  finally
    Wipe(v_psw); Wipe(v_u.m_pass);
  end;
end;

function TSession.local_comp(const p_patt: RawByteString; const p_sour: RawByteString; p_sf: TExInteger; p_st: TExInteger): Boolean;
var
  v_i: TExInteger;
begin
  if (p_sf > p_st) then begin
    Exit(False);
  end;
  v_i := 0;
  while (((v_i <= TExInteger(Length(p_patt))) and (CharAt(p_patt,v_i) <> #0)) and (p_sf <= p_st)) do begin
    ExKronos.ExCheckpoint;
    if (CharAt(p_sour,p_sf) <> CharAt(p_patt,v_i)) then begin
      Exit(False);
    end;
    p_sf := (p_sf + 1);
    v_i := (v_i + 1);
  end;
  Exit(((p_sf > p_st) and ((v_i > TExInteger(Length(p_patt))) or (CharAt(p_patt,v_i) = #0))));
end;

procedure TSession.local_skip(const p_s: RawByteString; var p_p: TExInteger);
begin
  while ((p_p <= TExInteger(Length(p_s))) and (CharAt(p_s,p_p) = #32)) do begin
    ExKronos.ExCheckpoint;
    p_p := (p_p + 1);
  end;
end;

procedure TSession.local_skipn(const p_s: RawByteString; var p_p: TExInteger);
begin
  while (((p_p <= TExInteger(Length(p_s))) and (CharAt(p_s,p_p) <> #32)) and (CharAt(p_s,p_p) <> #0)) do begin
    ExKronos.ExCheckpoint;
    p_p := (p_p + 1);
  end;
end;

procedure TSession.local_command_file(const p_cmd: RawByteString);
begin
  SubmitFile(p_cmd, False);
end;

procedure TSession.local_profile(const p_name: RawByteString);
begin
  SubmitFile(p_name, True);
end;

procedure TSession.local_home(const p_dir: RawByteString);
var
  v_s: RawByteString;
begin
  v_s := '';
  if (not MemoryReady) then begin
    Self.Stop(K_no_memory);
  end;
  FormatText(v_s, 'CD=%s', [RawByteString(p_dir)]);
  SystemCommand(v_s, '');
  v_s := '';
  if (ShellResult <> 0) then begin
    Exit;
  end;
  PutEnv('HOME', p_dir, False);
  if ArgString('profile', v_s) then begin
    local_profile(v_s);
  end else begin
    local_profile('profile.@');
  end;
end;

procedure TSession.local_execute(var p_cmd: RawByteString; p_echo: RawByteString);
var
  v_i, v_j: TExInteger;
  v_par: RawByteString;
  v_s: RawByteString;
begin
  v_i := 0;
  local_skip(p_cmd, v_i);
  if ((v_i > TExInteger(Length(p_cmd))) or (CharAt(p_cmd,v_i) = #0)) then begin
    Exit;
  end;
  v_j := v_i;
  local_skipn(p_cmd, v_j);
  if local_comp('bye', p_cmd, v_i, (v_j - 1)) then begin
    Self.Stop(0);
  end else if local_comp('home', p_cmd, v_i, (v_j - 1)) then begin
    v_par := '';
    v_i := v_j;
    local_skip(p_cmd, v_i);
    if ((v_i <= TExInteger(Length(p_cmd))) and (CharAt(p_cmd,v_i) <> #0)) then begin
      v_j := v_i;
      local_skipn(p_cmd, v_j);
      SubText(v_par, p_cmd, v_i, (v_j - v_i));
    end;
    if (v_par = '') then begin
      GetEnv('HOME', v_s);
      if EnvDone then begin
        PrintText('#home is "%s"\n', [RawByteString(v_s)]);
      end else begin
        PrintText('#home is not defined\n', []);
      end;
    end else begin
      local_home(v_par);
    end;
  end else begin
    SystemCommand(p_cmd, p_echo);
  end;
end;

procedure TSession.local_monitor(p_sep: TExChar);
var
  v_prompt: RawByteString;
  v_cmd: RawByteString;
  v_res: TExInteger;
  function local_empty(const p_s: RawByteString): Boolean;
  var
    v_i: TExInteger;
  begin
    v_i := 0;
    SkipChar(p_s, v_i, #32);
    Exit(((v_i > TExInteger(Length(p_s))) or (CharAt(p_s,v_i) = #0)));
  end;

begin
  v_cmd := '';
  ResetInput;
  while True do begin
    ExKronos.ExCheckpoint;
    GetPrompt(v_prompt, Editor.m_ins, Editor.m_bel);
    EditLine(v_prompt, v_cmd, (Screen.m_lines - 1), 0, (Screen.m_columns - 2), Editor, p_sep);
    if (Editor.m_last = p_sep) then begin
      Break;
    end;
    PrintText('\n', []);
    if (not local_empty(v_cmd)) then begin
      GetEcho(EchoMode);
      local_execute(v_cmd, EchoMode);
      PrintText('\n', []);
    end;
  end;
end;

procedure TSession.local_submit();
var
  v_s: RawByteString;
  v_i: TExInteger;
begin
  PutEnv('INFO', Task.Args.Words[0], True);
  GetEnv('ARGS', v_s);
  v_i := 0;
  SkipChar(v_s, v_i, #32);
  if ((v_i <= TExInteger(Length(v_s))) and (CharAt(v_s,v_i) = #60)) then begin
    Inc(v_i);
  end;
  SubText(Bump, v_s, v_i, ((TExInteger(Length(v_s)) - v_i) + 1));
  local_command_file(Bump);
end;

procedure TSession.local_usage();
begin
  PrintText('%s\n  "shell" - interface with system utility (c) KRONOS\nusage:\n   shell root=root_dir [profile=file]\n   shell home=home_dir [profile=file]\n', []);
  PrintText('   shell <command_file { word }\n   shell\n                          Hadrian, Sep 3 1990\n', []);
end;

