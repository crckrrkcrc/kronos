unit ExAot689_UTK6;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from utk6.1/UTK6.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init689(var Image: TCodeModule);
procedure Run689(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot682_UTK6;
procedure Init689(var Image: TCodeModule);
  const DataBytes: array[0..223] of Byte = (
    85,84,75,54,0,0,0,0,141,1,0,0,141,1,0,0,200,1,0,0,200,1,0,0,87,2,0,0,87,2,0,0,
    42,42,42,42,42,42,42,42,32,115,116,97,116,32,37,123,125,92,110,0,226,210,193,203,32,213,210,207,215,206,197,202,
    32,211,201,199,206,193,204,207,215,46,92,110,0,0,0,0,226,210,193,203,32,215,217,200,207,196,206,217,200,32,211,201,
    199,206,193,204,207,215,46,92,110,0,0,0,37,51,100,32,0,0,0,0,92,110,0,0,207,4,0,0,219,4,0,0,
    231,4,0,0,238,4,0,0,250,4,0,0,25,5,0,0,108,4,0,0,119,4,0,0,188,4,0,0,44,0,0,0,
    82,0,0,0,120,0,0,0,156,0,0,0,229,2,0,0,112,1,0,0,192,0,0,0,7,0,0,0,32,0,0,0,
    6,0,0,0,32,0,0,0,5,0,0,0,32,0,0,0,3,0,0,0,208,7,0,0,2,0,0,0,208,7,0,0);

  begin with Image do begin
    Name := 'UTK6'; Path := Name+'.pas';
    Pool := 35; Procs := 11; Code := Procs;
    Multi := 5; Extra := 4096;
    Globals := 13; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 847;
    Imports[1].Target := 856;
    Imports[2].Target := 846;
    Imports[3].Target := 55;
  end end;

procedure Run689(var PC: Integer; const D: TDirectContext);
begin
  Run682(PC, D);
end;
end.
