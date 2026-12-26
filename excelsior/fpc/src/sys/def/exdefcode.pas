unit ExdefCode;
{$mode objfpc}{$H+}
interface
uses ExKronos;
const
  K_info_size = 16;
  K_vers_mask = $000000FF;
  K_cur_vers = $00000002;
  K_check_time = $00000100;
  K_cpu_mask = $FF000000;
type
  T_code_ptr = ^T_code_rec;
  T_code_rec = record
    f_vers: TExBits;
    f_def_time: TExInteger;
    f_imp_time: TExInteger;
    f_str_size: TExInteger;
    f_code_size: TExInteger;
    f_min_stack: TExInteger;
    f_add_stack: TExInteger;
    f_glo_size: TExInteger;
    f_no_exts: TExInteger;
    f_no_proc: TExInteger;
    f_no_mg: TExInteger;
    f_size: TExInteger;
    f_language: array[0..3] of TExChar;
    f_tag: TExInteger;
    f_usercode: TExBits;
    f_unused__F: TExInteger
  end;
implementation
end.
