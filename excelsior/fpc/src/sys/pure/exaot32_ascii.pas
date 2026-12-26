unit ExAot32_ASCII;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeASCII via the native adapter. }
procedure Init32(var Image: TCodeModule);

implementation
procedure Init32(var Image: TCodeModule);
  const DataBytes: array[0..279] of Byte = (
    65,83,67,73,73,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,
    1,1,1,1,1,1,1,1,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,14,14,14,14,14,14,14,14,
    14,14,2,2,2,2,2,2,2,168,168,168,168,168,168,160,160,160,160,160,160,160,160,160,160,160,160,160,160,160,160,160,
    160,160,160,128,2,2,2,2,2,104,104,104,104,104,104,96,96,96,96,96,96,96,96,96,96,96,96,96,96,96,96,96,
    96,96,96,64,2,2,2,2,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,
    1,1,1,1,1,1,1,1,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,
    2,2,2,2,2,2,2,2,80,80,80,80,80,80,80,80,80,80,80,80,80,80,80,80,80,80,80,80,80,80,80,80,
    80,80,80,80,80,80,80,80,144,144,144,144,144,144,144,144,144,144,144,144,144,144,144,144,144,144,144,144,144,144,144,144,
    144,144,144,144,144,144,144,144,104,0,0,0,16,0,0,0,26,0,0,0,65,0,0,0);

  begin with Image do begin
    Name := 'ASCII'; Path := Name+'.pas';
    Pool := 66; Procs := 4; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 3; SetLength(Imports,0);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    NativeBody := True;
  end end;
end.
