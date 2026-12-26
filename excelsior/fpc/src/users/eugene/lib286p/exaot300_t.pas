unit ExAot300_t;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib286p/t.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init300(var Image: TCodeModule);
procedure Run300(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init300(var Image: TCodeModule);
  const DataBytes: array[0..7] of Byte = (
    116,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 't'; Path := Name+'.pas';
    Pool := 1; Procs := 1; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 5; SetLength(Imports,0);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
  end end;

procedure Run300(var PC: Integer; const D: TDirectContext);
  procedure Routine0;
  label B4;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4: goto B4;
    else D.Trap('invalid continuation') end;
  B4:
    D.Words[D.Global(2)] := 2147483520;
    v1 := LongInt(Int64(2147483520) + (2));
    v2 := D.Words[D.Global(3)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(v2))];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Global(3)] := v6;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    4..4: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
