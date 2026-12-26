unit ExAot644_pedPbl;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.10/pedPbl.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init644(var Image: TCodeModule);
procedure Run644(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot567_pedPbl;
procedure Init644(var Image: TCodeModule);
  const DataBytes: array[0..123] of Byte = (
    112,101,100,80,98,108,0,0,67,117,114,115,111,114,58,32,0,0,0,0,32,32,115,111,108,100,101,114,32,0,0,0,
    99,111,109,112,111,110,101,110,116,0,0,0,32,37,51,100,46,37,36,51,100,32,37,51,100,46,37,36,51,100,32,40,
    37,53,100,32,37,53,100,41,32,0,0,0,46,46,46,0,32,98,111,120,101,100,0,0,32,102,105,120,101,100,0,0,
    32,99,104,101,99,107,32,79,70,70,0,0,216,0,0,0,8,0,0,0,12,0,0,0,21,0,0,0);

  begin with Image do begin
    Name := 'pedPbl'; Path := Name+'.pas';
    Pool := 27; Procs := 2; Code := Procs;
    Multi := 1; Extra := 21;
    Globals := 20; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 646;
    Imports[1].Target := 732;
    Imports[2].Target := 852;
    Imports[3].Target := 846;
    Imports[4].Target := 55;
    Imports[5].Target := 633;
  end end;

procedure Run644(var PC: Integer; const D: TDirectContext);
begin
  Run567(PC, D);
end;
end.
