unit ExAot63_exTex;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeEditorText via the native adapter. }
procedure Init63(var Image: TCodeModule);

implementation
procedure Init63(var Image: TCodeModule);
  const DataBytes: array[0..51] of Byte = (
    101,120,84,101,120,0,0,0,183,4,0,0,17,4,0,0,62,0,0,0,44,0,0,0,237,0,0,0,238,0,0,0,
    6,1,0,0,51,1,0,0,12,2,0,0,79,2,0,0,9,3,0,0);

  begin with Image do begin
    Name := 'exTex'; Path := Name+'.pas';
    Pool := 2; Procs := 11; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 4; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 62;
    NativeBody := True;
  end end;
end.
