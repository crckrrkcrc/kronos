unit ExAot440_pedScreen;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/pedScreen.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init440(var Image: TCodeModule);
procedure Run440(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot417_pedScreen;
procedure Init440(var Image: TCodeModule);
  const DataBytes: array[0..423] of Byte = (
    112,101,100,83,99,114,101,101,110,0,0,0,204,3,0,0,14,4,0,0,84,4,0,0,150,4,0,0,84,6,0,0,
    100,6,0,0,116,6,0,0,202,6,0,0,227,6,0,0,2,7,0,0,47,14,0,0,48,14,0,0,94,14,0,0,
    140,14,0,0,186,14,0,0,240,197,210,197,208,207,204,206,197,206,193,32,196,201,206,193,205,201,222,197,211,203,193,209,
    32,208,193,205,209,212,216,44,32,207,222,197,206,216,32,214,193,204,216,46,46,46,0,0,240,197,210,197,208,207,204,206,
    197,206,193,32,196,201,206,193,205,201,222,197,211,203,193,209,32,208,193,205,209,212,216,44,32,207,222,197,206,216,32,214,
    193,204,216,46,46,46,0,0,0,0,0,0,240,197,210,197,208,207,204,206,197,206,193,32,196,201,206,193,205,201,222,197,
    211,203,193,209,32,208,193,205,209,212,216,44,32,207,222,197,206,216,32,214,193,204,216,46,46,46,0,0,37,115,0,0,
    177,29,0,0,80,25,0,0,86,27,0,0,128,27,0,0,196,26,0,0,175,27,0,0,231,27,0,0,77,28,0,0,
    153,28,0,0,75,29,0,0,109,29,0,0,143,29,0,0,253,28,0,0,31,28,0,0,192,0,0,0,218,0,0,0,
    231,0,0,0,105,1,0,0,254,1,0,0,225,2,0,0,30,3,0,0,178,3,0,0,249,4,0,0,35,5,0,0,
    112,5,0,0,163,5,0,0,224,5,0,0,29,6,0,0,38,7,0,0,130,7,0,0,227,7,0,0,185,7,0,0,
    193,11,0,0,158,12,0,0,48,13,0,0,49,15,0,0,191,15,0,0,124,16,0,0,229,18,0,0,22,17,0,0,
    226,17,0,0,135,22,0,0,54,23,0,0,160,23,0,0,27,24,0,0,150,24,0,0,184,24,0,0,227,26,0,0,
    3,0,0,0,6,0,0,0);

  begin with Image do begin
    Name := 'pedScreen'; Path := Name+'.pas';
    Pool := 56; Procs := 48; Code := Procs;
    Multi := 1; Extra := 6;
    Globals := 19; SetLength(Imports,12);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 34;
    Imports[1].Target := 427;
    Imports[2].Target := 55;
    Imports[3].Target := 432;
    Imports[4].Target := 426;
    Imports[5].Target := 429;
    Imports[6].Target := 430;
    Imports[7].Target := 443;
    Imports[8].Target := 0;
    Imports[9].Target := 431;
    Imports[10].Target := 438;
    Imports[11].Target := 423;
  end end;

procedure Run440(var PC: Integer; const D: TDirectContext);
begin
  Run417(PC, D);
end;
end.
