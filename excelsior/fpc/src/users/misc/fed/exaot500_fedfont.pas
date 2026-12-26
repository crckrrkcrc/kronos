unit ExAot500_fedFont;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from fed/fedFont.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init500(var Image: TCodeModule);
procedure Run500(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot263_fedFont;
procedure Init500(var Image: TCodeModule);
  const DataBytes: array[0..215] of Byte = (
    102,101,100,70,111,110,116,0,89,13,0,0,198,12,0,0,22,13,0,0,64,13,0,0,187,13,0,0,217,13,0,0,
    42,14,0,0,118,14,0,0,75,18,0,0,73,1,0,0,186,0,0,0,140,1,0,0,251,2,0,0,106,4,0,0,
    139,4,0,0,172,4,0,0,232,4,0,0,30,5,0,0,68,5,0,0,117,5,0,0,166,5,0,0,199,5,0,0,
    232,5,0,0,9,6,0,0,42,6,0,0,75,6,0,0,108,6,0,0,141,6,0,0,176,6,0,0,170,7,0,0,
    219,9,0,0,6,10,0,0,57,10,0,0,108,10,0,0,150,10,0,0,201,10,0,0,99,15,0,0,160,0,0,0,
    166,0,0,0,172,0,0,0,179,0,0,0,22,1,0,0,184,2,0,0,135,7,0,0,254,10,0,0,99,12,0,0,
    111,13,0,0,162,14,0,0,8,0,0,0,8,0,0,0,6,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'fedFont'; Path := Name+'.pas';
    Pool := 10; Procs := 40; Code := Procs;
    Multi := 2; Extra := 16;
    Globals := 19; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 37;
    Imports[2].Target := 129;
    Imports[3].Target := 35;
    Imports[4].Target := 55;
    Imports[5].Target := 56;
    Imports[6].Target := 68;
    Imports[7].Target := 66;
    Imports[8].Target := 67;
  end end;

procedure Run500(var PC: Integer; const D: TDirectContext);
begin
  Run263(PC, D);
end;
end.
