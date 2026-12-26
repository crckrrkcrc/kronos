unit ExAot728_ped;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/ped.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init728(var Image: TCodeModule);
procedure Run728(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot727_ped;
procedure Init728(var Image: TCodeModule);
  const DataBytes: array[0..163] of Byte = (
    112,101,100,0,238,213,32,222,212,207,32,218,196,197,211,216,32,206,197,32,208,207,206,209,212,206,207,63,0,0,0,0,
    109,111,100,101,108,32,110,97,109,101,0,0,67,97,110,115,101,108,32,33,33,33,32,32,65,114,101,32,121,111,117,32,
    115,117,114,101,32,63,0,0,177,0,0,0,50,0,0,0,60,0,0,0,60,0,0,0,150,0,0,0,155,0,0,0,
    112,101,100,124,104,101,108,112,124,114,101,97,100,32,109,111,100,101,108,124,110,101,119,32,109,111,100,101,108,124,116,111,
    111,108,115,32,109,101,110,117,124,99,97,110,115,101,108,0,43,1,0,0,12,0,0,0,182,0,0,0,2,0,0,0,
    4,0,0,0);

  begin with Image do begin
    Name := 'ped'; Path := Name+'.pas';
    Pool := 36; Procs := 3; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 18; SetLength(Imports,12);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 422;
    Imports[1].Target := 432;
    Imports[2].Target := 429;
    Imports[3].Target := 430;
    Imports[4].Target := 443;
    Imports[5].Target := 441;
    Imports[6].Target := 431;
    Imports[7].Target := 438;
    Imports[8].Target := 0;
    Imports[9].Target := 427;
    Imports[10].Target := 425;
    Imports[11].Target := 423;
  end end;

procedure Run728(var PC: Integer; const D: TDirectContext);
begin
  Run727(PC, D);
end;
end.
