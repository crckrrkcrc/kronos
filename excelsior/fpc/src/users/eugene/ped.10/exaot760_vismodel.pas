unit ExAot760_VisModel;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/VisModel.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init760(var Image: TCodeModule);
procedure Run760(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot750_VisModel;
procedure Init760(var Image: TCodeModule);
  const DataBytes: array[0..215] of Byte = (
    86,105,115,77,111,100,101,108,0,0,0,0,37,51,100,0,37,45,49,53,115,0,0,0,32,43,43,43,43,43,43,43,
    43,43,43,43,43,43,32,0,32,43,43,43,43,43,43,43,43,43,43,43,43,43,32,0,32,43,43,43,43,43,43,43,
    43,43,43,43,43,43,32,0,83,105,103,110,97,108,32,0,80,105,110,32,0,0,0,0,32,43,43,43,43,43,43,43,
    43,43,43,43,43,43,32,0,67,104,105,112,32,0,0,0,44,32,116,121,112,101,32,0,32,32,32,32,120,61,37,100,
    32,121,61,37,100,32,114,61,37,100,92,110,0,0,0,0,67,104,105,112,32,116,121,112,101,32,0,0,234,0,0,0,
    12,1,0,0,170,1,0,0,54,1,0,0,136,1,0,0,185,1,0,0,185,1,0,0,173,1,0,0,186,1,0,0,
    215,0,0,0,28,0,0,0,47,0,0,0,71,0,0,0,119,0,0,0,167,0,0,0);

  begin with Image do begin
    Name := 'VisModel'; Path := Name+'.pas';
    Pool := 47; Procs := 7; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 9; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 849;
    Imports[1].Target := 55;
    Imports[2].Target := 633;
  end end;

procedure Run760(var PC: Integer; const D: TDirectContext);
begin
  Run750(PC, D);
end;
end.
