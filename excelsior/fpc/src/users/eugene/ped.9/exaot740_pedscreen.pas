unit ExAot740_pedScreen;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.9/pedScreen.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init740(var Image: TCodeModule);
procedure Run740(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot736_pedScreen;
procedure Init740(var Image: TCodeModule);
  const DataBytes: array[0..143] of Byte = (
    112,101,100,83,99,114,101,101,110,0,0,0,37,115,0,0,37,115,0,0,0,0,0,0,212,8,0,0,166,7,0,0,
    227,7,0,0,204,7,0,0,51,8,0,0,77,8,0,0,140,8,0,0,176,8,0,0,96,0,0,0,149,0,0,0,
    74,1,0,0,32,1,0,0,136,2,0,0,244,2,0,0,113,3,0,0,178,3,0,0,220,3,0,0,144,5,0,0,
    161,4,0,0,198,4,0,0,204,6,0,0,21,7,0,0,55,7,0,0,89,7,0,0,46,0,0,0,6,0,0,0,
    22,0,0,0,80,0,0,0,21,0,0,0,208,7,0,0);

  begin with Image do begin
    Name := 'pedScreen'; Path := Name+'.pas';
    Pool := 6; Procs := 24; Code := Procs;
    Multi := 3; Extra := 2086;
    Globals := 60; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 667;
    Imports[1].Target := 846;
    Imports[2].Target := 857;
    Imports[3].Target := 847;
  end end;

procedure Run740(var PC: Integer; const D: TDirectContext);
begin
  Run736(PC, D);
end;
end.
