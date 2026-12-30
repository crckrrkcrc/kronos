procedure RegisterLegacyFinal(Token: Integer);
var Slot,Number: Integer;
begin
  Slot := (Token and $FFFFFF)-1;
  Number := Cardinal(Token) shr 24;
  if (Slot<0) or (Slot>=LegacyBase) or (Slot>=Length(Modules)) or
     (Slot>=Length(Globals)) or (Globals[Slot]=0) or (Number>=Modules[Slot].Procs) then
    Trap('invalid legacy finalizer');
  if Length(Finals)>=Length(Mem) then Trap('legacy finalizer count');
  SetLength(Finals,Length(Finals)+1);
  Finals[High(Finals)] := Token;
end;
