unit ExAot59_defTasks;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeDefinition via the native adapter. }
procedure Init59(var Image: TCodeModule);

implementation
procedure Init59(var Image: TCodeModule);
  const DataBytes: array[0..15] of Byte = (
    100,101,102,84,97,115,107,115,0,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'defTasks'; Path := Name+'.pas';
    Pool := 3; Procs := 1; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 3; SetLength(Imports,0);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    NativeBody := True;
  end end;
end.
