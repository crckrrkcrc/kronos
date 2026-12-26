unit ExAot227_pcTab;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/pcTab.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init227(var Image: TCodeModule);
procedure Run227(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init227(var Image: TCodeModule);
  const DataBytes: array[0..15] of Byte = (
    112,99,84,97,98,0,0,0,12,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'pcTab'; Path := Name+'.pas';
    Pool := 2; Procs := 2; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 16; SetLength(Imports,0);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
  end end;

procedure Run227(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B8, B11;
  begin
    case PC of
      8: goto B8;
      11: goto B11;
    else D.Trap('invalid continuation') end;
  B8:
    D.Trap('TRAP 81');
    Exit;
  B11:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B12;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      12: goto B12;
    else D.Trap('invalid continuation') end;
  B12:
    v1 := D.Token(0,1);
    D.Words[D.Global(4)] := v1;
    v2 := D.Token(0,1);
    D.Words[D.Global(3)] := v2;
    v3 := D.Token(0,1);
    D.Words[D.Global(5)] := v3;
    v4 := D.Token(0,1);
    D.Words[D.Global(6)] := v4;
    v5 := D.Token(0,1);
    D.Words[D.Global(2)] := v5;
    v6 := D.Token(0,1);
    D.Words[D.Global(8)] := v6;
    v7 := D.Token(0,1);
    D.Words[D.Global(9)] := v7;
    v8 := D.Token(0,1);
    D.Words[D.Global(10)] := v8;
    v9 := D.Token(0,1);
    D.Words[D.Global(7)] := v9;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(12)] := 1;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(14)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    8..11: Routine1;
    12..12: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
