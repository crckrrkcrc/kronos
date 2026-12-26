unit ExAot420_pedVG;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/pedVG.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init420(var Image: TCodeModule);
procedure Run420(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot385_pedVG;
procedure Init420(var Image: TCodeModule);
  const DataBytes: array[0..199] of Byte = (
    112,101,100,86,71,0,0,0,112,101,100,95,99,46,98,109,102,0,0,0,112,101,100,95,115,105,103,110,115,46,98,109,
    102,0,0,0,253,11,0,0,160,0,0,0,150,0,0,0,174,0,0,0,93,5,0,0,199,0,0,0,31,1,0,0,
    82,1,0,0,42,5,0,0,179,4,0,0,229,4,0,0,133,1,0,0,185,1,0,0,236,1,0,0,7,11,0,0,
    115,11,0,0,251,5,0,0,15,6,0,0,117,7,0,0,132,8,0,0,2,10,0,0,30,3,0,0,50,3,0,0,
    113,3,0,0,177,3,0,0,7,4,0,0,85,4,0,0,124,0,0,0,137,0,0,0,235,2,0,0,169,11,0,0,
    16,0,0,0,16,0,0,0,11,0,0,0,40,0,0,0,10,0,0,0,5,0,0,0,9,0,0,0,5,0,0,0,
    8,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'pedVG'; Path := Name+'.pas';
    Pool := 9; Procs := 31; Code := Procs;
    Multi := 5; Extra := 130;
    Globals := 23; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 406;
    Imports[2].Target := 405;
    Imports[3].Target := 0;
    Imports[4].Target := 407;
  end end;

procedure Run420(var PC: Integer; const D: TDirectContext);
begin
  Run385(PC, D);
end;
end.
