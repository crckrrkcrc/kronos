unit mem;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmShell, ExArmShellTools;

procedure ArmMain(const Api: TArmShellApi); cdecl; public name 'ArmMain';
var Heap: TToolHeap;
  {$I shelltool.inc}

begin
  Text('Free Pascal heap (bytes)'#10);
  Api.Service(shHeap,0,@Heap);
  Text('total '); Number(Heap.Total);
  Text('  free '); Number(Heap.Free);
  Text('  busy '); Number(Heap.Busy); Text(#10)
end;
end.
