unit ExAot641_cdsImp;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/cdsImp.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init641(var Image: TCodeModule);
procedure Run641(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot564_cdsImp;
procedure Init641(var Image: TCodeModule);
  const DataBytes: array[0..43] of Byte = (
    99,100,115,73,109,112,0,0,121,7,0,0,76,0,0,0,28,0,0,0,151,5,0,0,179,0,0,0,238,0,0,0,
    97,1,0,0,4,0,0,0,44,1,0,0);

  begin with Image do begin
    Name := 'cdsImp'; Path := Name+'.pas';
    Pool := 2; Procs := 7; Code := Procs;
    Multi := 1; Extra := 300;
    Globals := 12; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 646;
    Imports[1].Target := 636;
    Imports[2].Target := 847;
    Imports[3].Target := 55;
    Imports[4].Target := 633;
  end end;

procedure Run641(var PC: Integer; const D: TDirectContext);
begin
  Run564(PC, D);
end;
end.
