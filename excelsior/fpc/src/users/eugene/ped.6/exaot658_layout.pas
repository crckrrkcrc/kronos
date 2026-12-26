unit ExAot658_Layout;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/Layout.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init658(var Image: TCodeModule);
procedure Run658(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot611_Layout;
procedure Init658(var Image: TCodeModule);
  const DataBytes: array[0..287] of Byte = (
    76,97,121,111,117,116,0,0,115,1,0,0,212,1,0,0,212,1,0,0,212,1,0,0,119,1,0,0,127,1,0,0,
    138,1,0,0,146,1,0,0,157,1,0,0,165,1,0,0,176,1,0,0,184,1,0,0,203,1,0,0,195,1,0,0,
    104,6,0,0,184,5,0,0,184,5,0,0,184,5,0,0,121,5,0,0,126,5,0,0,134,5,0,0,139,5,0,0,
    147,5,0,0,152,5,0,0,160,5,0,0,165,5,0,0,178,5,0,0,173,5,0,0,75,5,0,0,254,4,0,0,
    254,4,0,0,254,4,0,0,191,4,0,0,196,4,0,0,204,4,0,0,209,4,0,0,217,4,0,0,222,4,0,0,
    230,4,0,0,235,4,0,0,248,4,0,0,243,4,0,0,67,114,101,97,116,105,110,103,32,102,114,111,110,116,46,46,
    46,0,0,0,76,97,121,111,117,116,105,110,103,46,46,46,0,0,0,0,67,111,109,101,32,98,97,99,107,46,46,46,
    0,0,0,0,50,8,0,0,143,7,0,0,52,0,0,0,136,0,0,0,172,0,0,0,38,1,0,0,10,2,0,0,
    92,3,0,0,98,3,0,0,210,3,0,0,133,4,0,0,145,6,0,0,111,6,0,0,4,0,0,0,32,0,0,0);

  begin with Image do begin
    Name := 'Layout'; Path := Name+'.pas';
    Pool := 57; Procs := 13; Code := Procs;
    Multi := 1; Extra := 32;
    Globals := 47; SetLength(Imports,15);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 433;
    Imports[1].Target := 426;
    Imports[2].Target := 427;
    Imports[3].Target := 653;
    Imports[4].Target := 659;
    Imports[5].Target := 442;
    Imports[6].Target := 441;
    Imports[7].Target := 851;
    Imports[8].Target := 440;
    Imports[9].Target := 846;
    Imports[10].Target := 847;
    Imports[11].Target := 0;
    Imports[12].Target := 431;
    Imports[13].Target := 438;
    Imports[14].Target := 423;
  end end;

procedure Run658(var PC: Integer; const D: TDirectContext);
begin
  Run611(PC, D);
end;
end.
