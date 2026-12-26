unit ExAot503_fedScreen;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from fed/fedScreen.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init503(var Image: TCodeModule);
procedure Run503(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot266_fedScreen;
procedure Init503(var Image: TCodeModule);
  const DataBytes: array[0..327] of Byte = (
    102,101,100,83,99,114,101,101,110,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,
    1,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,2,0,0,0,
    2,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,2,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,
    3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,
    2,0,0,0,2,0,0,0,3,0,0,0,3,0,0,0,2,0,0,0,2,0,0,0,3,0,0,0,2,0,0,0,
    2,0,0,0,2,0,0,0,3,0,0,0,32,32,70,111,110,116,32,69,100,105,116,111,114,32,86,48,49,46,48,48,
    0,0,0,0,51,3,0,0,156,0,0,0,190,0,0,0,32,1,0,0,104,1,0,0,117,1,0,0,36,0,0,0,
    142,1,0,0,102,2,0,0,10,0,0,0,8,0,0,0,9,0,0,0,4,0,0,0,8,0,0,0,4,0,0,0,
    7,0,0,0,4,0,0,0,6,0,0,0,4,0,0,0,5,0,0,0,4,0,0,0,4,0,0,0,4,0,0,0,
    3,0,0,0,10,0,0,0);

  begin with Image do begin
    Name := 'fedScreen'; Path := Name+'.pas';
    Pool := 57; Procs := 9; Code := Procs;
    Multi := 8; Extra := 42;
    Globals := 22; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 131;
    Imports[1].Target := 36;
    Imports[2].Target := 132;
    Imports[3].Target := 67;
    Imports[4].Target := 128;
    Imports[5].Target := 130;
    Imports[6].Target := 56;
    Imports[7].Target := 55;
    Imports[8].Target := 66;
    Imports[9].Target := 68;
  end end;

procedure Run503(var PC: Integer; const D: TDirectContext);
begin
  Run266(PC, D);
end;
end.
