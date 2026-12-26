unit ExAot39_Signals;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeSignals via the native adapter. }
procedure Init39(var Image: TCodeModule);

implementation
procedure Init39(var Image: TCodeModule);
  const DataBytes: array[0..79] of Byte = (
    83,105,103,110,97,108,115,0,161,1,0,0,72,0,0,0,120,0,0,0,235,0,0,0,241,0,0,0,247,0,0,0,
    12,1,0,0,18,1,0,0,28,1,0,0,79,1,0,0,53,1,0,0,114,1,0,0,120,1,0,0,159,0,0,0,
    196,0,0,0,124,1,0,0,130,1,0,0,155,1,0,0);

  begin with Image do begin
    Name := 'Signals'; Path := Name+'.pas';
    Pool := 2; Procs := 18; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 6; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 55;
    NativeBody := True;
  end end;
end.
