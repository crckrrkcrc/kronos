unit ExAot636_ModelMisc;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/ModelMisc.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init636(var Image: TCodeModule);
procedure Run636(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot559_ModelMisc;
procedure Init636(var Image: TCodeModule);
  const DataBytes: array[0..175] of Byte = (
    77,111,100,101,108,77,105,115,99,0,0,0,68,97,110,103,101,33,32,67,114,97,115,104,32,105,110,32,109,111,100,101,
    108,58,32,0,99,104,105,112,32,119,105,116,104,111,117,116,32,112,105,110,46,0,0,0,112,105,110,32,119,105,116,104,
    111,117,116,32,99,104,105,112,46,0,0,0,117,110,107,110,111,119,110,32,99,104,105,112,46,0,0,0,105,108,108,101,
    103,97,108,32,99,104,105,112,32,116,121,112,101,46,0,0,205,0,0,0,218,0,0,0,231,0,0,0,244,0,0,0,
    99,4,0,0,84,0,0,0,146,2,0,0,168,2,0,0,206,2,0,0,215,3,0,0,68,4,0,0,84,3,0,0,
    243,3,0,0,6,1,0,0,242,1,0,0,48,0,0,0);

  begin with Image do begin
    Name := 'ModelMisc'; Path := Name+'.pas';
    Pool := 32; Procs := 12; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 25; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 853;
    Imports[1].Target := 852;
    Imports[2].Target := 851;
    Imports[3].Target := 850;
    Imports[4].Target := 854;
    Imports[5].Target := 55;
    Imports[6].Target := 633;
  end end;

procedure Run636(var PC: Integer; const D: TDirectContext);
begin
  Run559(PC, D);
end;
end.
