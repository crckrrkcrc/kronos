unit ExAot394_pedChipType_m394;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/pedChipType.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init394(var Image: TCodeModule);
procedure Run394(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot249_pedChipType;
procedure Init394(var Image: TCodeModule);
  const DataBytes: array[0..99] of Byte = (
    112,101,100,67,104,105,112,84,121,112,101,0,90,1,0,0,120,1,0,0,135,1,0,0,150,1,0,0,166,1,0,0,
    240,1,0,0,183,1,0,0,200,1,0,0,207,2,0,0,48,0,0,0,122,0,0,0,77,0,0,0,90,0,0,0,
    131,2,0,0,241,1,0,0,156,2,0,0,199,2,0,0,99,0,0,0,203,0,0,0,155,0,0,0,3,0,0,0,
    4,0,0,0);

  begin with Image do begin
    Name := 'pedChipType'; Path := Name+'.pas';
    Pool := 11; Procs := 12; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 13; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 393;
    Imports[1].Target := 0;
    Imports[2].Target := 390;
    Imports[3].Target := 55;
    Imports[4].Target := 387;
  end end;

procedure Run394(var PC: Integer; const D: TDirectContext);
begin
  Run249(PC, D);
end;
end.
