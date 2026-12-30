procedure RunLegacy(var PC: Integer; const D: TDirectContext);
var Dest,Last,Key,Param,Error: Integer;
begin
  if PC<>1 then D.Trap(1);
  Dest := D.Argument();
  Last := D.Argument();
  Key := D.Argument();
  Param := D.Reserve(2);
  D.WriteWord(Param,Key);
  D.WriteWord(Param+1,Last);
  { Publish status after the descriptor: the VAR argument can alias globals. }
  Error := D.Service(ioEnvData,Param,Dest);
  D.WriteWord(D.Global(2),Ord(Error=0));
  D.WriteWord(D.Global(3),Error);
  D.ReturnFrame();
end;
