unit ExAot40_Statistics;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeStatistics via the native adapter. }
procedure Init40(var Image: TCodeModule);

implementation
procedure Init40(var Image: TCodeModule);
  const DataBytes: array[0..71] of Byte = (
    83,116,97,116,105,115,116,105,99,115,0,0,44,0,0,0,79,0,0,0,118,0,0,0,142,0,0,0,146,0,0,0,
    150,0,0,0,154,0,0,0,92,0,0,0,98,0,0,0,104,0,0,0,110,0,0,0,57,0,0,0,63,0,0,0,
    162,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'Statistics'; Path := Name+'.pas';
    Pool := 16; Procs := 2; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 6; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 58;
    Imports[1].Target := 50;
    Imports[2].Target := 0;
    NativeBody := True;
  end end;
end.
