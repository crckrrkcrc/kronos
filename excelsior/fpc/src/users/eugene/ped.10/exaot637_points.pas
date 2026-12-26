unit ExAot637_Points;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/Points.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init637(var Image: TCodeModule);
procedure Run637(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot560_Points;
procedure Init637(var Image: TCodeModule);
  const DataBytes: array[0..83] of Byte = (
    80,111,105,110,116,115,0,0,37,52,100,0,185,3,0,0,89,0,0,0,87,1,0,0,123,1,0,0,220,1,0,0,
    51,2,0,0,156,2,0,0,236,2,0,0,79,3,0,0,143,3,0,0,67,3,0,0,48,0,0,0,10,0,0,0,
    232,3,0,0,6,0,0,0,100,0,0,0,2,0,0,0,100,0,0,0);

  begin with Image do begin
    Name := 'Points'; Path := Name+'.pas';
    Pool := 3; Procs := 12; Code := Procs;
    Multi := 3; Extra := 1200;
    Globals := 22; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 846;
    Imports[1].Target := 732;
    Imports[2].Target := 854;
    Imports[3].Target := 644;
    Imports[4].Target := 55;
    Imports[5].Target := 633;
    Imports[6].Target := 627;
  end end;

procedure Run637(var PC: Integer; const D: TDirectContext);
begin
  Run560(PC, D);
end;
end.
