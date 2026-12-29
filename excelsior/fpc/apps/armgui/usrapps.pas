program UsrApps;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, tskArgs;

{$I usrapps.inc}

function Fold(C: AnsiChar): AnsiChar;
begin
  if (C>='A') and (C<='Z') then Result:=Chr(Ord(C)+32) else Result:=C
end;

function Matches(Line,Filter: PAnsiChar): Boolean;
var I: Integer;
begin
  if Filter^=#0 then Exit(True);
  while Line^<>#0 do begin
    I:=0;
    while (Filter[I]<>#0) and (Fold(Line[I])=Fold(Filter[I])) do Inc(I);
    if Filter[I]=#0 then Exit(True);
    Inc(Line)
  end;
  Result:=False
end;

procedure Run;
var I: Integer;
    Filter: PAnsiChar;
begin
  if tskArgs.WordCount>1 then begin
    StdIO.WriteString('usage: apps.pas [substring]'#10,-1);
    Exit
  end;
  Filter:='';
  if tskArgs.WordCount=1 then Filter:=tskArgs.WordAt(0);
  for I:=0 to High(Applications) do
    if Matches(Applications[I],Filter) then begin
      StdIO.WriteString(Applications[I],-1);
      StdIO.WriteString(#10,1)
    end
end;

begin
  Run
end.
