unit ExAot801_piano;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from games/piano.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init801(var Image: TCodeModule);
procedure Run801(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot799_piano;
procedure Init801(var Image: TCodeModule);
  const DataBytes: array[0..99] of Byte = (
    112,105,97,110,111,0,0,0,114,0,0,0,120,0,0,0,142,0,0,0,126,0,0,0,132,0,0,0,29,0,0,0,
    35,0,0,0,41,0,0,0,47,0,0,0,53,0,0,0,59,0,0,0,65,0,0,0,71,0,0,0,77,0,0,0,
    83,0,0,0,89,0,0,0,95,0,0,0,97,119,115,101,100,102,116,103,121,104,117,106,0,0,0,0,147,0,0,0,
    8,0,0,0);

  begin with Image do begin
    Name := 'piano'; Path := Name+'.pas';
    Pool := 23; Procs := 2; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 12; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 866;
    Imports[1].Target := 478;
  end end;

procedure Run801(var PC: Integer; const D: TDirectContext);
begin
  Run799(PC, D);
end;
end.
