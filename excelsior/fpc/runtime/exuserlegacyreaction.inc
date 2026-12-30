procedure RunLegacy(var PC: Integer; const D: TDirectContext);
var Action: Integer;
begin
  case PC of
    1: Action := ioInstallReaction;
    2: Action := ioRemoveReaction;
    3,4: Action := ioRaiseReaction;
  else D.Trap(1); Exit end;
  { This service returns from the adapter before saving or resuming MX. }
  D.Service(Action,D.Argument(),0);
end;
