unit ExAot457_Vectors;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from 3d3.1/Vectors.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init457(var Image: TCodeModule);
procedure Run457(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot258_Vectors;
procedure Init457(var Image: TCodeModule);
  const DataBytes: array[0..63] of Byte = (
    86,101,99,116,111,114,115,0,237,1,0,0,40,0,0,0,75,0,0,0,110,0,0,0,163,0,0,0,193,0,0,0,
    224,0,0,0,11,1,0,0,46,1,0,0,147,1,0,0,3,0,0,0,9,0,0,0,2,0,0,0,3,0,0,0);

  begin with Image do begin
    Name := 'Vectors'; Path := Name+'.pas';
    Pool := 2; Procs := 10; Code := Procs;
    Multi := 2; Extra := 12;
    Globals := 7; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 74;
  end end;

procedure Run457(var PC: Integer; const D: TDirectContext);
begin
  Run258(PC, D);
end;
end.
