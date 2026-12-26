unit ExMxhello;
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
      Mx.Print(#72#101#108#108#111#32#37#115#92#110#0, [ExFormats.ByteStringOf(#87#111#114#108#100#0)]);
    except
      on EMxStop do ;
    end;
  finally
    Mx.Free;
  end;
end;
end.
