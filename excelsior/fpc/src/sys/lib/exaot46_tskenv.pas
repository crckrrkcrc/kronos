unit ExAot46_tskEnv;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeEnv via the native adapter. }
procedure Init46(var Image: TCodeModule);

implementation
procedure Init46(var Image: TCodeModule);
  const DataBytes: array[0..287] of Byte = (
    116,115,107,69,110,118,0,0,65,82,71,83,0,0,0,0,67,68,0,0,67,77,65,83,75,0,0,0,78,65,77,69,
    0,0,0,0,69,84,67,0,66,73,78,0,83,89,77,0,82,69,70,0,75,69,89,0,84,84,89,0,83,67,82,0,
    76,80,0,0,67,80,68,0,80,76,79,84,0,0,0,0,83,72,69,76,76,0,0,0,73,78,70,79,0,0,0,0,
    77,83,71,0,83,84,75,0,85,83,69,82,0,0,0,0,69,67,72,79,0,0,0,0,73,78,83,69,82,84,0,0,
    80,82,79,77,80,84,0,0,80,82,79,77,80,84,49,0,67,72,65,73,78,0,0,0,87,78,68,77,65,78,0,0,
    72,73,83,84,79,82,89,0,65,76,73,65,83,0,0,0,66,65,83,69,0,0,0,0,84,65,83,75,0,0,0,0,
    83,79,78,0,70,65,84,72,69,82,0,0,67,69,77,69,84,82,89,0,72,79,77,69,0,0,0,0,83,84,68,73,
    78,0,0,0,83,84,68,79,85,84,0,0,177,1,0,0,52,0,0,0,93,0,0,0,138,0,0,0,186,0,0,0,
    210,0,0,0,233,0,0,0,252,0,0,0,2,1,0,0,16,1,0,0,31,1,0,0,48,1,0,0,62,1,0,0);

  begin with Image do begin
    Name := 'tskEnv'; Path := Name+'.pas';
    Pool := 59; Procs := 13; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 11; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 35;
    Imports[2].Target := 59;
    Imports[3].Target := 56;
    NativeBody := True;
  end end;
end.
