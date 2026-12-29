program UsrRe;
{$mode objfpc}{$H+}
uses ExProgram, ExArmApi, UsrFileIO;

{ Main in m86o/re.m only checks that the .obj file can be opened. }
procedure Run(const Api: TArmApi);
var Path: TFilePath;
begin
  if Api.WordCount<>1 then begin Api.Write(Api.Context,'re <code file name>'#10,-1); Exit end;
  WithSuffix(Api,Api.Words[0],'.obj',Path);
  FileSize(Api,Path)
end;

begin
  Run(CurrentApi^)
end.
