unit ExAot426_ModelMisc;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/ModelMisc.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init426(var Image: TCodeModule);
procedure Run426(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot402_ModelMisc;
procedure Init426(var Image: TCodeModule);
  const DataBytes: array[0..83] of Byte = (
    77,111,100,101,108,77,105,115,99,0,0,0,68,97,110,103,101,33,32,67,114,97,115,104,32,105,110,32,109,111,100,101,
    108,58,32,37,115,0,0,0,179,3,0,0,228,1,0,0,15,2,0,0,35,2,0,0,251,2,0,0,150,3,0,0,
    151,2,0,0,22,3,0,0,87,0,0,0,87,1,0,0,44,0,0,0);

  begin with Image do begin
    Name := 'ModelMisc'; Path := Name+'.pas';
    Pool := 10; Procs := 11; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 23; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 34;
    Imports[1].Target := 55;
    Imports[2].Target := 0;
    Imports[3].Target := 427;
    Imports[4].Target := 432;
    Imports[5].Target := 423;
  end end;

procedure Run426(var PC: Integer; const D: TDirectContext);
begin
  Run402(PC, D);
end;
end.
