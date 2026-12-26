unit ExAot345_inFlow;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from mx86/inFlow.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init345(var Image: TCodeModule);
procedure Run345(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot312_inFlow;
procedure Init345(var Image: TCodeModule);
  const DataBytes: array[0..59] of Byte = (
    105,110,70,108,111,119,0,0,199,0,0,0,42,3,0,0,112,1,0,0,231,1,0,0,23,3,0,0,50,4,0,0,
    32,0,0,0,89,0,0,0,108,0,0,0,174,0,0,0,85,3,0,0,147,3,0,0,118,0,0,0);

  begin with Image do begin
    Name := 'inFlow'; Path := Name+'.pas';
    Pool := 7; Procs := 8; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 16; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 359;
    Imports[2].Target := 363;
    Imports[3].Target := 349;
    Imports[4].Target := 364;
    Imports[5].Target := 361;
    Imports[6].Target := 358;
    Imports[7].Target := 362;
  end end;

procedure Run345(var PC: Integer; const D: TDirectContext);
begin
  Run312(PC, D);
end;
end.
