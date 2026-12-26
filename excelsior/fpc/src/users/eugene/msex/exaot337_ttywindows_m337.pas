unit ExAot337_ttyWindows_m337;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from msex/ttyWindows.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init337(var Image: TCodeModule);
procedure Run337(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot236_ttyWindows;
procedure Init337(var Image: TCodeModule);
  const DataBytes: array[0..435] of Byte = (
    116,116,121,87,105,110,100,111,119,115,0,0,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    0,0,0,0,0,0,0,0,174,24,0,0,195,24,0,0,29,26,0,0,39,26,0,0,0,0,0,0,37,115,0,0,
    17,39,0,0,189,13,0,0,195,13,0,0,75,14,0,0,125,14,0,0,171,14,0,0,183,14,0,0,255,16,0,0,
    9,15,0,0,42,22,0,0,150,22,0,0,255,14,0,0,88,23,0,0,190,1,0,0,170,23,0,0,231,23,0,0,
    228,34,0,0,236,36,0,0,154,36,0,0,170,36,0,0,149,34,0,0,170,27,0,0,106,29,0,0,95,30,0,0,
    190,31,0,0,124,24,0,0,243,25,0,0,116,33,0,0,27,38,0,0,19,19,0,0,99,37,0,0,64,37,0,0,
    206,37,0,0,245,37,0,0,134,37,0,0,170,37,0,0,5,18,0,0,29,21,0,0,193,21,0,0,202,20,0,0,
    160,20,0,0,59,23,0,0,44,1,0,0,51,1,0,0,57,1,0,0,70,1,0,0,83,1,0,0,162,1,0,0,
    41,2,0,0,127,2,0,0,1,3,0,0,37,3,0,0,109,3,0,0,113,4,0,0,0,5,0,0,238,5,0,0,
    32,6,0,0,193,6,0,0,118,8,0,0,178,8,0,0,241,8,0,0,207,9,0,0,242,10,0,0,2,13,0,0,
    47,14,0,0,207,17,0,0,219,17,0,0,88,21,0,0,205,26,0,0,141,28,0,0,167,34,0,0,205,34,0,0,
    145,36,0,0,80,38,0,0,68,38,0,0,6,0,0,0,3,0,0,0);

  begin with Image do begin
    Name := 'ttyWindows'; Path := Name+'.pas';
    Pool := 32; Procs := 75; Code := Procs;
    Multi := 1; Extra := 3;
    Globals := 25; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 38;
    Imports[2].Target := 33;
    Imports[3].Target := 55;
    Imports[4].Target := 56;
    Imports[5].Target := 35;
    Imports[6].Target := 34;
    Imports[7].Target := 7;
  end end;

procedure Run337(var PC: Integer; const D: TDirectContext);
begin
  Run236(PC, D);
end;
end.
