unit ExcoolSym;
{$mode objfpc}{$H+}
interface
uses ExKronos;
const
  K_null = 0;
  K_addr = 1;
  K_word = 2;
  K_int = 3;
  K_char = 4;
  K_real = 5;
  K_bool = 6;
  K_bitset = 7;
  K_string = 8;
  K_nan = 31;
const
  K_enumtype = $20;
  K_range = $21;
  K_array = $22;
  K_openarr = $23;
  K_pointer = $24;
  K_record = $25;
  K_set = $26;
  K_proctype = $27;
  K_functype = $28;
  K_hidden = $29;
  K_linkage = $2A;
  K_dynarr = $2B;
  K_class = $2C;
const
  K_const = $30;
  K_struct = $31;
  K_sconst = $32;
  K_enum = $33;
  K_var = $34;
  K_proc = $35;
  K_type = $36;
  K_module = $37;
  K_parm = $40;
  K_field = $41;
  K_method = $42;
const
  K_varparam = 0;
  K_seqparam = 1;
  K_readonly = 2;
  K_private = 4;
const
  K_import = $050;
const
  K_def = 0;
  K_imp = 1;
  K_prog = 2;
const
  K_strange = $051;
  K_atrs = $052;
  K_xpos = $053;
  K_endmodule = $054;
  K_endproc = $055;
  K_end_CU = $056;
  K_eosf = $0FD;
const
  K_MAGIC = $04D5953FF;
  K_VERSION = 3;
type
  T_header = record
    f_magic: TExInteger;
    f_vers: TExInteger;
    f_offset: TExInteger;
    f_def_time: TExInteger;
    f_imp_time: TExInteger
  end;
implementation
end.
