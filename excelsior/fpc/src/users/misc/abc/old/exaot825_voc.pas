unit ExAot825_voc;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from old/voc.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init825(var Image: TCodeModule);
procedure Run825(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot822_voc;
procedure Init825(var Image: TCodeModule);
  const DataBytes: array[0..195] of Byte = (
    118,111,99,0,37,115,92,110,0,0,0,0,32,32,37,45,55,53,46,55,53,115,92,110,0,0,0,0,32,32,37,45,
    55,53,46,55,53,115,92,110,0,0,0,0,102,105,114,115,116,63,0,0,37,99,92,110,92,110,0,0,37,100,92,114,
    0,0,0,0,117,115,97,103,101,58,32,118,111,99,32,45,109,32,100,105,99,116,105,111,110,97,114,121,32,46,46,46,
    0,0,0,0,116,109,112,0,116,109,112,46,97,98,99,32,97,108,114,101,97,100,121,32,101,120,105,115,116,115,0,0,
    116,109,112,0,77,105,115,115,105,110,103,32,100,105,99,116,105,111,110,97,114,121,0,0,84,111,116,97,108,32,118,111,
    99,97,98,117,108,97,114,121,32,118,111,108,117,109,101,32,37,100,32,119,111,114,100,115,0,0,0,0,164,0,0,0,
    8,0,0,0);

  begin with Image do begin
    Name := 'voc'; Path := Name+'.pas';
    Pool := 47; Procs := 2; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 12; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 45;
    Imports[1].Target := 7;
    Imports[2].Target := 6;
    Imports[3].Target := 491;
  end end;

procedure Run825(var PC: Integer; const D: TDirectContext);
begin
  Run822(PC, D);
end;
end.
