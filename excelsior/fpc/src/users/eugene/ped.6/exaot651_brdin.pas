unit ExAot651_BRDin;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/BRDin.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init651(var Image: TCodeModule);
procedure Run651(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot603_BRDin;
procedure Init651(var Image: TCodeModule);
  const DataBytes: array[0..183] of Byte = (
    66,82,68,105,110,0,0,0,85,110,100,101,102,105,110,101,100,32,109,97,115,107,32,37,98,98,46,32,73,103,110,111,
    114,101,100,46,92,110,0,0,73,108,108,101,103,97,108,32,102,105,108,101,32,115,116,114,117,99,116,117,114,101,46,0,
    46,46,102,114,101,101,46,46,0,0,0,0,247,215,197,196,201,212,197,32,203,207,204,201,222,197,211,212,215,207,32,211,
    204,207,197,215,32,215,32,208,204,193,212,197,58,32,0,0,92,110,0,0,238,197,32,208,207,206,209,204,46,32,0,0,
    37,115,46,98,114,100,0,0,119,2,0,0,154,1,0,0,24,0,0,0,79,0,0,0,126,0,0,0,96,2,0,0,
    11,0,0,0,0,1,0,0,10,0,0,0,8,0,0,0,6,0,0,0,0,4,0,0);

  begin with Image do begin
    Name := 'BRDin'; Path := Name+'.pas';
    Pool := 34; Procs := 6; Code := Procs;
    Multi := 3; Extra := 1288;
    Globals := 29; SetLength(Imports,12);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 845;
    Imports[2].Target := 843;
    Imports[3].Target := 847;
    Imports[4].Target := 848;
    Imports[5].Target := 846;
    Imports[6].Target := 844;
    Imports[7].Target := 434;
    Imports[8].Target := 426;
    Imports[9].Target := 0;
    Imports[10].Target := 427;
    Imports[11].Target := 423;
  end end;

procedure Run651(var PC: Integer; const D: TDirectContext);
begin
  Run603(PC, D);
end;
end.
