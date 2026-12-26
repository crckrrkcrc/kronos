unit ExdefTerminal;
{$mode objfpc}{$H+}
interface
uses ExKronos;
type
  T_BARS = array[0..2, 0..2] of TExChar;
  T_STATE = record
    f_type: TExInteger;
    f_hbar: TExChar;
    f_lines: TExInteger;
    f_vbar: TExChar;
    f_columns: TExInteger;
    f_bars: T_BARS;
    f_min_color: TExInteger;
    f_back: TExInteger;
    f_max_color: TExInteger;
    f_color: TExInteger;
    f_fonts: TExInteger;
    f_font: TExInteger;
    f_screens: TExInteger;
    f_scr: TExInteger;
    f_cursor: TExInteger;
    f_awp: TExInteger;
    f_something: TExInteger;
    f_raw: TExInteger;
    f_blinking: TExInteger;
    f_smooth: TExInteger;
    f_reverse: TExInteger;
    f_cinter: TExInteger;
    f_underline: TExInteger
  end;
const
  K__info = $00;
  K__reset = $01;
  K__restore = $02;
  K__raw = $08;
  K__autowrap = $09;
  K__smooth_scroll = $0A;
  K__screen = $0B;
  K__up = $11;
  K__down = $12;
  K__left = $13;
  K__right = $14;
  K__home = $15;
  K__bottom = $16;
  K__erase = $17;
  K__erase_line = $18;
  K__erase_chars = $19;
  K__repeat = $1A;
  K__set_pos = $1B;
  K__roll_up = $1C;
  K__roll_down = $1D;
  K__scroll_up = $1E;
  K__scroll_down = $1F;
  K__ins_char = $20;
  K__del_char = $21;
  K__ins_line = $22;
  K__del_line = $23;
  K__cursor = $24;
  K__reverse = $25;
  K__underline = $26;
  K__blinking = $27;
  K__something = $28;
  K__cinter = $29;
  K__color = $2A;
  K__background = $2B;
  K__font = $2C;
  K__load_font = $2D;
  K__set_attr = $30;
  K__get_attr = $31;
implementation
end.
