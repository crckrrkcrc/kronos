const
  {$ifdef HOST_BOOT}
  TraceOption = '[--trace] ';
  {$else}
  TraceOption = '';
  {$endif}
procedure ShowUsage;
begin
  WriteLn(StdErr,'Usage: ',ExtractFileName(ParamStr(0)),' IMAGE ',TraceOption,'[--save-as NEW_IMAGE] [--device|--media NAME=IMAGE [--save-device NEW_IMAGE]] [--login | [--as USER] [--mx ARGS...]]');
  Halt(2);
end;

var AsUser,SaveAs: string;
    I,P,N: Integer;
    Devices: TDeviceList;
    LoginMode,Original: Boolean;
    {$ifdef HOST_BOOT}Trace: Boolean;{$endif}
    Tokens: TStringArray;

procedure ParseOptions;
begin
  AsUser := '';
  SaveAs := '';
  LoginMode := False;
  Original := False;
  Tokens := nil;
  Devices := nil;
  if ParamCount < 1 then ShowUsage;
  I := 2;
  while I <= ParamCount do
  begin
    {$ifdef HOST_BOOT}
    if ParamStr(I)='--trace' then begin Trace:=True; Inc(I); Continue end;
    {$endif}
    if (ParamStr(I) = '--login') and not LoginMode and (AsUser = '') then
    begin
      LoginMode := True;
      Inc(I);
      Continue;
    end;
    if (ParamStr(I) = '--mx') and not LoginMode then
    begin
      Original := True;
      Tokens := Arguments(I+1);
      Break;
    end;
    if ParamStr(I+1) = '' then ShowUsage;
    if (ParamStr(I) = '--device') or (ParamStr(I) = '--media') then
    begin
      N := Length(Devices);
      SetLength(Devices,N+1);
      P := Pos('=',ParamStr(I+1));
      if (P < 2) or (P = Length(ParamStr(I+1))) then ShowUsage;
      Devices[N].Raw := ParamStr(I)='--media';
      Devices[N].Name := Copy(ParamStr(I+1),1,P-1);
      Devices[N].Image := Copy(ParamStr(I+1),P+1,MaxInt);
    end
    else if (ParamStr(I) = '--save-device') and (Length(Devices) > 0) and
            (Devices[High(Devices)].SaveAs = '') then Devices[High(Devices)].SaveAs := ParamStr(I+1)
    else if (ParamStr(I) = '--as') and (AsUser = '') and not LoginMode then AsUser := ParamStr(I+1)
    else if (ParamStr(I) = '--save-as') and (SaveAs = '') then SaveAs := ParamStr(I+1)
    else ShowUsage;
    Inc(I,2);
  end;
end;
