unit ExAot290_lowlevel2;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeLowLevel(False) via the native adapter. }
procedure Init290(var Image: TCodeModule);

implementation
procedure Init290(var Image: TCodeModule);
  const DataBytes: array[0..43] of Byte = (
    108,111,119,76,101,118,101,108,0,0,0,0,242,0,0,0,32,0,0,0,42,0,0,0,152,0,0,0,173,0,0,0,
    195,0,0,0,217,0,0,0,240,0,0,0);

  begin with Image do begin
    Name := 'lowLevel'; Path := Name+'.pas';
    Pool := 3; Procs := 8; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 8; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    NativeBody := True;
  end end;
end.
