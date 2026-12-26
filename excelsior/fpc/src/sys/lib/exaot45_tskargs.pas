unit ExAot45_tskArgs;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeArgs via the native adapter. }
procedure Init45(var Image: TCodeModule);

implementation
procedure Init45(var Image: TCodeModule);
  const DataBytes: array[0..75] of Byte = (
    116,115,107,65,114,103,115,0,45,43,0,0,34,34,39,39,0,0,0,0,46,8,0,0,222,5,0,0,45,6,0,0,
    14,7,0,0,58,7,0,0,114,7,0,0,148,7,0,0,152,1,0,0,56,0,0,0,129,0,0,0,222,0,0,0,
    255,0,0,0,11,1,0,0,253,7,0,0);

  begin with Image do begin
    Name := 'tskArgs'; Path := Name+'.pas';
    Pool := 5; Procs := 14; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 11; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 37;
    Imports[2].Target := 34;
    NativeBody := True;
  end end;
end.
