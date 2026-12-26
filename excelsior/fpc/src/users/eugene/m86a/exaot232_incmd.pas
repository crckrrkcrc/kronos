unit ExAot232_inCmd;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/inCmd.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init232(var Image: TCodeModule);
procedure Run232(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init232(var Image: TCodeModule);
  const DataBytes: array[0..23] of Byte = (
    105,110,67,109,100,0,0,0,128,0,0,0,16,0,0,0,47,0,0,0,91,0,0,0);

  begin with Image do begin
    Name := 'inCmd'; Path := Name+'.pas';
    Pool := 2; Procs := 4; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 9; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 234;
    Imports[1].Target := 231;
    Imports[2].Target := 226;
  end end;

procedure Run232(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B16, B22, B37;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      16: goto B16;
      22: goto B22;
      37: goto B37;
    else D.Trap('invalid continuation') end;
  B16:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(37); goto B37 end else begin D.Step(22); goto B22 end;
  B22:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) + (4096));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 37;
    D.Invoke(D.Target(1),10);
    Exit;
  B37:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Global(4);
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B47, B55, B70;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      47: goto B47;
      55: goto B55;
      70: goto B70;
    else D.Trap('invalid continuation') end;
  B47:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(3)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(70); goto B70 end else begin D.Step(55); goto B55 end;
  B55:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) + (4096));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 70;
    D.Invoke(D.Target(1),10);
    Exit;
  B70:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Global(4);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Global(3)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(RorDWord(Cardinal(v9),8 and 31));
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(v10);
    v11 := D.Global(4);
    Inc(D.Words[D.Check(v11)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B91, B103, B120;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      91: goto B91;
      103: goto B103;
      120: goto B120;
    else D.Trap('invalid continuation') end;
  B91:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Global(3)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(120); goto B120 end else begin D.Step(103); goto B103 end;
  B103:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) + (4096));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 120;
    D.Invoke(D.Target(1),10);
    Exit;
  B120:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Global(4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B128;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      128: goto B128;
    else D.Trap('invalid continuation') end;
  B128:
    D.Words[D.Global(2)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(3)] := v1;
    D.Words[D.Global(4)] := 0;
    v2 := D.Global(2);
    v3 := D.Global(3);
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    16..37: Routine1;
    47..70: Routine2;
    91..120: Routine3;
    128..128: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
