unit ExAot41_StdIO;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeStdIO via the native adapter. }
procedure Init41(var Image: TCodeModule);

implementation
procedure Init41(var Image: TCodeModule);
  const DataBytes: array[0..215] of Byte = (
    83,116,100,73,79,0,0,0,0,0,0,0,105,110,112,117,116,0,0,0,111,117,116,112,117,116,0,0,92,110,115,116,
    97,110,100,97,114,100,32,37,115,58,32,37,115,32,45,32,37,37,115,92,110,0,0,0,0,0,0,0,37,115,0,0,
    100,101,102,97,117,108,116,32,115,116,114,101,97,109,0,0,114,0,0,0,0,0,0,0,37,46,46,42,115,0,0,0,
    100,101,102,97,117,108,116,32,115,116,114,101,97,109,0,0,119,0,0,0,0,0,0,0,119,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,135,4,0,0,99,1,0,0,121,1,0,0,105,1,0,0,103,1,0,0,113,1,0,0,
    80,0,0,0,135,0,0,0,214,0,0,0,112,0,0,0,186,0,0,0,3,1,0,0,22,1,0,0,48,1,0,0,
    125,1,0,0,180,1,0,0,87,2,0,0,74,2,0,0,101,3,0,0,124,4,0,0);

  begin with Image do begin
    Name := 'StdIO'; Path := Name+'.pas';
    Pool := 34; Procs := 20; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 21; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 45;
    Imports[1].Target := 37;
    Imports[2].Target := 46;
    Imports[3].Target := 38;
    Imports[4].Target := 34;
    Imports[5].Target := 7;
    Imports[6].Target := 56;
    Imports[7].Target := 32;
    Imports[8].Target := 36;
    NativeBody := True;
  end end;
end.
