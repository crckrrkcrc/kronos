unit ExAot670_pedTopology;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.9/pedTopology.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init670(var Image: TCodeModule);
procedure Run670(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot623_pedTopology;
procedure Init670(var Image: TCodeModule);
  const DataBytes: array[0..151] of Byte = (
    112,101,100,84,111,112,111,108,111,103,121,0,237,12,0,0,216,1,0,0,232,1,0,0,8,4,0,0,47,4,0,0,
    62,4,0,0,113,4,0,0,199,4,0,0,77,4,0,0,16,5,0,0,175,7,0,0,175,8,0,0,175,9,0,0,
    88,10,0,0,180,10,0,0,204,6,0,0,194,11,0,0,12,7,0,0,140,0,0,0,86,1,0,0,16,2,0,0,
    223,2,0,0,64,3,0,0,116,3,0,0,130,5,0,0,75,6,0,0,124,7,0,0,136,7,0,0,157,7,0,0,
    136,9,0,0,157,9,0,0,134,10,0,0,243,10,0,0,0,11,0,0,13,11,0,0);

  begin with Image do begin
    Name := 'pedTopology'; Path := Name+'.pas';
    Pool := 3; Procs := 35; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 51; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 740;
    Imports[1].Target := 854;
    Imports[2].Target := 55;
    Imports[3].Target := 853;
    Imports[4].Target := 667;
  end end;

procedure Run670(var PC: Integer; const D: TDirectContext);
begin
  Run623(PC, D);
end;
end.
