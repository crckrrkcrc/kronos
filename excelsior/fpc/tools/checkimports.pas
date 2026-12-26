program CheckImports;
{$mode objfpc}{$H+}
uses ExProgramImports;
var Name: string;
    Loading: Boolean;
begin
  Loading := ParamStr(1)='load';
  while not EOF(Input) do
  begin
    ReadLn(Name);
    if not SupportsTaskImport(Name,Loading) then WriteLn(Name);
  end;
end.
