unit ExAot459_gcVideo;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from 3d3.1/gcVideo.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init459(var Image: TCodeModule);
procedure Run459(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot260_gcVideo;
procedure Init459(var Image: TCodeModule);
  const DataBytes: array[0..203] of Byte = (
    103,99,86,105,100,101,111,0,15,0,0,0,7,0,0,0,11,0,0,0,3,0,0,0,13,0,0,0,5,0,0,0,
    9,0,0,0,1,0,0,0,14,0,0,0,6,0,0,0,10,0,0,0,2,0,0,0,12,0,0,0,4,0,0,0,
    8,0,0,0,0,0,0,0,189,4,0,0,193,0,0,0,220,0,0,0,206,0,0,0,235,2,0,0,178,2,0,0,
    186,4,0,0,188,4,0,0,84,0,0,0,105,0,0,0,122,0,0,0,140,0,0,0,156,0,0,0,173,0,0,0,
    235,0,0,0,23,1,0,0,145,1,0,0,39,2,0,0,175,3,0,0,133,3,0,0,44,4,0,0,16,0,0,0,
    16,0,0,0,15,0,0,0,16,0,0,0,14,0,0,0,16,0,0,0,13,0,0,0,16,0,0,0,12,0,0,0,
    16,0,0,0,10,0,0,0,5,0,0,0);

  begin with Image do begin
    Name := 'gcVideo'; Path := Name+'.pas';
    Pool := 18; Procs := 21; Code := Procs;
    Multi := 6; Extra := 85;
    Globals := 26; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 6;
    Imports[1].Target := 46;
    Imports[2].Target := 55;
  end end;

procedure Run459(var PC: Integer; const D: TDirectContext);
begin
  Run260(PC, D);
end;
end.
