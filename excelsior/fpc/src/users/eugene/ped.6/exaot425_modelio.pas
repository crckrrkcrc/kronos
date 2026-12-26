unit ExAot425_ModelIO;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/ModelIO.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init425(var Image: TCodeModule);
procedure Run425(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot401_ModelIO;
procedure Init425(var Image: TCodeModule);
  const DataBytes: array[0..155] of Byte = (
    77,111,100,101,108,73,79,0,240,197,210,197,208,207,204,206,197,206,193,32,196,201,206,193,205,201,222,197,211,203,193,209,
    32,208,193,205,209,212,216,44,32,207,222,197,206,216,32,214,193,204,216,46,46,46,0,0,82,101,97,100,105,110,103,32,
    109,111,100,101,108,32,45,32,118,101,114,115,105,111,110,32,99,111,110,102,108,105,99,116,46,0,0,0,169,4,0,0,
    11,3,0,0,76,2,0,0,226,3,0,0,64,0,0,0,130,0,0,0,66,0,0,0,41,1,0,0,63,1,0,0,
    178,1,0,0,140,1,0,0,64,2,0,0,0,3,0,0,5,3,0,0,204,3,0,0,160,3,0,0);

  begin with Image do begin
    Name := 'ModelIO'; Path := Name+'.pas';
    Pool := 23; Procs := 16; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 14; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 432;
    Imports[2].Target := 0;
    Imports[3].Target := 427;
    Imports[4].Target := 426;
    Imports[5].Target := 424;
    Imports[6].Target := 423;
  end end;

procedure Run425(var PC: Integer; const D: TDirectContext);
begin
  Run401(PC, D);
end;
end.
