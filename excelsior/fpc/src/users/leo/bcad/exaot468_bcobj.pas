unit ExAot468_bcObj;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from bcad/bcObj.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init468(var Image: TCodeModule);
procedure Run468(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot188_bcObj;
procedure Init468(var Image: TCodeModule);
  const DataBytes: array[0..215] of Byte = (
    98,99,79,98,106,0,0,0,218,20,0,0,234,7,0,0,161,8,0,0,54,7,0,0,250,8,0,0,122,9,0,0,
    8,10,0,0,187,10,0,0,69,11,0,0,42,12,0,0,129,12,0,0,79,17,0,0,15,1,0,0,59,1,0,0,
    2,1,0,0,70,1,0,0,76,1,0,0,82,1,0,0,88,1,0,0,102,1,0,0,123,1,0,0,125,1,0,0,
    141,2,0,0,159,17,0,0,223,17,0,0,31,18,0,0,161,18,0,0,96,18,0,0,100,19,0,0,226,18,0,0,
    35,19,0,0,165,19,0,0,191,20,0,0,127,4,0,0,223,5,0,0,57,5,0,0,143,4,0,0,161,4,0,0,
    20,5,0,0,6,5,0,0,146,5,0,0,44,6,0,0,113,6,0,0,123,6,0,0,207,4,0,0,200,0,0,0,
    208,0,0,0,217,0,0,0,238,0,0,0,54,4,0,0,34,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'bcObj'; Path := Name+'.pas';
    Pool := 2; Procs := 50; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 42; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 56;
    Imports[2].Target := 463;
  end end;

procedure Run468(var PC: Integer; const D: TDirectContext);
begin
  Run188(PC, D);
end;
end.
