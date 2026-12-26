unit ExAot7_Terminal;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeTerminal via the native adapter. }
procedure Init7(var Image: TCodeModule);

implementation
procedure Init7(var Image: TCodeModule);
  const DataBytes: array[0..259] of Byte = (
    84,101,114,109,105,110,97,108,0,0,0,0,119,0,0,0,0,0,0,0,13,10,0,0,120,5,0,0,248,1,0,0,
    41,2,0,0,28,3,0,0,36,3,0,0,213,2,0,0,119,2,0,0,233,2,0,0,179,3,0,0,45,3,0,0,
    53,3,0,0,103,3,0,0,61,3,0,0,75,3,0,0,89,3,0,0,123,3,0,0,137,3,0,0,151,3,0,0,
    165,3,0,0,199,3,0,0,227,3,0,0,213,3,0,0,241,3,0,0,255,3,0,0,27,4,0,0,13,4,0,0,
    41,4,0,0,121,4,0,0,135,4,0,0,149,4,0,0,191,4,0,0,205,4,0,0,219,4,0,0,233,4,0,0,
    247,4,0,0,19,5,0,0,39,5,0,0,163,4,0,0,177,4,0,0,65,5,0,0,228,1,0,0,78,5,0,0,
    95,4,0,0,82,4,0,0,69,4,0,0,108,4,0,0,180,1,0,0,46,1,0,0,220,0,0,0,8,1,0,0,
    132,1,0,0,241,1,0,0,165,2,0,0,55,4,0,0,93,5,0,0,9,0,0,0,25,0,0,0,8,0,0,0,
    25,0,0,0);

  begin with Image do begin
    Name := 'Terminal'; Path := Name+'.pas';
    Pool := 6; Procs := 55; Code := Procs;
    Multi := 2; Extra := 50;
    Globals := 20; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 35;
    Imports[1].Target := 38;
    Imports[2].Target := 46;
    Imports[3].Target := 36;
    Imports[4].Target := 33;
    Imports[5].Target := 58;
    Imports[6].Target := 56;
    Imports[7].Target := 60;
    NativeBody := True;
  end end;
end.
