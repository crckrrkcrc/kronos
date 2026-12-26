unit ExAot747_Speed;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/Speed.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init747(var Image: TCodeModule);
procedure Run747(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init747(var Image: TCodeModule);
  const DataBytes: array[0..39] of Byte = (
    83,112,101,101,100,0,0,0,167,0,0,0,16,0,0,0,103,0,0,0,132,0,0,0,3,0,0,0,0,8,0,0,
    2,0,0,0,0,8,0,0);

  begin with Image do begin
    Name := 'Speed'; Path := Name+'.pas';
    Pool := 2; Procs := 4; Code := Procs;
    Multi := 2; Extra := 4096;
    Globals := 11; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 854;
    Imports[1].Target := 864;
    Imports[2].Target := 845;
  end end;

procedure Run747(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B16, B24, B41, B47, B50, B58, B102;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      16: goto B16;
      24: goto B24;
      41: goto B41;
      47: goto B47;
      50: goto B50;
      58: goto B58;
      102: goto B102;
    else D.Trap('invalid continuation') end;
  B16:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2047;
    begin D.Step(24); goto B24 end;
  B24:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>2047) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(24); goto B24 end else begin D.Step(41); goto B41 end;
  B41:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2048;
    begin D.Step(47); goto B47 end;
  B47:
    PC := 50;
    D.Invoke(D.Target(2),1);
    Exit;
  B50:
    v1 := D.Argument();
    v2 := v1 and (2047);
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 58;
    D.Invoke(D.Target(2),1);
    Exit;
  B58:
    v1 := D.Argument();
    v2 := v1 and (2047);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>2047) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    if (v7<0) or (v7>2047) then D.Trap('range');
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    if (v9<0) or (v9>2047) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v8)+(v9))];
    D.Words[D.Check(Int64(v6)+(v7))] := v10;
    v11 := D.Words[D.Global(3)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    if (v12<0) or (v12>2047) then D.Trap('range');
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+(v12))] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+4)] := v15;
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(47); goto B47 end else begin D.Step(102); goto B102 end;
  B102:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B103, B111, B122, B131;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      103: goto B103;
      111: goto B111;
      122: goto B122;
      131: goto B131;
    else D.Trap('invalid continuation') end;
  B103:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 2047;
    begin D.Step(111); goto B111 end;
  B111:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>2047) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    D.ResultWord(9);
    PC := 122;
    D.Invoke(D.Target(3),1);
    Exit;
  B122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(111); goto B111 end else begin D.Step(131); goto B131 end;
  B131:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B132, B140, B157, B166;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      132: goto B132;
      140: goto B140;
      157: goto B157;
      166: goto B166;
    else D.Trap('invalid continuation') end;
  B132:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 2047;
    begin D.Step(140); goto B140 end;
  B140:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>2047) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    if (v4<0) or (v4>2047) then D.Trap('range');
    v5 := LongInt(Int64(v1) + (v4));
    D.ResultWord(v5);
    D.ResultWord(9);
    PC := 157;
    D.Invoke(D.Target(3),3);
    Exit;
  B157:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(140); goto B140 end else begin D.Step(166); goto B166 end;
  B166:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B167, B168, B173, B175, B177, B188, B189, B190, B199;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      167: goto B167;
      168: goto B168;
      173: goto B173;
      175: goto B175;
      177: goto B177;
      188: goto B188;
      189: goto B189;
      190: goto B190;
      199: goto B199;
    else D.Trap('invalid continuation') end;
  B167:
    PC := 168;
    D.Enter(1,D.Frame^);
    Exit;
  B168:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 173;
    D.Invoke(D.Target(1),7);
    Exit;
  B173:
    v1 := D.Argument();
    if v1=0 then begin D.Step(177); goto B177 end else begin D.Step(175); goto B175 end;
  B175:
    D.Words[D.Global(5)] := 1;
    begin D.Step(177); goto B177 end;
  B177:
    D.Words[D.Global(4)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(199); goto B199 end else begin D.Step(188); goto B188 end;
  B188:
    PC := 189;
    D.Enter(2,D.Frame^);
    Exit;
  B189:
    PC := 190;
    D.Enter(3,D.Frame^);
    Exit;
  B190:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(4)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(188); goto B188 end else begin D.Step(199); goto B199 end;
  B199:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    16..102: Routine1;
    103..131: Routine2;
    132..166: Routine3;
    167..199: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
