unit ExAot643_pedMacro;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/pedMacro.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init643(var Image: TCodeModule);
procedure Run643(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot566_pedMacro;
procedure Init643(var Image: TCodeModule);
  const DataBytes: array[0..47] of Byte = (
    112,101,100,77,97,99,114,111,0,0,0,0,170,5,0,0,137,3,0,0,94,4,0,0,208,4,0,0,181,3,0,0,
    28,0,0,0,123,0,0,0,2,0,0,0,80,70,0,0);

  begin with Image do begin
    Name := 'pedMacro'; Path := Name+'.pas';
    Pool := 3; Procs := 7; Code := Procs;
    Multi := 1; Extra := 18000;
    Globals := 14; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 636;
    Imports[1].Target := 646;
    Imports[2].Target := 55;
    Imports[3].Target := 633;
  end end;

procedure Run643(var PC: Integer; const D: TDirectContext);
begin
  Run566(PC, D);
end;
end.
