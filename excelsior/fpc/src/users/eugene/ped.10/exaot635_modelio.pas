unit ExAot635_ModelIO;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/ModelIO.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init635(var Image: TCodeModule);
procedure Run635(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot558_ModelIO;
procedure Init635(var Image: TCodeModule);
  const DataBytes: array[0..155] of Byte = (
    77,111,100,101,108,73,79,0,82,101,97,100,105,110,103,32,109,111,100,101,108,32,45,32,118,101,114,115,105,111,110,32,
    99,111,110,102,108,105,99,116,46,0,0,0,238,197,211,207,207,212,215,197,212,211,212,215,201,197,32,215,197,210,211,201,
    202,32,208,210,201,32,222,212,197,206,201,201,201,32,205,207,196,197,204,201,46,0,0,0,211,4,0,0,144,3,0,0,
    81,2,0,0,248,2,0,0,177,3,0,0,60,0,0,0,62,0,0,0,128,0,0,0,59,1,0,0,80,1,0,0,
    154,1,0,0,194,1,0,0,48,2,0,0,237,2,0,0,242,2,0,0,3,0,0,0,184,11,0,0);

  begin with Image do begin
    Name := 'ModelIO'; Path := Name+'.pas';
    Pool := 22; Procs := 15; Code := Procs;
    Multi := 1; Extra := 3000;
    Globals := 18; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 854;
    Imports[1].Target := 852;
    Imports[2].Target := 851;
    Imports[3].Target := 850;
    Imports[4].Target := 853;
    Imports[5].Target := 634;
    Imports[6].Target := 55;
    Imports[7].Target := 633;
  end end;

procedure Run635(var PC: Integer; const D: TDirectContext);
begin
  Run558(PC, D);
end;
end.
