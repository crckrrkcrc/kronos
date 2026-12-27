unit mkdir;
{$mode objfpc}{$H+}{$B-}
interface
implementation
uses ExArmApi;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var I: LongInt;
begin
  if Api.WordCount=0 then
    Api.Write(Api.Context,'  "mkdir"  make directories utility program     (c) KRONOS'#10+
      'run'#10'   mkdir {directory_name}'#10'                                    Leopold, Dec 18 89'#10,-1)
  else for I:=0 to Api.WordCount-1 do
  begin
    Api.Change(Api.Context,acMkdir,Api.Words[I],nil);
    Api.Yield(Api.Context);
  end;
end;
end.
