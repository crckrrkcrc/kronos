unit ExcoErrors;
{$mode objfpc}{$H+}
interface
uses ExKronos;
type
  T_T = (K_blank, K_ill_char, K_ill_comment, K_ill_num, K_ill_string, K_ill_expr, K_ill_decl, K_ill_type, K_ill_header, K_unexpc_eof, K_ident, K_symbol, K_overflow, K_underflow, K_invisible, K_recursive, K_duplicate, K_ill_export, K_dup_forward, K_incompatible, K_type, K_scalar, K_simple, K_type_transfer, K_ill_base, K_ill_hidden, K_huge_type, K_parm_quan, K_parm_spec, K_statement, K_const_expr, K_sym_header, K_sym_vers, K_sym_data, K_sym_language, K_sym_times, K_sym_future, K_block_name, K_unimpl_proc, K_func_call, K_proc_call, K_val_in_type, K_not_in_def, K_only_in_def, K_only_in_cu, K_unimplement, K_no_address, K_no_value, K_array, K_record, K_pointer, K_set, K_variable, K_procedure, K_module, K_bounds_check, K_readonly, K_ill_range, K_ill_exit, K_dup_label, K_empty_case, K_loop_var, K_no_RTS, K_restriction, K_XXX);
implementation
end.
