unit ExAot449_intRAM;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from vmcpu.2/intRAM.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init449(var Image: TCodeModule);
procedure Run449(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot448_intRAM;
procedure Init449(var Image: TCodeModule);
  const DataBytes: array[0..63] of Byte = (
    105,110,116,82,65,77,0,0,201,0,0,0,204,0,0,0,243,0,0,0,48,0,0,0,111,0,0,0,71,0,0,0,
    97,0,0,0,125,0,0,0,148,0,0,0,171,0,0,0,216,0,0,0,183,0,0,0,214,0,0,0,235,0,0,0);

  begin with Image do begin
    Name := 'intRAM'; Path := Name+'.pas';
    Pool := 4; Procs := 12; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 13; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 697;
  end end;

procedure Run449(var PC: Integer; const D: TDirectContext);
begin
  Run448(PC, D);
end;
end.
