unit ExAot594_crc;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from myio/crc.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init594(var Image: TCodeModule);
procedure Run594(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init594(var Image: TCodeModule);
  const DataBytes: array[0..47] of Byte = (
    99,114,99,0,37,36,49,54,105,32,32,0,32,32,37,36,49,54,105,32,32,37,36,49,54,105,92,110,0,0,0,0,
    109,0,0,0,8,0,0,0,6,0,0,0,3,0,0,0);

  begin with Image do begin
    Name := 'crc'; Path := Name+'.pas';
    Pool := 8; Procs := 2; Code := Procs;
    Multi := 1; Extra := 3;
    Globals := 18; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 846;
    Imports[1].Target := 848;
    Imports[2].Target := 849;
  end end;

procedure Run594(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B8, B20, B47, B51, B60, B64, B93, B97, B106;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      8: goto B8;
      20: goto B20;
      47: goto B47;
      51: goto B51;
      60: goto B60;
      64: goto B64;
      93: goto B93;
      97: goto B97;
      106: goto B106;
    else D.Trap('invalid continuation') end;
  B8:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+7)] := 34647;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 15;
    begin D.Step(20); goto B20 end;
  B20:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and not (1);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord((Cardinal(3)<32) and Odd(Cardinal(v4) shr (3 and 31)));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord((Cardinal(10)<32) and Odd(Cardinal(v6) shr (10 and 31)));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := Ord((Cardinal(15)<32) and Odd(Cardinal(v9) shr (15 and 31)));
    v11 := LongInt(Int64(v8) + (v10));
    v12 := v11 and (1);
    D.Words[D.Check(D.Frame^+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := Ord((Cardinal(v13)<32) and Odd(Cardinal(v14) shr (v13 and 31)));
    v16 := Ord(v12 <> v15);
    if v16=0 then begin D.Step(51); goto B51 end else begin D.Step(47); goto B47 end;
  B47:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 15);
    begin D.Step(51); goto B51 end;
  B51:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(20); goto B20 end else begin D.Step(60); goto B60 end;
  B60:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 15;
    begin D.Step(64); goto B64 end;
  B64:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v3 and not (1);
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord((Cardinal(3)<32) and Odd(Cardinal(v6) shr (3 and 31)));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord((Cardinal(10)<32) and Odd(Cardinal(v8) shr (10 and 31)));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := Ord((Cardinal(15)<32) and Odd(Cardinal(v11) shr (15 and 31)));
    v13 := LongInt(Int64(v10) + (v12));
    v14 := v13 and (1);
    D.Words[D.Check(D.Frame^+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := Ord(v14 <> v15);
    if v16=0 then begin D.Step(97); goto B97 end else begin D.Step(93); goto B93 end;
  B93:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 15);
    begin D.Step(97); goto B97 end;
  B97:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(64); goto B64 end else begin D.Step(106); goto B106 end;
  B106:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(2)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B109, B114, B115, B134, B140, B169, B173, B182, B190, B207, B214, B231, B250, B261;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      109: goto B109;
      114: goto B114;
      115: goto B115;
      134: goto B134;
      140: goto B140;
      169: goto B169;
      173: goto B173;
      182: goto B182;
      190: goto B190;
      207: goto B207;
      214: goto B214;
      231: goto B231;
      250: goto B250;
      261: goto B261;
    else D.Trap('invalid continuation') end;
  B109:
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(12)] := 16;
    begin D.Step(114); goto B114 end;
  B114:
    PC := 115;
    D.Enter(1,D.Frame^);
    Exit;
  B115:
    v1 := D.Words[D.Global(11)];
    if Cardinal(v1)>31 then D.Trap('set element');
    v2 := LongInt(Cardinal(1) shl v1);
    v3 := v2 and (65535);
    D.Words[D.Global(4)] := v3;
    v4 := D.Pool()+1;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Global(4)];
    D.Store(v6);
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 134;
    D.Invoke(D.Target(1),12);
    Exit;
  B134:
    D.Release(1);
    D.Words[D.Global(7)] := 15;
    D.Words[D.Global(13)] := 0;
    begin D.Step(140); goto B140 end;
  B140:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(3)<32) and Odd(Cardinal(v1) shr (3 and 31)));
    v3 := D.Words[D.Global(2)];
    v4 := Ord((Cardinal(10)<32) and Odd(Cardinal(v3) shr (10 and 31)));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(2)];
    v7 := Ord((Cardinal(15)<32) and Odd(Cardinal(v6) shr (15 and 31)));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Global(7)];
    v10 := D.Words[D.Global(4)];
    v11 := Ord((Cardinal(v9)<32) and Odd(Cardinal(v10) shr (v9 and 31)));
    v12 := LongInt(Int64(v8) + (v11));
    v13 := v12 and (1);
    D.Words[D.Global(9)] := v13;
    v14 := D.Words[D.Global(2)];
    v15 := LongInt(RolDWord(Cardinal(v14),1 and 31));
    v16 := v15 and (65534);
    D.Words[D.Global(2)] := v16;
    v17 := D.Words[D.Global(9)];
    if v17=0 then begin D.Step(173); goto B173 end else begin D.Step(169); goto B169 end;
  B169:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 0);
    begin D.Step(173); goto B173 end;
  B173:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(7)] := v2;
    v3 := D.Words[D.Global(13)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(140); goto B140 end else begin D.Step(182); goto B182 end;
  B182:
    D.Words[D.Global(5)] := 0;
    v1 := D.Words[D.Global(2)];
    D.Words[D.Global(3)] := v1;
    D.Words[D.Global(7)] := 15;
    D.Words[D.Global(13)] := 0;
    begin D.Step(190); goto B190 end;
  B190:
    v1 := D.Words[D.Global(3)];
    v2 := Ord((Cardinal(3)<32) and Odd(Cardinal(v1) shr (3 and 31)));
    v3 := D.Words[D.Global(3)];
    v4 := Ord((Cardinal(10)<32) and Odd(Cardinal(v3) shr (10 and 31)));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(3)];
    v7 := Ord((Cardinal(15)<32) and Odd(Cardinal(v6) shr (15 and 31)));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := v8 and (1);
    D.Words[D.Global(9)] := v9;
    if v9=0 then begin D.Step(214); goto B214 end else begin D.Step(207); goto B207 end;
  B207:
    v1 := D.Global(5);
    v2 := D.Words[D.Global(7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(214); goto B214 end;
  B214:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    v3 := v2 and (65534);
    D.Words[D.Global(3)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Global(7)] := v5;
    v6 := D.Words[D.Global(13)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(190); goto B190 end else begin D.Step(231); goto B231 end;
  B231:
    v1 := D.Pool()+3;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    D.Store(v3);
    v4 := D.Words[D.Global(5)];
    v5 := v4 xor (34647);
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 250;
    D.Invoke(D.Target(1),12);
    Exit;
  B250:
    D.Release(2);
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(11)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(114); goto B114 end else begin D.Step(261); goto B261 end;
  B261:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    8..106: Routine1;
    109..261: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
