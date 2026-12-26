program TestCollation;
{$mode objfpc}
uses ExSorts;
const
  { KOI8-R: Cyrillic lower-case ve and ge are in reverse byte order. }
  Be: array[0..0] of AnsiChar = (#$C2);
  Ve: array[0..0] of AnsiChar = (#$D7);
  Ge: array[0..0] of AnsiChar = (#$C7);
  UpperVe: array[0..0] of AnsiChar = (#$F7);
begin
  if str_comp(Ve,Ge) <= 0 then Halt(1);
  if abc_comp(Ve,Ge) <> -1 then Halt(2);
  if abc_comp(Be,Ve) <> -1 then Halt(3);
  if abc_comp(Ve,UpperVe) <> 32 then Halt(4);
  if abc_comp_folded(Ve,UpperVe) <> 0 then Halt(5);
  if abc_comp_folded('Abc','aBC') <> 0 then Halt(6);
  if str_comp('abc'#0'1','abc'#0'2') <> 0 then Halt(7);
  if str_comp([],Be) <> -194 then Halt(8);
  WriteLn('Sorts: all three comparisons OK');
end.
