{ Shell utilities run synchronously in the calling session. }
procedure Text(S: PAnsiChar);
begin
  Api.Service(shWrite,-1,S)
end;

procedure Number(Value: LongInt);
begin
  Api.Service(shNumber,Value,nil)
end;

procedure Fail(Message: PAnsiChar; Detail: PAnsiChar=nil);
begin
  Api.Service(shFail,PtrInt(Detail),Message)
end;

function Same(A,B: PAnsiChar): Boolean;
begin
  while (A^<>#0) and (A^=B^) do begin Inc(A); Inc(B) end;
  Result := A^=B^
end;
