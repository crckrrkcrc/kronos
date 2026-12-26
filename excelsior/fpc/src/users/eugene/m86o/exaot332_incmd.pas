unit ExAot332_inCmd;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86o/inCmd.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init332(var Image: TCodeModule);
procedure Run332(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot232_inCmd;
procedure Init332(var Image: TCodeModule);
  const DataBytes: array[0..23] of Byte = (
    105,110,67,109,100,0,0,0,128,0,0,0,16,0,0,0,47,0,0,0,91,0,0,0);

  begin with Image do begin
    Name := 'inCmd'; Path := Name+'.pas';
    Pool := 2; Procs := 4; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 9; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 334;
    Imports[1].Target := 331;
    Imports[2].Target := 327;
  end end;

procedure Run332(var PC: Integer; const D: TDirectContext);
begin
  Run232(PC, D);
end;
end.
