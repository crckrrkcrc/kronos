unit ExAot396_ModelFS_m396;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/ModelFS.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init396(var Image: TCodeModule);
procedure Run396(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot242_ModelFS;
procedure Init396(var Image: TCodeModule);
  const DataBytes: array[0..131] of Byte = (
    77,111,100,101,108,70,83,0,73,79,32,101,114,114,111,114,44,32,102,105,108,101,32,34,37,115,34,44,32,37,115,46,
    0,0,0,0,37,115,46,109,100,108,0,0,114,0,0,0,37,115,46,109,100,108,0,0,114,119,0,0,114,119,0,0,
    145,3,0,0,142,0,0,0,243,0,0,0,137,1,0,0,61,2,0,0,56,3,0,0,60,3,0,0,62,3,0,0,
    44,0,0,0,62,0,0,0,83,0,0,0,6,0,0,0,100,0,0,0,4,0,0,0,21,0,0,0,3,0,0,0,
    21,0,0,0);

  begin with Image do begin
    Name := 'ModelFS'; Path := Name+'.pas';
    Pool := 16; Procs := 11; Code := Procs;
    Multi := 3; Extra := 142;
    Globals := 20; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 393;
    Imports[1].Target := 0;
    Imports[2].Target := 390;
    Imports[3].Target := 55;
    Imports[4].Target := 36;
    Imports[5].Target := 38;
    Imports[6].Target := 34;
  end end;

procedure Run396(var PC: Integer; const D: TDirectContext);
begin
  Run242(PC, D);
end;
end.
