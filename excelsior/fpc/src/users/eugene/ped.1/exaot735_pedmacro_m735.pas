unit ExAot735_pedMacro_m735;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.1/pedMacro.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init735(var Image: TCodeModule);
procedure Run735(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot421_pedMacro;
procedure Init735(var Image: TCodeModule);
  const DataBytes: array[0..55] of Byte = (
    112,101,100,77,97,99,114,111,0,0,0,0,159,5,0,0,126,3,0,0,83,4,0,0,197,4,0,0,170,3,0,0,
    28,0,0,0,123,0,0,0,9,0,0,0,11,0,0,0,2,0,0,0,80,70,0,0);

  begin with Image do begin
    Name := 'pedMacro'; Path := Name+'.pas';
    Pool := 3; Procs := 7; Code := Procs;
    Multi := 2; Extra := 18011;
    Globals := 13; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 623;
    Imports[1].Target := 620;
  end end;

procedure Run735(var PC: Integer; const D: TDirectContext);
begin
  Run421(PC, D);
end;
end.
