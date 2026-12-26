unit ExAot586_inFPP;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86/inFPP.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init586(var Image: TCodeModule);
procedure Run586(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot211_inFPP;
procedure Init586(var Image: TCodeModule);
  const DataBytes: array[0..183] of Byte = (
    105,110,70,80,80,0,0,0,62,2,0,0,76,2,0,0,99,2,0,0,87,2,0,0,111,2,0,0,123,2,0,0,
    174,1,0,0,175,1,0,0,209,1,0,0,192,1,0,0,226,1,0,0,243,1,0,0,136,3,0,0,150,3,0,0,
    173,3,0,0,161,3,0,0,185,3,0,0,197,3,0,0,249,2,0,0,250,2,0,0,28,3,0,0,11,3,0,0,
    45,3,0,0,62,3,0,0,29,4,0,0,48,4,0,0,35,4,0,0,48,4,0,0,48,4,0,0,48,4,0,0,
    41,4,0,0,80,4,0,0,96,4,0,0,117,4,0,0,142,1,0,0,217,2,0,0,64,4,0,0,150,2,0,0,
    224,3,0,0,36,0,0,0,186,0,0,0,36,1,0,0,3,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'inFPP'; Path := Name+'.pas';
    Pool := 35; Procs := 9; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 13; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 591;
    Imports[2].Target := 587;
    Imports[3].Target := 583;
    Imports[4].Target := 581;
    Imports[5].Target := 232;
    Imports[6].Target := 227;
    Imports[7].Target := 862;
  end end;

procedure Run586(var PC: Integer; const D: TDirectContext);
begin
  Run211(PC, D);
end;
end.
