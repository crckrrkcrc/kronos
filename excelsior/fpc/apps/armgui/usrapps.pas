unit UsrApps;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi;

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

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var I: Integer;
    Filter: PAnsiChar;
begin
  if Api.WordCount>1 then begin
    Api.Write(Api.Context,'usage: apps.pas [substring]'#10,-1);
    Exit
  end;
  Filter:='';
  if Api.WordCount=1 then Filter:=Api.Words[0];
  for I:=0 to High(Applications) do
    if Matches(Applications[I],Filter) then begin
      Api.Write(Api.Context,Applications[I],-1);
      Api.Write(Api.Context,#10,1)
    end
end;
end.
