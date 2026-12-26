unit ExAot659_Points;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/Points.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init659(var Image: TCodeModule);
procedure Run659(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot612_Points;
procedure Init659(var Image: TCodeModule);
  const DataBytes: array[0..127] of Byte = (
    80,111,105,110,116,115,0,0,80,111,105,110,116,115,32,116,97,98,108,101,32,111,118,101,114,102,108,111,119,0,0,0,
    37,52,100,0,161,3,0,0,196,0,0,0,148,1,0,0,185,1,0,0,230,1,0,0,19,2,0,0,95,2,0,0,
    178,2,0,0,248,2,0,0,75,3,0,0,158,3,0,0,63,3,0,0,60,0,0,0,145,0,0,0,157,0,0,0,
    10,0,0,0,128,0,0,0,8,0,0,0,13,0,0,0,5,0,0,0,144,1,0,0,2,0,0,0,100,0,0,0);

  begin with Image do begin
    Name := 'Points'; Path := Name+'.pas';
    Pool := 9; Procs := 15; Code := Procs;
    Multi := 4; Extra := 641;
    Globals := 29; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 653;
    Imports[1].Target := 432;
    Imports[2].Target := 427;
    Imports[3].Target := 440;
    Imports[4].Target := 846;
    Imports[5].Target := 443;
    Imports[6].Target := 847;
    Imports[7].Target := 0;
    Imports[8].Target := 431;
    Imports[9].Target := 423;
    Imports[10].Target := 438;
  end end;

procedure Run659(var PC: Integer; const D: TDirectContext);
begin
  Run612(PC, D);
end;
end.
