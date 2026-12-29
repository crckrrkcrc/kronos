procedure RunShellPackage(Context: TObject; Space: TUserSpace; Entry: Pointer; const Name: string;
                          const Args: TStringArray; Overrides: TExEnvironment;
                          const LastError: string; Monitor: TShellMonitor);
var Task: TExTask;
    Service,Op: Cardinal;
    Line: RawByteString;
begin
  Task := Context as TExTask;
  if (Name<>'shell') and (Name<>'login') then
  begin
    RunShellTool(Task,Space,Entry,Name,Args,Overrides,LastError,Monitor);
    Exit;
  end;
  if not Assigned(Monitor) then raise ECommandError.Create('shell requires a session');
  StartShellArm(Space,Entry,Args);
  repeat
    case Space.NextService(Service) of
      svcReturn: Break;
      svcInvalid: raise ECommandError.Create('user fault: unknown shell service');
    end;
    if ShellOutput(Task,Space) then Continue;
    Op := Space.R[0];
    if Name='login' then
    begin
      if (Op<shLoginName) or (Op>shLoginStart) then
        raise ECommandError.Create('user fault: unknown login service');
      Space.R[0] := Cardinal(Monitor(Op,0,''));
      Continue;
    end;
    case Op of
      shInteractive,shPrompt,shKey,shBatch: Line := '';
      shEcho,shDispatch:
        begin
          if Space.R[1]>ShellLineLimit then InvalidBuffer;
          Line := ReadText(Space,Space.R[2],Space.R[1]);
        end;
    else raise ECommandError.Create('user fault: unknown shell service') end;
    { The mapping is private again. Dispatch can run nested ARM images in
      this session while the monitor's own register frame is suspended. }
    Space.R[0] := Cardinal(Monitor(Op,LongInt(Space.R[1]),Line));
  until False;
end;
