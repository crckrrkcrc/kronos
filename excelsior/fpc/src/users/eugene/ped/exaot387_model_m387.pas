unit ExAot387_Model_m387;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/Model.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init387(var Image: TCodeModule);
procedure Run387(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot241_Model;
procedure Init387(var Image: TCodeModule);
  const DataBytes: array[0..215] of Byte = (
    77,111,100,101,108,0,0,0,57,2,0,0,59,2,0,0,61,2,0,0,63,2,0,0,65,2,0,0,72,2,0,0,
    67,2,0,0,69,2,0,0,251,2,0,0,173,3,0,0,135,3,0,0,173,3,0,0,90,3,0,0,173,3,0,0,
    173,3,0,0,32,3,0,0,228,3,0,0,33,4,0,0,33,4,0,0,242,3,0,0,223,3,0,0,6,4,0,0,
    250,3,0,0,10,4,0,0,101,4,0,0,126,4,0,0,139,4,0,0,152,4,0,0,165,4,0,0,226,4,0,0,
    178,4,0,0,191,4,0,0,227,4,0,0,80,0,0,0,20,1,0,0,133,0,0,0,52,1,0,0,239,1,0,0,
    118,1,0,0,192,1,0,0,37,2,0,0,41,2,0,0,84,2,0,0,180,2,0,0,220,2,0,0,37,4,0,0,
    83,4,0,0,88,0,0,0,125,0,0,0,213,0,0,0,79,2,0,0,188,3,0,0);

  begin with Image do begin
    Name := 'Model'; Path := Name+'.pas';
    Pool := 34; Procs := 20; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 10; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 0;
    Imports[2].Target := 390;
    Imports[3].Target := 393;
  end end;

procedure Run387(var PC: Integer; const D: TDirectContext);
begin
  Run241(PC, D);
end;
end.
