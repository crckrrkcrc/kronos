unit ExdefScreen;
{$mode objfpc}{$H+}
interface
uses ExKronos;
type
  T_COLOR = record
    f_r: TExInteger;
    f_g: TExInteger;
    f_b: TExInteger
  end;
  T_PALETTE = array of T_COLOR;
const
  K_bitmap = $444D4224;
  K_pelmap = $44504124;
  K_other = $48544F24;
type
  T_STATE = ^T_STATUS;
  T_STATUS = record
    f_type: TExInteger;
    f_kind: TExInteger;
    f_W, f_H: TExInteger;
    f_bpp: TExInteger;
    f_ldcx: TExInteger;
    f_ldcy: TExInteger;
    f_dx: TExInteger;
    f_dy: TExInteger;
    f_xpix: TExInteger;
    f_ypix: TExInteger;
    f_RGB: TExInteger;
    f_pal: T_PALETTE;
    f_ext: TExInteger
  end;
  T_BLOCK = record
    f_x, f_y, f_w, f_h: TExInteger
  end;
  T_TOOL = record
    f_mode: TExInteger;
    f_mask: TExBits;
    f_color: TExBits;
    f_back: TExBits;
    f_clip: T_BLOCK;
    f_zX, f_zY: TExInteger
  end;
const
  K_rep = 0;
  K_or = 1;
  K_reverse = 4;
  K_xor = 2;
  K_bic = 3;
  K_normal = 0;
const
  K_CONTROL = $01;
  K__init = $02;
  K__set_ldcx = $03;
  K__set_ldcy = $04;
  K__set_rgb = $05;
  K__get_rgb = $06;
  K__refresh = $07;
  K__refreshw = $08;
implementation
end.
