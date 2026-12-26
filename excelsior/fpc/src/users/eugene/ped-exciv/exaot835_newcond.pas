unit ExAot835_newcond;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/newcond.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init835(var Image: TCodeModule);
procedure Run835(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot834_newcond;
procedure Init835(var Image: TCodeModule);
  const DataBytes: array[0..163] of Byte = (
    110,101,119,99,111,110,100,0,69,120,112,101,99,116,101,100,32,109,111,100,101,108,32,118,101,114,115,105,111,110,32,50,
    49,44,32,103,111,116,32,37,100,0,0,0,238,197,211,207,207,212,215,197,212,211,212,215,201,197,32,215,197,210,211,201,
    202,32,208,210,201,32,222,212,197,206,201,201,201,32,205,207,196,197,204,201,46,0,0,0,82,5,0,0,68,0,0,0,
    134,0,0,0,70,0,0,0,43,1,0,0,65,1,0,0,180,1,0,0,142,1,0,0,58,2,0,0,70,2,0,0,
    249,2,0,0,254,2,0,0,4,3,0,0,172,3,0,0,203,3,0,0,58,5,0,0,144,4,0,0,3,0,0,0,
    4,0,0,0);

  begin with Image do begin
    Name := 'newcond'; Path := Name+'.pas';
    Pool := 22; Procs := 17; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 19; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 408;
    Imports[1].Target := 852;
    Imports[2].Target := 0;
    Imports[3].Target := 403;
    Imports[4].Target := 400;
    Imports[5].Target := 401;
    Imports[6].Target := 399;
    Imports[7].Target := 847;
    Imports[8].Target := 845;
    Imports[9].Target := 55;
  end end;

procedure Run835(var PC: Integer; const D: TDirectContext);
begin
  Run834(PC, D);
end;
end.
