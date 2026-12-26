unit ExAot761_vs;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/vs.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init761(var Image: TCodeModule);
procedure Run761(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot751_vs;
procedure Init761(var Image: TCodeModule);
  const DataBytes: array[0..35] of Byte = (
    118,115,0,0,0,0,0,0,70,105,108,101,32,110,97,109,101,58,32,0,0,0,0,0,4,0,0,0,2,0,0,0,
    4,0,0,0);

  begin with Image do begin
    Name := 'vs'; Path := Name+'.pas';
    Pool := 6; Procs := 1; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 12; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 849;
    Imports[1].Target := 760;
    Imports[2].Target := 635;
    Imports[3].Target := 55;
    Imports[4].Target := 633;
    Imports[5].Target := 848;
    Imports[6].Target := 845;
  end end;

procedure Run761(var PC: Integer; const D: TDirectContext);
begin
  Run751(PC, D);
end;
end.
