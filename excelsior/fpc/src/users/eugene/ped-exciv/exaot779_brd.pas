unit ExAot779_brd;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/brd.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init779(var Image: TCodeModule);
procedure Run779(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot775_brd;
procedure Init779(var Image: TCodeModule);
  const DataBytes: array[0..111] of Byte = (
    98,114,100,0,37,115,92,110,0,0,0,0,98,114,100,32,60,110,97,109,101,62,32,45,114,92,110,0,32,32,222,212,
    197,206,201,197,32,98,114,100,32,198,193,202,204,193,92,110,0,0,0,0,98,114,100,32,60,110,97,109,101,62,32,45,
    119,92,110,0,32,32,218,193,208,201,211,216,32,98,114,100,32,198,193,202,204,193,92,110,0,0,0,0,4,0,0,0,
    3,0,0,0,4,0,0,0,2,0,0,0,11,0,0,0);

  begin with Image do begin
    Name := 'brd'; Path := Name+'.pas';
    Pool := 23; Procs := 1; Code := Procs;
    Multi := 2; Extra := 15;
    Globals := 14; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 603;
    Imports[1].Target := 604;
    Imports[2].Target := 0;
    Imports[3].Target := 403;
    Imports[4].Target := 401;
    Imports[5].Target := 399;
    Imports[6].Target := 845;
    Imports[7].Target := 847;
  end end;

procedure Run779(var PC: Integer; const D: TDirectContext);
begin
  Run775(PC, D);
end;
end.
