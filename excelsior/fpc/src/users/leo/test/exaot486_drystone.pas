unit ExAot486_dryStone;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from test/dryStone.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init486(var Image: TCodeModule);
procedure Run486(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot153_dryStone;
procedure Init486(var Image: TCodeModule);
  const DataBytes: array[0..215] of Byte = (
    100,114,121,83,116,111,110,101,0,0,0,0,12,1,0,0,16,1,0,0,30,1,0,0,42,1,0,0,34,1,0,0,
    68,72,82,89,83,84,79,78,69,32,80,82,79,71,82,65,77,44,32,83,79,77,69,32,83,84,82,73,78,71,0,0,
    68,72,82,89,83,84,79,78,69,32,80,82,79,71,82,65,77,44,32,50,39,78,68,32,83,84,82,73,78,71,0,0,
    148,5,0,0,86,5,0,0,80,0,0,0,96,0,0,0,106,0,0,0,43,1,0,0,135,0,0,0,238,0,0,0,
    157,0,0,0,218,0,0,0,232,0,0,0,244,1,0,0,58,1,0,0,155,1,0,0,172,1,0,0,4,2,0,0,
    224,2,0,0,109,5,0,0,110,5,0,0,123,5,0,0,14,0,0,0,0,4,0,0,13,0,0,0,12,0,0,0,
    12,0,0,0,12,0,0,0,9,0,0,0,41,10,0,0,8,0,0,0,51,0,0,0);

  begin with Image do begin
    Name := 'dryStone'; Path := Name+'.pas';
    Pool := 24; Procs := 20; Code := Procs;
    Multi := 5; Extra := 3700;
    Globals := 21; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run486(var PC: Integer; const D: TDirectContext);
begin
  Run153(PC, D);
end;
end.
