unit ExAot61_exMacro;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeMacros via the native adapter. }
procedure Init61(var Image: TCodeModule);

implementation
procedure Init61(var Image: TCodeModule);
  const DataBytes: array[0..163] of Byte = (
    101,120,77,97,99,114,111,0,78,79,32,77,69,77,79,82,89,32,70,79,82,32,77,65,67,82,79,0,148,2,0,0,
    92,0,0,0,135,1,0,0,88,0,0,0,90,0,0,0,209,0,0,0,228,0,0,0,74,1,0,0,114,1,0,0,
    178,1,0,0,190,1,0,0,10,2,0,0,28,2,0,0,46,2,0,0,64,2,0,0,92,2,0,0,120,2,0,0,
    103,0,0,0,247,0,0,0,34,1,0,0,157,1,0,0,202,1,0,0,14,0,0,0,16,0,0,0,12,0,0,0,
    96,0,0,0,5,0,0,0,64,0,0,0,4,0,0,0,0,2,0,0,3,0,0,0,0,2,0,0,2,0,0,0,
    0,2,0,0);

  begin with Image do begin
    Name := 'exMacro'; Path := Name+'.pas';
    Pool := 7; Procs := 22; Code := Procs;
    Multi := 6; Extra := 1712;
    Globals := 20; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 15;
    NativeBody := True;
  end end;
end.
