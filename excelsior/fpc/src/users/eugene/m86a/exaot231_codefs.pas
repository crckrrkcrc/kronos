unit ExAot231_coDefs;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeDefinition via the native adapter. }
procedure Init231(var Image: TCodeModule);

implementation
procedure Init231(var Image: TCodeModule);
  const DataBytes: array[0..11] of Byte = (
    99,111,68,101,102,115,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'coDefs'; Path := Name+'.pas';
    Pool := 2; Procs := 1; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 3; SetLength(Imports,0);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    NativeBody := True;
  end end;
end.
