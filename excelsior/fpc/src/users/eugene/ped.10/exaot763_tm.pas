unit ExAot763_tm;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/tm.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init763(var Image: TCodeModule);
procedure Run763(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot753_tm;
procedure Init763(var Image: TCodeModule);
  const DataBytes: array[0..51] of Byte = (
    116,109,0,0,116,109,32,60,109,111,100,101,108,32,110,97,109,101,62,92,110,0,0,0,37,115,92,110,0,0,0,0,
    4,0,0,0,3,0,0,0,4,0,0,0,2,0,0,0,11,0,0,0);

  begin with Image do begin
    Name := 'tm'; Path := Name+'.pas';
    Pool := 8; Procs := 1; Code := Procs;
    Multi := 2; Extra := 15;
    Globals := 14; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 762;
    Imports[1].Target := 851;
    Imports[2].Target := 850;
    Imports[3].Target := 635;
    Imports[4].Target := 55;
    Imports[5].Target := 633;
    Imports[6].Target := 845;
    Imports[7].Target := 847;
  end end;

procedure Run763(var PC: Integer; const D: TDirectContext);
begin
  Run753(PC, D);
end;
end.
