unit ExAot416_pedMouse_m416;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/pedMouse.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init416(var Image: TCodeModule);
procedure Run416(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot395_pedMouse;
procedure Init416(var Image: TCodeModule);
  const DataBytes: array[0..95] of Byte = (
    112,101,100,77,111,117,115,101,0,0,0,0,252,0,0,0,1,1,0,0,6,1,0,0,215,0,0,0,220,0,0,0,
    225,0,0,0,185,1,0,0,37,1,0,0,41,1,0,0,77,1,0,0,110,1,0,0,130,1,0,0,36,0,0,0,
    111,0,0,0,143,1,0,0,16,0,0,0,16,0,0,0,7,0,0,0,4,0,0,0,4,0,0,0,96,0,0,0);

  begin with Image do begin
    Name := 'pedMouse'; Path := Name+'.pas';
    Pool := 9; Procs := 9; Code := Procs;
    Multi := 3; Extra := 116;
    Globals := 28; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 46;
    Imports[2].Target := 72;
    Imports[3].Target := 55;
    Imports[4].Target := 58;
    Imports[5].Target := 50;
    Imports[6].Target := 0;
  end end;

procedure Run416(var PC: Integer; const D: TDirectContext);
begin
  Run395(PC, D);
end;
end.
