unit ExkrSym;
{$mode objfpc}{$H+}
interface
uses ExKronos;
type
  T_access_mode = (K_am_L, K_am_aL, K_am_G, K_am_aG, K_am_STR, K_am_imm, K_am_adr, K_am_abs, K_am_xw, K_am_xb, K_am_xt, K_am_stk);
  T_access = record
    f_am: T_access_mode;
    f_lvl: TExInteger;
    f_no: TExInteger;
    f_disp: TExInteger
  end;
  T_access_proc = record
    f_mod: TExInteger;
    f_lvl: TExInteger;
    f_disp: TExInteger;
    f_loc_sz: TExInteger
  end;
  T_access_cu = record
    f_prc_sz: TExInteger;
    f_glo_sz: TExInteger;
    f_str_sz: TExInteger;
    f_ini_sz: TExInteger;
    f_mg_sz: TExInteger
  end;
  T_access_import = record
    f_def_time: TExInteger;
    f_offset: TExInteger
  end;
  T_access_range = record
    f_l: T_access;
    f_r: T_access
  end;
implementation
end.
