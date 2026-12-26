unit ExAot64_regExpr;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeRegExpr via the native adapter. }
procedure Init64(var Image: TCodeModule);

implementation
procedure Init64(var Image: TCodeModule);
  const DataBytes: array[0..163] of Byte = (
    114,101,103,69,120,112,114,0,36,2,0,0,46,2,0,0,41,2,0,0,46,2,0,0,46,2,0,0,46,2,0,0,
    46,2,0,0,43,2,0,0,46,2,0,0,33,2,0,0,46,2,0,0,46,2,0,0,46,2,0,0,39,2,0,0,
    134,12,0,0,186,7,0,0,42,8,0,0,25,11,0,0,90,12,0,0,113,12,0,0,82,11,0,0,100,0,0,0,
    145,7,0,0,216,0,0,0,16,1,0,0,58,1,0,0,93,1,0,0,170,1,0,0,1,2,0,0,150,2,0,0,
    66,2,0,0,180,4,0,0,255,3,0,0,232,4,0,0,23,7,0,0,189,5,0,0,157,6,0,0,143,8,0,0,
    72,8,0,0);

  begin with Image do begin
    Name := 'regExpr'; Path := Name+'.pas';
    Pool := 16; Procs := 25; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 9; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 56;
    Imports[1].Target := 37;
    NativeBody := True;
  end end;
end.
