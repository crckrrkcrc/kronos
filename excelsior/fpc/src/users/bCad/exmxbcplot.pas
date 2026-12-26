unit ExMxbcplot;
{$mode objfpc}{$H+}{$B-}
interface
uses ExLoader;
procedure Run(Task: TExTask);
implementation
uses SysUtils, ExKronos, ExBIO, ExDefErrors, ExFormats, ExMxRuntime;
procedure Run(Task: TExTask);
var Mx: TMxRuntime;
begin
  Mx := TMxRuntime.Create(Task);
  try
    try
    except
      on EMxStop do ;
    end;
  finally
    Mx.Free;
  end;
end;
end.
