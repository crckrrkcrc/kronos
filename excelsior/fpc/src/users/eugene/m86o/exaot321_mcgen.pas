unit ExAot321_mcGen;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86o/mcGen.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init321(var Image: TCodeModule);
procedure Run321(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot220_mcGen;
procedure Init321(var Image: TCodeModule);
  const DataBytes: array[0..103] of Byte = (
    109,99,71,101,110,0,0,0,120,3,0,0,96,0,0,0,149,0,0,0,221,2,0,0,56,3,0,0,79,3,0,0,
    249,2,0,0,102,3,0,0,132,1,0,0,243,1,0,0,169,1,0,0,225,1,0,0,21,1,0,0,94,1,0,0,
    200,1,0,0,33,2,0,0,82,2,0,0,124,2,0,0,167,0,0,0,214,0,0,0,232,0,0,0,251,0,0,0,
    106,1,0,0,46,2,0,0);

  begin with Image do begin
    Name := 'mcGen'; Path := Name+'.pas';
    Pool := 2; Procs := 24; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 9; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 324;
    Imports[1].Target := 331;
    Imports[2].Target := 327;
    Imports[3].Target := 334;
    Imports[4].Target := 328;
    Imports[5].Target := 322;
  end end;

procedure Run321(var PC: Integer; const D: TDirectContext);
begin
  Run220(PC, D);
end;
end.
