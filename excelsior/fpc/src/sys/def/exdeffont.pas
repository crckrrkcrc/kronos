unit ExdefFont;
{$mode objfpc}{$H+}
interface
uses ExKronos;
type
  T_FONT = ^T_FNTD;
  T_BTAB = array[0..255] of TExChar;
  T_ITAB = array[0..255] of TExInteger;
  T_BTPTR = ^T_BTAB;
  T_ITPTR = ^T_ITAB;
  T_FNTD = record
    f_W, f_H: TExInteger;
    f_BASE: TExAddress;
    f_rfe: TExWord;
    f_magic: TExInteger;
    f_state: TExBits;
    f_size: TExInteger;
    f_bline: TExInteger;
    f_uline: TExInteger;
    f_space: TExInteger;
    f_fchar: TExChar;
    f_lchar: TExChar;
    f_propW: T_BTPTR;
    f_propX: T_BTPTR;
    f_cellW: T_BTPTR;
    f_cellH: T_BTPTR;
    f_cellY: T_BTPTR;
    f_cellX: T_BTPTR;
    f_bases: T_ITPTR
  end;
const
  K_prop = $00000001;
  K_italic = $00000002;
  K_packed = $00000004;
implementation
end.
