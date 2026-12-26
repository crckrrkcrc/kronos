unit ExAot48_Users;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeUsers via the native adapter. }
procedure Init48(var Image: TCodeModule);

implementation
procedure Init48(var Image: TCodeModule);
  const DataBytes: array[0..83] of Byte = (
    85,115,101,114,115,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,176,2,0,0,122,0,0,0,
    78,1,0,0,8,1,0,0,34,2,0,0,116,2,0,0,222,0,0,0,65,0,0,0,93,0,0,0,44,0,0,0,
    55,0,0,0,5,0,0,0,128,0,0,0,4,0,0,0,128,0,0,0);

  begin with Image do begin
    Name := 'Users'; Path := Name+'.pas';
    Pool := 6; Procs := 11; Code := Procs;
    Multi := 2; Extra := 256;
    Globals := 10; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 35;
    Imports[2].Target := 34;
    NativeBody := True;
  end end;
end.
