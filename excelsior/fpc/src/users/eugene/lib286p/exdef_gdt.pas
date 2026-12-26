unit Exdef_GDT;
{$mode objfpc}{$H+}
interface
uses ExKronos;
type
  T_selector = 0..$0FFFF;
  T_CAR16 = 0..$0FFFF;
  T_CAR8 = 0..$0FF;
  T_tss_body = record
    f_my_selector: T_selector;
    f_stk: array[0..2] of record
    f_sp: T_CAR16;
    f_ss: T_selector
  end;
    f_entry_point: T_CAR16;
    f_flags: T_CAR16;
    f_ax, f_cx: T_CAR16;
    f_dx, f_bx: T_CAR16;
    f_sp, f_bp: T_CAR16;
    f_si, f_di: T_CAR16;
    f_es, f_cs: T_selector;
    f_ss, f_ds: T_selector;
    f_ldt: T_selector
  end;
  T_tss = ^T_tss_body;
  T_s_modes = (K_sm_access, K_sm_type0, K_sm_type1, K_sm_type2, K_sm_data, K_sm_dpl0, K_sm_dpl1, K_sm_avail);
  T_s_mode = set of T_s_modes;
  T_selector_body = record
    f_limit: T_CAR16;
    f_base: T_CAR16;
    f_base_h: T_CAR8;
    f_mode: T_s_mode;
    f_res: T_CAR16
  end;
const
  K_tss_avail = [K_sm_type0];
  K_tss_busy = [K_sm_type0, K_sm_type1];
  K_code_read = [K_sm_type0, K_sm_type2, K_sm_data];
  K_code_common = [K_sm_type0, K_sm_type1, K_sm_type2, K_sm_data];
  K_data_write = [K_sm_type0, K_sm_data];
  K_data_back = [K_sm_type0, K_sm_type1, K_sm_data];
  K_trap_entry = [K_sm_type0, K_sm_type1];
  K_gdt_i = $100;
  K_idt_i = $101;
  K_stk_i = $102;
  K_vga_i = $105;
  K_dos_i = $106;
  K_env_i = $107;
  K_prm_i = $108;
  K_oth_i = $109;
  K_glo_i = 0;
  K_mem_i = $200;
  K_top_i = $2FF;
  K_gdt_s = T_selector(K_gdt_i * 8);
  K_idt_s = T_selector(K_idt_i * 8);
  K_stk_s = T_selector(K_stk_i * 8);
  K_vga_s = T_selector(K_vga_i * 8);
  K_dos_s = T_selector(K_dos_i * 8);
  K_env_s = T_selector(K_env_i * 8);
  K_prm_s = T_selector(K_prm_i * 8);
  K_glo_s = T_selector(K_glo_i * 8);
  K_mem_s = T_selector(K_mem_i * 8);
  K_top_s = T_selector(K_top_i * 8);
  K_gdt_a = TExAddress(K_gdt_i * $80000);
  K_idt_a = TExAddress(K_idt_i * $80000);
  K_stk_a = TExAddress(K_stk_i * $80000);
  K_vga_a = TExAddress(K_vga_i * $80000);
  K_dos_a = TExAddress(K_dos_i * $80000);
  K_env_a = TExAddress(K_env_i * $80000);
  K_prm_a = TExAddress(K_prm_i * $80000);
  K_glo_a = TExAddress(K_glo_i * $80000);
  K_mem_a = TExAddress(K_mem_i * $80000);
  K_top_a = TExAddress(K_top_i * $80000);
implementation
end.
