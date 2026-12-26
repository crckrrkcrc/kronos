unit ExAot501_fedImage;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from fed/fedImage.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init501(var Image: TCodeModule);
procedure Run501(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot264_fedImage;
procedure Init501(var Image: TCodeModule);
  const DataBytes: array[0..219] of Byte = (
    102,101,100,73,109,97,103,101,0,0,0,0,101,11,0,0,234,1,0,0,112,3,0,0,222,4,0,0,177,8,0,0,
    118,5,0,0,242,8,0,0,35,7,0,0,157,7,0,0,207,6,0,0,86,6,0,0,216,9,0,0,213,10,0,0,
    2,11,0,0,47,11,0,0,112,0,0,0,99,1,0,0,112,1,0,0,198,2,0,0,242,3,0,0,55,4,0,0,
    18,5,0,0,79,5,0,0,31,9,0,0,64,9,0,0,105,9,0,0,122,9,0,0,138,9,0,0,30,0,0,0,
    0,1,0,0,24,0,0,0,4,0,0,0,23,0,0,0,2,0,0,0,19,0,0,0,5,0,0,0,17,0,0,0,
    5,0,0,0,15,0,0,0,64,0,0,0,13,0,0,0,32,0,0,0,11,0,0,0,32,0,0,0,9,0,0,0,
    10,0,0,0,7,0,0,0,4,0,0,0,6,0,0,0,4,0,0,0,5,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'fedImage'; Path := Name+'.pas';
    Pool := 3; Procs := 28; Code := Procs;
    Multi := 12; Extra := 422;
    Globals := 41; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 128;
    Imports[1].Target := 37;
    Imports[2].Target := 35;
    Imports[3].Target := 67;
    Imports[4].Target := 499;
    Imports[5].Target := 131;
    Imports[6].Target := 55;
    Imports[7].Target := 66;
    Imports[8].Target := 68;
  end end;

procedure Run501(var PC: Integer; const D: TDirectContext);
begin
  Run264(PC, D);
end;
end.
