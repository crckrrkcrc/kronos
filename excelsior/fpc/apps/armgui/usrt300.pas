program UsrT300;
{$mode objfpc}{$H+}
uses StdIO;

{ t.m deliberately reads a^.f[i]^ through a NIL record. Report the guest
  fault before dereferencing it, as the MX runtime does. }
type
  TEntry = record
    E,F: PPointer;
  end;
  PEntry = ^TEntry;

procedure ReadValue(A: PEntry; Index: Integer);
begin
  if (A=nil) or (A^.F=nil) or (A^.F[Index]=nil) then
    StdIO.Fail('NIL pointer dereference');
  StdIO.WriteNumber(PLongInt(A^.F[Index])^)
end;

begin
  ReadValue(nil,0)
end.
