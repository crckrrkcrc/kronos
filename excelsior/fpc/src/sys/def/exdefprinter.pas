unit ExdefPrinter;
{$mode objfpc}{$H+}
interface
uses ExKronos;
type
  T_BARS = array[0..2, 0..2] of TExChar;
  TTarget_WIDTH = array[0..255] of TExInteger;
  T_WIDTH = ^TTarget_WIDTH;
  T_STATE = record
    f_type: TExInteger;
    f_fonts: TExInteger;
    f_font: TExInteger;
    f_hchar: TExInteger;
    f_wchar: T_WIDTH;
    f_something: TExInteger;
    f_underline: TExInteger;
    f_Wx2: TExInteger;
    f_Hx2: TExInteger;
    f_reverse: TExInteger;
    f_raw: TExInteger;
    f_awp: TExInteger;
    f_grounds: TExInteger;
    f_ground: TExInteger;
    f_hbar: TExChar;
    f_vbar: TExChar;
    f_bars: T_BARS;
    f_densities: TExInteger;
    f_density: TExInteger
  end;
const
  K__info = $10;
  K__reset = $11;
  K__restore = $12;
  K__something = $20;
  K__underline = $21;
  K__Wx2 = $22;
  K__Hx2 = $23;
  K__autowrap = $24;
  K__raw = $25;
  K__reverse = $36;
  K__ground = $37;
  K__density = $38;
  K__font = $39;
  K__back = $50;
  K__fwd = $51;
  K__left = $52;
  K__right = $53;
  K__bflf = $54;
  K__bhlf = $55;
  K__fhlf = $56;
  K__fflf = $57;
  K__write_ln = $58;
  K__eject = $59;
  K__repeat = $5A;
  K__paint = $5B;
  K__load_font = $5C;
  K__set_attr = $5D;
  K__get_attr = $5E;
implementation
end.
