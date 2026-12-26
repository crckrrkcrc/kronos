unit ExAot634_ModelFS;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/ModelFS.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init634(var Image: TCodeModule);
procedure Run634(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot557_ModelFS;
procedure Init634(var Image: TCodeModule);
  const DataBytes: array[0..203] of Byte = (
    77,111,100,101,108,70,83,0,240,210,201,32,222,212,197,206,201,201,32,198,193,202,204,193,32,0,0,0,240,210,201,32,
    218,193,208,201,211,201,32,198,193,202,204,193,32,0,0,0,240,210,201,32,207,212,203,210,217,212,201,201,32,198,193,202,
    204,193,32,0,240,210,201,32,211,207,218,196,193,206,201,201,32,198,193,202,204,193,32,0,240,210,201,32,218,193,203,210,
    217,212,201,201,32,198,193,202,204,193,32,0,32,58,0,0,118,0,0,0,133,0,0,0,148,0,0,0,163,0,0,0,
    178,0,0,0,7,4,0,0,26,1,0,0,107,1,0,0,234,1,0,0,137,2,0,0,122,3,0,0,126,3,0,0,
    128,3,0,0,48,0,0,0,57,0,0,0,75,0,0,0,96,0,0,0,6,0,0,0,100,0,0,0,4,0,0,0,
    21,0,0,0,3,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'ModelFS'; Path := Name+'.pas';
    Pool := 33; Procs := 12; Code := Procs;
    Multi := 3; Extra := 129;
    Globals := 20; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 854;
    Imports[1].Target := 853;
    Imports[2].Target := 851;
    Imports[3].Target := 850;
    Imports[4].Target := 852;
    Imports[5].Target := 844;
    Imports[6].Target := 843;
  end end;

procedure Run634(var PC: Integer; const D: TDirectContext);
begin
  Run557(PC, D);
end;
end.
