unit ExAot467_bcMath;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from bcad/bcMath.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init467(var Image: TCodeModule);
procedure Run467(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot187_bcMath;
procedure Init467(var Image: TCodeModule);
  const DataBytes: array[0..99] of Byte = (
    98,99,77,97,116,104,0,0,209,8,0,0,92,0,0,0,132,0,0,0,172,0,0,0,194,0,0,0,3,1,0,0,
    167,1,0,0,52,2,0,0,151,2,0,0,107,2,0,0,126,2,0,0,196,2,0,0,237,2,0,0,236,4,0,0,
    69,6,0,0,171,6,0,0,254,6,0,0,112,7,0,0,172,7,0,0,227,7,0,0,61,8,0,0,124,8,0,0,
    221,2,0,0);

  begin with Image do begin
    Name := 'bcMath'; Path := Name+'.pas';
    Pool := 2; Procs := 23; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 8; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 43;
    Imports[1].Target := 37;
    Imports[2].Target := 55;
    Imports[3].Target := 74;
    Imports[4].Target := 463;
  end end;

procedure Run467(var PC: Integer; const D: TDirectContext);
begin
  Run187(PC, D);
end;
end.
