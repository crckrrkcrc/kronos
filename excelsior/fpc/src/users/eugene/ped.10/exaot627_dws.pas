unit ExAot627_DWS;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/DWS.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init627(var Image: TCodeModule);
procedure Run627(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot550_DWS;
procedure Init627(var Image: TCodeModule);
  const DataBytes: array[0..175] of Byte = (
    68,87,83,0,137,7,0,0,193,7,0,0,193,7,0,0,193,7,0,0,182,7,0,0,191,8,0,0,120,0,0,0,
    130,0,0,0,143,0,0,0,160,0,0,0,177,0,0,0,194,0,0,0,206,0,0,0,220,0,0,0,123,8,0,0,
    177,1,0,0,118,7,0,0,194,7,0,0,37,8,0,0,238,0,0,0,13,2,0,0,109,2,0,0,122,2,0,0,
    135,2,0,0,104,5,0,0,127,5,0,0,194,5,0,0,221,5,0,0,246,5,0,0,76,6,0,0,152,6,0,0,
    176,6,0,0,236,6,0,0,33,7,0,0,79,7,0,0,23,0,0,0,30,0,0,0,20,0,0,0,44,1,0,0,
    19,0,0,0,44,1,0,0,2,0,0,0,6,0,0,0);

  begin with Image do begin
    Name := 'DWS'; Path := Name+'.pas';
    Pool := 6; Procs := 30; Code := Procs;
    Multi := 4; Extra := 636;
    Globals := 34; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 646;
    Imports[1].Target := 645;
    Imports[2].Target := 854;
    Imports[3].Target := 853;
    Imports[4].Target := 636;
    Imports[5].Target := 644;
    Imports[6].Target := 55;
    Imports[7].Target := 633;
  end end;

procedure Run627(var PC: Integer; const D: TDirectContext);
begin
  Run550(PC, D);
end;
end.
