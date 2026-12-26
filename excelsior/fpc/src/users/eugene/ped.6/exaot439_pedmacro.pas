unit ExAot439_pedMacro;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/pedMacro.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init439(var Image: TCodeModule);
procedure Run439(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot415_pedMacro;
procedure Init439(var Image: TCodeModule);
  const DataBytes: array[0..115] of Byte = (
    112,101,100,77,97,99,114,111,0,0,0,0,109,97,99,114,111,0,0,0,196,8,0,0,197,8,0,0,243,8,0,0,
    33,9,0,0,79,9,0,0,9,10,0,0,196,4,0,0,153,7,0,0,172,7,0,0,147,5,0,0,175,9,0,0,
    226,9,0,0,68,0,0,0,191,0,0,0,109,4,0,0,124,4,0,0,87,6,0,0,120,6,0,0,142,6,0,0,
    5,7,0,0,163,6,0,0,165,8,0,0,13,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'pedMacro'; Path := Name+'.pas';
    Pool := 10; Procs := 17; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 30; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 432;
    Imports[1].Target := 55;
    Imports[2].Target := 427;
    Imports[3].Target := 426;
    Imports[4].Target := 442;
    Imports[5].Target := 0;
    Imports[6].Target := 431;
    Imports[7].Target := 438;
    Imports[8].Target := 423;
  end end;

procedure Run439(var PC: Integer; const D: TDirectContext);
begin
  Run415(PC, D);
end;
end.
