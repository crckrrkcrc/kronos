unit ExAot777_bmpGrafic;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/bmpGrafic.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init777(var Image: TCodeModule);
procedure Run777(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot773_bmpGrafic;
procedure Init777(var Image: TCodeModule);
  const DataBytes: array[0..263] of Byte = (
    98,109,112,71,114,97,102,105,99,0,0,0,37,115,92,114,0,0,0,0,37,115,46,98,109,112,0,0,87,105,110,100,
    111,119,78,32,37,100,92,110,0,0,0,0,37,115,46,98,109,112,0,0,87,105,110,100,111,119,78,32,37,100,92,110,
    0,0,0,0,87,115,122,32,37,100,92,110,0,0,0,0,112,97,115,115,32,37,100,92,110,0,0,0,44,12,0,0,
    56,12,0,0,68,12,0,0,80,12,0,0,37,115,92,114,0,0,0,0,70,79,78,84,46,102,110,116,0,0,0,0,
    226,13,0,0,197,9,0,0,14,10,0,0,90,13,0,0,88,0,0,0,176,0,0,0,68,1,0,0,164,3,0,0,
    195,3,0,0,26,5,0,0,91,5,0,0,127,5,0,0,151,5,0,0,81,7,0,0,19,10,0,0,225,10,0,0,
    73,11,0,0,112,11,0,0,231,11,0,0,24,12,0,0,101,12,0,0,223,12,0,0,26,0,0,0,0,4,0,0,
    22,0,0,0,8,0,0,0,20,0,0,0,3,0,0,0,18,0,0,0,5,0,0,0,17,0,0,0,20,0,0,0,
    14,0,0,0,0,3,0,0);

  begin with Image do begin
    Name := 'bmpGrafic'; Path := Name+'.pas';
    Pool := 32; Procs := 22; Code := Procs;
    Multi := 6; Extra := 1828;
    Globals := 41; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 846;
    Imports[2].Target := 843;
    Imports[3].Target := 844;
    Imports[4].Target := 408;
    Imports[5].Target := 402;
    Imports[6].Target := 847;
    Imports[7].Target := 852;
    Imports[8].Target := 858;
    Imports[9].Target := 399;
  end end;

procedure Run777(var PC: Integer; const D: TDirectContext);
begin
  Run773(PC, D);
end;
end.
