unit ExAot491_dicFile;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from abc/dicFile.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init491(var Image: TCodeModule);
procedure Run491(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot201_dicFile;
procedure Init491(var Image: TCodeModule);
  const DataBytes: array[0..219] of Byte = (
    100,105,99,70,105,108,101,0,78,111,32,109,101,109,111,114,121,32,102,111,114,32,100,105,99,116,105,111,110,97,114,121,
    46,92,110,0,73,79,32,101,114,114,111,114,58,32,37,37,115,46,92,110,0,0,0,0,46,0,0,0,37,115,0,0,
    97,98,99,0,114,119,0,0,97,98,99,0,114,119,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    29,11,0,0,17,1,0,0,210,2,0,0,255,1,0,0,164,7,0,0,251,9,0,0,87,9,0,0,35,8,0,0,
    227,10,0,0,109,2,0,0,116,0,0,0,135,0,0,0,162,0,0,0,226,0,0,0,7,1,0,0,168,3,0,0,
    131,4,0,0,114,5,0,0,146,6,0,0,30,6,0,0,34,7,0,0,200,7,0,0,69,8,0,0,170,8,0,0,
    130,9,0,0,32,10,0,0,96,10,0,0,172,10,0,0,28,11,0,0,4,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'dicFile'; Path := Name+'.pas';
    Pool := 24; Procs := 29; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 14; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 36;
    Imports[2].Target := 37;
    Imports[3].Target := 34;
    Imports[4].Target := 43;
    Imports[5].Target := 56;
  end end;

procedure Run491(var PC: Integer; const D: TDirectContext);
begin
  Run201(PC, D);
end;
end.
