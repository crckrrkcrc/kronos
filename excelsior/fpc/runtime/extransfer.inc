  { Kronos process records and port registers stay in the private address space. }
  procedure TransferProcess;
  var Dest,Source,Next,K,Depth: Integer;
  begin
    Dest:=Pop; Source:=Pop;
    { TRA 1,0 snapshots the current process. Guest word zero is the
      Kronos active process cell. Keep it inaccessible before this call. }
    if (Dest=0) and (Source=1) then begin
      ProcessCell:=True;
      Mem[0]:=ProcessBase
    end;
    Addr(Dest); Addr(Source);
    Next := Addr(Mem[Dest]);
    Addr(Int64(Next)+6);
    Mem[Source] := ProcessBase;
    Depth := SP;
    while SP>0 do Store(Pop);
    Store(Depth);
    Mem[ProcessBase] := G;
    Mem[ProcessBase+1] := L;
    Mem[ProcessBase+2] := PC;
    Mem[ProcessBase+3] := Mask;
    Mem[ProcessBase+4] := S;
    ProcessBase := Next;
    if ProcessCell then Mem[0]:=Next;
    for K := 0 to High(Globals) do
      if (Globals[K]<>0) and (Globals[K]=Mem[Next]) then
      begin
        SwitchTo(K);
        L := Mem[Next+1];
        PC := Mem[Next+2];
        Mask := Mem[Next+3];
        S := Addr(Mem[Next+4]);
        if (S<=Floor) or (S>Heap) then Trap('process stack');
        Depth := Take;
        if (Depth<0) or (Depth>Length(Stack)) then Trap('process depth');
        while Depth>0 do begin Push(Take); Dec(Depth) end;
        Exit;
      end;
    Trap('process module');
  end;


  { An interrupt vector holds a process pointer followed by the address
    at which TRA saves the interrupted process. No host address is exposed. }
  procedure Interrupt(Number: Integer);
  var Vector: Integer;
  begin
    Vector:=Number*2;
    if Number>63 then Vector:=126;
    if (not ProcessCell) or (Mem[Vector]=0) or (Mem[Vector+1]=0) then
      Trap('TRAP '+IntToStr(Number));
    Mem[Addr(Int64(ProcessBase)+6)]:=Number;
    Push(Mem[Vector+1]);
    Push(Vector);
    TransferProcess
  end;
