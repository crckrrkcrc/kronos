unit ExAot44_myEditor;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeMyEditor via the native adapter. }
procedure Init44(var Image: TCodeModule);

implementation
procedure Init44(var Image: TCodeModule);
  const DataBytes: array[0..35] of Byte = (
    109,121,69,100,105,116,111,114,0,0,0,0,44,0,0,0,24,0,0,0,25,0,0,0,32,0,0,0,38,0,0,0,
    40,0,0,0);

  begin with Image do begin
    Name := 'myEditor'; Path := Name+'.pas';
    Pool := 3; Procs := 6; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 23; SetLength(Imports,0);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    NativeBody := True;
  end end;
end.
