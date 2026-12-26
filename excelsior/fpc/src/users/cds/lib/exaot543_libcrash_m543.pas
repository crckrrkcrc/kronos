unit ExAot543_libCrash_m543;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib/libCrash.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init543(var Image: TCodeModule);
procedure Run543(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot199_libCrash;
procedure Init543(var Image: TCodeModule);
  const DataBytes: array[0..43] of Byte = (
    108,105,98,67,114,97,115,104,0,0,0,0,117,1,0,0,24,0,0,0,79,1,0,0,239,0,0,0,38,1,0,0,
    99,0,0,0,3,0,0,0,100,0,0,0);

  begin with Image do begin
    Name := 'libCrash'; Path := Name+'.pas';
    Pool := 3; Procs := 6; Code := Procs;
    Multi := 1; Extra := 100;
    Globals := 11; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 34;
    Imports[1].Target := 55;
    Imports[2].Target := 0;
  end end;

procedure Run543(var PC: Integer; const D: TDirectContext);
begin
  Run199(PC, D);
end;
end.
