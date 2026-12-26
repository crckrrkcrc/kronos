unit ExAot359_pcTab;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from mx86/pcTab.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init359(var Image: TCodeModule);
procedure Run359(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot227_pcTab;
procedure Init359(var Image: TCodeModule);
  const DataBytes: array[0..15] of Byte = (
    112,99,84,97,98,0,0,0,12,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'pcTab'; Path := Name+'.pas';
    Pool := 2; Procs := 2; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 16; SetLength(Imports,0);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
  end end;

procedure Run359(var PC: Integer; const D: TDirectContext);
begin
  Run227(PC, D);
end;
end.
