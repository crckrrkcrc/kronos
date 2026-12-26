unit ExAot633_Model;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/Model.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init633(var Image: TCodeModule);
procedure Run633(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot556_Model;
procedure Init633(var Image: TCodeModule);
  const DataBytes: array[0..231] of Byte = (
    77,111,100,101,108,0,0,0,121,2,0,0,123,2,0,0,125,2,0,0,127,2,0,0,129,2,0,0,136,2,0,0,
    131,2,0,0,133,2,0,0,42,3,0,0,134,3,0,0,116,3,0,0,134,3,0,0,97,3,0,0,134,3,0,0,
    134,3,0,0,59,3,0,0,177,3,0,0,238,3,0,0,238,3,0,0,191,3,0,0,172,3,0,0,211,3,0,0,
    199,3,0,0,215,3,0,0,45,4,0,0,70,4,0,0,83,4,0,0,96,4,0,0,109,4,0,0,170,4,0,0,
    122,4,0,0,135,4,0,0,171,4,0,0,96,0,0,0,103,0,0,0,113,0,0,0,122,0,0,0,140,0,0,0,
    81,1,0,0,193,0,0,0,113,1,0,0,49,2,0,0,179,1,0,0,0,2,0,0,101,2,0,0,105,2,0,0,
    148,2,0,0,235,2,0,0,13,3,0,0,242,3,0,0,28,4,0,0,148,0,0,0,185,0,0,0,18,1,0,0,
    143,2,0,0,139,3,0,0);

  begin with Image do begin
    Name := 'Model'; Path := Name+'.pas';
    Pool := 34; Procs := 24; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 12; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 851;
    Imports[1].Target := 850;
    Imports[2].Target := 854;
    Imports[3].Target := 853;
    Imports[4].Target := 55;
  end end;

procedure Run633(var PC: Integer; const D: TDirectContext);
begin
  Run556(PC, D);
end;
end.
