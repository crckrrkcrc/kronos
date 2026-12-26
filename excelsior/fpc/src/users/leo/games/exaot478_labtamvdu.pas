unit ExAot478_LabtamVDU;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from games/LabtamVDU.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init478(var Image: TCodeModule);
procedure Run478(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot267_LabtamVDU;
procedure Init478(var Image: TCodeModule);
  const DataBytes: array[0..75] of Byte = (
    76,97,98,116,97,109,86,68,85,0,0,0,13,10,0,0,129,4,0,0,56,4,0,0,5,3,0,0,72,3,0,0,
    70,3,0,0,125,3,0,0,10,4,0,0,6,4,0,0,92,0,0,0,52,0,0,0,221,2,0,0,36,4,0,0,
    88,4,0,0,2,0,0,0,2,0,0,0);

  begin with Image do begin
    Name := 'LabtamVDU'; Path := Name+'.pas';
    Pool := 4; Procs := 13; Code := Procs;
    Multi := 1; Extra := 2;
    Globals := 14; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 7;
    Imports[2].Target := 0;
    Imports[3].Target := 55;
  end end;

procedure Run478(var PC: Integer; const D: TDirectContext);
begin
  Run267(PC, D);
end;
end.
