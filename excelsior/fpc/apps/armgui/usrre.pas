program UsrRe;
{$mode objfpc}{$H+}
uses UsrFileIO, StdIO, tskArgs;

{ Main in m86o/re.m only checks that the .obj file can be opened. }
procedure Run;
var Path: TFilePath;
begin
  if tskArgs.WordCount<>1 then begin StdIO.WriteString('re <code file name>'#10,-1); Exit end;
  WithSuffix(tskArgs.WordAt(0),'.obj',Path);
  FileSize(Path)
end;

begin
  Run
end.
