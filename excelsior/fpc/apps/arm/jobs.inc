{ Each operation is authorised separately by the session. }
var I,Id: LongInt;
begin
  if tskArgs.Argc=0 then begin
    if Action=jobWait then Tasks.WaitAll
    else StdIO.Fail(Usage);
    Exit
  end;
  for I:=0 to tskArgs.Argc-1 do begin
    Id := Tasks.IntegerArg(I);
    if Id<=0 then StdIO.Fail('invalid task: ',tskArgs.Arg(I));
    Tasks.Signal(Action,Id)
  end
end;
