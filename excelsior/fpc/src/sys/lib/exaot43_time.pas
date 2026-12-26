unit ExAot43_Time;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeTime via the native adapter. }
procedure Init43(var Image: TCodeModule);

implementation
procedure Init43(var Image: TCodeModule);
  const DataBytes: array[0..175] of Byte = (
    84,105,109,101,0,0,0,0,104,1,0,0,14,1,0,0,26,1,0,0,34,1,0,0,52,1,0,0,73,1,0,0,
    3,1,0,0,173,0,0,0,195,0,0,0,209,0,0,0,221,0,0,0,236,0,0,0,0,0,0,0,1,0,0,0,
    255,255,255,255,0,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,2,0,0,0,3,0,0,0,3,0,0,0,
    4,0,0,0,4,0,0,0,0,0,0,0,127,5,0,0,78,0,0,0,68,0,0,0,111,0,0,0,86,0,0,0,
    108,1,0,0,133,0,0,0,116,1,0,0,130,2,0,0,25,3,0,0,145,3,0,0,88,4,0,0,119,0,0,0,
    133,1,0,0,153,1,0,0,245,1,0,0,166,3,0,0);

  begin with Image do begin
    Name := 'Time'; Path := Name+'.pas';
    Pool := 27; Procs := 17; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 4; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    NativeBody := True;
  end end;
end.
