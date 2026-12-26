unit ExAot391_VF_m391;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/VF.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init391(var Image: TCodeModule);
procedure Run391(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot246_VF;
procedure Init391(var Image: TCodeModule);
  const DataBytes: array[0..67] of Byte = (
    86,70,0,0,112,101,100,95,99,46,98,109,102,0,0,0,114,0,0,0,67,97,110,32,110,111,116,32,114,101,97,100,
    32,102,111,110,116,32,102,114,111,109,32,102,105,108,101,32,34,37,115,34,46,92,110,0,137,0,0,0,109,0,0,0,
    12,0,0,0);

  begin with Image do begin
    Name := 'VF'; Path := Name+'.pas';
    Pool := 14; Procs := 3; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 9; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 36;
    Imports[2].Target := 393;
  end end;

procedure Run391(var PC: Integer; const D: TDirectContext);
begin
  Run246(PC, D);
end;
end.
