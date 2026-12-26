unit ExdefPlotter;
{$mode objfpc}{$H+}
interface
uses ExKronos;
type
  T_STATE = record
    f_type: TExInteger;
    f_pens: TExInteger;
    f_pen_dw: TExInteger;
    f_pen: TExInteger;
    f_ox, f_oy: TExInteger;
    f_x, f_y: TExInteger;
    f_speeds: TExInteger;
    f_speed: TExInteger;
    f_resols: TExInteger;
    f_resol: TExInteger
  end;
const
  K__info = $00;
  K__reset = $01;
  K__up = $10;
  K__down = $11;
  K__set_pen = $12;
  K__set_pos = $13;
  K__origin = $14;
  K__circ = $15;
  K__arc = $16;
  K__set_speed = $17;
  K__set_resol = $18;
implementation
end.
