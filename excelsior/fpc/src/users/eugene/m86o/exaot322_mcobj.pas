unit ExAot322_mcObj;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86o/mcObj.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init322(var Image: TCodeModule);
procedure Run322(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot221_mcObj;
procedure Init322(var Image: TCodeModule);
  const DataBytes: array[0..251] of Byte = (
    109,99,79,98,106,0,0,0,0,0,0,0,215,5,0,0,227,5,0,0,170,5,0,0,152,5,0,0,215,5,0,0,
    179,5,0,0,215,5,0,0,199,5,0,0,215,5,0,0,162,7,0,0,188,0,0,0,210,0,0,0,82,3,0,0,
    121,3,0,0,217,3,0,0,154,2,0,0,216,2,0,0,10,3,0,0,51,1,0,0,5,2,0,0,34,2,0,0,
    86,2,0,0,118,2,0,0,47,4,0,0,102,4,0,0,134,4,0,0,192,4,0,0,31,5,0,0,53,5,0,0,
    233,5,0,0,249,5,0,0,213,6,0,0,16,6,0,0,35,6,0,0,50,6,0,0,68,6,0,0,85,6,0,0,
    127,6,0,0,146,6,0,0,159,6,0,0,176,6,0,0,192,6,0,0,245,6,0,0,5,7,0,0,80,7,0,0,
    88,7,0,0,102,7,0,0,151,7,0,0,242,0,0,0,10,1,0,0,43,1,0,0,182,1,0,0,179,3,0,0,
    73,5,0,0,122,5,0,0,33,7,0,0,19,0,0,0,7,0,0,0,18,0,0,0,10,0,0,0);

  begin with Image do begin
    Name := 'mcObj'; Path := Name+'.pas';
    Pool := 12; Procs := 47; Code := Procs;
    Multi := 2; Extra := 17;
    Globals := 31; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 324;
    Imports[1].Target := 331;
    Imports[2].Target := 327;
    Imports[3].Target := 334;
    Imports[4].Target := 328;
  end end;

procedure Run322(var PC: Integer; const D: TDirectContext);
begin
  Run221(PC, D);
end;
end.
