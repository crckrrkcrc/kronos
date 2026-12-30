  { The generated image retains its import slots and entry table. Only the
    caller boundary deals with guest arguments, data addresses and returns. }
  function NativeEntry: Integer;
  var N: Integer;
  begin
    for N := 0 to M.Procs-1 do
      if WordAt(M.Data,Base div 4+N)=Cardinal(PC) then Exit(N);
    Trap('invalid native entry');
    Result := -1;
  end;

  {$ifndef EX_RPI_BARE}
  procedure NativeASCII;
  var N: Integer;
  begin
    N := NativeEntry;
    if N=0 then Push(0) else ASCIICall(N);
    ReturnFrame;
  end;
  {$endif}

  procedure NativeLowLevel(Version7: Boolean);
  var N: Integer;
  begin
    N := NativeEntry;
    case N of
      0: begin
        if Version7 then begin
          Mem[Global(2)] := ExLowLevel.VMCPU;
          Mem[Global(3)] := ExLowLevel.VMModel;
          Mem[Global(4)] := ExLowLevel.VMVers;
          Mem[Global(5)] := 0;
        end else begin
          Mem[Global(2)] := ExLowLevel.CPU;
          Mem[Global(3)] := ExLowLevel.CPU_Model;
          Mem[Global(4)] := ExLowLevel.CPU_Vers;
          Mem[Global(5)] := 1;
        end;
        Push(0);
      end;
      1..6: LowLevelCall(N,True);
      7: begin Finished := True; Exit end;
    else Trap('lowLevel procedure') end;
    ReturnFrame;
  end;
