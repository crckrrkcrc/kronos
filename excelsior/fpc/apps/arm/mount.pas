unit mount;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmShell, ExArmShellTools;

procedure ArmMain(const Api: TArmShellApi); cdecl; public name 'ArmMain';
const Usage = 'usage: mount DIR DEVICE [-ro|-rw]';
var First: LongInt;
    ReadOnly: Boolean;
    Request: TToolMount;
  {$I shelltool.inc}

  function Option(S: PAnsiChar): Boolean;
  begin
    Result := Same(S,'-ro') or Same(S,'-rw')
  end;

begin
  if (Api.Argc<>2) and (Api.Argc<>3) then Fail(Usage);
  First := 0;
  ReadOnly := True;
  if Api.Argc=3 then begin
    if Option(Api.Argv[0]) then First := 1
    else if not Option(Api.Argv[2]) then Fail(Usage);
    ReadOnly := Same(Api.Argv[2-First*2],'-ro')
  end;
  Request.Dir := Api.Argv[First];
  Request.Device := Api.Argv[First+1];
  Api.Service(shMount,Ord(ReadOnly),@Request);
  Text('#"'); Text(Request.Device); Text('" ['); Text(Request.LabelText);
  Text('] mounted at "'); Text(Request.Dir); Text('"'#10)
end;
end.
