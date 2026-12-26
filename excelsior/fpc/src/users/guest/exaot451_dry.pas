unit ExAot451_dry;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from guest/dry.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init451(var Image: TCodeModule);
procedure Run451(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot159_dry;
procedure Init451(var Image: TCodeModule);
  const DataBytes: array[0..247] of Byte = (
    100,114,121,0,68,72,82,89,83,84,79,78,69,32,80,82,79,71,82,65,77,44,32,83,79,77,69,32,83,84,82,73,
    78,71,0,0,68,72,82,89,83,84,79,78,69,32,80,82,79,71,82,65,77,59,32,50,39,78,68,32,83,84,82,73,
    78,71,0,0,68,114,121,115,116,111,110,101,32,116,105,109,101,32,102,111,114,32,37,100,32,112,97,115,115,101,115,32,
    61,32,37,46,50,102,92,110,0,0,0,0,84,104,105,115,32,109,97,99,104,105,110,101,32,98,101,110,99,104,109,97,
    114,107,115,32,97,116,32,37,100,32,100,114,121,115,116,111,110,101,115,47,115,101,99,111,110,100,32,92,110,0,0,0,
    212,1,0,0,216,1,0,0,230,1,0,0,242,1,0,0,234,1,0,0,170,2,0,0,72,2,0,0,89,2,0,0,
    58,1,0,0,118,1,0,0,142,1,0,0,162,1,0,0,178,1,0,0,184,1,0,0,243,1,0,0,2,2,0,0,
    52,0,0,0,156,2,0,0,7,0,0,0,144,10,0,0,6,0,0,0,52,0,0,0);

  begin with Image do begin
    Name := 'dry'; Path := Name+'.pas';
    Pool := 45; Procs := 13; Code := Procs;
    Multi := 2; Extra := 2756;
    Globals := 19; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 36;
    Imports[1].Target := 41;
    Imports[2].Target := 43;
    Imports[3].Target := 37;
  end end;

procedure Run451(var PC: Integer; const D: TDirectContext);
begin
  Run159(PC, D);
end;
end.
