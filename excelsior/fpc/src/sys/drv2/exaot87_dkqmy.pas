unit ExAot87_DKqMY;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv2/DKqMY.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init87(var Image: TCodeModule);
procedure Run87(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init87(var Image: TCodeModule);
  const DataBytes: array[0..211] of Byte = (
    68,75,113,77,89,0,0,0,1,32,0,128,1,64,0,128,0,0,0,0,1,0,4,128,1,8,0,128,1,128,0,128,
    1,0,8,128,1,1,0,128,1,2,0,128,0,0,0,0,0,0,0,0,1,16,0,128,1,0,0,132,1,0,1,128,
    142,0,0,0,1,0,2,128,208,4,0,0,208,4,0,0,186,4,0,0,190,4,0,0,203,4,0,0,203,4,0,0,
    203,4,0,0,198,4,0,0,194,4,0,0,203,4,0,0,183,4,0,0,203,4,0,0,208,4,0,0,208,4,0,0,
    102,100,48,0,0,0,0,0,102,100,49,0,102,100,48,0,38,5,0,0,60,0,0,0,102,0,0,0,178,0,0,0,
    168,1,0,0,214,1,0,0,243,1,0,0,128,2,0,0,10,3,0,0,28,3,0,0,222,3,0,0,20,4,0,0,
    77,4,0,0,151,4,0,0,226,4,0,0,4,0,0,0,22,0,0,0);

  begin with Image do begin
    Name := 'DKqMY'; Path := Name+'.pas';
    Pool := 36; Procs := 15; Code := Procs;
    Multi := 1; Extra := 22;
    Globals := 12; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 50;
    Imports[2].Target := 58;
    Imports[3].Target := 0;
    Imports[4].Target := 56;
    Imports[5].Target := 55;
  end end;

procedure Run87(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B60, B64, B78, B85, B89, B92, B94, B97, B99, B101;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      60: goto B60;
      64: goto B64;
      78: goto B78;
      85: goto B85;
      89: goto B89;
      92: goto B92;
      94: goto B94;
      97: goto B97;
      99: goto B99;
      101: goto B101;
    else D.Trap('invalid continuation') end;
  B60:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 4;
    begin D.Step(64); goto B64 end;
  B64:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    D.Ports[Word(31280)] := 16385;
    D.Words[D.Check(D.Frame^+5)] := 5000;
    begin D.Step(78); goto B78 end;
  B78:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(92); goto B92 end end else begin D.Step(85); goto B85 end;
  B85:
    v1 := D.Ports[Word(31280)];
    D.ResultWord(v1);
    begin D.Step(89); goto B89 end;
  B89:
    v1 := D.Argument();
    v2 := Ord(v1 = 32);
    D.ResultWord(v2);
    begin D.Step(92); goto B92 end;
  B92:
    v1 := D.Argument();
    if v1=0 then begin D.Step(78); goto B78 end else begin D.Step(94); goto B94 end;
  B94:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(99); goto B99 end end else begin D.Step(97); goto B97 end;
  B97:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(99); goto B99 end;
  B99:
    v1 := D.Argument();
    if v1=0 then begin D.Step(64); goto B64 end else begin D.Step(101); goto B101 end;
  B101:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B102, B106, B115, B122, B129, B131, B135, B136, B145, B152, B159, B161, B167, B176, B177;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      102: goto B102;
      106: goto B106;
      115: goto B115;
      122: goto B122;
      129: goto B129;
      131: goto B131;
      135: goto B135;
      136: goto B136;
      145: goto B145;
      152: goto B152;
      159: goto B159;
      161: goto B161;
      167: goto B167;
      176: goto B176;
      177: goto B177;
    else D.Trap('invalid continuation') end;
  B102:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 106;
    D.Enter(1,D.Frame^);
    Exit;
  B106:
    D.Ports[Word(31280)] := 15;
    D.Words[D.Check(D.Frame^+6)] := 5000;
    begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(129); goto B129 end end else begin D.Step(122); goto B122 end;
  B122:
    v1 := D.Ports[Word(31280)];
    v2 := v1 and (128);
    D.ResultWord(v2);
    begin D.Step(129); goto B129 end;
  B129:
    v1 := D.Argument();
    if v1=0 then begin D.Step(115); goto B115 end else begin D.Step(131); goto B131 end;
  B131:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(136); goto B136 end else begin D.Step(135); goto B135 end;
  B135:
    D.ReturnFrame();
    Exit;
  B136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Ports[Word(31281)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 50000;
    begin D.Step(145); goto B145 end;
  B145:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(159); goto B159 end end else begin D.Step(152); goto B152 end;
  B152:
    v1 := D.Ports[Word(31280)];
    v2 := v1 and (32);
    D.ResultWord(v2);
    begin D.Step(159); goto B159 end;
  B159:
    v1 := D.Argument();
    if v1=0 then begin D.Step(145); goto B145 end else begin D.Step(161); goto B161 end;
  B161:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 20000;
    begin D.Step(167); goto B167 end;
  B167:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(167); goto B167 end else begin D.Step(176); goto B176 end;
  B176:
    PC := 177;
    D.Enter(1,D.Frame^);
    Exit;
  B177:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B178, B187, B243, B247, B254, B261, B263, B267, B269, B273, B283, B290, B300, B302, B306, B308, B312, B318, B327, B333, B344, B350, B369, B373, B377, B384, B391, B393, B397, B399, B403, B413, B422;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      178: goto B178;
      187: goto B187;
      243: goto B243;
      247: goto B247;
      254: goto B254;
      261: goto B261;
      263: goto B263;
      267: goto B267;
      269: goto B269;
      273: goto B273;
      283: goto B283;
      290: goto B290;
      300: goto B300;
      302: goto B302;
      306: goto B306;
      308: goto B308;
      312: goto B312;
      318: goto B318;
      327: goto B327;
      333: goto B333;
      344: goto B344;
      350: goto B350;
      369: goto B369;
      373: goto B373;
      377: goto B377;
      384: goto B384;
      391: goto B391;
      393: goto B393;
      397: goto B397;
      399: goto B399;
      403: goto B403;
      413: goto B413;
      422: goto B422;
    else D.Trap('invalid continuation') end;
  B178:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(10) shr (v1 and 31)));
    if v2=0 then begin D.Step(243); goto B243 end else begin D.Step(187); goto B187 end;
  B187:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v6,1)] := Byte(0);
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Global(2)];
    v9 := LongInt(Cardinal(v8) shl (2 and 31));
    v10 := v9 and (255);
    D.Bytes[D.ByteIndex(v7,2)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Global(2)];
    v13 := LongInt(Cardinal(v12) shl (2 and 31));
    v14 := SarLongInt(v13,8 and 31);
    D.Bytes[D.ByteIndex(v11,3)] := Byte(v14);
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v15,4)] := Byte(v16);
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v17,5)] := Byte(v18);
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := LongInt(Int64(v19) + (v19));
    D.Words[D.Check(D.Frame^+12)] := v20;
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := D.Words[D.Check(D.Frame^+12)];
    v23 := v22 and (255);
    D.Bytes[D.ByteIndex(v21,6)] := Byte(v23);
    v24 := D.Words[D.Check(D.Frame^+9)];
    v25 := D.Words[D.Check(D.Frame^+12)];
    v26 := SarLongInt(v25,8 and 31);
    D.Bytes[D.ByteIndex(v24,7)] := Byte(v26);
    begin D.Step(243); goto B243 end;
  B243:
    D.Words[D.Check(D.Frame^+10)] := 5000;
    begin D.Step(247); goto B247 end;
  B247:
    v1 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(261); goto B261 end end else begin D.Step(254); goto B254 end;
  B254:
    v1 := D.Ports[Word(31280)];
    v2 := 32 and (v1);
    D.ResultWord(v2);
    begin D.Step(261); goto B261 end;
  B261:
    v1 := D.Argument();
    if v1=0 then begin D.Step(247); goto B247 end else begin D.Step(263); goto B263 end;
  B263:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(273); goto B273 end else begin D.Step(267); goto B267 end;
  B267:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 269;
    D.Enter(2,D.Frame^);
    Exit;
  B269:
    D.ResultWord(256);
    D.ReturnFrame();
    Exit;
  B273:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Ports[Word(31280)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 5000;
    begin D.Step(283); goto B283 end;
  B283:
    v1 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(300); goto B300 end end else begin D.Step(290); goto B290 end;
  B290:
    v1 := D.Ports[Word(31280)];
    v2 := 160 and (v1);
    v3 := Ord(v2 = 128);
    D.ResultWord(v3);
    begin D.Step(300); goto B300 end;
  B300:
    v1 := D.Argument();
    if v1=0 then begin D.Step(283); goto B283 end else begin D.Step(302); goto B302 end;
  B302:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(312); goto B312 end else begin D.Step(306); goto B306 end;
  B306:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 308;
    D.Enter(2,D.Frame^);
    Exit;
  B308:
    D.ResultWord(256);
    D.ReturnFrame();
    Exit;
  B312:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(10) shr (v1 and 31)));
    if v2=0 then begin D.Step(327); goto B327 end else begin D.Step(318); goto B318 end;
  B318:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.Ports[Word(31281)] := v2;
    begin D.Step(373); goto B373 end;
  B327:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 = 15);
    if v2=0 then begin D.Step(344); goto B344 end else begin D.Step(333); goto B333 end;
  B333:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.Ports[Word(31281)] := v4;
    begin D.Step(373); goto B373 end;
  B344:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 = 13);
    if v2=0 then begin D.Step(369); goto B369 end else begin D.Step(350); goto B350 end;
  B350:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Cardinal(v8) shl (3 and 31));
    v10 := LongInt(Int64(v7) + (v9));
    D.Ports[Word(31281)] := v10;
    begin D.Step(373); goto B373 end;
  B369:
    D.ResultWord(256);
    D.ReturnFrame();
    Exit;
  B373:
    D.Words[D.Check(D.Frame^+10)] := 50000;
    begin D.Step(377); goto B377 end;
  B377:
    v1 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(391); goto B391 end end else begin D.Step(384); goto B384 end;
  B384:
    v1 := D.Ports[Word(31280)];
    v2 := 32 and (v1);
    D.ResultWord(v2);
    begin D.Step(391); goto B391 end;
  B391:
    v1 := D.Argument();
    if v1=0 then begin D.Step(377); goto B377 end else begin D.Step(393); goto B393 end;
  B393:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(403); goto B403 end else begin D.Step(397); goto B397 end;
  B397:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 399;
    D.Enter(2,D.Frame^);
    Exit;
  B399:
    D.ResultWord(256);
    D.ReturnFrame();
    Exit;
  B403:
    v1 := D.Ports[Word(31280)];
    v2 := 32768 and (v1);
    if v2=0 then begin D.Step(422); goto B422 end else begin D.Step(413); goto B413 end;
  B413:
    v1 := D.Ports[Word(31281)];
    v2 := v1 or (512);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B422:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B424, B446, B451, B459, B468;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      424: goto B424;
      446: goto B446;
      451: goto B451;
      459: goto B459;
      468: goto B468;
    else D.Trap('invalid continuation') end;
  B424:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := -2147483647;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 xor (128);
    v4 := v3 and not (1540);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 15;
    begin D.Step(446); goto B446 end;
  B446:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(459); goto B459 end else begin D.Step(451); goto B451 end;
  B451:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := v1 or (v4);
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(459); goto B459 end;
  B459:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(446); goto B446 end else begin D.Step(468); goto B468 end;
  B468:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B470, B481, B488, B489, B495;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      470: goto B470;
      481: goto B481;
      488: goto B488;
      489: goto B489;
      495: goto B495;
    else D.Trap('invalid continuation') end;
  B470:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 481;
    D.Enter(3,D.Frame^);
    Exit;
  B481:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(489); goto B489 end else begin D.Step(488); goto B488 end;
  B488:
    D.ReturnFrame();
    Exit;
  B489:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    PC := 495;
    D.Enter(4,D.Frame^);
    Exit;
  B495:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B499, B519, B520, B555, B564, B568, B594, B608, B609, B622, B633;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      499: goto B499;
      519: goto B519;
      520: goto B520;
      555: goto B555;
      564: goto B564;
      568: goto B568;
      594: goto B594;
      608: goto B608;
      609: goto B609;
      622: goto B622;
      633: goto B633;
    else D.Trap('invalid continuation') end;
  B499:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Check(Int64(v3)+Int64(v5)*11);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := Ord(v8 <= 0);
    if v9=0 then begin D.Step(520); goto B520 end else begin D.Step(519); goto B519 end;
  B519:
    D.ReturnFrame();
    Exit;
  B520:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := LongInt(Int64(v9) - (v11));
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+6)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v14,v15,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v16;
    v17 := D.Words[D.Check(D.Frame^+13)];
    v18 := D.Words[D.Check(Int64(v17)+5)];
    if v18=0 then D.Trap('division by zero');
    v19 := KronosDivide(v16,v18,kdMod);
    D.Words[D.Check(D.Frame^+9)] := v19;
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    if v21=0 then D.Trap('division by zero');
    v22 := KronosDivide(v20,v21,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v22;
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := D.Words[D.Check(D.Frame^+13)];
    v25 := D.Words[D.Check(Int64(v24)+5)];
    if v25=0 then D.Trap('division by zero');
    v26 := KronosDivide(v23,v25,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v26;
    begin D.Step(555); goto B555 end;
  B555:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(568); goto B568 end else begin D.Step(564); goto B564 end;
  B564:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(568); goto B568 end;
  B568:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := LongInt(RolDWord(Cardinal(v1),v4 and 31));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Reserve(2);
    D.Words[D.Check(Int64(v6)+0)] := 1;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Int64(v16) + (2));
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v17);
    PC := 594;
    D.Enter(5,D.Frame^);
    Exit;
  B594:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ForwardWords(v1,v2,v3);
    v4 := D.Check(D.Frame^+10);
    v5 := D.Words[D.Check(D.Frame^+12)];
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(609); goto B609 end else begin D.Step(608); goto B608 end;
  B608:
    D.ReturnFrame();
    Exit;
  B609:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(555); goto B555 end else begin D.Step(622); goto B622 end;
  B622:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(555); goto B555 end else begin D.Step(633); goto B633 end;
  B633:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(555); goto B555 end;
  end;
  procedure Routine7;
  label B640, B657, B658, B693, B702, B706, B736, B746, B747, B760, B771;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      640: goto B640;
      657: goto B657;
      658: goto B658;
      693: goto B693;
      702: goto B702;
      706: goto B706;
      736: goto B736;
      746: goto B746;
      747: goto B747;
      760: goto B760;
      771: goto B771;
    else D.Trap('invalid continuation') end;
  B640:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Check(Int64(v2)+Int64(v4)*11);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := Ord(v7 <= 0);
    if v8=0 then begin D.Step(658); goto B658 end else begin D.Step(657); goto B657 end;
  B657:
    D.ReturnFrame();
    Exit;
  B658:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := LongInt(Int64(v9) - (v11));
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+6)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v14,v15,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v16;
    v17 := D.Words[D.Check(D.Frame^+13)];
    v18 := D.Words[D.Check(Int64(v17)+5)];
    if v18=0 then D.Trap('division by zero');
    v19 := KronosDivide(v16,v18,kdMod);
    D.Words[D.Check(D.Frame^+9)] := v19;
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    if v21=0 then D.Trap('division by zero');
    v22 := KronosDivide(v20,v21,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v22;
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := D.Words[D.Check(D.Frame^+13)];
    v25 := D.Words[D.Check(Int64(v24)+5)];
    if v25=0 then D.Trap('division by zero');
    v26 := KronosDivide(v23,v25,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v26;
    begin D.Step(693); goto B693 end;
  B693:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(706); goto B706 end else begin D.Step(702); goto B702 end;
  B702:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(706); goto B706 end;
  B706:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := LongInt(RolDWord(Cardinal(v1),v4 and 31));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.ForwardWords(v6,v7,v8);
    v9 := D.Reserve(2);
    D.Words[D.Check(Int64(v9)+0)] := 3;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.Words[D.Check(Int64(v9)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+13)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := D.Words[D.Check(D.Frame^+11)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := LongInt(Int64(v19) + (2));
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v20);
    PC := 736;
    D.Enter(5,D.Frame^);
    Exit;
  B736:
    D.Release(2);
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(747); goto B747 end else begin D.Step(746); goto B746 end;
  B746:
    D.ReturnFrame();
    Exit;
  B747:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(693); goto B693 end else begin D.Step(760); goto B760 end;
  B760:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(693); goto B693 end else begin D.Step(771); goto B771 end;
  B771:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(693); goto B693 end;
  end;
  procedure Routine8;
  label B778, B786, B795;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      778: goto B778;
      786: goto B786;
      795: goto B795;
    else D.Trap('invalid continuation') end;
  B778:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 5000;
    begin D.Step(786); goto B786 end;
  B786:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(786); goto B786 end else begin D.Step(795); goto B795 end;
  B795:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B796, B842, B845, B846, B855, B860, B861, B862, B863, B872, B877, B886, B896, B905, B906, B915, B920, B929, B930, B956, B965, B976, B980, B987;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      796: goto B796;
      842: goto B842;
      845: goto B845;
      846: goto B846;
      855: goto B855;
      860: goto B860;
      861: goto B861;
      862: goto B862;
      863: goto B863;
      872: goto B872;
      877: goto B877;
      886: goto B886;
      896: goto B896;
      905: goto B905;
      906: goto B906;
      915: goto B915;
      920: goto B920;
      929: goto B929;
      930: goto B930;
      956: goto B956;
      965: goto B965;
      976: goto B976;
      980: goto B980;
      987: goto B987;
    else D.Trap('invalid continuation') end;
  B796:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Check(Int64(v2)+Int64(v4)*11);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    v15 := LongInt(Int64(v12) - (v14));
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(D.Frame^+7)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    if v18=0 then D.Trap('division by zero');
    v19 := KronosDivide(v17,v18,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v19;
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Words[D.Check(Int64(v20)+5)];
    if v21=0 then D.Trap('division by zero');
    v22 := KronosDivide(v19,v21,kdMod);
    D.Words[D.Check(D.Frame^+8)] := v22;
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(D.Frame^+7)];
    if v24=0 then D.Trap('division by zero');
    v25 := KronosDivide(v23,v24,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v25;
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := D.Words[D.Check(D.Frame^+9)];
    v28 := D.Words[D.Check(Int64(v27)+5)];
    if v28=0 then D.Trap('division by zero');
    v29 := KronosDivide(v26,v28,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v29;
    v30 := D.Words[D.Check(D.Frame^+4)];
    v31 := D.Words[D.Check(Int64(v30)+3)];
    v32 := Ord(v31=0);
    if v32=0 then begin D.Step(863); goto B863 end else begin D.Step(842); goto B842 end;
  B842:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 845;
    D.Enter(2,D.Frame^);
    Exit;
  B845:
    PC := 846;
    D.Enter(8,D.Frame^);
    Exit;
  B846:
    D.Store(15);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 855;
    D.Enter(3,D.Frame^);
    Exit;
  B855:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    PC := 860;
    D.Enter(8,D.Frame^);
    Exit;
  B860:
    PC := 861;
    D.Enter(8,D.Frame^);
    Exit;
  B861:
    PC := 862;
    D.Enter(8,D.Frame^);
    Exit;
  B862:
    PC := 863;
    D.Enter(8,D.Frame^);
    Exit;
  B863:
    v1 := D.Ports[Word(31280)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(863); goto B863 end else begin D.Step(872); goto B872 end;
  B872:
    D.Ports[Word(31280)] := 15;
    begin D.Step(877); goto B877 end;
  B877:
    v1 := D.Ports[Word(31280)];
    v2 := v1 and (128);
    if v2=0 then begin D.Step(877); goto B877 end else begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Cardinal(v3) shl (8 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.Ports[Word(31281)] := v5;
    begin D.Step(896); goto B896 end;
  B896:
    v1 := D.Ports[Word(31280)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(896); goto B896 end else begin D.Step(905); goto B905 end;
  B905:
    PC := 906;
    D.Enter(8,D.Frame^);
    Exit;
  B906:
    v1 := D.Ports[Word(31280)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(906); goto B906 end else begin D.Step(915); goto B915 end;
  B915:
    D.Ports[Word(31280)] := 13;
    begin D.Step(920); goto B920 end;
  B920:
    v1 := D.Ports[Word(31280)];
    v2 := v1 and (128);
    if v2=0 then begin D.Step(920); goto B920 end else begin D.Step(929); goto B929 end;
  B929:
    PC := 930;
    D.Enter(8,D.Frame^);
    Exit;
  B930:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(128) + (v7));
    v9 := LongInt(Cardinal(v8) shl (8 and 31));
    v10 := LongInt(Int64(v5) + (v9));
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v12) - (7));
    v14 := LongInt(Cardinal(v13) shl (3 and 31));
    v15 := LongInt(Int64(v10) + (v14));
    D.Ports[Word(31281)] := v15;
    begin D.Step(956); goto B956 end;
  B956:
    v1 := D.Ports[Word(31280)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(956); goto B956 end else begin D.Step(965); goto B965 end;
  B965:
    v1 := D.Ports[Word(31280)];
    v2 := v1 and (32768);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(980); goto B980 end else begin D.Step(976); goto B976 end;
  B976:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B980:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Ports[Word(31281)];
    D.ResultWord(v2);
    PC := 987;
    D.Enter(4,D.Frame^);
    Exit;
  B987:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B990;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38: LongInt;
  begin
    case PC of
      990: goto B990;
    else D.Trap('invalid continuation') end;
  B990:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Check(Int64(v2)+Int64(v4)*11);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.Words[D.Check(Int64(v9)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    D.Words[D.Check(Int64(v12)+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+3)];
    D.Words[D.Check(Int64(v15)+6)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(Int64(v19)+4)];
    D.Words[D.Check(Int64(v18)+7)] := v20;
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(Int64(v22)+5)];
    D.Words[D.Check(Int64(v21)+8)] := v23;
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Words[D.Check(D.Frame^+5)];
    v26 := D.Words[D.Check(Int64(v25)+6)];
    D.Words[D.Check(Int64(v24)+9)] := v26;
    v27 := D.Words[D.Check(D.Frame^+4)];
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := D.Words[D.Check(Int64(v28)+7)];
    D.Words[D.Check(Int64(v27)+10)] := v29;
    v30 := D.Words[D.Check(D.Frame^+4)];
    v31 := D.Words[D.Check(D.Frame^+5)];
    v32 := D.Words[D.Check(Int64(v31)+8)];
    D.Words[D.Check(Int64(v30)+11)] := v32;
    v33 := D.Words[D.Check(D.Frame^+4)];
    v34 := D.Words[D.Check(D.Frame^+5)];
    v35 := D.Words[D.Check(Int64(v34)+10)];
    D.Words[D.Check(Int64(v33)+13)] := v35;
    v36 := D.Words[D.Check(D.Frame^+4)];
    v37 := D.Words[D.Check(D.Frame^+5)];
    v38 := D.Words[D.Check(Int64(v37)+9)];
    D.Words[D.Check(Int64(v36)+12)] := v38;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1044;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38: LongInt;
  begin
    case PC of
      1044: goto B1044;
    else D.Trap('invalid continuation') end;
  B1044:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Check(Int64(v3)+Int64(v5)*11);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.Words[D.Check(Int64(v9)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    D.Words[D.Check(Int64(v12)+2)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+6)];
    D.Words[D.Check(Int64(v15)+3)] := v17;
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(Int64(v19)+7)];
    D.Words[D.Check(Int64(v18)+4)] := v20;
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(Int64(v22)+8)];
    D.Words[D.Check(Int64(v21)+5)] := v23;
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := D.Words[D.Check(Int64(v25)+9)];
    D.Words[D.Check(Int64(v24)+6)] := v26;
    v27 := D.Words[D.Check(D.Frame^+5)];
    v28 := D.Words[D.Check(D.Frame^+4)];
    v29 := D.Words[D.Check(Int64(v28)+10)];
    D.Words[D.Check(Int64(v27)+7)] := v29;
    v30 := D.Words[D.Check(D.Frame^+5)];
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := D.Words[D.Check(Int64(v31)+11)];
    D.Words[D.Check(Int64(v30)+8)] := v32;
    v33 := D.Words[D.Check(D.Frame^+5)];
    v34 := D.Words[D.Check(D.Frame^+4)];
    v35 := D.Words[D.Check(Int64(v34)+13)];
    D.Words[D.Check(Int64(v33)+10)] := v35;
    v36 := D.Words[D.Check(D.Frame^+5)];
    v37 := D.Words[D.Check(D.Frame^+4)];
    v38 := D.Words[D.Check(Int64(v37)+12)];
    D.Words[D.Check(Int64(v36)+9)] := v38;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1101, B1107, B1174;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      1101: goto B1101;
      1107: goto B1107;
      1174: goto B1174;
    else D.Trap('invalid continuation') end;
  B1101:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(1107); goto B1107 end;
  B1107:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 19;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+7)] := 5;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+6)] := 1;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+5)] := 2;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+8)] := 0;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+2)] := 10;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := LongInt(RolDWord(Cardinal(1),v11 and 31));
    D.Words[D.Check(Int64(v9)+3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v13)+4)] := 80;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+6)];
    v18 := LongInt(Int64(v15) - (v17));
    v19 := LongInt(Int64(v18) + (1));
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(Int64(v20)+5)];
    v22 := LongInt(Int64(v19) * (v21));
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := D.Words[D.Check(Int64(v23)+4)];
    v25 := LongInt(Int64(v22) * (v24));
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := D.Words[D.Check(Int64(v26)+8)];
    v28 := LongInt(Int64(v25) - (v27));
    D.Words[D.Check(Int64(v14)+1)] := v28;
    v29 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v29)+10)] := 0;
    v30 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v30)+9)] := 0;
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := LongInt(Int64(v31) + (1));
    D.Words[D.Check(D.Frame^+4)] := v32;
    v33 := D.Words[D.Check(D.Frame^+5)];
    v34 := Ord(v32 > v33);
    if v34=0 then begin D.Step(1107); goto B1107 end else begin D.Step(1174); goto B1174 end;
  B1174:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1175, B1190, B1202, B1205, B1207, B1209, B1210, B1212, B1214, B1216, B1218, B1220, B1222, B1224, B1226, B1227, B1232, B1237, B1238, B1245, B1249;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1175: goto B1175;
      1190: goto B1190;
      1202: goto B1202;
      1205: goto B1205;
      1207: goto B1207;
      1209: goto B1209;
      1210: goto B1210;
      1212: goto B1212;
      1214: goto B1214;
      1216: goto B1216;
      1218: goto B1218;
      1220: goto B1220;
      1222: goto B1222;
      1224: goto B1224;
      1226: goto B1226;
      1227: goto B1227;
      1232: goto B1232;
      1237: goto B1237;
      1238: goto B1238;
      1245: goto B1245;
      1249: goto B1249;
    else D.Trap('invalid continuation') end;
  B1175:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+18;
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 8;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Check(Int64(v3)+Int64(v5)*11);
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(1190); goto B1190 end;
  B1190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord((v4>=0) and (v4<=13));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1226); goto B1226 end else begin D.Step(1202); goto B1202 end;
  B1202:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1205:
    begin D.Step(1232); goto B1232 end;
  B1207:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1209;
    D.Enter(9,D.Frame^);
    Exit;
  B1209:
    D.ReturnFrame();
    Exit;
  B1210:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1212;
    D.Enter(6,D.Frame^);
    Exit;
  B1212:
    begin D.Step(1232); goto B1232 end;
  B1214:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1216;
    D.Enter(7,D.Frame^);
    Exit;
  B1216:
    begin D.Step(1232); goto B1232 end;
  B1218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1220;
    D.Enter(11,D.Frame^);
    Exit;
  B1220:
    begin D.Step(1232); goto B1232 end;
  B1222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1224;
    D.Enter(10,D.Frame^);
    Exit;
  B1224:
    begin D.Step(1232); goto B1232 end;
  B1226:
    v1 := D.Argument();
    begin D.Step(1227); goto B1227 end;
  B1227:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    D.ReturnFrame();
    Exit;
  B1232:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1238); goto B1238 end else begin D.Step(1237); goto B1237 end;
  B1237:
    D.ReturnFrame();
    Exit;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v4);
    PC := 1245;
    D.Enter(2,D.Frame^);
    Exit;
  B1245:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1190); goto B1190 end else begin D.Step(1249); goto B1249 end;
  B1249:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1250, B1253, B1275, B1281, B1285, B1307, B1313, B1317;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1250: goto B1250;
      1253: goto B1253;
      1275: goto B1275;
      1281: goto B1281;
      1285: goto B1285;
      1307: goto B1307;
      1313: goto B1313;
      1317: goto B1317;
    else D.Trap('invalid continuation') end;
  B1250:
    D.Reserve(1);
    PC := 1253;
    D.Enter(12,D.Frame^);
    Exit;
  B1253:
    v1 := D.Reserve(2);
    v2 := D.Pool()+32;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v3 := D.Pool()+33;
    v4 := D.Token(0,13);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(64);
    D.ResultWord(v4);
    PC := 1275;
    D.Invoke(D.Target(5),33);
    Exit;
  B1275:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(1285); goto B1285 end else begin D.Step(1281); goto B1281 end;
  B1281:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1285:
    v1 := D.Reserve(2);
    v2 := D.Pool()+34;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v3 := D.Pool()+35;
    v4 := D.Token(0,13);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(1);
    D.ResultWord(64);
    D.ResultWord(v4);
    PC := 1307;
    D.Invoke(D.Target(5),33);
    Exit;
  B1307:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(1317); goto B1317 end else begin D.Step(1313); goto B1313 end;
  B1313:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1317:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1318, B1326, B1329, B1332, B1337;
  var v1: LongInt;
  begin
    case PC of
      1318: goto B1318;
      1326: goto B1326;
      1329: goto B1329;
      1332: goto B1332;
      1337: goto B1337;
    else D.Trap('invalid continuation') end;
  B1318:
    D.Words[D.Global(3)] := 160;
    v1 := D.Check(Int64(160)+16);
    D.Words[D.Global(2)] := v1;
    PC := 1326;
    D.Enter(14,D.Frame^);
    Exit;
  B1326:
    PC := 1329;
    D.Invoke(D.Target(6),8);
    Exit;
  B1329:
    PC := 1332;
    D.Invoke(D.Target(3),1);
    Exit;
  B1332:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1337;
    D.Invoke(D.Target(3),9);
    Exit;
  B1337:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    60..101: Routine1;
    102..177: Routine2;
    178..422: Routine3;
    424..468: Routine4;
    470..495: Routine5;
    499..633: Routine6;
    640..771: Routine7;
    778..795: Routine8;
    796..987: Routine9;
    990..990: Routine10;
    1044..1044: Routine11;
    1101..1174: Routine12;
    1175..1249: Routine13;
    1250..1317: Routine14;
    1318..1337: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
