unit ExAot432_cdsHeap;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/cdsHeap.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init432(var Image: TCodeModule);
procedure Run432(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot408_cdsHeap;
procedure Init432(var Image: TCodeModule);
  const DataBytes: array[0..211] of Byte = (
    99,100,115,72,101,97,112,0,240,197,210,197,208,207,204,206,197,206,193,32,196,201,206,193,205,201,222,197,211,203,193,209,
    32,208,193,205,209,212,216,44,32,207,222,197,206,216,32,214,193,204,216,46,46,46,0,0,251,10,0,0,25,8,0,0,
    125,8,0,0,97,10,0,0,192,8,0,0,36,9,0,0,129,10,0,0,151,10,0,0,167,10,0,0,155,10,0,0,
    140,0,0,0,153,0,0,0,166,0,0,0,24,1,0,0,85,1,0,0,115,1,0,0,242,1,0,0,200,1,0,0,
    85,2,0,0,55,2,0,0,223,6,0,0,94,2,0,0,97,2,0,0,73,3,0,0,51,4,0,0,77,5,0,0,
    173,5,0,0,188,5,0,0,24,6,0,0,252,5,0,0,154,6,0,0,145,6,0,0,36,7,0,0,119,7,0,0,
    103,9,0,0,10,0,0,0,6,0,0,0,9,0,0,0,33,0,0,0);

  begin with Image do begin
    Name := 'cdsHeap'; Path := Name+'.pas';
    Pool := 14; Procs := 35; Code := Procs;
    Multi := 2; Extra := 39;
    Globals := 18; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 427;
    Imports[2].Target := 55;
    Imports[3].Target := 37;
  end end;

procedure Run432(var PC: Integer; const D: TDirectContext);
begin
  Run408(PC, D);
end;
end.
