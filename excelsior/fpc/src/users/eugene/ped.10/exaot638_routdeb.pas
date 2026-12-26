unit ExAot638_RoutDeb;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/RoutDeb.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init638(var Image: TCodeModule);
procedure Run638(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot561_RoutDeb;
procedure Init638(var Image: TCodeModule);
  const DataBytes: array[0..115] of Byte = (
    82,111,117,116,68,101,98,0,32,32,108,97,121,111,117,116,32,112,114,111,99,101,115,32,102,111,114,32,115,105,103,110,
    97,108,32,37,115,0,0,0,42,42,42,42,42,0,0,0,57,2,0,0,62,2,0,0,67,2,0,0,72,2,0,0,
    77,2,0,0,82,2,0,0,87,2,0,0,92,2,0,0,97,2,0,0,102,2,0,0,13,10,0,0,203,2,0,0,
    113,0,0,0,246,1,0,0,137,2,0,0,24,0,0,0,70,0,0,0);

  begin with Image do begin
    Name := 'RoutDeb'; Path := Name+'.pas';
    Pool := 23; Procs := 6; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 12; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 854;
    Imports[1].Target := 845;
    Imports[2].Target := 644;
    Imports[3].Target := 627;
    Imports[4].Target := 846;
    Imports[5].Target := 847;
    Imports[6].Target := 55;
    Imports[7].Target := 633;
  end end;

procedure Run638(var PC: Integer; const D: TDirectContext);
begin
  Run561(PC, D);
end;
end.
