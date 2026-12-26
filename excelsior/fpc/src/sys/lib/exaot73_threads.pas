unit ExAot73_Threads;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeThreads via the native adapter. }
procedure Init73(var Image: TCodeModule);

implementation
procedure Init73(var Image: TCodeModule);
  const DataBytes: array[0..87] of Byte = (
    84,104,114,101,97,100,115,0,237,1,0,0,241,1,0,0,245,1,0,0,249,1,0,0,253,1,0,0,85,2,0,0,
    196,0,0,0,233,0,0,0,38,2,0,0,79,1,0,0,198,1,0,0,6,2,0,0,168,1,0,0,113,1,0,0,
    117,1,0,0,145,1,0,0,58,1,0,0,21,1,0,0,52,1,0,0,60,0,0,0);

  begin with Image do begin
    Name := 'Threads'; Path := Name+'.pas';
    Pool := 7; Procs := 15; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 9; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 0;
    Imports[2].Target := 55;
    Imports[3].Target := 39;
    NativeBody := True;
  end end;
end.
