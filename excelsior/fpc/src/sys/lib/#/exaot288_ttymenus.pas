unit ExAot288_ttyMenus;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from #/ttyMenus.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init288(var Image: TCodeModule);
procedure Run288(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot9_ttyMenus;
procedure Init288(var Image: TCodeModule);
  const DataBytes: array[0..135] of Byte = (
    116,116,121,77,101,110,117,115,0,0,0,0,37,45,42,46,42,115,0,0,11,6,0,0,128,0,0,0,201,0,0,0,
    216,1,0,0,31,2,0,0,105,2,0,0,194,2,0,0,49,3,0,0,81,3,0,0,121,4,0,0,152,4,0,0,
    172,4,0,0,162,4,0,0,182,4,0,0,166,5,0,0,185,5,0,0,211,5,0,0,252,5,0,0,1,6,0,0,
    6,6,0,0,21,1,0,0,126,2,0,0,108,0,0,0,115,0,0,0,122,0,0,0,228,2,0,0,219,4,0,0,
    5,0,0,0,20,0,0,0);

  begin with Image do begin
    Name := 'ttyMenus'; Path := Name+'.pas';
    Pool := 5; Procs := 27; Code := Procs;
    Multi := 1; Extra := 20;
    Globals := 14; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 32;
    Imports[1].Target := 7;
    Imports[2].Target := 37;
    Imports[3].Target := 6;
    Imports[4].Target := 34;
    Imports[5].Target := 56;
    Imports[6].Target := 289;
  end end;

procedure Run288(var PC: Integer; const D: TDirectContext);
begin
  Run9(PC, D);
end;
end.
