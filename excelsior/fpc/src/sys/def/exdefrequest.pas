unit ExdefRequest;
{$mode objfpc}{$H+}
interface
uses ExKronos;
const
  K_ready = $00000001;
  K_floppy = $00000002;
  K_wint = $00000004;
  K_fmtsec = $00000008;
  K_fmttrk = $00000010;
  K_fmtunit = $00000020;
  K_wpro = $00000040;
const
  K_raw = $00000001;
  K_parNO = $00000002;
  K_parODD = $00000004;
  K_parEVEN = $00000008;
  K_stops0 = $00000010;
  K_stops1 = $00000020;
  K_stops1_5 = $00000040;
  K_stops2 = $00000080;
  K_sync = $00000100;
type
  TTarget_TRANSLATE = array[0..255] of TExChar;
  T_TRANSLATE = ^TTarget_TRANSLATE;
  T_REQUEST = record
    f_op: TExInteger;
    f_drn: TExInteger;
    f_res: TExInteger;
    case TExInteger of
    0: (f_ofs: TExInteger;
    f_buf: TExAddress;
    f_pos: TExInteger;
    f_len: TExInteger);
    1: (f_dmode: TExBits;
    f_dsecs: TExInteger;
    f_ssc: TExInteger;
    f_secsize: TExInteger;
    f_cyls: TExInteger;
    f_heads: TExInteger;
    f_minsec: TExInteger;
    f_maxsec: TExInteger;
    f_ressec: TExInteger;
    f_precomp: TExInteger;
    f_rate: TExInteger);
    2: (f_smode: TExBits;
    f_baud: TExInteger;
    f_xon: TExChar;
    f_xoff: TExChar;
    f_limxon: TExInteger;
    f_limxoff: TExInteger;
    f_trtin: T_TRANSLATE;
    f_trtout: T_TRANSLATE);
  end;
const
  K_NOP = 0;
  K_LOCK = 1;
  K_UNLOCK = 2;
  K_READ = 3;
  K_WRITE = 4;
  K_WAIT = 5;
  K_READY_case = 6;
  K_CONTROL = 7;
  K_GET_SPEC = 8;
  K_SET_SPEC = 9;
  K_POWER_OFF = 10;
  K_FORMAT = 11;
  K_SEEK = 12;
  K_MOUNT = 13;
  K_UNMOUNT = 14;
implementation
end.
