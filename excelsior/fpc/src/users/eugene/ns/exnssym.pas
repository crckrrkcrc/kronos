unit ExnsSym;
{$mode objfpc}{$H+}
interface
uses ExKronos;
type
  T_adr_mode = (K_am_RG, K_am_FPP4, K_am_FPP8, K_am_aRG, K_am_aaFP, K_am_aaSP, K_am_aaSB, K_am_imm, K_am_abs, K_am_EXT, K_am_TOS, K_am_aFP, K_am_aFPimm, K_am_aSP, K_am_aSB, K_am_aSBimm, K_am_aPC);
  T_index_mode = (K_xm_off, K_xm_b, K_xm_w, K_xm_d, K_xm_q);
  T_access = record
    f_am: T_adr_mode;
    f_xm: T_index_mode;
    f_rg: TExInteger;
    f_rg_x: TExInteger;
    f_n: TExInteger;
    f_disp: TExInteger;
    f_level: TExInteger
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
    f_r: T_access;
    f_sign: Boolean;
    f_size: TExInteger
  end;
implementation
end.
