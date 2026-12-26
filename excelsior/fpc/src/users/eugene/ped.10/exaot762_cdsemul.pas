unit ExAot762_cdsEmul;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/cdsEmul.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init762(var Image: TCodeModule);
procedure Run762(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot752_cdsEmul;
procedure Init762(var Image: TCodeModule);
  const DataBytes: array[0..379] of Byte = (
    99,100,115,69,109,117,108,0,73,118,101,110,116,115,32,116,97,98,108,101,32,111,118,101,114,102,108,111,119,44,32,115,
    111,114,114,121,46,46,46,92,110,0,0,0,46,46,102,114,101,101,46,46,0,0,0,0,66,85,70,0,78,79,84,0,
    78,79,84,0,65,78,68,0,79,82,0,0,77,105,115,115,105,110,103,32,116,121,112,101,32,102,111,114,32,37,115,92,
    110,0,0,0,66,85,70,0,78,79,84,0,65,78,68,0,79,82,0,0,88,79,82,0,77,105,115,115,105,110,103,32,
    101,109,117,108,97,116,105,111,110,32,109,111,100,101,108,32,37,115,32,102,111,114,32,37,115,92,110,0,77,105,115,115,
    105,110,103,32,112,105,110,58,32,37,115,92,110,0,0,0,115,101,116,32,112,105,110,32,37,115,32,37,100,32,116,111,
    32,37,100,92,110,0,0,0,46,46,102,114,101,101,46,46,0,0,0,0,71,78,68,0,37,53,115,32,37,50,100,32,
    45,32,37,100,92,110,0,0,80,114,101,115,115,32,97,110,121,32,107,101,121,32,102,111,114,32,99,111,110,116,105,110,
    117,101,46,46,46,92,114,0,92,110,0,0,116,105,109,101,32,37,100,32,109,115,32,37,100,32,112,115,92,110,0,0,
    185,4,0,0,155,3,0,0,40,4,0,0,76,0,0,0,17,1,0,0,129,2,0,0,35,1,0,0,163,1,0,0,
    84,2,0,0,100,2,0,0,113,2,0,0,231,2,0,0,10,3,0,0,34,3,0,0,61,3,0,0,77,3,0,0,
    87,3,0,0,129,3,0,0,134,3,0,0,7,0,0,0,208,7,0,0,6,0,0,0,224,46,0,0);

  begin with Image do begin
    Name := 'cdsEmul'; Path := Name+'.pas';
    Pool := 72; Procs := 19; Code := Procs;
    Multi := 2; Extra := 14000;
    Globals := 25; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 854;
    Imports[1].Target := 845;
    Imports[2].Target := 847;
    Imports[3].Target := 55;
    Imports[4].Target := 633;
  end end;

procedure Run762(var PC: Integer; const D: TDirectContext);
begin
  Run752(PC, D);
end;
end.
