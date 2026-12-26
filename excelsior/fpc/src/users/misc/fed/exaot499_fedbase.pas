unit ExAot499_fedBase;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from fed/fedBase.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init499(var Image: TCodeModule);
procedure Run499(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot262_fedBase;
procedure Init499(var Image: TCodeModule);
  const DataBytes: array[0..471] of Byte = (
    102,101,100,66,97,115,101,0,192,9,0,0,216,9,0,0,4,10,0,0,117,11,0,0,223,10,0,0,49,11,0,0,
    91,11,0,0,202,11,0,0,234,11,0,0,68,12,0,0,146,12,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    1,0,0,0,1,0,0,0,1,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0,3,0,0,0,3,0,0,0,
    3,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,
    2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,
    3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,
    3,0,0,0,3,0,0,0,2,0,0,0,2,0,0,0,3,0,0,0,3,0,0,0,2,0,0,0,2,0,0,0,
    3,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0,3,0,0,0,70,111,110,116,32,69,100,105,116,111,114,32,
    86,48,48,46,51,50,0,0,76,16,0,0,232,0,0,0,10,1,0,0,108,1,0,0,180,1,0,0,193,1,0,0,
    225,5,0,0,125,6,0,0,208,2,0,0,74,10,0,0,229,2,0,0,72,3,0,0,145,4,0,0,191,12,0,0,
    112,0,0,0,218,1,0,0,226,1,0,0,234,1,0,0,96,2,0,0,76,4,0,0,90,6,0,0,157,7,0,0,
    40,9,0,0,143,8,0,0,138,10,0,0,139,11,0,0,134,14,0,0,125,15,0,0,22,0,0,0,8,0,0,0,
    20,0,0,0,8,0,0,0,18,0,0,0,0,1,0,0,17,0,0,0,0,1,0,0,10,0,0,0,4,0,0,0,
    9,0,0,0,4,0,0,0,8,0,0,0,4,0,0,0,7,0,0,0,4,0,0,0,6,0,0,0,4,0,0,0,
    5,0,0,0,4,0,0,0,4,0,0,0,4,0,0,0,3,0,0,0,10,0,0,0);

  begin with Image do begin
    Name := 'fedBase'; Path := Name+'.pas';
    Pool := 66; Procs := 28; Code := Procs;
    Multi := 12; Extra := 566;
    Globals := 39; SetLength(Imports,15);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 131;
    Imports[1].Target := 46;
    Imports[2].Target := 37;
    Imports[3].Target := 72;
    Imports[4].Target := 36;
    Imports[5].Target := 132;
    Imports[6].Target := 128;
    Imports[7].Target := 130;
    Imports[8].Target := 129;
    Imports[9].Target := 35;
    Imports[10].Target := 55;
    Imports[11].Target := 56;
    Imports[12].Target := 67;
    Imports[13].Target := 66;
    Imports[14].Target := 68;
  end end;

procedure Run499(var PC: Integer; const D: TDirectContext);
begin
  Run262(PC, D);
end;
end.
