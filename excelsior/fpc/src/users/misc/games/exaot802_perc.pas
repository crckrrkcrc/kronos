unit ExAot802_perc;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from games/perc.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init802(var Image: TCodeModule);
procedure Run802(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot798_perc;
procedure Init802(var Image: TCodeModule);
  const DataBytes: array[0..43] of Byte = (
    112,101,114,99,0,0,0,0,218,0,0,0,20,0,0,0,32,0,0,0,53,0,0,0,177,0,0,0,4,0,0,0,
    32,3,0,0,3,0,0,0,25,0,0,0);

  begin with Image do begin
    Name := 'perc'; Path := Name+'.pas';
    Pool := 2; Procs := 5; Code := Procs;
    Multi := 2; Extra := 825;
    Globals := 17; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 845;
    Imports[1].Target := 866;
    Imports[2].Target := 504;
    Imports[3].Target := 864;
  end end;

procedure Run802(var PC: Integer; const D: TDirectContext);
begin
  Run798(PC, D);
end;
end.
