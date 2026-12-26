unit ExAot6_Keyboard;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeKeyboard via the native adapter. }
procedure Init6(var Image: TCodeModule);

implementation
procedure Init6(var Image: TCodeModule);
  const DataBytes: array[0..143] of Byte = (
    75,101,121,98,111,97,114,100,0,0,0,0,114,0,0,0,0,0,0,0,42,3,0,0,154,1,0,0,209,1,0,0,
    7,2,0,0,13,2,0,0,22,2,0,0,79,2,0,0,131,2,0,0,164,2,0,0,151,2,0,0,183,2,0,0,
    196,2,0,0,209,2,0,0,235,2,0,0,222,2,0,0,248,2,0,0,5,3,0,0,86,1,0,0,209,0,0,0,
    18,3,0,0,134,1,0,0,25,3,0,0,108,0,0,0,152,0,0,0,39,1,0,0,147,1,0,0,40,3,0,0,
    8,0,0,0,15,0,0,0,7,0,0,0,15,0,0,0);

  begin with Image do begin
    Name := 'Keyboard'; Path := Name+'.pas';
    Pool := 5; Procs := 27; Code := Procs;
    Multi := 2; Extra := 30;
    Globals := 18; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 35;
    Imports[1].Target := 43;
    Imports[2].Target := 46;
    Imports[3].Target := 57;
    Imports[4].Target := 56;
    Imports[5].Target := 58;
    Imports[6].Target := 36;
    NativeBody := True;
  end end;
end.
