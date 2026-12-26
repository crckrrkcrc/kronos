unit ExAot498_fcDefs;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeDefinition via the native adapter. }
procedure Init498(var Image: TCodeModule);

implementation
procedure Init498(var Image: TCodeModule);
  const DataBytes: array[0..11] of Byte = (
    102,99,68,101,102,115,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'fcDefs'; Path := Name+'.pas';
    Pool := 2; Procs := 1; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 3; SetLength(Imports,0);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    NativeBody := True;
  end end;
end.
