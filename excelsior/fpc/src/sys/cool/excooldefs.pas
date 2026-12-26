unit ExcoolDefs;
{$mode objfpc}{$H+}
interface
uses ExKronos;
type TExStringBuffer = array of TExChar;
const
  K_def = 0;
  K_imp = 1;
  K_main = 2;
  K_text = 3;
  K_sym_in = 4;
  K_sym_ou = 5;
  K_ref = 6;
  K_code = 7;
  K_mcode = 8;
type
  T_PRINT = procedure(const p0: array of TExChar; const p1: array of TExWord);
  T_io_ptr = ^T_io_rec;
  T_io_rec = record
    f_kind: TExInteger;
    f_doio: procedure(p0: T_io_ptr);
    f_done: Boolean;
    f_print: T_PRINT;
    f_buf: TExStringBuffer;
    f_len: TExInteger;
    f_exts: TExAddress
  end;
type
  T_INI = procedure(var p0: T_io_ptr; const p1: array of TExChar; p2: TExInteger; p3: T_PRINT);
  T_EXI = procedure(var p0: T_io_ptr);
  T_ERROR = procedure(p0: TExInteger; p1: TExInteger; const p2: array of TExChar; const p3: array of TExChar; const p4: array of TExWord);
implementation
end.
