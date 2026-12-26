unit ExAot47_SIOqqBUS;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeSIOqqBUS via the native adapter. }
procedure Init47(var Image: TCodeModule);

implementation
procedure Init47(var Image: TCodeModule);
  const DataBytes: array[0..175] of Byte = (
    83,73,79,113,113,66,85,83,0,0,0,0,167,1,0,0,163,1,0,0,163,1,0,0,147,1,0,0,156,1,0,0,
    150,1,0,0,153,1,0,0,163,1,0,0,159,1,0,0,163,1,0,0,167,1,0,0,21,3,0,0,190,2,0,0,
    126,1,0,0,243,1,0,0,217,1,0,0,75,2,0,0,172,2,0,0,201,2,0,0,219,2,0,0,72,0,0,0,
    151,0,0,0,187,0,0,0,25,1,0,0,70,1,0,0,93,1,0,0,168,1,0,0,23,2,0,0,252,2,0,0,
    27,0,0,0,64,0,0,0,21,0,0,0,64,0,0,0,14,0,0,0,4,0,0,0,9,0,0,0,64,0,0,0,
    8,0,0,0,16,0,0,0,2,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'SIOqqBUS'; Path := Name+'.pas';
    Pool := 14; Procs := 18; Code := Procs;
    Multi := 6; Extra := 276;
    Globals := 33; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 55;
    Imports[2].Target := 56;
    Imports[3].Target := 58;
    NativeBody := True;
  end end;
end.
