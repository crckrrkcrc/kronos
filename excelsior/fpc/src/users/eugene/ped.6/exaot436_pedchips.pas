unit ExAot436_pedChips;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/pedChips.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init436(var Image: TCodeModule);
procedure Run436(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot412_pedChips;
procedure Init436(var Image: TCodeModule);
  const DataBytes: array[0..191] of Byte = (
    112,101,100,67,104,105,112,115,0,0,0,0,143,0,0,0,163,0,0,0,187,0,0,0,215,0,0,0,168,1,0,0,
    210,1,0,0,254,1,0,0,44,2,0,0,147,3,0,0,159,3,0,0,174,3,0,0,188,3,0,0,46,46,102,114,
    101,101,46,46,0,0,0,0,236,6,0,0,243,0,0,0,68,3,0,0,21,4,0,0,40,1,0,0,48,5,0,0,
    60,6,0,0,92,5,0,0,199,4,0,0,152,6,0,0,174,6,0,0,219,6,0,0,104,0,0,0,17,1,0,0,
    88,1,0,0,121,1,0,0,150,1,0,0,134,2,0,0,227,2,0,0,243,2,0,0,150,4,0,0,18,5,0,0,
    150,5,0,0,171,5,0,0,235,5,0,0,196,6,0,0,13,0,0,0,4,0,0,0,3,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'pedChips'; Path := Name+'.pas';
    Pool := 18; Procs := 26; Code := Procs;
    Multi := 2; Extra := 8;
    Globals := 26; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 441;
    Imports[1].Target := 432;
    Imports[2].Target := 442;
    Imports[3].Target := 55;
    Imports[4].Target := 440;
    Imports[5].Target := 426;
    Imports[6].Target := 0;
    Imports[7].Target := 431;
    Imports[8].Target := 438;
    Imports[9].Target := 423;
  end end;

procedure Run436(var PC: Integer; const D: TDirectContext);
begin
  Run412(PC, D);
end;
end.
