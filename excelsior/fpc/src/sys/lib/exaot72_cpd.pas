unit ExAot72_CPD;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeCPD via the native adapter. }
procedure Init72(var Image: TCodeModule);

implementation
procedure Init72(var Image: TCodeModule);
  const DataBytes: array[0..75] of Byte = (
    67,80,68,0,114,0,0,0,45,2,0,0,86,1,0,0,171,1,0,0,228,1,0,0,20,1,0,0,152,0,0,0,
    24,2,0,0,68,1,0,0,30,2,0,0,52,0,0,0,96,0,0,0,231,0,0,0,80,1,0,0,8,0,0,0,
    8,0,0,0,7,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'CPD'; Path := Name+'.pas';
    Pool := 2; Procs := 13; Code := Procs;
    Multi := 2; Extra := 16;
    Globals := 18; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 35;
    Imports[1].Target := 69;
    Imports[2].Target := 43;
    Imports[3].Target := 46;
    Imports[4].Target := 56;
    Imports[5].Target := 58;
    Imports[6].Target := 36;
    NativeBody := True;
  end end;
end.
