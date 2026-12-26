unit ExinSym;
{$mode objfpc}{$H+}
interface
uses ExKronos;
type
  T_adr_mode = (K_am_STK, K_am_FPP, K_am_aSTK, K_am_imm, K_am_abs, K_am_G, K_am_Gstr, K_am_L, K_am_Gimm, K_am_Limm, K_am_aG, K_am_aL, K_am_PB2, K_am_PB4, K_am_PB8, K_am_aPB);
  T_access = record
    f_am: T_adr_mode;
    f_n: TExInteger;
    f_disp: TExInteger;
    f_level: TExInteger
  end;
  T_access_proc = record
    f_mod: TExInteger;
    f_ofs: TExInteger;
    f_lvl: TExInteger;
    f_no: TExInteger;
    f_loc_sz: TExInteger;
    f_export: Boolean;
    f_slink: Boolean;
    f_const: Boolean
  end;
  T_access_cu = record
    f_prc_sz: TExInteger;
    f_glo_sz: TExInteger;
    f_ini_sz: TExInteger;
    f_mg_sz: TExInteger
  end;
  T_access_import = record
    f_def_time: TExInteger;
    f_ofs: TExInteger;
    f_no: TExInteger
  end;
  T_access_range = record
    f_l: T_access;
    f_r: T_access;
    f_sign: Boolean;
    f_size: TExInteger
  end;
implementation
end.
