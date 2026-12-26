unit ExAot38_Lexicon;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeLexicon via the native adapter. }
procedure Init38(var Image: TCodeModule);

implementation
procedure Init38(var Image: TCodeModule);
  const DataBytes: array[0..155] of Byte = (
    76,101,120,105,99,111,110,0,88,0,0,0,37,48,52,104,104,0,0,0,37,115,32,37,115,46,37,48,52,104,104,0,
    0,0,0,0,37,37,115,0,0,0,0,0,44,32,37,115,0,0,0,0,37,115,0,0,32,78,79,32,69,82,82,79,
    82,83,32,72,65,78,68,76,69,82,44,32,101,114,114,111,114,58,32,37,48,52,35,104,92,110,0,0,32,78,79,32,
    77,69,77,79,82,89,32,0,81,3,0,0,44,0,0,0,251,0,0,0,142,1,0,0,175,1,0,0,157,0,0,0,
    249,2,0,0,72,3,0,0,175,0,0,0,188,0,0,0,56,2,0,0,6,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'Lexicon'; Path := Name+'.pas';
    Pool := 26; Procs := 11; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 17; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 36;
    Imports[2].Target := 46;
    Imports[3].Target := 34;
    Imports[4].Target := 58;
    Imports[5].Target := 56;
    NativeBody := True;
  end end;
end.
