unit ExAot403_ModelPbl;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/ModelPbl.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init403(var Image: TCodeModule);
procedure Run403(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot245_ModelPbl;
procedure Init403(var Image: TCodeModule);
  const DataBytes: array[0..59] of Byte = (
    77,111,100,101,108,80,98,108,0,0,0,0,67,82,65,83,72,0,0,0,245,0,0,0,24,0,0,0,196,0,0,0,
    183,0,0,0,221,0,0,0,85,0,0,0,6,0,0,0,100,0,0,0,2,0,0,0,21,0,0,0);

  begin with Image do begin
    Name := 'ModelPbl'; Path := Name+'.pas';
    Pool := 5; Procs := 6; Code := Procs;
    Multi := 2; Extra := 121;
    Globals := 11; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 0;
  end end;

procedure Run403(var PC: Integer; const D: TDirectContext);
begin
  Run245(PC, D);
end;
end.
