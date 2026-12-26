unit ExAot392_VG_m392;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/VG.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init392(var Image: TCodeModule);
procedure Run392(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot247_VG;
procedure Init392(var Image: TCodeModule);
  const DataBytes: array[0..191] of Byte = (
    86,71,0,0,162,11,0,0,192,0,0,0,151,0,0,0,180,0,0,0,207,0,0,0,21,1,0,0,42,1,0,0,
    138,1,0,0,40,2,0,0,197,2,0,0,73,3,0,0,203,3,0,0,1,4,0,0,47,5,0,0,92,4,0,0,
    196,5,0,0,50,8,0,0,40,8,0,0,65,8,0,0,119,8,0,0,61,9,0,0,211,8,0,0,94,9,0,0,
    140,0,0,0,146,9,0,0,246,9,0,0,40,10,0,0,8,10,0,0,234,1,0,0,249,1,0,0,135,2,0,0,
    150,2,0,0,14,3,0,0,188,10,0,0,161,11,0,0,14,0,0,0,64,0,0,0,13,0,0,0,64,0,0,0,
    12,0,0,0,64,0,0,0,7,0,0,0,16,0,0,0,6,0,0,0,48,0,0,0,2,0,0,0,24,0,0,0);

  begin with Image do begin
    Name := 'VG'; Path := Name+'.pas';
    Pool := 1; Procs := 35; Code := Procs;
    Multi := 6; Extra := 280;
    Globals := 29; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 7;
    Imports[2].Target := 68;
    Imports[3].Target := 130;
    Imports[4].Target := 36;
    Imports[5].Target := 41;
    Imports[6].Target := 66;
    Imports[7].Target := 43;
    Imports[8].Target := 34;
    Imports[9].Target := 55;
    Imports[10].Target := 391;
  end end;

procedure Run392(var PC: Integer; const D: TDirectContext);
begin
  Run247(PC, D);
end;
end.
