unit ExAot691_her;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from utk6.1/her.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init691(var Image: TCodeModule);
procedure Run691(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot684_her;
procedure Init691(var Image: TCodeModule);
  const DataBytes: array[0..91] of Byte = (
    104,101,114,0,100,97,116,37,36,51,100,0,99,109,100,63,63,63,0,0,42,0,0,0,46,0,0,0,209,1,0,0,
    48,0,0,0,119,0,0,0,173,0,0,0,218,0,0,0,249,0,0,0,47,1,0,0,76,1,0,0,131,1,0,0,
    148,1,0,0,197,1,0,0,203,1,0,0,5,0,0,0,4,0,0,0,2,0,0,0,10,0,0,0);

  begin with Image do begin
    Name := 'her'; Path := Name+'.pas';
    Pool := 7; Procs := 12; Code := Procs;
    Multi := 2; Extra := 14;
    Globals := 13; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 846;
    Imports[1].Target := 847;
    Imports[2].Target := 55;
  end end;

procedure Run691(var PC: Integer; const D: TDirectContext);
begin
  Run684(PC, D);
end;
end.
