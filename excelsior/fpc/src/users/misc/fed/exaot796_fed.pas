unit ExAot796_fed;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from fed/fed.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init796(var Image: TCodeModule);
procedure Run796(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot795_fed;
procedure Init796(var Image: TCodeModule);
  const DataBytes: array[0..59] of Byte = (
    102,101,100,0,37,48,51,100,58,37,48,51,100,0,0,0,219,0,0,0,245,0,0,0,0,1,0,0,10,1,0,0,
    20,1,0,0,30,1,0,0,233,0,0,0,51,1,0,0,16,0,0,0,61,0,0,0,50,1,0,0);

  begin with Image do begin
    Name := 'fed'; Path := Name+'.pas';
    Pool := 11; Procs := 4; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 21; SetLength(Imports,13);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 43;
    Imports[1].Target := 6;
    Imports[2].Target := 501;
    Imports[3].Target := 131;
    Imports[4].Target := 72;
    Imports[5].Target := 36;
    Imports[6].Target := 132;
    Imports[7].Target := 502;
    Imports[8].Target := 499;
    Imports[9].Target := 67;
    Imports[10].Target := 66;
    Imports[11].Target := 68;
    Imports[12].Target := 128;
  end end;

procedure Run796(var PC: Integer; const D: TDirectContext);
begin
  Run795(PC, D);
end;
end.
