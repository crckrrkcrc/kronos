program mem;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExProgram, ExArmShell, ExArmShellTools;

procedure Run(const Api: TArmShellApi);
var Heap: TToolHeap;
  {$I shelltool.inc}

begin
  Text('Free Pascal heap (bytes)'#10);
  Api.Service(shHeap,0,@Heap);
  Text('total '); Number(Heap.Total);
  Text('  free '); Number(Heap.Free);
  Text('  busy '); Number(Heap.Busy); Text(#10)
end;

begin
  Run(CurrentApi^)
end.
