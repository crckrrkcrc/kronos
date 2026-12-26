unit ExAot544_libHeap_m544;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib/libHeap.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init544(var Image: TCodeModule);
procedure Run544(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot200_libHeap;
procedure Init544(var Image: TCodeModule);
  const DataBytes: array[0..135] of Byte = (
    108,105,98,72,101,97,112,0,77,101,109,111,114,121,32,111,118,101,114,102,108,111,119,46,0,0,0,0,135,7,0,0,
    3,4,0,0,160,4,0,0,158,6,0,0,37,4,0,0,232,3,0,0,64,4,0,0,117,4,0,0,199,6,0,0,
    129,5,0,0,245,4,0,0,242,6,0,0,106,7,0,0,222,6,0,0,141,0,0,0,92,0,0,0,104,0,0,0,
    234,0,0,0,67,1,0,0,125,1,0,0,154,1,0,0,90,2,0,0,5,3,0,0,4,0,0,0,5,0,0,0,
    2,0,0,0,22,0,0,0);

  begin with Image do begin
    Name := 'libHeap'; Path := Name+'.pas';
    Pool := 7; Procs := 23; Code := Procs;
    Multi := 2; Extra := 27;
    Globals := 12; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 543;
    Imports[2].Target := 0;
  end end;

procedure Run544(var PC: Integer; const D: TDirectContext);
begin
  Run200(PC, D);
end;
end.
