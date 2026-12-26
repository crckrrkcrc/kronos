unit ExAot820_abcFilter;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from abc_new/abcFilter.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init820(var Image: TCodeModule);
procedure Run820(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init820(var Image: TCodeModule);
  const DataBytes: array[0..99] of Byte = (
    97,98,99,70,105,108,116,101,114,0,0,0,37,115,32,61,32,37,115,92,110,0,0,0,37,115,58,32,63,92,110,0,
    118,118,118,0,77,105,115,115,105,110,103,32,118,118,118,46,97,98,99,0,229,1,0,0,40,0,0,0,72,0,0,0,
    89,0,0,0,101,0,0,0,122,0,0,0,152,0,0,0,168,0,0,0,122,1,0,0,230,0,0,0,4,0,0,0,
    64,0,0,0);

  begin with Image do begin
    Name := 'abcFilter'; Path := Name+'.pas';
    Pool := 13; Procs := 10; Code := Procs;
    Multi := 1; Extra := 64;
    Globals := 11; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 45;
    Imports[1].Target := 36;
    Imports[2].Target := 41;
    Imports[3].Target := 201;
  end end;

procedure Run820(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B40, B68;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      40: goto B40;
      68: goto B68;
    else D.Trap('invalid continuation') end;
  B40:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 63+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := 63+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+4)] := v8;
    D.CopyWords(v8,v6,v7);
    v9 := D.Pool()+3;
    v10 := D.Reserve(0);
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v11);
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v12);
    D.ResultWord(v9);
    D.ResultWord(9);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 68;
    D.Invoke(D.Target(2),12);
    Exit;
  B68:
    D.Release(2);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B72, B84, B88;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      72: goto B72;
      84: goto B84;
      88: goto B88;
    else D.Trap('invalid continuation') end;
  B72:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and not (32);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := Ord(v3 >= 65);
    if v4=0 then begin D.ResultWord(0); begin D.Step(88); goto B88 end end else begin D.Step(84); goto B84 end;
  B84:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 90);
    D.ResultWord(v2);
    begin D.Step(88); goto B88 end;
  B88:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B89, B96, B100;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      89: goto B89;
      96: goto B96;
      100: goto B100;
    else D.Trap('invalid continuation') end;
  B89:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 192);
    if v3=0 then begin D.ResultWord(0); begin D.Step(100); goto B100 end end else begin D.Step(96); goto B96 end;
  B96:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(100); goto B100 end;
  B100:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B101, B104, B106, B111, B113, B115, B120;
  var v1, v2: LongInt;
  begin
    case PC of
      101: goto B101;
      104: goto B104;
      106: goto B106;
      111: goto B111;
      113: goto B113;
      115: goto B115;
      120: goto B120;
    else D.Trap('invalid continuation') end;
  B101:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 104;
    D.Enter(2,D.Frame^);
    Exit;
  B104:
    v1 := D.Argument();
    if v1=0 then begin D.Step(111); goto B111 end else begin D.Step(106); goto B106 end;
  B106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 or (32);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B111:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 113;
    D.Enter(3,D.Frame^);
    Exit;
  B113:
    v1 := D.Argument();
    if v1=0 then begin D.Step(120); goto B120 end else begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B120:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B122, B129, B133, B135, B141, B145, B147, B151;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      122: goto B122;
      129: goto B129;
      133: goto B133;
      135: goto B135;
      141: goto B141;
      145: goto B145;
      147: goto B147;
      151: goto B151;
    else D.Trap('invalid continuation') end;
  B122:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 97);
    if v3=0 then begin D.ResultWord(0); begin D.Step(133); goto B133 end end else begin D.Step(129); goto B129 end;
  B129:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 122);
    D.ResultWord(v2);
    begin D.Step(133); goto B133 end;
  B133:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(151); goto B151 end end else begin D.Step(135); goto B135 end;
  B135:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 65);
    if v2=0 then begin D.ResultWord(0); begin D.Step(145); goto B145 end end else begin D.Step(141); goto B141 end;
  B141:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 90);
    D.ResultWord(v2);
    begin D.Step(145); goto B145 end;
  B145:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(151); goto B151 end end else begin D.Step(147); goto B147 end;
  B147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 192);
    D.ResultWord(v2);
    begin D.Step(151); goto B151 end;
  B151:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B152, B155, B157, B163, B167;
  var v1, v2: LongInt;
  begin
    case PC of
      152: goto B152;
      155: goto B155;
      157: goto B157;
      163: goto B163;
      167: goto B167;
    else D.Trap('invalid continuation') end;
  B152:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 155;
    D.Enter(5,D.Frame^);
    Exit;
  B155:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(167); goto B167 end end else begin D.Step(157); goto B157 end;
  B157:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 37);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(167); goto B167 end end else begin D.Step(163); goto B163 end;
  B163:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 42);
    D.ResultWord(v2);
    begin D.Step(167); goto B167 end;
  B167:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B168, B176, B181, B188, B199, B211, B219, B221, B223, B228;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      168: goto B168;
      176: goto B176;
      181: goto B181;
      188: goto B188;
      199: goto B199;
      211: goto B211;
      219: goto B219;
      221: goto B221;
      223: goto B223;
      228: goto B228;
    else D.Trap('invalid continuation') end;
  B168:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(176); goto B176 end;
  B176:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(228); goto B228 end else begin D.Step(181); goto B181 end;
  B181:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(228); goto B228 end else begin D.Step(188); goto B188 end;
  B188:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.ResultWord(v7);
    PC := 199;
    D.Enter(4,D.Frame^);
    Exit;
  B199:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    v9 := Ord(v8 = 42);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(219); goto B219 end end else begin D.Step(211); goto B211 end;
  B211:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 37);
    D.ResultWord(v5);
    begin D.Step(219); goto B219 end;
  B219:
    v1 := D.Argument();
    if v1=0 then begin D.Step(223); goto B223 end else begin D.Step(221); goto B221 end;
  B221:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(223); goto B223 end;
  B223:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(176); goto B176 end;
  B228:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B230, B241, B243, B249, B260, B262, B272, B281, B282, B284, B290, B301, B310, B312, B319, B325, B327, B334, B343, B345, B369;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      230: goto B230;
      241: goto B241;
      243: goto B243;
      249: goto B249;
      260: goto B260;
      262: goto B262;
      272: goto B272;
      281: goto B281;
      282: goto B282;
      284: goto B284;
      290: goto B290;
      301: goto B301;
      310: goto B310;
      312: goto B312;
      319: goto B319;
      325: goto B325;
      327: goto B327;
      334: goto B334;
      343: goto B343;
      345: goto B345;
      369: goto B369;
    else D.Trap('invalid continuation') end;
  B230:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.ResultWord(v5);
    PC := 241;
    D.Enter(6,D.Frame^);
    Exit;
  B241:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(260); goto B260 end end else begin D.Step(243); goto B243 end;
  B243:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(290); goto B290 end else begin D.Step(249); goto B249 end;
  B249:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v5)];
    D.ResultWord(v6);
    PC := 260;
    D.Enter(6,D.Frame^);
    Exit;
  B260:
    v1 := D.Argument();
    if v1=0 then begin D.Step(290); goto B290 end else begin D.Step(262); goto B262 end;
  B262:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(282); goto B282 end end else begin D.Step(272); goto B272 end;
  B272:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.ResultWord(v5);
    PC := 281;
    D.Enter(6,D.Frame^);
    Exit;
  B281:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(282); goto B282 end;
  B282:
    v1 := D.Argument();
    if v1=0 then begin D.Step(262); goto B262 end else begin D.Step(284); goto B284 end;
  B284:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(312); goto B312 end;
  B290:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v4 >= v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(310); goto B310 end end else begin D.Step(301); goto B301 end;
  B301:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.ResultWord(v5);
    PC := 310;
    D.Enter(6,D.Frame^);
    Exit;
  B310:
    v1 := D.Argument();
    if v1=0 then begin D.Step(290); goto B290 end else begin D.Step(312); goto B312 end;
  B312:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(325); goto B325 end else begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Bytes[D.ByteIndex(v2,0)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B325:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(327); goto B327 end;
  B327:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(369); goto B369 end else begin D.Step(334); goto B334 end;
  B334:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.ResultWord(v5);
    PC := 343;
    D.Enter(6,D.Frame^);
    Exit;
  B343:
    v1 := D.Argument();
    if v1=0 then begin D.Step(369); goto B369 end else begin D.Step(345); goto B345 end;
  B345:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v7)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v8);
    v9 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) + (5));
    Inc(D.Words[D.Check(v11)],1);
    begin D.Step(327); goto B327 end;
  B369:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B378, B396, B402, B410, B415, B417, B422, B429, B431, B432, B436, B438, B446, B448, B454, B456, B459, B461, B463, B475, B479, B484;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      378: goto B378;
      396: goto B396;
      402: goto B402;
      410: goto B410;
      415: goto B415;
      417: goto B417;
      422: goto B422;
      429: goto B429;
      431: goto B431;
      432: goto B432;
      436: goto B436;
      438: goto B438;
      446: goto B446;
      448: goto B448;
      454: goto B454;
      456: goto B456;
      459: goto B459;
      461: goto B461;
      463: goto B463;
      475: goto B475;
      479: goto B479;
      484: goto B484;
    else D.Trap('invalid continuation') end;
  B378:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 63+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v6;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(396); goto B396 end;
  B396:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(415); goto B415 end else begin D.Step(402); goto B402 end;
  B402:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(415); goto B415 end else begin D.Step(410); goto B410 end;
  B410:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(396); goto B396 end;
  B415:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(417); goto B417 end;
  B417:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(484); goto B484 end else begin D.Step(422); goto B422 end;
  B422:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 429;
    D.Enter(6,D.Frame^);
    Exit;
  B429:
    v1 := D.Argument();
    if v1=0 then begin D.Step(479); goto B479 end else begin D.Step(431); goto B431 end;
  B431:
    PC := 432;
    D.Enter(9,D.Frame^);
    Exit;
  B432:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 436;
    D.Enter(7,D.Frame^);
    Exit;
  B436:
    v1 := D.Argument();
    if v1=0 then begin D.Step(448); goto B448 end else begin D.Step(438); goto B438 end;
  B438:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Token(0,1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 446;
    D.Invoke(D.Target(1),4);
    Exit;
  B446:
    begin D.Step(417); goto B417 end;
  B448:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 454;
    D.Invoke(D.Target(1),5);
    Exit;
  B454:
    v1 := D.Argument();
    if v1=0 then begin D.Step(463); goto B463 end else begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 459;
    D.Enter(1,D.Frame^);
    Exit;
  B459:
    v1 := D.Argument();
    if v1=0 then begin D.Step(417); goto B417 end else begin D.Step(461); goto B461 end;
  B461:
    begin D.Step(417); goto B417 end;
  B463:
    v1 := D.Pool()+6;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 475;
    D.Invoke(D.Target(2),12);
    Exit;
  B475:
    D.Release(1);
    begin D.Step(417); goto B417 end;
  B479:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(417); goto B417 end;
  B484:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B485, B496, B499, B509, B513, B524, B550, B559, B564;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      485: goto B485;
      496: goto B496;
      499: goto B499;
      509: goto B509;
      513: goto B513;
      524: goto B524;
      550: goto B550;
      559: goto B559;
      564: goto B564;
    else D.Trap('invalid continuation') end;
  B485:
    D.Words[D.Global(2)] := 2147483520;
    v1 := D.Global(2);
    v2 := D.Pool()+8;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 496;
    D.Invoke(D.Target(1),1);
    Exit;
  B496:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(513); goto B513 end else begin D.Step(499); goto B499 end;
  B499:
    v1 := D.Pool()+9;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 509;
    D.Invoke(D.Target(2),12);
    Exit;
  B509:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B513:
    D.Words[D.Global(3)] := 0;
    v1 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Global(5)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(559); goto B559 end else begin D.Step(524); goto B524 end;
  B524:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := D.Words[D.Global(3)];
    v4 := D.ExternalWord(D.Target(4),3);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v3));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := LongInt(Int64(v8) + (4));
    v10 := SarLongInt(v9,2 and 31);
    D.ForwardWords(v1,v7,v10);
    v11 := D.Words[D.Global(4)];
    D.ResultWord(v11);
    PC := 550;
    D.Enter(8,D.Frame^);
    Exit;
  B550:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(524); goto B524 end else begin D.Step(559); goto B559 end;
  B559:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 564;
    D.Invoke(D.Target(1),3);
    Exit;
  B564:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    40..68: Routine1;
    72..88: Routine2;
    89..100: Routine3;
    101..120: Routine4;
    122..151: Routine5;
    152..167: Routine6;
    168..228: Routine7;
    230..369: Routine9;
    378..484: Routine8;
    485..564: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
