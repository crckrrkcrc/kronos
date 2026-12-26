unit ExMxa;
{$mode objfpc}{$H+}{$B-}
interface
uses ExLoader;
procedure Run(Task: TExTask);
implementation
uses SysUtils, ExKronos, ExBIO, ExDefErrors, ExFormats, ExMxRuntime;
procedure Run(Task: TExTask);
var Mx: TMxRuntime;
var
  v_i: TExInteger;
  v_c: TExChar;
begin
  Mx := TMxRuntime.Create(Task);
  try
    try
      v_i := Ord(v_c);
    except
      on EMxStop do ;
    end;
  finally
    Mx.Free;
  end;
end;
end.
