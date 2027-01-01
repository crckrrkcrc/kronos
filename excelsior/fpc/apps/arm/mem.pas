program mem;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, Tasks;

procedure ShowSize(LabelText: PAnsiChar; Bytes: Cardinal; Known: Boolean=True);
const MiB = 1024*1024;
var Whole,Fraction: Cardinal;
begin
  StdIO.WriteString(LabelText);
  if not Known then begin
    StdIO.WriteString('unknown'#10);
    Exit
  end;
  Whole := Bytes div MiB;
  Fraction := ((Bytes mod MiB)*100+MiB div 2) div MiB;
  if Fraction=100 then begin
    Inc(Whole);
    Fraction := 0
  end;
  StdIO.WriteNumber(Whole);
  StdIO.WriteString('.');
  if Fraction<10 then StdIO.WriteString('0');
  StdIO.WriteNumber(Fraction);
  StdIO.WriteString(' MiB'#10)
end;

procedure Run;
var Info: TToolMemory;
begin
  Tasks.MemoryInfo(Info);
  ShowSize('Physical RAM    ',Info.Physical,Info.Physical<>0);
  ShowSize('ARM memory      ',Info.Arm,Info.Arm<>0);
  ShowSize('VideoCore       ',Info.Video,Info.Video<>0);
  ShowSize('Heap total      ',Info.Heap.Total);
  ShowSize('Heap used       ',Info.Heap.Busy);
  ShowSize('Heap free       ',Info.Heap.Free);
  StdIO.WriteString('Free Pascal heap (bytes)'#10);
  StdIO.WriteString('total '); StdIO.WriteNumber(Info.Heap.Total);
  StdIO.WriteString('  free '); StdIO.WriteNumber(Info.Heap.Free);
  StdIO.WriteString('  busy '); StdIO.WriteNumber(Info.Heap.Busy); StdIO.WriteString(#10)
end;

begin
  Run
end.
