program mkdir;
{$mode objfpc}{$H+}{$B-}
uses ExProgram, ExArmApi;

procedure Run(const Api: TArmApi);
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

begin
  Run(CurrentApi^)
end.
