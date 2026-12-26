unit ExAot371_Layout;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/Layout.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init371(var Image: TCodeModule);
procedure Run371(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init371(var Image: TCodeModule);
  const DataBytes: array[0..287] of Byte = (
    76,97,121,111,117,116,0,0,121,1,0,0,218,1,0,0,218,1,0,0,218,1,0,0,125,1,0,0,133,1,0,0,
    144,1,0,0,152,1,0,0,163,1,0,0,171,1,0,0,182,1,0,0,190,1,0,0,209,1,0,0,201,1,0,0,
    110,6,0,0,190,5,0,0,190,5,0,0,190,5,0,0,127,5,0,0,132,5,0,0,140,5,0,0,145,5,0,0,
    153,5,0,0,158,5,0,0,166,5,0,0,171,5,0,0,184,5,0,0,179,5,0,0,81,5,0,0,4,5,0,0,
    4,5,0,0,4,5,0,0,197,4,0,0,202,4,0,0,210,4,0,0,215,4,0,0,223,4,0,0,228,4,0,0,
    236,4,0,0,241,4,0,0,254,4,0,0,249,4,0,0,67,114,101,97,116,105,110,103,32,102,114,111,110,116,46,46,
    46,0,0,0,76,97,121,111,117,116,105,110,103,46,46,46,0,0,0,0,67,111,109,101,32,98,97,99,107,46,46,46,
    0,0,0,0,68,8,0,0,149,7,0,0,52,0,0,0,136,0,0,0,175,0,0,0,44,1,0,0,16,2,0,0,
    98,3,0,0,104,3,0,0,216,3,0,0,139,4,0,0,151,6,0,0,117,6,0,0,5,0,0,0,32,0,0,0);

  begin with Image do begin
    Name := 'Layout'; Path := Name+'.pas';
    Pool := 57; Procs := 13; Code := Procs;
    Multi := 1; Extra := 32;
    Globals := 46; SetLength(Imports,13);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 376;
    Imports[1].Target := 389;
    Imports[2].Target := 45;
    Imports[3].Target := 390;
    Imports[4].Target := 370;
    Imports[5].Target := 373;
    Imports[6].Target := 384;
    Imports[7].Target := 383;
    Imports[8].Target := 382;
    Imports[9].Target := 0;
    Imports[10].Target := 375;
    Imports[11].Target := 380;
    Imports[12].Target := 387;
  end end;

procedure Run371(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B52, B58, B65, B75, B89, B94, B100, B107, B112, B114, B121, B127, B129, B134;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      52: goto B52;
      58: goto B58;
      65: goto B65;
      75: goto B75;
      89: goto B89;
      94: goto B94;
      100: goto B100;
      107: goto B107;
      112: goto B112;
      114: goto B114;
      121: goto B121;
      127: goto B127;
      129: goto B129;
      134: goto B134;
    else D.Trap('invalid continuation') end;
  B52:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(75); goto B75 end else begin D.Step(58); goto B58 end;
  B58:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(8160) shr (v1 and 31)));
    if v2=0 then begin D.Step(75); goto B75 end else begin D.Step(65); goto B65 end;
  B65:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (5));
    v3 := LongInt(Int64(10) - (v2));
    v4 := v3 and (7);
    v5 := LongInt(Int64(v4) + (5));
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(75); goto B75 end;
  B75:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(2176) shr (v4 and 31)));
    if v5=0 then begin D.Step(100); goto B100 end else begin D.Step(89); goto B89 end;
  B89:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 < 4);
    if v2=0 then begin D.Step(100); goto B100 end else begin D.Step(94); goto B94 end;
  B94:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Global(13)];
    v3 := LongInt(Int64(4) - (v2));
    Inc(D.Words[D.Check(v1)],v3);
    begin D.Step(100); goto B100 end;
  B100:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(24576) shr (v1 and 31)));
    if v2=0 then begin D.Step(121); goto B121 end else begin D.Step(107); goto B107 end;
  B107:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 112;
    D.Invoke(D.Target(9),7);
    Exit;
  B112:
    v1 := D.Argument();
    if v1=0 then begin D.Step(134); goto B134 end else begin D.Step(114); goto B114 end;
  B114:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],100);
    begin D.Step(134); goto B134 end;
  B121:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 127;
    D.Invoke(D.Target(9),6);
    Exit;
  B127:
    v1 := D.Argument();
    if v1=0 then begin D.Step(134); goto B134 end else begin D.Step(129); goto B129 end;
  B129:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],100);
    begin D.Step(134); goto B134 end;
  B134:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B136, B147, B151, B157, B159, B162, B171, B173, B174;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      136: goto B136;
      147: goto B147;
      151: goto B151;
      157: goto B157;
      159: goto B159;
      162: goto B162;
      171: goto B171;
      173: goto B173;
      174: goto B174;
    else D.Trap('invalid continuation') end;
  B136:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 147;
    D.Invoke(D.Target(9),1);
    Exit;
  B147:
    v1 := D.Argument();
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(13) shr (v1 and 31)));
    if v2=0 then begin D.ResultWord(0); begin D.Step(174); goto B174 end end else begin D.Step(151); goto B151 end;
  B151:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 157;
    D.Invoke(D.Target(9),6);
    Exit;
  B157:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(173); goto B173 end end else begin D.Step(159); goto B159 end;
  B159:
    v1 := D.Words[D.Global(4)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(173); goto B173 end end else begin D.Step(162); goto B162 end;
  B162:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(2) + (v1));
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 171;
    D.Invoke(D.Target(9),8);
    Exit;
  B171:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    D.ResultWord(v4);
    begin D.Step(173); goto B173 end;
  B173:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(174); goto B174 end;
  B174:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B175, B186, B191, B193, B196, B203, B205, B207, B208, B215, B226, B232, B251, B259, B262, B269, B270, B277, B278, B284, B288, B291, B296, B299;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      175: goto B175;
      186: goto B186;
      191: goto B191;
      193: goto B193;
      196: goto B196;
      203: goto B203;
      205: goto B205;
      207: goto B207;
      208: goto B208;
      215: goto B215;
      226: goto B226;
      232: goto B232;
      251: goto B251;
      259: goto B259;
      262: goto B262;
      269: goto B269;
      270: goto B270;
      277: goto B277;
      278: goto B278;
      284: goto B284;
      288: goto B288;
      291: goto B291;
      296: goto B296;
      299: goto B299;
    else D.Trap('invalid continuation') end;
  B175:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(24)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(208); goto B208 end else begin D.Step(186); goto B186 end;
  B186:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 191;
    D.Invoke(D.Target(9),7);
    Exit;
  B191:
    v1 := D.Argument();
    if v1=0 then begin D.Step(208); goto B208 end else begin D.Step(193); goto B193 end;
  B193:
    v1 := D.Words[D.Global(4)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(205); goto B205 end end else begin D.Step(196); goto B196 end;
  B196:
    D.ResultWord(1);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 203;
    D.Invoke(D.Target(9),8);
    Exit;
  B203:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    D.ResultWord(v4);
    begin D.Step(205); goto B205 end;
  B205:
    v1 := D.Argument();
    if v1=0 then begin D.Step(208); goto B208 end else begin D.Step(207); goto B207 end;
  B207:
    D.ReturnFrame();
    Exit;
  B208:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 215;
    D.Enter(2,D.Frame^);
    Exit;
  B215:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(26)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 226;
    D.Invoke(D.Target(8),3);
    Exit;
  B226:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(278); goto B278 end else begin D.Step(232); goto B232 end;
  B232:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(26)];
    v8 := D.Words[D.Global(14)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(v8);
    PC := 251;
    D.Invoke(D.Target(8),1);
    Exit;
  B251:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 259;
    D.Invoke(D.Target(9),1);
    Exit;
  B259:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(270); goto B270 end else begin D.Step(262); goto B262 end;
  B262:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 269;
    D.Invoke(D.Target(9),2);
    Exit;
  B269:
    D.ReturnFrame();
    Exit;
  B270:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 277;
    D.Invoke(D.Target(9),2);
    Exit;
  B277:
    D.ReturnFrame();
    Exit;
  B278:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(299); goto B299 end else begin D.Step(284); goto B284 end;
  B284:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(291); goto B291 end else begin D.Step(288); goto B288 end;
  B288:
    D.Trap('TRAP 72');
    Exit;
  B291:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 296;
    D.Invoke(D.Target(8),6);
    Exit;
  B296:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(299); goto B299 end;
  B299:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B300, B313, B316, B319, B322, B362, B366, B374, B377, B381, B389, B400, B408, B419, B427, B438, B446, B457, B465, B473, B474, B477, B486, B492, B503, B509, B512, B515, B526;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      300: goto B300;
      313: goto B313;
      316: goto B316;
      319: goto B319;
      322: goto B322;
      362: goto B362;
      366: goto B366;
      374: goto B374;
      377: goto B377;
      381: goto B381;
      389: goto B389;
      400: goto B400;
      408: goto B408;
      419: goto B419;
      427: goto B427;
      438: goto B438;
      446: goto B446;
      457: goto B457;
      465: goto B465;
      473: goto B473;
      474: goto B474;
      477: goto B477;
      486: goto B486;
      492: goto B492;
      503: goto B503;
      509: goto B509;
      512: goto B512;
      515: goto B515;
      526: goto B526;
    else D.Trap('invalid continuation') end;
  B300:
    D.Reserve(3);
    v1 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=0 then begin D.ResultWord(0); begin D.Step(316); goto B316 end end else begin D.Step(313); goto B313 end;
  B313:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    begin D.Step(316); goto B316 end;
  B316:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(322); goto B322 end else begin D.Step(319); goto B319 end;
  B319:
    D.Trap('TRAP 72');
    Exit;
  B322:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Global(15)] := v2;
    v3 := D.Words[D.Global(18)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Global(22)] := v4;
    v5 := D.Words[D.Global(18)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Global(23)] := v6;
    v7 := D.Words[D.Global(18)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Words[D.Global(24)] := v8;
    v9 := D.Words[D.Global(18)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Global(25)] := v10;
    v11 := D.Words[D.Global(19)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    D.Words[D.Global(26)] := v12;
    v13 := D.Words[D.Global(22)];
    v14 := D.Words[D.Global(23)];
    v15 := D.Words[D.Global(24)];
    v16 := D.Words[D.Global(25)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 362;
    D.Invoke(D.Target(9),2);
    Exit;
  B362:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(366); goto B366 end;
  B366:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=13));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(473); goto B473 end else begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B377:
    v1 := D.Global(16);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B381:
    v1 := D.Global(22);
    Dec(D.Words[D.Check(v1)],1);
    D.Words[D.Global(25)] := 9;
    begin D.Step(477); goto B477 end;
  B389:
    v1 := D.Global(22);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(23);
    Dec(D.Words[D.Check(v2)],1);
    D.Words[D.Global(25)] := 10;
    begin D.Step(477); goto B477 end;
  B400:
    v1 := D.Global(23);
    Dec(D.Words[D.Check(v1)],1);
    D.Words[D.Global(25)] := 11;
    begin D.Step(477); goto B477 end;
  B408:
    v1 := D.Global(22);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(23);
    Dec(D.Words[D.Check(v2)],1);
    D.Words[D.Global(25)] := 12;
    begin D.Step(477); goto B477 end;
  B419:
    v1 := D.Global(22);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Global(25)] := 5;
    begin D.Step(477); goto B477 end;
  B427:
    v1 := D.Global(22);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(23);
    Inc(D.Words[D.Check(v2)],1);
    D.Words[D.Global(25)] := 6;
    begin D.Step(477); goto B477 end;
  B438:
    v1 := D.Global(23);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Global(25)] := 7;
    begin D.Step(477); goto B477 end;
  B446:
    v1 := D.Global(22);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(23);
    Inc(D.Words[D.Check(v2)],1);
    D.Words[D.Global(25)] := 8;
    begin D.Step(477); goto B477 end;
  B457:
    v1 := D.Global(24);
    Dec(D.Words[D.Check(v1)],1);
    D.Words[D.Global(25)] := 13;
    begin D.Step(477); goto B477 end;
  B465:
    v1 := D.Global(24);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Global(25)] := 14;
    begin D.Step(477); goto B477 end;
  B473:
    v1 := D.Argument();
    begin D.Step(474); goto B474 end;
  B474:
    D.Trap('TRAP 69');
    Exit;
  B477:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 486;
    D.Invoke(D.Target(9),1);
    Exit;
  B486:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(515); goto B515 end else begin D.Step(492); goto B492 end;
  B492:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Global(24)];
    v4 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 503;
    D.Invoke(D.Target(8),3);
    Exit;
  B503:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(512); goto B512 end else begin D.Step(509); goto B509 end;
  B509:
    D.Trap('TRAP 72');
    Exit;
  B512:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(515); goto B515 end;
  B515:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Global(24)];
    v4 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 526;
    D.Invoke(D.Target(9),2);
    Exit;
  B526:
    begin D.Step(366); goto B366 end;
  end;
  procedure Routine6;
  label B528, B556, B559, B564, B569, B577, B579, B580, B581, B586, B587, B619, B623, B634, B640, B643, B647, B658, B662, B664, B676, B686, B692, B698, B701, B704, B715, B736, B745, B747, B757, B766, B768, B778, B787, B789, B799, B808, B810, B820, B826, B832, B834, B841, B847, B853, B856, B863;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      528: goto B528;
      556: goto B556;
      559: goto B559;
      564: goto B564;
      569: goto B569;
      577: goto B577;
      579: goto B579;
      580: goto B580;
      581: goto B581;
      586: goto B586;
      587: goto B587;
      619: goto B619;
      623: goto B623;
      634: goto B634;
      640: goto B640;
      643: goto B643;
      647: goto B647;
      658: goto B658;
      662: goto B662;
      664: goto B664;
      676: goto B676;
      686: goto B686;
      692: goto B692;
      698: goto B698;
      701: goto B701;
      704: goto B704;
      715: goto B715;
      736: goto B736;
      745: goto B745;
      747: goto B747;
      757: goto B757;
      766: goto B766;
      768: goto B768;
      778: goto B778;
      787: goto B787;
      789: goto B789;
      799: goto B799;
      808: goto B808;
      810: goto B810;
      820: goto B820;
      826: goto B826;
      832: goto B832;
      834: goto B834;
      841: goto B841;
      847: goto B847;
      853: goto B853;
      856: goto B856;
      863: goto B863;
    else D.Trap('invalid continuation') end;
  B528:
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Global(17)] := 0;
    D.Words[D.Global(21)] := 100000000;
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.ExternalWord(D.Target(9),3);
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(556); goto B556 end;
  B556:
    PC := 559;
    D.Invoke(D.Target(8),5);
    Exit;
  B559:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(17)];
    if v2=0 then begin D.Step(581); goto B581 end else begin D.Step(564); goto B564 end;
  B564:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(577); goto B577 end end else begin D.Step(569); goto B569 end;
  B569:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(21)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := Ord(v1 < v5);
    D.ResultWord(v6);
    begin D.Step(577); goto B577 end;
  B577:
    v1 := D.Argument();
    if v1=0 then begin D.Step(581); goto B581 end else begin D.Step(579); goto B579 end;
  B579:
    PC := 580;
    D.Enter(5,D.Frame^);
    Exit;
  B580:
    D.ReturnFrame();
    Exit;
  B581:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(587); goto B587 end else begin D.Step(586); goto B586 end;
  B586:
    D.ReturnFrame();
    Exit;
  B587:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(22)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Global(23)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Global(24)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.Global(13)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.Words[D.Global(26)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    D.Words[D.Global(25)] := v12;
    v13 := D.Words[D.Global(22)];
    v14 := D.Words[D.Global(23)];
    v15 := D.Words[D.Global(24)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 619;
    D.Invoke(D.Target(9),1);
    Exit;
  B619:
    v1 := D.Argument();
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(692); goto B692 end else begin D.Step(623); goto B623 end;
  B623:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Global(24)];
    v4 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 634;
    D.Invoke(D.Target(8),4);
    Exit;
  B634:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(643); goto B643 end else begin D.Step(640); goto B640 end;
  B640:
    D.Trap('TRAP 72');
    Exit;
  B643:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(676); goto B676 end else begin D.Step(647); goto B647 end;
  B647:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Global(17)];
    v7 := Ord(v6=0);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(662); goto B662 end end else begin D.Step(658); goto B658 end;
  B658:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(20)];
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(662); goto B662 end;
  B662:
    v1 := D.Argument();
    if v1=0 then begin D.Step(676); goto B676 end else begin D.Step(664); goto B664 end;
  B664:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(18)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Global(19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(20)] := v3;
    D.Words[D.Global(17)] := 1;
    begin D.Step(676); goto B676 end;
  B676:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    v2 := D.Words[D.Global(21)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(715); goto B715 end else begin D.Step(686); goto B686 end;
  B686:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Global(21)] := v2;
    begin D.Step(715); goto B715 end;
  B692:
    v1 := D.Words[D.Global(25)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(701); goto B701 end else begin D.Step(698); goto B698 end;
  B698:
    D.Trap('TRAP 72');
    Exit;
  B701:
    PC := 704;
    D.Invoke(D.Target(8),7);
    Exit;
  B704:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Global(24)];
    v4 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 715;
    D.Invoke(D.Target(9),2);
    Exit;
  B715:
    v1 := D.Words[D.Global(22)];
    v2 := Ord(v1 > 0);
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 < v4);
    v6 := v2 and (v5);
    v7 := D.Words[D.Global(23)];
    v8 := Ord(v7 > 0);
    v9 := v6 and (v8);
    v10 := D.Words[D.Global(23)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := Ord(v10 < v11);
    v13 := v9 and (v12);
    if v13=0 then begin D.Step(556); goto B556 end else begin D.Step(736); goto B736 end;
  B736:
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Global(23)];
    v4 := D.Words[D.Global(24)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 745;
    D.Enter(3,D.Frame^);
    Exit;
  B745:
    v1 := D.Argument();
    if v1=0 then begin D.Step(757); goto B757 end else begin D.Step(747); goto B747 end;
  B747:
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Global(23)];
    v4 := D.Words[D.Global(24)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(9);
    PC := 757;
    D.Enter(4,D.Frame^);
    Exit;
  B757:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 766;
    D.Enter(3,D.Frame^);
    Exit;
  B766:
    v1 := D.Argument();
    if v1=0 then begin D.Step(778); goto B778 end else begin D.Step(768); goto B768 end;
  B768:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(11);
    PC := 778;
    D.Enter(4,D.Frame^);
    Exit;
  B778:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 787;
    D.Enter(3,D.Frame^);
    Exit;
  B787:
    v1 := D.Argument();
    if v1=0 then begin D.Step(799); goto B799 end else begin D.Step(789); goto B789 end;
  B789:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(7);
    PC := 799;
    D.Enter(4,D.Frame^);
    Exit;
  B799:
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(23)];
    v4 := D.Words[D.Global(24)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 808;
    D.Enter(3,D.Frame^);
    Exit;
  B808:
    v1 := D.Argument();
    if v1=0 then begin D.Step(820); goto B820 end else begin D.Step(810); goto B810 end;
  B810:
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(23)];
    v4 := D.Words[D.Global(24)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(5);
    PC := 820;
    D.Enter(4,D.Frame^);
    Exit;
  B820:
    v1 := D.Words[D.Global(24)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(841); goto B841 end else begin D.Step(826); goto B826 end;
  B826:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 832;
    D.Enter(3,D.Frame^);
    Exit;
  B832:
    v1 := D.Argument();
    if v1=0 then begin D.Step(841); goto B841 end else begin D.Step(834); goto B834 end;
  B834:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(13);
    PC := 841;
    D.Enter(4,D.Frame^);
    Exit;
  B841:
    v1 := D.Words[D.Global(24)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(556); goto B556 end else begin D.Step(847); goto B847 end;
  B847:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 853;
    D.Enter(3,D.Frame^);
    Exit;
  B853:
    v1 := D.Argument();
    if v1=0 then begin D.Step(556); goto B556 end else begin D.Step(856); goto B856 end;
  B856:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(14);
    PC := 863;
    D.Enter(4,D.Frame^);
    Exit;
  B863:
    begin D.Step(556); goto B556 end;
  end;
  procedure Routine7;
  label B866;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      866: goto B866;
    else D.Trap('invalid continuation') end;
  B866:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B872, B879, B888, B908, B924, B926, B928, B946, B950, B954, B960, B971;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      872: goto B872;
      879: goto B879;
      888: goto B888;
      908: goto B908;
      924: goto B924;
      926: goto B926;
      928: goto B928;
      946: goto B946;
      950: goto B950;
      954: goto B954;
      960: goto B960;
      971: goto B971;
    else D.Trap('invalid continuation') end;
  B872:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(12),9);
    if v1<>0 then begin D.ResultWord(1); begin D.Step(924); goto B924 end end else begin D.Step(879); goto B879 end;
  B879:
    v1 := D.ExternalWord(D.Target(12),8);
    v2 := D.Words[D.Global(28)];
    v3 := v1 and (v2);
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(924); goto B924 end end else begin D.Step(888); goto B888 end;
  B888:
    v1 := D.ExternalWord(D.Target(12),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(12),4);
    v3 := D.ExternalWord(D.Target(12),3);
    v4 := D.ExternalWord(D.Target(12),5);
    v5 := D.Words[D.Global(29)];
    v6 := D.Words[D.Global(30)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 908;
    D.Invoke(D.Target(7),13);
    Exit;
  B908:
    D.Release(1);
    v1 := D.Words[D.Global(27)];
    v2 := D.ExternalWord(D.Target(12),6);
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(27)];
    v5 := D.ExternalWord(D.Target(12),6);
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v3) * (v6));
    v8 := D.Argument();
    v9 := Ord(v8 > v7);
    D.ResultWord(v9);
    begin D.Step(924); goto B924 end;
  B924:
    v1 := D.Argument();
    if v1=0 then begin D.Step(928); goto B928 end else begin D.Step(926); goto B926 end;
  B926:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B928:
    v1 := D.ExternalWord(D.Target(12),12);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(12),11);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.ExternalWord(D.Target(12),12);
    v5 := D.Token(0,7);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 946;
    D.Invoke(D.Target(9),12);
    Exit;
  B946:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 950;
    D.Invoke(D.Target(12),5);
    Exit;
  B950:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 954;
    D.Invoke(D.Target(7),2);
    Exit;
  B954:
    v1 := D.Global(31);
    Inc(D.Words[D.Check(v1)],1);
    PC := 960;
    D.Invoke(D.Target(9),13);
    Exit;
  B960:
    v1 := D.ExternalWord(D.Target(12),12);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(12),12);
    v3 := D.Words[D.Global(14)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 971;
    D.Invoke(D.Target(7),12);
    Exit;
  B971:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Global(2);
    v5 := D.ExternalWord(D.Target(12),12);
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) - (v7));
    Inc(D.Words[D.Check(v4)],v8);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B984, B998, B1056, B1113, B1162;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      984: goto B984;
      998: goto B998;
      1056: goto B1056;
      1113: goto B1113;
      1162: goto B1162;
    else D.Trap('invalid continuation') end;
  B984:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(8)];
    v5 := LongInt(Int64(v4) + (8));
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(1056); goto B1056 end else begin D.Step(998); goto B998 end;
  B998:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) * (24));
    v3 := D.ExternalWord(D.Target(6),2);
    v4 := D.Words[D.Global(6)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v2) + (v7));
    D.Words[D.ExternalAddress(D.Target(7),2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) * (24));
    v11 := D.ExternalWord(D.Target(6),2);
    v12 := D.Words[D.Global(6)];
    if (v12<0) or (v12>31) then D.Trap('range');
    v13 := LongInt(Cardinal(v12) shl (3 and 31));
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := LongInt(Int64(v10) + (v15));
    D.Words[D.ExternalAddress(D.Target(7),3)] := v16;
    D.Words[D.Check(D.Frame^+8)] := 3;
    v17 := D.ExternalWord(D.Target(6),2);
    v18 := D.Words[D.Global(6)];
    if (v18<0) or (v18>31) then D.Trap('range');
    v19 := LongInt(Cardinal(v18) shl (3 and 31));
    v20 := LongInt(Int64(v17) + (v19));
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(Int64(v21) + (8));
    v23 := LongInt(Int64(v22) + (2));
    D.Words[D.Check(D.Frame^+7)] := v23;
    begin D.Step(1113); goto B1113 end;
  B1056:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) * (24));
    v3 := D.ExternalWord(D.Target(6),2);
    v4 := D.Words[D.Global(6)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v2) + (v7));
    D.Words[D.ExternalAddress(D.Target(7),2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) * (24));
    v11 := D.ExternalWord(D.Target(6),2);
    v12 := D.Words[D.Global(6)];
    if (v12<0) or (v12>31) then D.Trap('range');
    v13 := LongInt(Cardinal(v12) shl (3 and 31));
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+4)];
    v16 := LongInt(Int64(v10) + (v15));
    D.Words[D.ExternalAddress(D.Target(7),3)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    if Cardinal(v17)>31 then D.Trap('set element');
    v18 := LongInt(Cardinal(1) shl v17);
    D.Words[D.Check(D.Frame^+8)] := v18;
    v19 := D.ExternalWord(D.Target(6),2);
    v20 := D.Words[D.Global(6)];
    if (v20<0) or (v20>31) then D.Trap('range');
    v21 := LongInt(Cardinal(v20) shl (3 and 31));
    v22 := LongInt(Int64(v19) + (v21));
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := LongInt(Int64(v23) + (8));
    v25 := LongInt(Int64(v24) + (2));
    D.Words[D.Check(D.Frame^+7)] := v25;
    begin D.Step(1113); goto B1113 end;
  B1113:
    v1 := D.ExternalWord(D.Target(7),2);
    D.Words[D.Global(29)] := v1;
    v2 := D.ExternalWord(D.Target(7),3);
    D.Words[D.Global(30)] := v2;
    v3 := D.ExternalWord(D.Target(7),2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.ExternalAddress(D.Target(7),4)] := v5;
    v6 := D.ExternalWord(D.Target(7),3);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.ExternalAddress(D.Target(7),5)] := v8;
    v9 := D.ExternalAddress(D.Target(7),2);
    v10 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v9)],v10);
    v11 := D.ExternalAddress(D.Target(7),3);
    v12 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v11)],v12);
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(28)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(27)] := v14;
    v15 := D.Words[D.Global(14)];
    v16 := D.Token(0,8);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 1162;
    D.Invoke(D.Target(7),11);
    Exit;
  B1162:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1163, B1192, B1208, B1216, B1219, B1221, B1226, B1234, B1239, B1247, B1252, B1260, B1265, B1273, B1278, B1283, B1284, B1287, B1296, B1302, B1312, B1316, B1323, B1330, B1332, B1339, B1348, B1350, B1357, B1361, B1367, B1369, B1393, B1394, B1402, B1405, B1407, B1412, B1420, B1425, B1433, B1438, B1446, B1451, B1459, B1464, B1469, B1470, B1473, B1482, B1488, B1498, B1502, B1507, B1549, B1585, B1589, B1591, B1627, B1630, B1642, B1646;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1163: goto B1163;
      1192: goto B1192;
      1208: goto B1208;
      1216: goto B1216;
      1219: goto B1219;
      1221: goto B1221;
      1226: goto B1226;
      1234: goto B1234;
      1239: goto B1239;
      1247: goto B1247;
      1252: goto B1252;
      1260: goto B1260;
      1265: goto B1265;
      1273: goto B1273;
      1278: goto B1278;
      1283: goto B1283;
      1284: goto B1284;
      1287: goto B1287;
      1296: goto B1296;
      1302: goto B1302;
      1312: goto B1312;
      1316: goto B1316;
      1323: goto B1323;
      1330: goto B1330;
      1332: goto B1332;
      1339: goto B1339;
      1348: goto B1348;
      1350: goto B1350;
      1357: goto B1357;
      1361: goto B1361;
      1367: goto B1367;
      1369: goto B1369;
      1393: goto B1393;
      1394: goto B1394;
      1402: goto B1402;
      1405: goto B1405;
      1407: goto B1407;
      1412: goto B1412;
      1420: goto B1420;
      1425: goto B1425;
      1433: goto B1433;
      1438: goto B1438;
      1446: goto B1446;
      1451: goto B1451;
      1459: goto B1459;
      1464: goto B1464;
      1469: goto B1469;
      1470: goto B1470;
      1473: goto B1473;
      1482: goto B1482;
      1488: goto B1488;
      1498: goto B1498;
      1502: goto B1502;
      1507: goto B1507;
      1549: goto B1549;
      1585: goto B1585;
      1589: goto B1589;
      1591: goto B1591;
      1627: goto B1627;
      1630: goto B1630;
      1642: goto B1642;
      1646: goto B1646;
    else D.Trap('invalid continuation') end;
  B1163:
    D.Reserve(9);
    v1 := D.Pool()+16;
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Pool()+30;
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Global(8)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Check(v4);
    D.Words[v5] := D.Words[v5] or (1 shl 1);
    D.Words[D.Global(31)] := 0;
    v6 := D.Words[D.Global(22)];
    v7 := D.Words[D.Global(23)];
    v8 := D.Words[D.Global(24)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1192;
    D.Invoke(D.Target(9),1);
    Exit;
  B1192:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(22)];
    v3 := LongInt(Int64(v2) * (24));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(23)];
    v5 := LongInt(Int64(v4) * (24));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Global(24)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    begin D.Step(1208); goto B1208 end;
  B1208:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=13));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1283); goto B1283 end else begin D.Step(1216); goto B1216 end;
  B1216:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1219:
    begin D.Step(1361); goto B1361 end;
  B1221:
    v1 := D.Global(22);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1287); goto B1287 end;
  B1226:
    v1 := D.Global(22);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(23);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1287); goto B1287 end;
  B1234:
    v1 := D.Global(23);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1287); goto B1287 end;
  B1239:
    v1 := D.Global(22);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(23);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1287); goto B1287 end;
  B1247:
    v1 := D.Global(22);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1287); goto B1287 end;
  B1252:
    v1 := D.Global(22);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(23);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1287); goto B1287 end;
  B1260:
    v1 := D.Global(23);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1287); goto B1287 end;
  B1265:
    v1 := D.Global(22);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(23);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1287); goto B1287 end;
  B1273:
    v1 := D.Global(24);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1287); goto B1287 end;
  B1278:
    v1 := D.Global(24);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1287); goto B1287 end;
  B1283:
    v1 := D.Argument();
    begin D.Step(1284); goto B1284 end;
  B1284:
    D.Trap('TRAP 69');
    Exit;
  B1287:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1296;
    D.Invoke(D.Target(9),1);
    Exit;
  B1296:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(1316); goto B1316 end else begin D.Step(1302); goto B1302 end;
  B1302:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Global(24)];
    v4 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1312;
    D.Invoke(D.Target(8),3);
    Exit;
  B1312:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1316); goto B1316 end;
  B1316:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(24576) shr (v1 and 31)));
    if v2=0 then begin D.Step(1339); goto B1339 end else begin D.Step(1323); goto B1323 end;
  B1323:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1330;
    D.Invoke(D.Target(9),7);
    Exit;
  B1330:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1339); goto B1339 end else begin D.Step(1332); goto B1332 end;
  B1332:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1339;
    D.Enter(9,D.Frame^);
    Exit;
  B1339:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1348;
    D.Invoke(D.Target(9),6);
    Exit;
  B1348:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1357); goto B1357 end else begin D.Step(1350); goto B1350 end;
  B1350:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1357;
    D.Enter(9,D.Frame^);
    Exit;
  B1357:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1208); goto B1208 end;
  B1361:
    v1 := D.Words[D.Global(31)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1369); goto B1369 end else begin D.Step(1367); goto B1367 end;
  B1367:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1369:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := KronosDivide(v1,24,kdDiv);
    D.Words[D.Global(22)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := KronosDivide(v3,24,kdDiv);
    D.Words[D.Global(23)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(24)] := v5;
    v6 := D.Words[D.Global(22)];
    v7 := D.Words[D.Global(23)];
    v8 := D.Words[D.Global(24)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1393;
    D.Invoke(D.Target(9),1);
    Exit;
  B1393:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1394); goto B1394 end;
  B1394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=13));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1469); goto B1469 end else begin D.Step(1402); goto B1402 end;
  B1402:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1405:
    begin D.Step(1646); goto B1646 end;
  B1407:
    v1 := D.Global(22);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1473); goto B1473 end;
  B1412:
    v1 := D.Global(22);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(23);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1473); goto B1473 end;
  B1420:
    v1 := D.Global(23);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1473); goto B1473 end;
  B1425:
    v1 := D.Global(22);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(23);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1473); goto B1473 end;
  B1433:
    v1 := D.Global(22);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1473); goto B1473 end;
  B1438:
    v1 := D.Global(22);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(23);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1473); goto B1473 end;
  B1446:
    v1 := D.Global(23);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1473); goto B1473 end;
  B1451:
    v1 := D.Global(22);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(23);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1473); goto B1473 end;
  B1459:
    v1 := D.Global(24);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1473); goto B1473 end;
  B1464:
    v1 := D.Global(24);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1473); goto B1473 end;
  B1469:
    v1 := D.Argument();
    begin D.Step(1470); goto B1470 end;
  B1470:
    D.Trap('TRAP 69');
    Exit;
  B1473:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1482;
    D.Invoke(D.Target(9),1);
    Exit;
  B1482:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(1502); goto B1502 end else begin D.Step(1488); goto B1488 end;
  B1488:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Global(24)];
    v4 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1498;
    D.Invoke(D.Target(8),3);
    Exit;
  B1498:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1502); goto B1502 end;
  B1502:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1642); goto B1642 end else begin D.Step(1507); goto B1507 end;
  B1507:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(7),2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.ExternalAddress(D.Target(7),3)] := v2;
    v3 := D.Words[D.Global(22)];
    v4 := LongInt(Int64(v3) * (24));
    D.Words[D.ExternalAddress(D.Target(7),4)] := v4;
    v5 := D.Words[D.Global(23)];
    v6 := LongInt(Int64(v5) * (24));
    D.Words[D.ExternalAddress(D.Target(7),5)] := v6;
    v7 := D.ExternalWord(D.Target(6),2);
    v8 := D.Words[D.Global(6)];
    if (v8<0) or (v8>31) then D.Trap('range');
    v9 := LongInt(Cardinal(v8) shl (3 and 31));
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := Ord((Cardinal(v11)<32) and Odd(Cardinal(24576) shr (v11 and 31)));
    if v12=0 then begin D.Step(1591); goto B1591 end else begin D.Step(1549); goto B1549 end;
  B1549:
    v1 := D.ExternalAddress(D.Target(7),2);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.ExternalAddress(D.Target(7),4);
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    Inc(D.Words[D.Check(v4)],v6);
    v7 := D.ExternalAddress(D.Target(7),3);
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    Inc(D.Words[D.Check(v7)],v9);
    v10 := D.ExternalAddress(D.Target(7),5);
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    Inc(D.Words[D.Check(v10)],v12);
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    D.Store(v14);
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := D.Words[D.Global(14)];
    v18 := D.Words[D.Global(8)];
    D.ResultWord(v16);
    D.ResultWord(0);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(1);
    PC := 1585;
    D.Invoke(D.Target(7),8);
    Exit;
  B1585:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(1630); goto B1630 end else begin D.Step(1589); goto B1589 end;
  B1589:
    begin D.Step(1630); goto B1630 end;
  B1591:
    v1 := D.ExternalAddress(D.Target(7),2);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.ExternalAddress(D.Target(7),4);
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    Inc(D.Words[D.Check(v4)],v6);
    v7 := D.ExternalAddress(D.Target(7),3);
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    Inc(D.Words[D.Check(v7)],v9);
    v10 := D.ExternalAddress(D.Target(7),5);
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    Inc(D.Words[D.Check(v10)],v12);
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Store(v14);
    v15 := D.Words[D.Global(24)];
    v16 := D.Words[D.Global(14)];
    v17 := D.Words[D.Global(8)];
    D.ResultWord(v15);
    D.ResultWord(0);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(1);
    PC := 1627;
    D.Invoke(D.Target(7),6);
    Exit;
  B1627:
    D.Release(1);
    v1 := D.Argument();
    begin D.Step(1630); goto B1630 end;
  B1630:
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Int64(v1) * (24));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(23)];
    v4 := LongInt(Int64(v3) * (24));
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1642); goto B1642 end;
  B1642:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1394); goto B1394 end;
  B1646:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1653, B1667, B1673, B1674, B1680;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1653: goto B1653;
      1667: goto B1667;
      1673: goto B1673;
      1674: goto B1674;
      1680: goto B1680;
    else D.Trap('invalid continuation') end;
  B1653:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(15)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1667;
    D.Invoke(D.Target(8),4);
    Exit;
  B1667:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1674); goto B1674 end else begin D.Step(1673); goto B1673 end;
  B1673:
    D.ReturnFrame();
    Exit;
  B1674:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1680;
    D.Invoke(D.Target(8),8);
    Exit;
  B1680:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Global(15)] := v2;
    v3 := D.Global(16);
    Dec(D.Words[D.Check(v3)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1687, B1717, B1720, B1742, B1751, B1761, B1765, B1773, B1781, B1785, B1791, B1801, B1805, B1813, B1821, B1825, B1831, B1839, B1843, B1849, B1859, B1863, B1871, B1879, B1883, B1889, B1899, B1903, B1911, B1919, B1923, B1930, B1934, B1940;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1687: goto B1687;
      1717: goto B1717;
      1720: goto B1720;
      1742: goto B1742;
      1751: goto B1751;
      1761: goto B1761;
      1765: goto B1765;
      1773: goto B1773;
      1781: goto B1781;
      1785: goto B1785;
      1791: goto B1791;
      1801: goto B1801;
      1805: goto B1805;
      1813: goto B1813;
      1821: goto B1821;
      1825: goto B1825;
      1831: goto B1831;
      1839: goto B1839;
      1843: goto B1843;
      1849: goto B1849;
      1859: goto B1859;
      1863: goto B1863;
      1871: goto B1871;
      1879: goto B1879;
      1883: goto B1883;
      1889: goto B1889;
      1899: goto B1899;
      1903: goto B1903;
      1911: goto B1911;
      1919: goto B1919;
      1923: goto B1923;
      1930: goto B1930;
      1934: goto B1934;
      1940: goto B1940;
    else D.Trap('invalid continuation') end;
  B1687:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 > 0);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.ExternalWord(D.Target(9),2);
    v8 := LongInt(Int64(v7) - (1));
    v9 := Ord(v6 < v8);
    v10 := v5 and (v9);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := Ord(v11 > 0);
    v13 := v10 and (v12);
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.ExternalWord(D.Target(9),3);
    v16 := LongInt(Int64(v15) - (1));
    v17 := Ord(v14 < v16);
    v18 := v13 and (v17);
    if v18=0 then begin D.Step(1940); goto B1940 end else begin D.Step(1717); goto B1717 end;
  B1717:
    PC := 1720;
    D.Invoke(D.Target(8),2);
    Exit;
  B1720:
    v1 := D.Argument();
    D.Words[D.Global(15)] := v1;
    v2 := D.Global(16);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Reserve(3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Global(14)];
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(v8);
    PC := 1742;
    D.Invoke(D.Target(8),1);
    Exit;
  B1742:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1751;
    D.Invoke(D.Target(9),2);
    Exit;
  B1751:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1761;
    D.Invoke(D.Target(9),1);
    Exit;
  B1761:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1773); goto B1773 end else begin D.Step(1765); goto B1765 end;
  B1765:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1773;
    D.Enter(12,D.Frame^);
    Exit;
  B1773:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1781;
    D.Invoke(D.Target(9),1);
    Exit;
  B1781:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1791); goto B1791 end else begin D.Step(1785); goto B1785 end;
  B1785:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1791;
    D.Enter(12,D.Frame^);
    Exit;
  B1791:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1801;
    D.Invoke(D.Target(9),1);
    Exit;
  B1801:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1813); goto B1813 end else begin D.Step(1805); goto B1805 end;
  B1805:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1813;
    D.Enter(12,D.Frame^);
    Exit;
  B1813:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1821;
    D.Invoke(D.Target(9),1);
    Exit;
  B1821:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1831); goto B1831 end else begin D.Step(1825); goto B1825 end;
  B1825:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1831;
    D.Enter(12,D.Frame^);
    Exit;
  B1831:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1839;
    D.Invoke(D.Target(9),1);
    Exit;
  B1839:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1849); goto B1849 end else begin D.Step(1843); goto B1843 end;
  B1843:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1849;
    D.Enter(12,D.Frame^);
    Exit;
  B1849:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1859;
    D.Invoke(D.Target(9),1);
    Exit;
  B1859:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1871); goto B1871 end else begin D.Step(1863); goto B1863 end;
  B1863:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1871;
    D.Enter(12,D.Frame^);
    Exit;
  B1871:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1879;
    D.Invoke(D.Target(9),1);
    Exit;
  B1879:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1889); goto B1889 end else begin D.Step(1883); goto B1883 end;
  B1883:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1889;
    D.Enter(12,D.Frame^);
    Exit;
  B1889:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1899;
    D.Invoke(D.Target(9),1);
    Exit;
  B1899:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1911); goto B1911 end else begin D.Step(1903); goto B1903 end;
  B1903:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1911;
    D.Enter(12,D.Frame^);
    Exit;
  B1911:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(1) - (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1919;
    D.Invoke(D.Target(9),1);
    Exit;
  B1919:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1940); goto B1940 end else begin D.Step(1923); goto B1923 end;
  B1923:
    D.ResultWord(0);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1930;
    D.Invoke(D.Target(9),8);
    Exit;
  B1930:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(1940); goto B1940 end else begin D.Step(1934); goto B1934 end;
  B1934:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(1) - (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1940;
    D.Enter(12,D.Frame^);
    Exit;
  B1940:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1941, B1954, B1963, B1964, B1988, B2000, B2008, B2024, B2030, B2034, B2039, B2043, B2045, B2048, B2050, B2051, B2055, B2061, B2074, B2077, B2083, B2090, B2102, B2105, B2109, B2115;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1941: goto B1941;
      1954: goto B1954;
      1963: goto B1963;
      1964: goto B1964;
      1988: goto B1988;
      2000: goto B2000;
      2008: goto B2008;
      2024: goto B2024;
      2030: goto B2030;
      2034: goto B2034;
      2039: goto B2039;
      2043: goto B2043;
      2045: goto B2045;
      2048: goto B2048;
      2050: goto B2050;
      2051: goto B2051;
      2055: goto B2055;
      2061: goto B2061;
      2074: goto B2074;
      2077: goto B2077;
      2083: goto B2083;
      2090: goto B2090;
      2102: goto B2102;
      2105: goto B2105;
      2109: goto B2109;
      2115: goto B2115;
    else D.Trap('invalid continuation') end;
  B1941:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.ResultWord(45);
    D.ResultWord(112);
    PC := 1954;
    D.Invoke(D.Target(11),3);
    Exit;
  B1954:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(1964); goto B1964 end else begin D.Step(1963); goto B1963 end;
  B1963:
    D.ReturnFrame();
    Exit;
  B1964:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Global(7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(6)] := v6;
    v7 := D.Words[D.Global(14)];
    D.Store(v7);
    v8 := D.Pool()+44;
    v9 := -(1);
    D.ResultWord(1);
    D.ResultWord(v8);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v9);
    PC := 1988;
    D.Invoke(D.Target(5),7);
    Exit;
  B1988:
    D.Release(1);
    D.Words[D.Global(16)] := 0;
    v1 := D.Words[D.Global(8)];
    v2 := D.Token(0,11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2000;
    D.Invoke(D.Target(9),12);
    Exit;
  B2000:
    D.Words[D.Check(D.Frame^+13)] := 1;
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(2083); goto B2083 end else begin D.Step(2008); goto B2008 end;
  B2008:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(14)];
    D.Store(v2);
    v3 := D.Pool()+49;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2024;
    D.Invoke(D.Target(5),7);
    Exit;
  B2024:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 2030;
    D.Invoke(D.Target(10),1);
    Exit;
  B2030:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(2050); goto B2050 end else begin D.Step(2034); goto B2034 end;
  B2034:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(2045); goto B2045 end else begin D.Step(2039); goto B2039 end;
  B2039:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 2043;
    D.Invoke(D.Target(10),4);
    Exit;
  B2043:
    begin D.Step(2055); goto B2055 end;
  B2045:
    PC := 2048;
    D.Invoke(D.Target(8),10);
    Exit;
  B2048:
    begin D.Step(2055); goto B2055 end;
  B2050:
    PC := 2051;
    D.Enter(6,D.Frame^);
    Exit;
  B2051:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 2055;
    D.Invoke(D.Target(10),2);
    Exit;
  B2055:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(16)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2083); goto B2083 end else begin D.Step(2061); goto B2061 end;
  B2061:
    v1 := D.Words[D.Global(14)];
    D.Store(v1);
    v2 := D.Pool()+53;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2074;
    D.Invoke(D.Target(5),7);
    Exit;
  B2074:
    D.Release(1);
    PC := 2077;
    D.Enter(10,D.Frame^);
    Exit;
  B2077:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Global(14)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2083;
    D.Invoke(D.Target(13),3);
    Exit;
  B2083:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Global(14)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2090;
    D.Invoke(D.Target(7),12);
    Exit;
  B2090:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Global(2);
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := LongInt(Int64(v5) - (v7));
    Dec(D.Words[D.Check(v4)],v8);
    PC := 2102;
    D.Invoke(D.Target(8),9);
    Exit;
  B2102:
    PC := 2105;
    D.Invoke(D.Target(9),13);
    Exit;
  B2105:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2115); goto B2115 end else begin D.Step(2109); goto B2109 end;
  B2109:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2115;
    D.Enter(1,D.Frame^);
    Exit;
  B2115:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2116;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2116: goto B2116;
    else D.Trap('invalid continuation') end;
  B2116:
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(19)] := 2147483520;
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+5)] := 1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+6)] := 31;
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+7)] := 8;
    v4 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v4)+8)] := 31;
    v5 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v5)+9)] := 1;
    v6 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v6)+10)] := 31;
    v7 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v7)+11)] := 8;
    v8 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v8)+12)] := 31;
    v9 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v9)+14)] := 20;
    v10 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v10)+13)] := 20;
    D.Words[D.Global(7)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    52..134: Routine2;
    136..174: Routine3;
    175..299: Routine4;
    300..526: Routine5;
    528..863: Routine6;
    866..866: Routine7;
    872..971: Routine8;
    984..1162: Routine9;
    1163..1646: Routine10;
    1653..1680: Routine12;
    1687..1940: Routine11;
    1941..2115: Routine1;
    2116..2116: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
