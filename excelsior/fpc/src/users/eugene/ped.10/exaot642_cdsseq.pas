unit ExAot642_cdsSeq;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/cdsSeq.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init642(var Image: TCodeModule);
procedure Run642(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot565_cdsSeq;
procedure Init642(var Image: TCodeModule);
  const DataBytes: array[0..47] of Byte = (
    99,100,115,83,101,113,0,0,140,3,0,0,147,2,0,0,247,2,0,0,32,0,0,0,45,0,0,0,58,0,0,0,
    249,0,0,0,51,2,0,0,8,0,0,0,32,3,0,0);

  begin with Image do begin
    Name := 'cdsSeq'; Path := Name+'.pas';
    Pool := 2; Procs := 8; Code := Procs;
    Multi := 1; Extra := 800;
    Globals := 18; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 646;
    Imports[1].Target := 644;
    Imports[2].Target := 854;
    Imports[3].Target := 636;
    Imports[4].Target := 55;
    Imports[5].Target := 633;
  end end;

procedure Run642(var PC: Integer; const D: TDirectContext);
begin
  Run565(PC, D);
end;
end.
