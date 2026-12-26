unit ExAot471_bcText;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from bcad/bcText.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init471(var Image: TCodeModule);
procedure Run471(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot191_bcText;
procedure Init471(var Image: TCodeModule);
  const DataBytes: array[0..123] of Byte = (
    98,99,84,101,120,116,0,0,0,0,0,0,114,0,0,0,98,99,77,97,105,110,46,112,108,102,0,0,102,105,108,101,
    32,98,99,77,97,105,110,46,112,108,102,0,48,6,0,0,75,2,0,0,110,2,0,0,13,3,0,0,63,3,0,0,
    25,4,0,0,193,3,0,0,65,4,0,0,227,4,0,0,80,0,0,0,86,0,0,0,93,0,0,0,112,0,0,0,
    130,0,0,0,190,0,0,0,153,1,0,0,12,1,0,0,179,2,0,0,138,3,0,0,154,4,0,0);

  begin with Image do begin
    Name := 'bcText'; Path := Name+'.pas';
    Pool := 11; Procs := 20; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 16; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 34;
    Imports[2].Target := 7;
    Imports[3].Target := 36;
    Imports[4].Target := 56;
    Imports[5].Target := 55;
    Imports[6].Target := 67;
    Imports[7].Target := 68;
    Imports[8].Target := 134;
  end end;

procedure Run471(var PC: Integer; const D: TDirectContext);
begin
  Run191(PC, D);
end;
end.
