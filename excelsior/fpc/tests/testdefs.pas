program TestDefs;
{$mode objfpc}
uses ExDefCodes, ExDefErrors, ExDefBMG, ExDefCPD, ExDefCode, ExDefFont,
     ExDefKeyboard, ExDefPlotter, ExDefPrinter, ExDefRequest, ExDefScreen,
     ExDefTasks, ExDefTerminal, ExCoolDefs, ExCoolSym;

procedure Check(Actual, Expected: LongInt);
begin
  if Actual <> Expected then Halt(1);
end;

procedure ReadLine(Stream: T_io_ptr);
begin
  Stream^.f_done := True;
end;

var Stream: T_io_rec;
    Palette: T_PALETTE;
    Request: T_REQUEST;
begin
  Check(K_li0, 0);
  Check(K_move, $C0);
  Check(K_in, $AC);
  Check(K_not, $AE);
  Check(K_inp, $90);
  Check(K_out, $91);
  Check(K_trb, $93);
  Check(K_invld, $FF);
  Check(K_sys_vers, 2);
  Check(K_ok, 0);
  Check(K_no_memory, $80);
  Check(K_bad_fsys, $A4);
  Check(SizeOf(T_code_rec), 64);
  Check(SizeOf(T_header), 20);
  Check(K_info_size, SizeOf(T_code_rec) div 4);
  Check(K_cpu_mask shr 24, 255);
  Check(ExDefKeyboard.K_shift, 48);
  Check(Ord(ExDefKeyboard.K_end), 135);
  Check(ExDefRequest.K_ready, 1);
  Check(ExDefRequest.K_READY_case, 6);
  Check(SizeOf(ExDefPrinter.T_BARS), 9);
  Check(SizeOf(ExDefFont.T_ITAB), 1024);
  Check(ExDefTasks.K_running, 5);
  Check(ExCoolSym.K_MAGIC, $4D5953FF);
  Request.f_ofs := 73;
  Check(Integer(Request.f_dmode), 73);
  SetLength(Palette, 2);
  Palette[1].f_g := 19;
  Check(Palette[1].f_g, 19);
  Stream.f_doio := @ReadLine;
  Stream.f_doio(@Stream);
  Check(Ord(Stream.f_done), 1);
  WriteLn('15 generated definition modules OK');
end.
