unit ExAot518_IO;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from modula2tests/IO.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init518(var Image: TCodeModule);
procedure Run518(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot238_IO;
procedure Init518(var Image: TCodeModule);
  const DataBytes: array[0..59] of Byte = (
    73,79,0,0,37,100,0,0,37,42,100,0,37,42,46,42,102,0,0,0,145,0,0,0,40,0,0,0,46,0,0,0,
    56,0,0,0,72,0,0,0,77,0,0,0,86,0,0,0,96,0,0,0,100,0,0,0,121,0,0,0);

  begin with Image do begin
    Name := 'IO'; Path := Name+'.pas';
    Pool := 5; Procs := 10; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 6; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 43;
    Imports[1].Target := 36;
    Imports[2].Target := 41;
  end end;

procedure Run518(var PC: Integer; const D: TDirectContext);
begin
  Run238(PC, D);
end;
end.
