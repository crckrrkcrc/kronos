unit ExAot757_Speed;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/Speed.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init757(var Image: TCodeModule);
procedure Run757(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot747_Speed;
procedure Init757(var Image: TCodeModule);
  const DataBytes: array[0..39] of Byte = (
    83,112,101,101,100,0,0,0,167,0,0,0,16,0,0,0,103,0,0,0,132,0,0,0,3,0,0,0,0,8,0,0,
    2,0,0,0,0,8,0,0);

  begin with Image do begin
    Name := 'Speed'; Path := Name+'.pas';
    Pool := 2; Procs := 4; Code := Procs;
    Multi := 2; Extra := 4096;
    Globals := 11; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 854;
    Imports[1].Target := 864;
    Imports[2].Target := 845;
  end end;

procedure Run757(var PC: Integer; const D: TDirectContext);
begin
  Run747(PC, D);
end;
end.
