unit ExAot649_vePbl;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/vePbl.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init649(var Image: TCodeModule);
procedure Run649(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot572_vePbl;
procedure Init649(var Image: TCodeModule);
  const DataBytes: array[0..11] of Byte = (
    118,101,80,98,108,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'vePbl'; Path := Name+'.pas';
    Pool := 2; Procs := 1; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 15; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 633;
  end end;

procedure Run649(var PC: Integer; const D: TDirectContext);
begin
  Run572(PC, D);
end;
end.
