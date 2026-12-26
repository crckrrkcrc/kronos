unit ExAot824_abcsem;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from abc/abcsem.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init824(var Image: TCodeModule);
procedure Run824(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot821_abcsem;
procedure Init824(var Image: TCodeModule);
  const DataBytes: array[0..71] of Byte = (
    97,98,99,115,101,109,0,0,37,115,32,61,32,37,115,92,110,0,0,0,37,115,58,32,63,92,110,0,118,118,118,0,
    77,105,115,115,105,110,103,32,118,118,118,46,97,98,99,0,146,0,0,0,16,0,0,0,48,0,0,0,95,0,0,0,
    4,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'abcsem'; Path := Name+'.pas';
    Pool := 12; Procs := 4; Code := Procs;
    Multi := 1; Extra := 64;
    Globals := 11; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 45;
    Imports[1].Target := 36;
    Imports[2].Target := 41;
    Imports[3].Target := 491;
  end end;

procedure Run824(var PC: Integer; const D: TDirectContext);
begin
  Run821(PC, D);
end;
end.
