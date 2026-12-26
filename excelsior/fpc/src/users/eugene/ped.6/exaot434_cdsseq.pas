unit ExAot434_cdsSeq;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/cdsSeq.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init434(var Image: TCodeModule);
procedure Run434(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot410_cdsSeq;
procedure Init434(var Image: TCodeModule);
  const DataBytes: array[0..175] of Byte = (
    99,100,115,83,101,113,0,0,65,114,101,97,115,92,110,0,77,97,120,82,97,110,103,101,61,37,100,92,110,0,0,0,
    82,97,110,103,101,67,110,116,61,37,100,92,114,0,0,0,92,110,0,0,216,2,0,0,229,2,0,0,242,2,0,0,
    255,2,0,0,68,105,115,67,111,110,110,101,99,116,92,110,0,0,0,0,82,97,110,103,101,67,110,116,61,37,100,92,
    114,0,0,0,115,105,103,110,97,108,95,37,100,0,0,0,92,110,68,101,108,101,116,101,32,102,114,101,101,92,110,0,
    98,5,0,0,112,3,0,0,210,3,0,0,104,4,0,0,40,0,0,0,53,0,0,0,66,0,0,0,1,1,0,0,
    109,2,0,0,17,3,0,0,8,0,0,0,32,3,0,0);

  begin with Image do begin
    Name := 'cdsSeq'; Path := Name+'.pas';
    Pool := 32; Procs := 10; Code := Procs;
    Multi := 1; Extra := 800;
    Globals := 22; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 34;
    Imports[1].Target := 0;
    Imports[2].Target := 431;
    Imports[3].Target := 438;
    Imports[4].Target := 442;
    Imports[5].Target := 432;
    Imports[6].Target := 426;
    Imports[7].Target := 55;
    Imports[8].Target := 7;
    Imports[9].Target := 423;
  end end;

procedure Run434(var PC: Integer; const D: TDirectContext);
begin
  Run410(PC, D);
end;
end.
