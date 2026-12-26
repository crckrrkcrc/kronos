unit ExAot765_gph;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/gph.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init765(var Image: TCodeModule);
procedure Run765(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot755_gph;
procedure Init765(var Image: TCodeModule);
  const DataBytes: array[0..199] of Byte = (
    103,112,104,0,37,115,92,110,0,0,0,0,46,103,112,104,0,0,0,0,233,205,209,32,198,193,202,204,193,32,211,32,
    207,208,201,211,193,206,201,197,205,32,212,197,200,206,207,204,207,199,201,201,58,32,0,0,92,110,0,0,46,103,112,104,
    0,0,0,0,46,103,112,104,0,0,0,0,103,112,104,32,60,110,97,109,101,62,32,45,114,116,92,110,0,0,0,0,
    32,32,222,212,197,206,201,197,32,103,112,104,32,198,193,202,204,193,92,110,0,0,0,0,103,112,104,32,60,110,97,109,
    101,62,32,45,119,116,92,110,0,0,0,0,32,32,218,193,208,201,211,216,32,103,112,104,32,198,193,202,204,193,92,110,
    0,0,0,0,4,0,0,0,5,0,0,0,4,0,0,0,4,0,0,0,4,0,0,0,3,0,0,0,4,0,0,0,
    2,0,0,0,11,0,0,0);

  begin with Image do begin
    Name := 'gph'; Path := Name+'.pas';
    Pool := 41; Procs := 1; Code := Procs;
    Multi := 4; Extra := 23;
    Globals := 21; SetLength(Imports,13);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 848;
    Imports[1].Target := 852;
    Imports[2].Target := 629;
    Imports[3].Target := 628;
    Imports[4].Target := 851;
    Imports[5].Target := 850;
    Imports[6].Target := 635;
    Imports[7].Target := 55;
    Imports[8].Target := 633;
    Imports[9].Target := 845;
    Imports[10].Target := 847;
    Imports[11].Target := 631;
    Imports[12].Target := 630;
  end end;

procedure Run765(var PC: Integer; const D: TDirectContext);
begin
  Run755(PC, D);
end;
end.
