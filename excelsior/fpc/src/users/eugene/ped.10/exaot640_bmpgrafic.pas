unit ExAot640_bmpGrafic;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/bmpGrafic.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init640(var Image: TCodeModule);
procedure Run640(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot563_bmpGrafic;
procedure Init640(var Image: TCodeModule);
  const DataBytes: array[0..159] of Byte = (
    98,109,112,71,114,97,102,105,99,0,0,0,37,115,92,114,0,0,0,0,174,5,0,0,186,5,0,0,198,5,0,0,
    210,5,0,0,37,115,46,98,109,112,0,0,70,79,78,84,46,102,110,116,0,0,0,0,12,9,0,0,47,8,0,0,
    112,8,0,0,165,8,0,0,88,0,0,0,133,0,0,0,187,0,0,0,137,1,0,0,241,1,0,0,24,2,0,0,
    55,2,0,0,194,4,0,0,7,5,0,0,81,5,0,0,122,5,0,0,154,5,0,0,230,5,0,0,90,6,0,0,
    184,6,0,0,60,7,0,0,134,7,0,0,192,7,0,0,16,0,0,0,20,0,0,0,14,0,0,0,0,3,0,0);

  begin with Image do begin
    Name := 'bmpGrafic'; Path := Name+'.pas';
    Pool := 14; Procs := 22; Code := Procs;
    Multi := 2; Extra := 788;
    Globals := 33; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 642;
    Imports[1].Target := 846;
    Imports[2].Target := 843;
    Imports[3].Target := 844;
    Imports[4].Target := 854;
    Imports[5].Target := 636;
    Imports[6].Target := 847;
    Imports[7].Target := 852;
    Imports[8].Target := 858;
    Imports[9].Target := 55;
    Imports[10].Target := 633;
  end end;

procedure Run640(var PC: Integer; const D: TDirectContext);
begin
  Run563(PC, D);
end;
end.
