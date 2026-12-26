unit ExAot661_new;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/new.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init661(var Image: TCodeModule);
procedure Run661(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot613_new;
procedure Init661(var Image: TCodeModule);
  const DataBytes: array[0..79] of Byte = (
    110,101,119,0,87,97,114,110,105,110,103,32,33,33,33,32,67,104,105,112,32,37,115,32,114,111,116,97,116,101,61,37,
    100,92,110,0,32,37,115,92,110,0,0,0,66,1,0,0,20,0,0,0,105,0,0,0,167,0,0,0,194,0,0,0,
    8,0,0,0,11,0,0,0,3,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'new'; Path := Name+'.pas';
    Pool := 11; Procs := 5; Code := Procs;
    Multi := 2; Extra := 15;
    Globals := 17; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 845;
    Imports[1].Target := 425;
    Imports[2].Target := 55;
    Imports[3].Target := 0;
    Imports[4].Target := 427;
    Imports[5].Target := 423;
    Imports[6].Target := 847;
  end end;

procedure Run661(var PC: Integer; const D: TDirectContext);
begin
  Run613(PC, D);
end;
end.
