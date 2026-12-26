unit ExdefCPD;
{$mode objfpc}{$H+}
interface
uses ExKronos;
type
  T_STATE = record
    f_type: TExInteger;
    f_nokeys: TExInteger;
    f_rel: Boolean;
    f_x_max: TExInteger;
    f_y_max: TExInteger;
    f_x, f_y: TExInteger;
    f_keys: TExBits
  end;
const
  K__info = $00;
  K__reset = $01;
  K__restore = $02;
implementation
end.
