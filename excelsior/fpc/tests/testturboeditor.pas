program TestTurboEditor;
{$mode objfpc}{$H+}{$C+}{$B-}
var
  EntryName: string;
  KernelIndex,I,T: Integer;
  Modules: array[0..45] of record Name: string end;
  Globals: array[0..45] of Integer;
  Mem: array[0..64] of Integer;

{$I ../runtime/exturboeditor.inc}

begin
  KernelIndex := 0;
  Globals[44] := 12;
  Modules[44].Name := 'myEditor';
  EntryName := 'turbohi';
  Assert(TurboEditor(44));
  InstallTurboHooks;
  for I := 0 to 255 do begin
    T := (I shl 24) or 45;
    Assert(TurboHook(44,T)=(I in [34,35,36,38,48,49]));
    Assert(not TurboHook(43,T));
    Assert(not TurboHook(44,T+1));
  end;
  for I := 2 to 21 do
    if I in [2,3,4,6,16,17] then
      Assert(Mem[12+I]=((32+I) shl 24) or 45)
    else Assert(Mem[12+I]=0);
  T := Mem[14];
  EntryName := 'ex';
  Assert(not TurboHook(44,T));
  EntryName := 'turbo2x';
  Assert(TurboHook(44,T));
  KernelIndex := -1;
  Assert(not TurboHook(44,T));
  KernelIndex := 0;
  Globals[44] := 0;
  Assert(not TurboHook(44,T));
  Globals[44] := 12;
  Modules[44].Name := 'other';
  Assert(not TurboHook(44,T));
  WriteLn('Turbo editor callback tokens OK');
end.
