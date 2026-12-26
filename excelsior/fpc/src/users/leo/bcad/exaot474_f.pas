unit ExAot474_f;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from bcad/f.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init474(var Image: TCodeModule);
procedure Run474(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot194_f;
procedure Init474(var Image: TCodeModule);
  const DataBytes: array[0..87] of Byte = (
    102,0,0,0,92,110,32,32,48,37,36,56,104,104,44,0,48,37,36,56,104,104,44,0,67,79,78,83,84,32,77,65,
    73,78,32,61,32,65,82,82,65,89,32,79,70,32,73,78,84,69,71,69,82,32,123,92,110,0,0,0,32,32,48,37,
    56,36,104,104,44,48,37,56,36,104,104,44,0,0,0,0,50,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'f'; Path := Name+'.pas';
    Pool := 20; Procs := 2; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 21; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 45;
    Imports[1].Target := 7;
    Imports[2].Target := 41;
    Imports[3].Target := 34;
    Imports[4].Target := 36;
    Imports[5].Target := 37;
    Imports[6].Target := 67;
    Imports[7].Target := 68;
    Imports[8].Target := 134;
    Imports[9].Target := 471;
  end end;

procedure Run474(var PC: Integer; const D: TDirectContext);
begin
  Run194(PC, D);
end;
end.
