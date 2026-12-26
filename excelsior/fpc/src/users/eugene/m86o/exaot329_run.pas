unit ExAot329_run;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86o/run.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init329(var Image: TCodeModule);
procedure Run329(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot229_run;
procedure Init329(var Image: TCodeModule);
  const DataBytes: array[0..243] of Byte = (
    114,117,110,0,73,47,79,32,101,114,114,111,114,44,32,102,105,108,101,32,34,37,115,34,58,32,37,37,115,46,92,110,
    0,0,0,0,73,110,118,97,108,105,100,32,101,120,101,32,102,105,108,101,32,34,37,115,34,46,92,110,0,0,0,0,
    37,115,46,101,120,101,0,0,114,0,0,0,84,111,111,32,108,111,110,103,32,99,111,100,101,46,92,110,0,0,0,0,
    30,6,140,200,142,216,137,38,56,0,140,22,58,0,250,139,38,48,0,142,22,50,0,251,30,255,30,52,0,31,250,139,
    38,56,0,142,22,58,0,251,7,31,203,0,86,68,85,32,98,117,102,102,101,114,32,110,111,116,32,102,111,117,110,100,
    46,92,110,0,73,56,48,56,54,32,98,117,102,102,101,114,32,110,111,116,32,102,111,117,110,100,46,92,110,0,0,0,
    114,117,110,32,60,102,105,108,101,32,110,97,109,101,62,92,110,0,0,0,60,3,0,0,32,0,0,0,132,0,0,0,
    79,0,0,0,112,0,0,0,20,2,0,0,68,2,0,0,251,2,0,0);

  begin with Image do begin
    Name := 'run'; Path := Name+'.pas';
    Pool := 53; Procs := 8; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 18; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 0;
    Imports[2].Target := 55;
    Imports[3].Target := 34;
    Imports[4].Target := 36;
    Imports[5].Target := 45;
    Imports[6].Target := 7;
  end end;

procedure Run329(var PC: Integer; const D: TDirectContext);
begin
  Run229(PC, D);
end;
end.
