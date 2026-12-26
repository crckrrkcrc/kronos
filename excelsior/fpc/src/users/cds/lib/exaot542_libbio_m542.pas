unit ExAot542_libBIO_m542;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib/libBIO.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init542(var Image: TCodeModule);
procedure Run542(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot198_libBIO;
procedure Init542(var Image: TCodeModule);
  const DataBytes: array[0..163] of Byte = (
    108,105,98,66,73,79,0,0,37,37,115,0,238,197,213,196,193,222,193,32,208,210,201,32,196,207,211,212,213,208,197,32,
    203,32,198,193,202,204,213,46,92,110,230,193,202,204,32,32,32,58,32,34,37,115,34,46,92,110,240,210,201,222,201,206,
    193,58,32,34,37,115,34,46,0,0,0,0,101,1,0,0,130,0,0,0,144,0,0,0,163,0,0,0,173,0,0,0,
    183,0,0,0,197,0,0,0,211,0,0,0,241,0,0,0,225,0,0,0,255,0,0,0,15,1,0,0,31,1,0,0,
    44,1,0,0,57,1,0,0,76,1,0,0,72,0,0,0,77,0,0,0,3,0,0,0,20,0,0,0,2,0,0,0,
    5,0,0,0);

  begin with Image do begin
    Name := 'libBIO'; Path := Name+'.pas';
    Pool := 19; Procs := 18; Code := Procs;
    Multi := 2; Extra := 25;
    Globals := 9; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 543;
    Imports[1].Target := 38;
    Imports[2].Target := 0;
    Imports[3].Target := 36;
  end end;

procedure Run542(var PC: Integer; const D: TDirectContext);
begin
  Run198(PC, D);
end;
end.
