unit ExAot769_chain;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.9/chain.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init769(var Image: TCodeModule);
procedure Run769(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot767_chain;
procedure Init769(var Image: TCodeModule);
  const DataBytes: array[0..235] of Byte = (
    99,104,97,105,110,0,0,0,37,49,53,115,0,0,0,0,32,45,32,37,45,49,53,115,0,0,0,0,32,58,32,37,
    100,32,37,100,32,37,100,32,61,32,37,100,92,110,0,0,92,110,0,0,37,51,100,45,37,45,49,53,115,0,0,0,
    92,110,0,0,59,92,110,0,37,115,92,110,0,0,0,0,92,110,0,0,32,32,32,32,32,32,32,32,0,0,0,0,
    37,52,100,32,37,45,49,52,115,0,0,0,92,110,0,0,45,0,0,0,92,110,0,0,99,104,97,105,110,32,60,102,
    105,108,101,32,110,97,109,101,62,32,91,45,99,118,105,116,93,0,0,0,46,99,111,110,0,0,0,0,67,114,101,97,
    116,101,32,110,101,119,32,109,111,100,101,108,32,63,0,0,87,114,105,116,101,32,109,111,100,105,102,105,101,100,32,109,
    111,100,101,108,32,63,0,0,36,92,110,0,106,1,0,0,16,0,0,0,185,0,0,0,91,1,0,0,3,0,0,0,
    4,0,0,0,2,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'chain'; Path := Name+'.pas';
    Pool := 51; Procs := 4; Code := Procs;
    Multi := 2; Extra := 8;
    Globals := 17; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 667;
    Imports[1].Target := 666;
    Imports[2].Target := 852;
    Imports[3].Target := 845;
    Imports[4].Target := 849;
  end end;

procedure Run769(var PC: Integer; const D: TDirectContext);
begin
  Run767(PC, D);
end;
end.
