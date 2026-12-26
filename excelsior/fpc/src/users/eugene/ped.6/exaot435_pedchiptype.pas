unit ExAot435_pedChipType;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/pedChipType.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init435(var Image: TCodeModule);
procedure Run435(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot411_pedChipType;
procedure Init435(var Image: TCodeModule);
  const DataBytes: array[0..147] of Byte = (
    112,101,100,67,104,105,112,84,121,112,101,0,240,197,210,197,208,207,204,206,197,206,193,32,196,201,206,193,205,201,222,197,
    211,203,193,209,32,208,193,205,209,212,216,44,32,207,222,197,206,216,32,214,193,204,216,46,46,46,0,0,110,1,0,0,
    140,1,0,0,155,1,0,0,170,1,0,0,186,1,0,0,4,2,0,0,203,1,0,0,220,1,0,0,231,2,0,0,
    48,0,0,0,122,0,0,0,77,0,0,0,90,0,0,0,155,2,0,0,5,2,0,0,180,2,0,0,223,2,0,0,
    99,0,0,0,203,0,0,0,155,0,0,0,3,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'pedChipType'; Path := Name+'.pas';
    Pool := 23; Procs := 12; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 13; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 432;
    Imports[1].Target := 0;
    Imports[2].Target := 427;
    Imports[3].Target := 55;
    Imports[4].Target := 423;
  end end;

procedure Run435(var PC: Integer; const D: TDirectContext);
begin
  Run411(PC, D);
end;
end.
