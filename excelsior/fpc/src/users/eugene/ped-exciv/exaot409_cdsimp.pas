unit ExAot409_cdsImp;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/cdsImp.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init409(var Image: TCodeModule);
procedure Run409(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot376_cdsImp;
procedure Init409(var Image: TCodeModule);
  const DataBytes: array[0..99] of Byte = (
    99,100,115,73,109,112,0,0,115,105,103,110,97,108,32,37,115,92,110,0,69,112,105,110,32,37,100,92,110,0,0,0,
    98,114,105,108,32,37,100,32,37,100,32,45,45,45,32,37,100,32,37,100,32,105,100,101,110,116,32,37,100,92,110,0,
    229,7,0,0,76,0,0,0,28,0,0,0,157,5,0,0,179,0,0,0,238,0,0,0,97,1,0,0,4,0,0,0,
    44,1,0,0);

  begin with Image do begin
    Name := 'cdsImp'; Path := Name+'.pas';
    Pool := 16; Procs := 7; Code := Procs;
    Multi := 1; Extra := 300;
    Globals := 15; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 419;
    Imports[1].Target := 55;
    Imports[2].Target := 402;
    Imports[3].Target := 7;
    Imports[4].Target := 0;
    Imports[5].Target := 407;
    Imports[6].Target := 399;
    Imports[7].Target := 414;
  end end;

procedure Run409(var PC: Integer; const D: TDirectContext);
begin
  Run376(PC, D);
end;
end.
