unit ExAot452_booter;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from int/booter.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init452(var Image: TCodeModule);
procedure Run452(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot110_booter;
procedure Init452(var Image: TCodeModule);
  const DataBytes: array[0..167] of Byte = (
    98,111,111,116,101,114,0,0,48,49,50,51,52,53,54,55,56,57,65,66,67,68,69,70,0,0,0,0,105,108,108,101,
    103,97,108,32,83,89,83,84,69,77,46,66,79,79,84,32,102,105,108,101,10,13,0,0,35,98,111,111,116,101,114,58,
    32,116,111,111,32,115,109,97,108,108,32,109,101,109,111,114,121,10,13,0,118,100,48,0,13,10,0,0,75,66,32,109,
    101,109,111,114,121,13,10,0,76,111,97,100,101,100,32,79,75,13,10,0,148,2,0,0,44,0,0,0,62,0,0,0,
    147,0,0,0,88,0,0,0,193,0,0,0,26,1,0,0,47,1,0,0,123,1,0,0,115,1,0,0,31,2,0,0,
    2,0,0,0,1,0,0,0);

  begin with Image do begin
    Name := 'booter'; Path := Name+'.pas';
    Pool := 29; Procs := 11; Code := Procs;
    Multi := 1; Extra := 1;
    Globals := 8; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run452(var PC: Integer; const D: TDirectContext);
begin
  Run110(PC, D);
end;
end.
