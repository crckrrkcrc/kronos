unit ExAot632_Layout;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/Layout.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init632(var Image: TCodeModule);
procedure Run632(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot555_Layout;
procedure Init632(var Image: TCodeModule);
  const DataBytes: array[0..291] of Byte = (
    76,97,121,111,117,116,0,0,227,1,0,0,68,2,0,0,68,2,0,0,68,2,0,0,231,1,0,0,239,1,0,0,
    250,1,0,0,2,2,0,0,13,2,0,0,21,2,0,0,32,2,0,0,40,2,0,0,59,2,0,0,51,2,0,0,
    69,7,0,0,150,6,0,0,150,6,0,0,150,6,0,0,87,6,0,0,92,6,0,0,100,6,0,0,105,6,0,0,
    113,6,0,0,118,6,0,0,126,6,0,0,131,6,0,0,144,6,0,0,139,6,0,0,22,6,0,0,189,5,0,0,
    189,5,0,0,189,5,0,0,126,5,0,0,131,5,0,0,139,5,0,0,144,5,0,0,152,5,0,0,157,5,0,0,
    165,5,0,0,170,5,0,0,183,5,0,0,178,5,0,0,67,114,101,97,116,105,110,103,32,102,114,111,110,116,46,46,
    46,0,0,0,76,97,121,111,117,116,105,110,103,46,46,46,0,0,0,0,67,111,109,101,32,98,97,99,107,46,46,46,
    0,0,0,0,26,9,0,0,138,8,0,0,56,0,0,0,160,0,0,0,166,0,0,0,211,0,0,0,144,1,0,0,
    128,2,0,0,10,4,0,0,16,4,0,0,126,4,0,0,49,5,0,0,110,7,0,0,76,7,0,0,4,0,0,0,
    32,0,0,0);

  begin with Image do begin
    Name := 'Layout'; Path := Name+'.pas';
    Pool := 57; Procs := 14; Code := Procs;
    Multi := 1; Extra := 32;
    Globals := 47; SetLength(Imports,15);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 641;
    Imports[1].Target := 638;
    Imports[2].Target := 636;
    Imports[3].Target := 850;
    Imports[4].Target := 627;
    Imports[5].Target := 637;
    Imports[6].Target := 646;
    Imports[7].Target := 644;
    Imports[8].Target := 645;
    Imports[9].Target := 851;
    Imports[10].Target := 732;
    Imports[11].Target := 846;
    Imports[12].Target := 847;
    Imports[13].Target := 55;
    Imports[14].Target := 633;
  end end;

procedure Run632(var PC: Integer; const D: TDirectContext);
begin
  Run555(PC, D);
end;
end.
