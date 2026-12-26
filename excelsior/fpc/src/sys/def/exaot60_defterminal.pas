unit ExAot60_defTerminal;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeDefinition via the native adapter. }
procedure Init60(var Image: TCodeModule);

implementation
procedure Init60(var Image: TCodeModule);
  const DataBytes: array[0..15] of Byte = (
    100,101,102,84,101,114,109,105,110,97,108,0,4,0,0,0);

  begin with Image do begin
    Name := 'defTerminal'; Path := Name+'.pas';
    Pool := 3; Procs := 1; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 3; SetLength(Imports,0);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    NativeBody := True;
  end end;
end.
