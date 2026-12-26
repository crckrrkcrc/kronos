unit ExAot422_Menu;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/Menu.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init422(var Image: TCodeModule);
procedure Run422(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot398_Menu;
procedure Init422(var Image: TCodeModule);
  const DataBytes: array[0..171] of Byte = (
    77,101,110,117,0,0,0,0,37,115,0,0,89,101,115,0,78,111,0,0,37,115,0,0,37,115,0,0,0,0,0,0,
    37,115,0,0,37,99,0,0,37,99,0,0,37,115,0,0,37,115,0,0,32,32,0,0,37,115,32,0,37,99,0,0,
    37,99,0,0,37,115,0,0,37,36,56,104,32,37,55,100,92,110,0,0,112,114,101,115,115,32,69,83,67,0,0,0,
    126,15,0,0,137,7,0,0,178,1,0,0,254,2,0,0,4,3,0,0,252,3,0,0,73,8,0,0,116,10,0,0,
    92,5,0,0,42,12,0,0,98,14,0,0,222,14,0,0,63,14,0,0,30,15,0,0,83,15,0,0,76,0,0,0,
    244,6,0,0,1,14,0,0,58,15,0,0);

  begin with Image do begin
    Name := 'Menu'; Path := Name+'.pas';
    Pool := 24; Procs := 19; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 14; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 428;
    Imports[1].Target := 427;
    Imports[2].Target := 55;
    Imports[3].Target := 34;
    Imports[4].Target := 443;
    Imports[5].Target := 432;
    Imports[6].Target := 444;
    Imports[7].Target := 32;
    Imports[8].Target := 0;
    Imports[9].Target := 431;
  end end;

procedure Run422(var PC: Integer; const D: TDirectContext);
begin
  Run398(PC, D);
end;
end.
