unit ExAot55_defCodes;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeDefinition via the native adapter. }
procedure Init55(var Image: TCodeModule);

implementation
procedure Init55(var Image: TCodeModule);
  const DataBytes: array[0..15] of Byte = (
    100,101,102,67,111,100,101,115,0,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'defCodes'; Path := Name+'.pas';
    Pool := 3; Procs := 1; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 3; SetLength(Imports,0);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    NativeBody := True;
  end end;
end.
