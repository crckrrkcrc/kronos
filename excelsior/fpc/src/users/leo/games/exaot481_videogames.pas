unit ExAot481_videoGames;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from games/videoGames.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init481(var Image: TCodeModule);
procedure Run481(var PC: Integer; const D: TDirectContext);

implementation
uses ExAot270_videoGames;
procedure Init481(var Image: TCodeModule);
  const DataBytes: array[0..183] of Byte = (
    118,105,100,101,111,71,97,109,101,115,0,0,114,0,0,0,7,0,0,0,70,79,78,84,49,48,46,102,110,116,0,0,
    192,8,0,0,62,8,0,0,175,0,0,0,40,1,0,0,91,1,0,0,199,1,0,0,232,3,0,0,73,4,0,0,
    127,4,0,0,175,4,0,0,129,5,0,0,100,7,0,0,155,7,0,0,189,7,0,0,94,8,0,0,120,0,0,0,
    254,0,0,0,69,6,0,0,206,6,0,0,9,7,0,0,68,7,0,0,21,1,0,0,91,8,0,0,131,0,0,0,
    163,0,0,0,69,1,0,0,51,2,0,0,228,2,0,0,219,7,0,0,105,8,0,0,11,0,0,0,5,0,0,0,
    9,0,0,0,64,0,0,0,8,0,0,0,64,0,0,0,7,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'videoGames'; Path := Name+'.pas';
    Pool := 8; Procs := 30; Code := Procs;
    Multi := 4; Extra := 197;
    Globals := 20; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 36;
    Imports[2].Target := 34;
    Imports[3].Target := 46;
    Imports[4].Target := 55;
    Imports[5].Target := 7;
    Imports[6].Target := 478;
  end end;

procedure Run481(var PC: Integer; const D: TDirectContext);
begin
  Run270(PC, D);
end;
end.
