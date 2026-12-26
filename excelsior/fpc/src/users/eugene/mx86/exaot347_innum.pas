unit ExAot347_inNum;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from mx86/inNum.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init347(var Image: TCodeModule);
procedure Run347(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot214_inNum;
procedure Init347(var Image: TCodeModule);
  const DataBytes: array[0..299] of Byte = (
    105,110,78,117,109,0,0,0,100,105,118,105,115,105,111,110,32,98,121,32,122,101,114,111,0,0,0,0,114,101,97,108,
    32,117,110,100,101,114,102,108,111,119,0,0,114,101,97,108,32,111,118,101,114,102,108,111,119,0,0,0,105,110,116,101,
    103,101,114,32,111,118,101,114,102,108,111,119,0,0,0,0,105,110,116,101,103,101,114,32,111,118,101,114,102,108,111,119,
    0,0,0,0,105,110,116,101,103,101,114,32,111,118,101,114,102,108,111,119,0,0,0,0,17,4,0,0,12,4,0,0,
    48,4,0,0,43,4,0,0,79,4,0,0,74,4,0,0,110,4,0,0,105,4,0,0,176,4,0,0,183,4,0,0,
    197,4,0,0,190,4,0,0,216,4,0,0,238,4,0,0,4,5,0,0,28,5,0,0,28,5,0,0,28,5,0,0,
    28,5,0,0,28,5,0,0,204,4,0,0,210,4,0,0,32,5,0,0,92,0,0,0,112,0,0,0,165,0,0,0,
    12,1,0,0,84,1,0,0,160,1,0,0,222,1,0,0,28,2,0,0,159,2,0,0,1,3,0,0,25,3,0,0,
    54,3,0,0,133,3,0,0,213,3,0,0,224,3,0,0,252,3,0,0,27,4,0,0,58,4,0,0,89,4,0,0,
    120,4,0,0,137,4,0,0,156,4,0,0);

  begin with Image do begin
    Name := 'inNum'; Path := Name+'.pas';
    Pool := 52; Procs := 23; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 5; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 359;
  end end;

procedure Run347(var PC: Integer; const D: TDirectContext);
begin
  Run214(PC, D);
end;
end.
