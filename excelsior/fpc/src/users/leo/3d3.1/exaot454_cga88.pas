unit ExAot454_CGA88;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from 3d3.1/CGA88.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init454(var Image: TCodeModule);
procedure Run454(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot255_CGA88;
procedure Init454(var Image: TCodeModule);
  const DataBytes: array[0..219] of Byte = (
    67,71,65,56,56,0,0,0,50,0,0,0,67,0,0,0,54,0,0,0,58,0,0,0,62,0,0,0,0,0,0,0,
    1,0,0,0,2,0,0,0,6,0,0,0,4,0,0,0,7,0,0,0,3,0,0,0,5,0,0,0,172,2,0,0,
    172,2,0,0,172,2,0,0,179,2,0,0,196,2,0,0,213,2,0,0,160,2,0,0,30,1,0,0,78,1,0,0,
    165,1,0,0,251,1,0,0,30,1,0,0,165,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,
    91,2,0,0,91,2,0,0,91,2,0,0,99,2,0,0,117,2,0,0,135,2,0,0,134,3,0,0,74,0,0,0,
    28,0,0,0,79,0,0,0,115,0,0,0,232,2,0,0,18,3,0,0,12,0,0,0,16,0,0,0,10,0,0,0,
    16,0,0,0,8,0,0,0,16,0,0,0,6,0,0,0,16,0,0,0,4,0,0,0,10,0,0,0);

  begin with Image do begin
    Name := 'CGA88'; Path := Name+'.pas';
    Pool := 38; Procs := 7; Code := Procs;
    Multi := 5; Extra := 74;
    Globals := 26; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 35;
    Imports[2].Target := 55;
    Imports[3].Target := 130;
    Imports[4].Target := 67;
    Imports[5].Target := 68;
    Imports[6].Target := 128;
    Imports[7].Target := 66;
  end end;

procedure Run454(var PC: Integer; const D: TDirectContext);
begin
  Run255(PC, D);
end;
end.
