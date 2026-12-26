unit ExAot37_Heap;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeHeap via the native adapter. }
procedure Init37(var Image: TCodeModule);

implementation
procedure Init37(var Image: TCodeModule);
  const DataBytes: array[0..127] of Byte = (
    72,101,97,112,0,0,0,0,134,7,0,0,153,5,0,0,209,5,0,0,2,7,0,0,15,6,0,0,64,6,0,0,
    55,7,0,0,109,7,0,0,103,7,0,0,225,4,0,0,34,5,0,0,117,7,0,0,104,0,0,0,117,0,0,0,
    130,0,0,0,136,0,0,0,142,0,0,0,255,0,0,0,67,1,0,0,139,5,0,0,100,5,0,0,151,1,0,0,
    180,1,0,0,176,2,0,0,175,3,0,0,115,6,0,0,15,0,0,0,6,0,0,0,13,0,0,0,16,0,0,0);

  begin with Image do begin
    Name := 'Heap'; Path := Name+'.pas';
    Pool := 2; Procs := 26; Code := Procs;
    Multi := 2; Extra := 22;
    Globals := 21; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 56;
    Imports[2].Target := 55;
    NativeBody := True;
  end end;
end.
