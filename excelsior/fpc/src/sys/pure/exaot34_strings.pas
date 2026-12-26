unit ExAot34_Strings;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeStrings via the native adapter. }
procedure Init34(var Image: TCodeModule);

implementation
procedure Init34(var Image: TCodeModule);
  const DataBytes: array[0..91] of Byte = (
    83,116,114,105,110,103,115,0,71,7,0,0,51,1,0,0,74,1,0,0,145,1,0,0,143,0,0,0,186,0,0,0,
    250,0,0,0,192,1,0,0,247,1,0,0,72,2,0,0,146,2,0,0,214,2,0,0,13,3,0,0,42,3,0,0,
    77,3,0,0,195,3,0,0,106,5,0,0,23,7,0,0,84,0,0,0,136,3,0,0,178,3,0,0);

  begin with Image do begin
    Name := 'Strings'; Path := Name+'.pas';
    Pool := 2; Procs := 21; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 5; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 35;
    Imports[1].Target := 33;
    NativeBody := True;
  end end;
end.
