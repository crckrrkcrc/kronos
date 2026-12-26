unit ExAot431_Windows;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/Windows.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init431(var Image: TCodeModule);
procedure Run431(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot407_Windows;
procedure Init431(var Image: TCodeModule);
  const DataBytes: array[0..255] of Byte = (
    87,105,110,100,111,119,115,0,240,197,210,197,208,207,204,206,197,206,193,32,196,201,206,193,205,201,222,197,211,203,193,209,
    32,208,193,205,209,212,216,44,32,207,222,197,206,216,32,214,193,204,216,46,46,46,0,0,142,9,0,0,149,9,0,0,
    142,9,0,0,232,8,0,0,166,9,0,0,45,8,0,0,52,8,0,0,45,8,0,0,85,8,0,0,202,9,0,0,
    104,0,0,0,211,0,0,0,10,1,0,0,24,3,0,0,196,2,0,0,31,3,0,0,63,5,0,0,136,5,0,0,
    74,7,0,0,25,8,0,0,198,6,0,0,253,6,0,0,186,9,0,0,194,9,0,0,100,0,0,0,102,0,0,0,
    19,8,0,0,92,1,0,0,247,1,0,0,77,3,0,0,225,3,0,0,80,4,0,0,148,5,0,0,187,5,0,0,
    24,0,0,0,25,0,0,0,23,0,0,0,25,0,0,0,22,0,0,0,4,0,0,0,20,0,0,0,24,0,0,0,
    19,0,0,0,12,0,0,0,18,0,0,0,12,0,0,0,12,0,0,0,5,0,0,0,11,0,0,0,5,0,0,0);

  begin with Image do begin
    Name := 'Windows'; Path := Name+'.pas';
    Pool := 23; Procs := 25; Code := Procs;
    Multi := 8; Extra := 112;
    Globals := 35; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 444;
    Imports[1].Target := 429;
    Imports[2].Target := 430;
    Imports[3].Target := 427;
    Imports[4].Target := 432;
    Imports[5].Target := 55;
    Imports[6].Target := 0;
  end end;

procedure Run431(var PC: Integer; const D: TDirectContext);
begin
  Run407(PC, D);
end;
end.
