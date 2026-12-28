{ Each operation is authorised separately by the session. }
var I,Id: LongInt;
  {$I shelltool.inc}
begin
  if Api.Argc=0 then begin
    if Action=shWait then Api.Service(shWait,-1,nil)
    else Fail(Usage);
    Exit
  end;
  for I:=0 to Api.Argc-1 do begin
    Id := Api.Service(shInteger,I,nil);
    if Id<=0 then Fail('invalid task: ',Api.Argv[I]);
    Api.Service(Action,Id,nil)
  end
end;
