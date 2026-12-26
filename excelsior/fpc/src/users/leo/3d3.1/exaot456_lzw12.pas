unit ExAot456_LZW12;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from 3d3.1/LZW12.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init456(var Image: TCodeModule);
procedure Run456(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot257_LZW12;
procedure Init456(var Image: TCodeModule);
  const DataBytes: array[0..147] of Byte = (
    76,90,87,49,50,0,0,0,0,16,0,0,0,32,0,0,0,64,0,0,0,128,0,0,152,183,0,0,255,255,255,127,
    139,19,0,0,41,35,0,0,93,70,0,0,207,136,0,0,101,195,0,0,137,13,1,0,76,90,87,255,0,0,0,0,
    14,9,0,0,11,6,0,0,228,7,0,0,103,8,0,0,84,0,0,0,103,0,0,0,148,0,0,0,208,0,0,0,
    17,1,0,0,50,1,0,0,148,1,0,0,254,1,0,0,159,2,0,0,197,2,0,0,207,2,0,0,91,3,0,0,
    48,4,0,0,139,4,0,0,165,5,0,0,207,6,0,0,186,7,0,0);

  begin with Image do begin
    Name := 'LZW12'; Path := Name+'.pas';
    Pool := 16; Procs := 21; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 35; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 35;
    Imports[2].Target := 56;
    Imports[3].Target := 55;
    Imports[4].Target := 36;
  end end;

procedure Run456(var PC: Integer; const D: TDirectContext);
begin
  Run257(PC, D);
end;
end.
