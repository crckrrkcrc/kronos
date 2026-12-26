unit ExAot393_cdsHeap_m393;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/cdsHeap.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init393(var Image: TCodeModule);
procedure Run393(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot248_cdsHeap;
procedure Init393(var Image: TCodeModule);
  const DataBytes: array[0..119] of Byte = (
    99,100,115,72,101,97,112,0,240,197,210,197,208,207,204,206,197,206,193,32,196,201,206,193,205,201,222,197,211,203,193,209,
    32,208,193,205,209,212,216,44,32,207,222,197,206,216,32,214,193,204,216,46,46,46,0,0,99,100,115,72,101,97,112,58,
    32,37,37,115,0,0,0,0,99,100,115,72,101,97,112,58,32,37,37,115,0,0,0,0,99,100,115,72,101,97,112,58,
    32,37,37,115,0,0,0,0,192,0,0,0,16,0,0,0,82,0,0,0,127,0,0,0);

  begin with Image do begin
    Name := 'cdsHeap'; Path := Name+'.pas';
    Pool := 26; Procs := 4; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 8; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 38;
    Imports[1].Target := 0;
    Imports[2].Target := 390;
    Imports[3].Target := 37;
    Imports[4].Target := 56;
  end end;

procedure Run393(var PC: Integer; const D: TDirectContext);
begin
  Run248(PC, D);
end;
end.
