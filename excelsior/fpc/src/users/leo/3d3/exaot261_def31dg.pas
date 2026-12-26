unit ExAot261_def31dg;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeDefinition via the native adapter. }
procedure Init261(var Image: TCodeModule);

implementation
procedure Init261(var Image: TCodeModule);
  const DataBytes: array[0..11] of Byte = (
    100,101,102,51,49,100,103,0,4,0,0,0);

  begin with Image do begin
    Name := 'def31dg'; Path := Name+'.pas';
    Pool := 2; Procs := 1; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 4; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 258;
    NativeBody := True;
  end end;
end.
