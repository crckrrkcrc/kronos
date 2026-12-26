unit ExAot652_BRDout;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/BRDout.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init652(var Image: TCodeModule);
procedure Run652(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot604_BRDout;
procedure Init652(var Image: TCodeModule);
  const DataBytes: array[0..131] of Byte = (
    66,82,68,111,117,116,0,0,247,215,197,196,201,212,197,32,203,207,204,201,222,197,211,212,215,207,32,211,204,207,197,215,
    32,215,32,208,204,193,212,197,58,32,0,0,92,110,0,0,238,197,32,208,207,206,209,204,46,32,0,0,37,115,46,98,
    114,100,0,0,164,3,0,0,38,2,0,0,40,0,0,0,96,0,0,0,131,0,0,0,161,0,0,0,229,0,0,0,
    103,1,0,0,188,1,0,0,145,3,0,0,11,0,0,0,0,1,0,0,10,0,0,0,8,0,0,0,6,0,0,0,
    0,4,0,0);

  begin with Image do begin
    Name := 'BRDout'; Path := Name+'.pas';
    Pool := 17; Procs := 10; Code := Procs;
    Multi := 3; Extra := 1288;
    Globals := 27; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 845;
    Imports[2].Target := 843;
    Imports[3].Target := 847;
    Imports[4].Target := 848;
    Imports[5].Target := 846;
    Imports[6].Target := 844;
    Imports[7].Target := 426;
    Imports[8].Target := 423;
  end end;

procedure Run652(var PC: Integer; const D: TDirectContext);
begin
  Run604(PC, D);
end;
end.
