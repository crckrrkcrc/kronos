unit ExdefBMG;
{$mode objfpc}{$H+}
interface
uses ExKronos;
type
  T_BITMAP = ^T_BMD;
  T_BMD = record
    f_W, f_H: TExInteger;
    f_WPL: TExInteger;
    f_BASE: TExAddress;
    f_PATTERN: TExBits;
    f_mask: TExBits;
    f_layers: array[0..7] of TExAddress
  end;
implementation
end.
