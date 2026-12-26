unit ExAot49_deBug;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeDebug via the native adapter. }
procedure Init49(var Image: TCodeModule);

implementation
procedure Init49(var Image: TCodeModule);
  const DataBytes: array[0..15] of Byte = (
    100,101,66,117,103,0,0,0,14,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'deBug'; Path := Name+'.pas';
    Pool := 2; Procs := 2; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 3; SetLength(Imports,0);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    NativeBody := True;
  end end;
end.
