unit ExAot490_memTest;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from test/memTest.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init490(var Image: TCodeModule);
procedure Run490(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot156_memTest;
procedure Init490(var Image: TCodeModule);
  const DataBytes: array[0..47] of Byte = (
    109,101,109,84,101,115,116,0,58,3,0,0,178,0,0,0,2,1,0,0,49,1,0,0,160,1,0,0,42,2,0,0,
    226,2,0,0,40,0,0,0,101,0,0,0,139,2,0,0);

  begin with Image do begin
    Name := 'memTest'; Path := Name+'.pas';
    Pool := 2; Procs := 10; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 5; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run490(var PC: Integer; const D: TDirectContext);
begin
  Run156(PC, D);
end;
end.
