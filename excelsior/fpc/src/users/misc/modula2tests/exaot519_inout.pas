unit ExAot519_InOut;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from modula2tests/InOut.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init519(var Image: TCodeModule);
procedure Run519(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot239_InOut;
procedure Init519(var Image: TCodeModule);
  const DataBytes: array[0..51] of Byte = (
    73,110,79,117,116,0,0,0,37,45,42,115,0,0,0,0,37,42,100,0,37,42,46,42,102,0,0,0,92,110,0,0,
    98,0,0,0,20,0,0,0,42,0,0,0,63,0,0,0,87,0,0,0);

  begin with Image do begin
    Name := 'InOut'; Path := Name+'.pas';
    Pool := 8; Procs := 5; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 5; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 36;
    Imports[1].Target := 41;
  end end;

procedure Run519(var PC: Integer; const D: TDirectContext);
begin
  Run239(PC, D);
end;
end.
