{ Included inside ArmMain. Diagnostics carry their own text because a
  translated command may continue, stop normally or halt after an error. }
var
  Request: TAdminRequest;
  R: TCopyRequest;
  Message: array[0..8191] of AnsiChar;
  Used: Integer;

  function CopyOp(Op: Integer; Value: Integer=0): Integer;
  begin
    Result := Api.CopyOp(Api.Context,Op,Value,@R)
  end;

  function Service(Op: Integer; Value: Integer=0): Integer;
  begin
    Result := Api.AdminOp(Api.Context,Op,Value,@Request)
  end;

  procedure Text(S: PAnsiChar);
  begin
    Api.Write(Api.Context,S,-1)
  end;

  procedure Stop(Code: Integer);
  begin
    CopyOp(cmStop,Code)
  end;

  function Same(A,B: PAnsiChar): Boolean;
  begin
    while (A^<>#0) and (A^=B^) do begin Inc(A); Inc(B) end;
    Result := A^=B^
  end;

  procedure Add(S: PAnsiChar);
  begin
    while S^<>#0 do begin
      if Used>=High(Message) then Api.Fail(Api.Context,'diagnostic too long',nil);
      Message[Used] := S^;
      Inc(Used); Inc(S)
    end;
    Message[Used] := #0
  end;

  procedure BeginMessage(S: PAnsiChar);
  begin
    Used := 0;
    Add(S)
  end;

  procedure Quoted(S: PAnsiChar);
  begin
    Add('"'); Add(S); Add('"')
  end;

  procedure Report(Code: Integer; Halt: Boolean);
  begin
    R.Source := Message;
    R.Target := '';
    CopyOp(cmFileError,Code);
    if Halt then Stop(Code)
  end;
