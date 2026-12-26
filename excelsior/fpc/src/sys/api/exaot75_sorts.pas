unit ExAot75_Sorts;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeSorts via the native adapter. }
procedure Init75(var Image: TCodeModule);

implementation
procedure Init75(var Image: TCodeModule);
  const DataBytes: array[0..147] of Byte = (
    83,111,114,116,115,0,0,0,193,194,215,199,196,197,214,218,201,202,203,204,205,206,207,208,210,211,212,213,198,200,195,222,
    219,221,223,217,216,220,192,209,0,0,0,0,225,226,247,231,228,229,246,250,233,234,235,236,237,238,239,240,242,243,244,245,
    230,232,227,254,251,253,255,249,248,252,224,241,0,0,0,0,53,3,0,0,166,0,0,0,133,1,0,0,46,1,0,0,
    28,2,0,0,91,2,0,0,97,2,0,0,125,2,0,0,52,0,0,0,173,0,0,0,53,1,0,0,180,1,0,0,
    173,2,0,0,3,0,0,0,64,0,0,0,2,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'Sorts'; Path := Name+'.pas';
    Pool := 20; Procs := 13; Code := Procs;
    Multi := 2; Extra := 128;
    Globals := 6; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    NativeBody := True;
  end end;
end.
