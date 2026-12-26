unit ExAot388_ModelIO_m388;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/ModelIO.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init388(var Image: TCodeModule);
procedure Run388(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot243_ModelIO;
procedure Init388(var Image: TCodeModule);
  const DataBytes: array[0..107] of Byte = (
    77,111,100,101,108,73,79,0,82,101,97,100,105,110,103,32,109,111,100,101,108,32,45,32,118,101,114,115,105,111,110,32,
    99,111,110,102,108,105,99,116,46,0,0,0,168,4,0,0,10,3,0,0,62,2,0,0,229,3,0,0,64,0,0,0,
    130,0,0,0,66,0,0,0,41,1,0,0,63,1,0,0,178,1,0,0,140,1,0,0,39,2,0,0,255,2,0,0,
    4,3,0,0,207,3,0,0,163,3,0,0);

  begin with Image do begin
    Name := 'ModelIO'; Path := Name+'.pas';
    Pool := 11; Procs := 16; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 14; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 393;
    Imports[2].Target := 0;
    Imports[3].Target := 390;
    Imports[4].Target := 389;
    Imports[5].Target := 396;
    Imports[6].Target := 387;
  end end;

procedure Run388(var PC: Integer; const D: TDirectContext);
begin
  Run243(PC, D);
end;
end.
