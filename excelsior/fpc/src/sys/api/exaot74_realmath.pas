unit ExAot74_realMath;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeRealMath via the native adapter. }
procedure Init74(var Image: TCodeModule);

implementation
procedure Init74(var Image: TCodeModule);
  const DataBytes: array[0..155] of Byte = (
    114,101,97,108,77,97,116,104,0,0,0,0,190,4,0,0,196,4,0,0,202,4,0,0,208,4,0,0,214,4,0,0,
    220,4,0,0,226,4,0,0,232,4,0,0,238,4,0,0,244,4,0,0,246,6,0,0,104,0,0,0,13,1,0,0,
    63,2,0,0,196,2,0,0,146,3,0,0,51,5,0,0,110,5,0,0,163,5,0,0,220,5,0,0,174,0,0,0,
    188,0,0,0,239,0,0,0,254,0,0,0,202,0,0,0,229,3,0,0,9,5,0,0,191,6,0,0,48,6,0,0,
    180,6,0,0,232,6,0,0,85,3,0,0,113,4,0,0,166,4,0,0,61,5,0,0,16,6,0,0);

  begin with Image do begin
    Name := 'realMath'; Path := Name+'.pas';
    Pool := 13; Procs := 26; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 4; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    NativeBody := True;
  end end;
end.
