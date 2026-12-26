unit ExAot693_tst;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from utk6.1/tst.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init693(var Image: TCodeModule);
procedure Run693(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot686_tst;
procedure Init693(var Image: TCodeModule);
  const DataBytes: array[0..119] of Byte = (
    116,115,116,0,100,97,116,37,36,51,100,0,99,109,100,63,63,63,0,0,42,0,0,0,46,0,0,0,101,114,114,111,
    114,44,32,97,100,114,61,37,100,44,32,98,105,116,61,37,115,46,92,110,0,0,0,0,211,1,0,0,48,0,0,0,
    119,0,0,0,175,0,0,0,220,0,0,0,251,0,0,0,49,1,0,0,78,1,0,0,133,1,0,0,150,1,0,0,
    199,1,0,0,205,1,0,0,5,0,0,0,4,0,0,0,2,0,0,0,10,0,0,0);

  begin with Image do begin
    Name := 'tst'; Path := Name+'.pas';
    Pool := 14; Procs := 12; Code := Procs;
    Multi := 2; Extra := 14;
    Globals := 14; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 846;
    Imports[1].Target := 847;
    Imports[2].Target := 55;
  end end;

procedure Run693(var PC: Integer; const D: TDirectContext);
begin
  Run686(PC, D);
end;
end.
