unit ExAot455_Foto;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from 3d3.1/Foto.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init455(var Image: TCodeModule);
procedure Run455(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot256_Foto;
procedure Init455(var Image: TCodeModule);
  const DataBytes: array[0..183] of Byte = (
    70,111,116,111,0,0,0,0,114,119,0,0,114,119,0,0,114,119,0,0,0,0,0,0,0,0,0,0,37,100,32,37,
    100,32,37,100,32,37,100,92,110,0,0,0,0,0,0,0,114,119,0,0,114,0,0,0,115,104,111,119,58,32,37,100,
    32,37,100,32,37,100,32,37,100,92,110,0,115,104,111,119,58,32,37,100,32,37,100,32,37,100,32,37,100,92,110,0,
    0,0,0,0,114,119,0,0,104,7,0,0,28,3,0,0,116,5,0,0,56,0,0,0,97,0,0,0,143,0,0,0,
    151,0,0,0,159,0,0,0,166,0,0,0,173,0,0,0,4,1,0,0,68,1,0,0,160,1,0,0,220,1,0,0,
    8,0,0,0,0,8,0,0,7,0,0,0,64,0,0,0,4,0,0,0,13,0,0,0);

  begin with Image do begin
    Name := 'Foto'; Path := Name+'.pas';
    Pool := 26; Procs := 14; Code := Procs;
    Multi := 3; Extra := 2125;
    Globals := 28; SetLength(Imports,13);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 41;
    Imports[1].Target := 34;
    Imports[2].Target := 35;
    Imports[3].Target := 55;
    Imports[4].Target := 56;
    Imports[5].Target := 37;
    Imports[6].Target := 36;
    Imports[7].Target := 456;
    Imports[8].Target := 67;
    Imports[9].Target := 128;
    Imports[10].Target := 68;
    Imports[11].Target := 130;
    Imports[12].Target := 66;
  end end;

procedure Run455(var PC: Integer; const D: TDirectContext);
begin
  Run256(PC, D);
end;
end.
