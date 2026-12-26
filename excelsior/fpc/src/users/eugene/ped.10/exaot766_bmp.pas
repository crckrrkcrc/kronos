unit ExAot766_bmp;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/bmp.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init766(var Image: TCodeModule);
procedure Run766(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot756_bmp;
procedure Init766(var Image: TCodeModule);
  const DataBytes: array[0..299] of Byte = (
    98,109,112,0,98,109,112,32,60,109,111,100,101,108,32,110,97,109,101,62,32,45,112,32,32,208,197,222,193,212,216,32,
    207,212,210,201,211,207,215,193,206,206,207,199,207,32,198,193,202,204,193,46,0,0,0,0,98,109,112,32,60,109,111,100,
    101,108,32,110,97,109,101,62,32,45,99,32,32,207,212,210,201,211,207,215,203,193,32,207,207,212,211,213,212,211,212,215,
    213,192,221,201,200,32,211,215,209,218,197,202,46,0,0,0,98,109,112,32,60,109,111,100,101,108,32,110,97,109,101,62,
    32,45,100,32,32,207,212,210,201,211,207,215,203,193,32,211,194,207,210,207,222,206,207,199,207,32,222,197,210,212,197,214,
    193,46,0,0,98,109,112,32,60,109,111,100,101,108,32,110,97,109,101,62,32,32,32,32,32,207,212,210,201,211,207,215,
    203,193,32,205,197,212,193,204,201,218,193,195,201,201,46,0,98,109,112,32,60,109,111,100,101,108,32,110,97,109,101,62,
    32,60,115,105,103,110,97,108,62,32,207,212,210,201,211,207,215,203,193,32,205,197,212,193,204,201,218,193,195,201,201,32,
    211,201,199,206,193,204,193,46,0,0,0,0,0,0,0,0,4,0,0,0,4,0,0,0,20,0,0,0,3,0,0,0,
    20,0,0,0,2,0,0,0,11,0,0,0);

  begin with Image do begin
    Name := 'bmp'; Path := Name+'.pas';
    Pool := 68; Procs := 1; Code := Procs;
    Multi := 3; Extra := 51;
    Globals := 16; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 845;
    Imports[1].Target := 851;
    Imports[2].Target := 850;
    Imports[3].Target := 635;
    Imports[4].Target := 871;
    Imports[5].Target := 55;
    Imports[6].Target := 633;
    Imports[7].Target := 640;
    Imports[8].Target := 847;
  end end;

procedure Run766(var PC: Integer; const D: TDirectContext);
begin
  Run756(PC, D);
end;
end.
