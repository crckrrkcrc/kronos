unit ExAot42_Tasks;
{$mode objfpc}{$H+}
interface
uses ExCodeTypes;

{ Module image only. The runtime calls NativeTasks via the native adapter. }
procedure Init42(var Image: TCodeModule);

implementation
procedure Init42(var Image: TCodeModule);
  const DataBytes: array[0..375] of Byte = (
    84,97,115,107,115,0,0,0,99,104,112,97,116,104,115,32,34,37,115,34,0,0,0,0,117,110,112,97,99,107,40,34,
    37,115,34,41,0,0,0,0,114,0,0,0,0,0,0,0,103,101,116,40,34,37,115,34,41,0,0,0,120,0,0,0,
    37,115,46,99,111,100,0,0,120,0,0,0,102,105,110,100,40,34,37,115,34,41,0,0,37,115,46,99,111,100,0,0,
    120,0,0,0,97,108,105,97,115,58,32,105,108,108,101,103,97,108,32,112,114,101,102,105,120,32,34,37,99,34,0,0,
    97,108,105,97,115,58,32,34,37,99,37,115,34,0,0,0,200,11,0,0,207,11,0,0,218,11,0,0,225,11,0,0,
    232,11,0,0,240,11,0,0,37,12,0,0,67,12,0,0,56,12,0,0,46,0,0,0,16,14,0,0,24,1,0,0,
    189,8,0,0,96,9,0,0,227,7,0,0,151,10,0,0,89,11,0,0,71,12,0,0,206,9,0,0,254,9,0,0,
    58,10,0,0,1,11,0,0,45,11,0,0,213,10,0,0,165,11,0,0,0,12,0,0,136,9,0,0,87,12,0,0,
    230,3,0,0,50,13,0,0,5,13,0,0,134,12,0,0,191,12,0,0,94,13,0,0,171,13,0,0,210,13,0,0,
    176,0,0,0,234,0,0,0,91,1,0,0,143,1,0,0,255,2,0,0,70,2,0,0,142,2,0,0,214,2,0,0,
    81,4,0,0,23,6,0,0,10,5,0,0,66,5,0,0,216,5,0,0,66,7,0,0,129,7,0,0,68,8,0,0,
    128,10,0,0,239,13,0,0,11,0,0,0,64,0,0,0,4,0,0,0,20,0,0,0);

  begin with Image do begin
    Name := 'Tasks'; Path := Name+'.pas';
    Pool := 46; Procs := 44; Code := Procs;
    Multi := 2; Extra := 84;
    Globals := 25; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 48;
    Imports[2].Target := 36;
    Imports[3].Target := 46;
    Imports[4].Target := 34;
    Imports[5].Target := 1;
    Imports[6].Target := 0;
    Imports[7].Target := 56;
    Imports[8].Target := 54;
    Imports[9].Target := 39;
    Imports[10].Target := 59;
    NativeBody := True;
  end end;
end.
