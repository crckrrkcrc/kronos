unit ExAot305_coIO;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86o/coIO.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init305(var Image: TCodeModule);
procedure Run305(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot204_coIO;
procedure Init305(var Image: TCodeModule);
  const DataBytes: array[0..255] of Byte = (
    99,111,73,79,0,0,0,0,34,37,115,34,58,32,37,37,115,0,0,0,37,115,0,0,0,0,0,0,114,0,0,0,
    114,0,0,0,0,0,0,0,37,115,46,100,0,0,0,0,37,115,46,109,0,0,0,0,37,115,46,115,121,109,0,0,
    37,115,46,115,121,109,0,0,104,119,0,0,37,115,46,114,101,102,0,0,104,119,0,0,37,115,46,99,111,100,0,0,
    104,119,0,0,37,115,46,99,111,100,0,0,119,0,0,0,211,2,0,0,245,2,0,0,245,2,0,0,23,3,0,0,
    29,3,0,0,63,3,0,0,101,3,0,0,139,3,0,0,177,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    87,65,82,78,73,78,71,58,32,34,37,115,34,32,37,37,115,0,0,0,37,115,0,0,114,119,0,0,0,0,0,0,
    17,6,0,0,155,2,0,0,220,3,0,0,109,5,0,0,141,4,0,0,64,0,0,0,134,0,0,0,194,0,0,0,
    44,1,0,0,171,1,0,0,176,1,0,0,26,2,0,0,68,2,0,0,189,4,0,0,243,4,0,0,65,5,0,0);

  begin with Image do begin
    Name := 'coIO'; Path := Name+'.pas';
    Pool := 48; Procs := 16; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 13; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 64;
    Imports[2].Target := 38;
    Imports[3].Target := 36;
    Imports[4].Target := 34;
    Imports[5].Target := 32;
    Imports[6].Target := 331;
  end end;

procedure Run305(var PC: Integer; const D: TDirectContext);
begin
  Run204(PC, D);
end;
end.
