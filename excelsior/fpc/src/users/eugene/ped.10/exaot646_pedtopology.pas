unit ExAot646_pedTopology;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/pedTopology.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init646(var Image: TCodeModule);
procedure Run646(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot569_pedTopology;
procedure Init646(var Image: TCodeModule);
  const DataBytes: array[0..115] of Byte = (
    112,101,100,84,111,112,111,108,111,103,121,0,155,10,0,0,104,0,0,0,111,0,0,0,154,0,0,0,240,0,0,0,
    118,0,0,0,16,4,0,0,104,5,0,0,216,6,0,0,186,7,0,0,52,8,0,0,62,3,0,0,67,9,0,0,
    57,1,0,0,109,3,0,0,171,1,0,0,155,2,0,0,209,3,0,0,229,3,0,0,252,3,0,0,173,6,0,0,
    196,6,0,0,250,7,0,0,114,8,0,0,127,8,0,0,140,8,0,0);

  begin with Image do begin
    Name := 'pedTopology'; Path := Name+'.pas';
    Pool := 3; Procs := 26; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 40; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 854;
    Imports[1].Target := 644;
    Imports[2].Target := 732;
    Imports[3].Target := 636;
    Imports[4].Target := 55;
    Imports[5].Target := 633;
  end end;

procedure Run646(var PC: Integer; const D: TDirectContext);
begin
  Run569(PC, D);
end;
end.
