unit ExAot50_osFiles;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeosFiles via the native adapter. }
procedure Init50(var Image: TCodeModule);

implementation
procedure Init50(var Image: TCodeModule);
  const DataBytes: array[0..159] of Byte = (
    111,115,70,105,108,101,115,0,46,46,0,0,46,46,0,0,127,4,0,0,144,0,0,0,170,0,0,0,196,0,0,0,
    217,0,0,0,238,0,0,0,8,1,0,0,28,1,0,0,32,1,0,0,91,1,0,0,252,1,0,0,21,2,0,0,
    31,2,0,0,56,2,0,0,69,2,0,0,91,2,0,0,113,2,0,0,135,2,0,0,161,2,0,0,231,2,0,0,
    3,3,0,0,29,3,0,0,55,3,0,0,82,3,0,0,133,3,0,0,162,3,0,0,191,3,0,0,218,3,0,0,
    245,3,0,0,13,4,0,0,39,4,0,0,64,4,0,0,74,4,0,0,96,4,0,0,117,4,0,0,121,1,0,0);

  begin with Image do begin
    Name := 'osFiles'; Path := Name+'.pas';
    Pool := 4; Procs := 36; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 9; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 51;
    Imports[2].Target := 56;
    Imports[3].Target := 58;
    NativeBody := True;
  end end;
end.
