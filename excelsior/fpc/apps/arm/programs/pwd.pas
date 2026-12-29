program pwd;
{$mode objfpc}{$H+}
uses SysUtils;

begin
  if ParamCount<>0 then Fail('pwd: unexpected argument');
  WriteLn(GetCurrentDir);
end.
