unit ExAot732_pedScreen;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/pedScreen.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init732(var Image: TCodeModule);
procedure Run732(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot729_pedScreen;
procedure Init732(var Image: TCodeModule);
  const DataBytes: array[0..139] of Byte = (
    112,101,100,83,99,114,101,101,110,0,0,0,37,115,0,0,37,115,0,0,0,0,0,0,37,8,0,0,18,7,0,0,
    93,7,0,0,70,7,0,0,173,7,0,0,199,7,0,0,6,8,0,0,19,8,0,0,100,0,0,0,153,0,0,0,
    78,1,0,0,36,1,0,0,140,2,0,0,248,2,0,0,137,3,0,0,253,3,0,0,184,5,0,0,108,4,0,0,
    121,4,0,0,134,4,0,0,171,4,0,0,56,6,0,0,129,6,0,0,163,6,0,0,197,6,0,0,19,0,0,0,
    80,0,0,0,18,0,0,0,208,7,0,0);

  begin with Image do begin
    Name := 'pedScreen'; Path := Name+'.pas';
    Pool := 6; Procs := 25; Code := Procs;
    Multi := 2; Extra := 2080;
    Globals := 57; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 846;
    Imports[1].Target := 857;
    Imports[2].Target := 847;
    Imports[3].Target := 636;
    Imports[4].Target := 55;
    Imports[5].Target := 633;
  end end;

procedure Run732(var PC: Integer; const D: TDirectContext);
begin
  Run729(PC, D);
end;
end.
