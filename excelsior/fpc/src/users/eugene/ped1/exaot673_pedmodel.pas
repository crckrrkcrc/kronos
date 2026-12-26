unit ExAot673_pedModel;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped1/pedModel.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init673(var Image: TCodeModule);
procedure Run673(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot667_pedModel;
procedure Init673(var Image: TCodeModule);
  const DataBytes: array[0..111] of Byte = (
    112,101,100,77,111,100,101,108,0,0,0,0,46,46,46,46,46,0,0,0,226,10,0,0,93,7,0,0,145,7,0,0,
    234,7,0,0,180,8,0,0,87,9,0,0,255,9,0,0,208,1,0,0,249,5,0,0,111,4,0,0,76,0,0,0,
    93,0,0,0,158,0,0,0,207,0,0,0,16,1,0,0,55,1,0,0,93,1,0,0,98,1,0,0,153,1,0,0,
    4,0,0,0,0,4,0,0,3,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'pedModel'; Path := Name+'.pas';
    Pool := 5; Procs := 19; Code := Procs;
    Multi := 2; Extra := 1032;
    Globals := 12; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 854;
    Imports[1].Target := 853;
    Imports[2].Target := 844;
    Imports[3].Target := 843;
  end end;

procedure Run673(var PC: Integer; const D: TDirectContext);
begin
  Run667(PC, D);
end;
end.
