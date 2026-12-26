unit ExdefKeyboard;
{$mode objfpc}{$H+}
interface
uses ExKronos;
const
  K_lf = #10;
  K_cr = #13;
  K_break = #3;
  K_exit = #5;
  K_back = #8;
  K_tab = #9;
  K_vt = #11;
  K_rep = #26;
  K_nak = #21;
  K_can = #24;
  K_nl = #30;
  K_up = #128;
  K_dw = #129;
  K_right = #130;
  K_left = #131;
  K_pgup = #132;
  K_pgdw = #133;
  K_home = #134;
  K_end = #135;
  K_del = #136;
  K_ins = #137;
  K_bcktab = #138;
  K_newln = #139;
  K_f1 = #144;
  K_f2 = #145;
  K_f3 = #146;
  K_f4 = #147;
  K_f5 = #148;
  K_f6 = #149;
  K_f7 = #150;
  K_f8 = #151;
  K_f9 = #152;
  K_f10 = #153;
  K_f11 = #154;
  K_f12 = #155;
  K_f13 = #156;
  K_f14 = #157;
  K_f15 = #158;
  K_center = #159;
type
  T_BREAK = procedure(p0: TExInteger);
  T_STATE = record
    f_type: TExInteger;
    f_fkeys: TExInteger;
    f_buf: TExChar;
    f_togs: TExBits;
    f_ubrk: T_BREAK;
    f_freq: TExInteger;
    f_dur: TExInteger;
    f_breakon: TExInteger;
    f_foreign: TExInteger;
    f_caps: TExInteger;
    f_shift: TExInteger;
    f_raw: TExInteger;
    f_nums: TExInteger;
    f_scan: TExInteger;
    f_autorep: TExInteger
  end;
const
  K_altL = $00000001;
  K_altR = $00000002;
  K_alt = K_altL or K_altR;
  K_ctrlL = $00000004;
  K_ctrlR = $00000008;
  K_ctrl = K_ctrlL or K_ctrlR;
  K_shiftL = $00000010;
  K_shiftR = $00000020;
  K_shift = K_shiftL or K_shiftR;
  K_press = $00000040;
  K_add = $00000080;
const
  K__info = $00;
  K__reset = $01;
  K__restore = $02;
  K__ubreak = $03;
  K__break = $04;
  K__foreign = $05;
  K__bell_fd = $06;
  K__bell = $07;
  K__raw = $08;
  K__nums = $09;
  K__shift = $0A;
  K__caps = $0B;
  K__autorep = $0C;
  K__set_ct = $0D;
  K__get_ct = $0E;
  K__readtogs = $0F;
implementation
end.
