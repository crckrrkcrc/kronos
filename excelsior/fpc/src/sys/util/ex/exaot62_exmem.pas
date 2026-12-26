unit ExAot62_exMem;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeEditorMemory via the native adapter. }
procedure Init62(var Image: TCodeModule);

implementation
procedure Init62(var Image: TCodeModule);
  const DataBytes: array[0..227] of Byte = (
    101,120,77,101,109,0,0,0,84,79,79,32,77,65,78,89,32,76,73,78,69,83,33,32,32,116,101,120,116,32,109,97,
    121,32,98,101,32,108,111,115,116,33,0,0,0,0,0,0,78,79,32,77,69,77,79,82,89,32,70,79,82,32,84,69,
    88,84,33,32,105,116,32,109,97,121,32,98,101,32,108,111,115,116,33,0,241,8,0,0,1,3,0,0,53,3,0,0,
    159,5,0,0,124,1,0,0,180,5,0,0,26,6,0,0,195,6,0,0,15,7,0,0,190,5,0,0,80,7,0,0,
    118,4,0,0,121,7,0,0,71,8,0,0,210,8,0,0,128,0,0,0,222,0,0,0,145,0,0,0,93,1,0,0,
    124,1,0,0,155,1,0,0,197,1,0,0,97,2,0,0,201,2,0,0,1,3,0,0,53,3,0,0,90,3,0,0,
    118,4,0,0,163,5,0,0,230,5,0,0,131,7,0,0,198,7,0,0,5,0,0,0,64,0,0,0,4,0,0,0,
    64,0,0,0);

  begin with Image do begin
    Name := 'exMem'; Path := Name+'.pas';
    Pool := 21; Procs := 32; Code := Procs;
    Multi := 2; Extra := 128;
    Globals := 18; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 15;
    Imports[2].Target := 56;
    Imports[3].Target := 55;
    NativeBody := True;
  end end;
end.
