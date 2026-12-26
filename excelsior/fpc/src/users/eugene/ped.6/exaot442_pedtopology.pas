unit ExAot442_pedTopology;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/pedTopology.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init442(var Image: TCodeModule);
procedure Run442(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot419_pedTopology;
procedure Init442(var Image: TCodeModule);
  const DataBytes: array[0..99] of Byte = (
    112,101,100,84,111,112,111,108,111,103,121,0,79,12,0,0,88,0,0,0,101,0,0,0,146,0,0,0,232,0,0,0,
    110,0,0,0,224,3,0,0,189,5,0,0,214,7,0,0,246,8,0,0,224,9,0,0,34,3,0,0,239,10,0,0,
    49,1,0,0,107,3,0,0,163,1,0,0,143,2,0,0,202,3,0,0,166,9,0,0,30,10,0,0,43,10,0,0,
    56,10,0,0);

  begin with Image do begin
    Name := 'pedTopology'; Path := Name+'.pas';
    Pool := 3; Procs := 22; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 41; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 432;
    Imports[1].Target := 55;
    Imports[2].Target := 440;
    Imports[3].Target := 426;
    Imports[4].Target := 0;
    Imports[5].Target := 431;
    Imports[6].Target := 438;
    Imports[7].Target := 423;
  end end;

procedure Run442(var PC: Integer; const D: TDirectContext);
begin
  Run419(PC, D);
end;
end.
