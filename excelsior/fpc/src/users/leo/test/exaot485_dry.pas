unit ExAot485_dry;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from test/dry.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init485(var Image: TCodeModule);
procedure Run485(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot291_dry;
procedure Init485(var Image: TCodeModule);
  const DataBytes: array[0..283] of Byte = (
    100,114,121,0,212,0,0,0,216,0,0,0,230,0,0,0,242,0,0,0,234,0,0,0,80,108,101,97,115,101,44,32,
    119,97,105,116,32,97,98,111,117,116,32,54,48,32,115,101,99,111,110,100,115,92,110,0,68,72,82,89,83,84,79,78,
    69,32,80,82,79,71,82,65,77,44,32,83,79,77,69,32,83,84,82,73,78,71,0,0,68,72,82,89,83,84,79,78,
    69,32,80,82,79,71,82,65,77,44,32,50,39,78,68,32,83,84,82,73,78,71,0,0,68,104,114,121,115,116,111,110,
    101,32,116,105,109,101,32,102,111,114,32,37,100,32,112,97,115,115,101,115,32,61,32,37,100,32,115,101,99,115,92,110,
    0,0,0,0,84,104,105,115,32,109,97,99,104,105,110,101,32,98,101,110,99,104,109,97,114,107,115,32,97,116,32,37,
    100,32,100,104,114,121,115,116,111,110,101,115,47,115,101,99,111,110,100,92,110,0,0,0,199,2,0,0,52,0,0,0,
    243,0,0,0,81,0,0,0,184,0,0,0,103,0,0,0,164,0,0,0,178,0,0,0,155,1,0,0,2,1,0,0,
    72,1,0,0,89,1,0,0,169,1,0,0,7,0,0,0,41,10,0,0,6,0,0,0,51,0,0,0);

  begin with Image do begin
    Name := 'dry'; Path := Name+'.pas';
    Pool := 54; Procs := 13; Code := Procs;
    Multi := 2; Extra := 2652;
    Globals := 15; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 35;
    Imports[2].Target := 43;
    Imports[3].Target := 7;
  end end;

procedure Run485(var PC: Integer; const D: TDirectContext);
begin
  Run291(PC, D);
end;
end.
