program mem;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, Tasks;

procedure Run;
var Heap: TToolHeap;

begin
  StdIO.WriteString('Free Pascal heap (bytes)'#10);
  Tasks.HeapInfo(Heap);
  StdIO.WriteString('total '); StdIO.WriteNumber(Heap.Total);
  StdIO.WriteString('  free '); StdIO.WriteNumber(Heap.Free);
  StdIO.WriteString('  busy '); StdIO.WriteNumber(Heap.Busy); StdIO.WriteString(#10)
end;

begin
  Run
end.
