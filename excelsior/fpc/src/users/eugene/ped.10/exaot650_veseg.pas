unit ExAot650_veSeg;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/veSeg.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init650(var Image: TCodeModule);
procedure Run650(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot573_veSeg;
procedure Init650(var Image: TCodeModule);
  const DataBytes: array[0..67] of Byte = (
    118,101,83,101,103,0,0,0,76,5,0,0,141,0,0,0,164,0,0,0,4,1,0,0,194,1,0,0,28,4,0,0,
    6,5,0,0,53,5,0,0,39,1,0,0,60,0,0,0,109,0,0,0,215,0,0,0,147,1,0,0,160,1,0,0,
    173,1,0,0);

  begin with Image do begin
    Name := 'veSeg'; Path := Name+'.pas';
    Pool := 2; Procs := 15; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 10; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 854;
    Imports[1].Target := 649;
    Imports[2].Target := 853;
    Imports[3].Target := 857;
    Imports[4].Target := 55;
    Imports[5].Target := 633;
  end end;

procedure Run650(var PC: Integer; const D: TDirectContext);
begin
  Run573(PC, D);
end;
end.
