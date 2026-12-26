unit ExAot482_t;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from graph/t.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init482(var Image: TCodeModule);
procedure Run482(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot477_t;
procedure Init482(var Image: TCodeModule);
  const DataBytes: array[0..39] of Byte = (
    116,0,0,0,121,61,37,100,32,99,111,108,111,114,61,37,100,92,110,0,185,0,0,0,12,0,0,0,17,0,0,0,
    3,0,0,0,10,0,0,0);

  begin with Image do begin
    Name := 't'; Path := Name+'.pas';
    Pool := 5; Procs := 3; Code := Procs;
    Multi := 1; Extra := 10;
    Globals := 18; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 129;
    Imports[1].Target := 6;
    Imports[2].Target := 7;
    Imports[3].Target := 35;
    Imports[4].Target := 55;
    Imports[5].Target := 130;
    Imports[6].Target := 67;
    Imports[7].Target := 68;
    Imports[8].Target := 128;
    Imports[9].Target := 66;
  end end;

procedure Run482(var PC: Integer; const D: TDirectContext);
begin
  Run477(PC, D);
end;
end.
