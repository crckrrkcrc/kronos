unit ExAot413_pedEdit;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/pedEdit.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init413(var Image: TCodeModule);
procedure Run413(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot379_pedEdit;
procedure Init413(var Image: TCodeModule);
  const DataBytes: array[0..163] of Byte = (
    112,101,100,69,100,105,116,0,37,99,0,0,37,99,0,0,32,0,0,0,224,3,0,0,220,3,0,0,229,3,0,0,
    229,3,0,0,229,3,0,0,229,3,0,0,216,3,0,0,0,0,0,0,118,4,0,0,105,4,0,0,101,4,0,0,
    75,4,0,0,109,4,0,0,255,4,0,0,237,4,0,0,223,4,0,0,241,3,0,0,119,4,0,0,251,4,0,0,
    92,0,0,0,101,0,0,0,79,2,0,0,116,2,0,0,130,0,0,0,140,0,0,0,171,0,0,0,226,0,0,0,
    95,1,0,0,198,1,0,0,214,2,0,0,241,2,0,0,26,3,0,0,65,3,0,0,120,3,0,0,197,3,0,0,
    183,3,0,0);

  begin with Image do begin
    Name := 'pedEdit'; Path := Name+'.pas';
    Pool := 18; Procs := 23; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 9; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 34;
    Imports[1].Target := 6;
    Imports[2].Target := 7;
    Imports[3].Target := 416;
    Imports[4].Target := 32;
  end end;

procedure Run413(var PC: Integer; const D: TDirectContext);
begin
  Run379(PC, D);
end;
end.
