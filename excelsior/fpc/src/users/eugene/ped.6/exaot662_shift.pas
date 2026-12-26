unit ExAot662_shift;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/shift.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init662(var Image: TCodeModule);
procedure Run662(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot614_shift;
procedure Init662(var Image: TCodeModule);
  const DataBytes: array[0..27] of Byte = (
    115,104,105,102,116,0,0,0,177,0,0,0,153,0,0,0,12,0,0,0,3,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'shift'; Path := Name+'.pas';
    Pool := 2; Procs := 3; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 14; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 431;
    Imports[2].Target := 438;
    Imports[3].Target := 442;
    Imports[4].Target := 426;
    Imports[5].Target := 425;
    Imports[6].Target := 423;
    Imports[7].Target := 845;
    Imports[8].Target := 55;
  end end;

procedure Run662(var PC: Integer; const D: TDirectContext);
begin
  Run614(PC, D);
end;
end.
