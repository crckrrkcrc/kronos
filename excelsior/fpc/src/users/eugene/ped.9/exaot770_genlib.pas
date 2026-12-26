unit ExAot770_genlib;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.9/genlib.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init770(var Image: TCodeModule);
procedure Run770(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot768_genlib;
procedure Init770(var Image: TCodeModule);
  const DataBytes: array[0..87] of Byte = (
    103,101,110,108,105,98,0,0,37,115,92,110,0,0,0,0,108,105,98,0,68,73,80,56,0,0,0,0,68,73,80,49,
    52,0,0,0,68,73,80,49,54,0,0,0,68,73,80,50,48,0,0,0,68,73,80,50,52,0,0,0,68,73,80,50,
    56,0,0,0,68,73,80,52,48,0,0,0,76,73,66,0,138,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'genlib'; Path := Name+'.pas';
    Pool := 20; Procs := 2; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 7; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 667;
    Imports[1].Target := 845;
    Imports[2].Target := 849;
  end end;

procedure Run770(var PC: Integer; const D: TDirectContext);
begin
  Run768(PC, D);
end;
end.
