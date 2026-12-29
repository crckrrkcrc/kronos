program cd;
{$mode objfpc}{$H+}
uses SysUtils;

begin
  if ParamCount<>0 then Fail('cd: unexpected argument');
  WriteLn('#current directory: ',GetCurrentDir);
end.
