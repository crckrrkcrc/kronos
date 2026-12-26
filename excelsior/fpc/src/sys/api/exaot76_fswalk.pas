unit ExAot76_fsWalk;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeFsWalk via the native adapter. }
procedure Init76(var Image: TCodeModule);

implementation
procedure Init76(var Image: TCodeModule);
  const DataBytes: array[0..219] of Byte = (
    102,115,87,97,108,107,0,0,0,0,0,0,0,0,0,0,0,0,0,0,47,0,0,0,88,0,0,0,88,0,0,0,
    46,46,0,0,46,46,0,0,46,46,0,0,0,0,0,0,47,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,195,14,0,0,238,2,0,0,18,4,0,0,
    33,4,0,0,47,4,0,0,155,7,0,0,11,8,0,0,201,8,0,0,214,8,0,0,38,10,0,0,214,11,0,0,
    234,13,0,0,32,9,0,0,199,9,0,0,7,10,0,0,181,13,0,0,53,14,0,0,136,0,0,0,8,1,0,0,
    144,1,0,0,225,2,0,0,61,4,0,0,103,4,0,0,118,4,0,0,199,4,0,0,36,5,0,0,119,5,0,0,
    252,5,0,0,231,5,0,0,114,6,0,0,12,7,0,0,36,8,0,0,205,10,0,0,147,11,0,0);

  begin with Image do begin
    Name := 'fsWalk'; Path := Name+'.pas';
    Pool := 21; Procs := 34; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 12; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 64;
    Imports[1].Target := 34;
    Imports[2].Target := 37;
    Imports[3].Target := 56;
    Imports[4].Target := 36;
    NativeBody := True;
  end end;
end.
