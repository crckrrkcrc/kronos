program mount;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, tskArgs, Tasks;

procedure Run;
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
  if (tskArgs.Argc<>2) and (tskArgs.Argc<>3) then StdIO.Fail(Usage);
  First := 0;
  ReadOnly := True;
  if tskArgs.Argc=3 then begin
    if Option(tskArgs.Arg(0)) then First := 1
    else if not Option(tskArgs.Arg(2)) then StdIO.Fail(Usage);
    ReadOnly := Same(tskArgs.Arg(2-First*2),'-ro')
  end;
  Request.Dir := tskArgs.Arg(First);
  Request.Device := tskArgs.Arg(First+1);
  Tasks.Mount(Request,ReadOnly);
  StdIO.WriteString('#"'); StdIO.WriteString(Request.Device); StdIO.WriteString('" ['); StdIO.WriteString(Request.LabelText);
  StdIO.WriteString('] mounted at "'); StdIO.WriteString(Request.Dir); StdIO.WriteString('"'#10)
end;

begin
  Run
end.
