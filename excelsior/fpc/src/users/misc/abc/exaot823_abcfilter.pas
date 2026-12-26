unit ExAot823_abcFilter;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from abc/abcFilter.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init823(var Image: TCodeModule);
procedure Run823(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot820_abcFilter;
procedure Init823(var Image: TCodeModule);
  const DataBytes: array[0..99] of Byte = (
    97,98,99,70,105,108,116,101,114,0,0,0,37,115,32,61,32,37,115,92,110,0,0,0,37,115,58,32,63,92,110,0,
    118,118,118,0,77,105,115,115,105,110,103,32,118,118,118,46,97,98,99,0,229,1,0,0,40,0,0,0,72,0,0,0,
    89,0,0,0,101,0,0,0,122,0,0,0,152,0,0,0,168,0,0,0,122,1,0,0,230,0,0,0,4,0,0,0,
    64,0,0,0);

  begin with Image do begin
    Name := 'abcFilter'; Path := Name+'.pas';
    Pool := 13; Procs := 10; Code := Procs;
    Multi := 1; Extra := 64;
    Globals := 11; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 45;
    Imports[1].Target := 36;
    Imports[2].Target := 41;
    Imports[3].Target := 491;
  end end;

procedure Run823(var PC: Integer; const D: TDirectContext);
begin
  Run820(PC, D);
end;
end.
