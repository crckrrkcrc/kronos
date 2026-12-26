unit ExAot773_bmpGrafic;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/bmpGrafic.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init773(var Image: TCodeModule);
procedure Run773(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init773(var Image: TCodeModule);
  const DataBytes: array[0..263] of Byte = (
    98,109,112,71,114,97,102,105,99,0,0,0,37,115,92,114,0,0,0,0,37,115,46,98,109,112,0,0,87,105,110,100,
    111,119,78,32,37,100,92,110,0,0,0,0,37,115,46,98,109,112,0,0,87,105,110,100,111,119,78,32,37,100,92,110,
    0,0,0,0,87,115,122,32,37,100,92,110,0,0,0,0,112,97,115,115,32,37,100,92,110,0,0,0,44,12,0,0,
    56,12,0,0,68,12,0,0,80,12,0,0,37,115,92,114,0,0,0,0,70,79,78,84,46,102,110,116,0,0,0,0,
    226,13,0,0,197,9,0,0,14,10,0,0,90,13,0,0,88,0,0,0,176,0,0,0,68,1,0,0,164,3,0,0,
    195,3,0,0,26,5,0,0,91,5,0,0,127,5,0,0,151,5,0,0,81,7,0,0,19,10,0,0,225,10,0,0,
    73,11,0,0,112,11,0,0,231,11,0,0,24,12,0,0,101,12,0,0,223,12,0,0,26,0,0,0,0,4,0,0,
    22,0,0,0,8,0,0,0,20,0,0,0,3,0,0,0,18,0,0,0,5,0,0,0,17,0,0,0,20,0,0,0,
    14,0,0,0,0,3,0,0);

  begin with Image do begin
    Name := 'bmpGrafic'; Path := Name+'.pas';
    Pool := 32; Procs := 22; Code := Procs;
    Multi := 6; Extra := 1828;
    Globals := 41; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 846;
    Imports[2].Target := 843;
    Imports[3].Target := 844;
    Imports[4].Target := 432;
    Imports[5].Target := 426;
    Imports[6].Target := 847;
    Imports[7].Target := 852;
    Imports[8].Target := 858;
    Imports[9].Target := 423;
  end end;

procedure Run773(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B88, B98, B99, B106, B107, B110, B112, B118, B123, B125, B132, B138, B149, B150;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      88: goto B88;
      98: goto B98;
      99: goto B99;
      106: goto B106;
      107: goto B107;
      110: goto B110;
      112: goto B112;
      118: goto B118;
      123: goto B123;
      125: goto B125;
      132: goto B132;
      138: goto B138;
      149: goto B149;
      150: goto B150;
    else D.Trap('invalid continuation') end;
  B88:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(99); goto B99 end else begin D.Step(98); goto B98 end;
  B98:
    D.ReturnFrame();
    Exit;
  B99:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(107); goto B107 end else begin D.Step(106); goto B106 end;
  B106:
    D.ReturnFrame();
    Exit;
  B107:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Argument();
    if v1=0 then begin D.Step(118); goto B118 end else begin D.Step(112); goto B112 end;
  B112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(118); goto B118 end;
  B118:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(125); goto B125 end else begin D.Step(123); goto B123 end;
  B123:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(125); goto B125 end;
  B125:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(138); goto B138 end else begin D.Step(132); goto B132 end;
  B132:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(138); goto B138 end;
  B138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(150); goto B150 end else begin D.Step(149); goto B149 end;
  B149:
    D.ReturnFrame();
    Exit;
  B150:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(18)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Global(19)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := v10 and (31);
    if (v11<0) or (v11>32) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v9)+(v11))];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(1);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.Graphics(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B176, B191, B198, B207, B214, B216, B217, B243, B259, B272, B276, B283, B290, B303, B316, B323;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      176: goto B176;
      191: goto B191;
      198: goto B198;
      207: goto B207;
      214: goto B214;
      216: goto B216;
      217: goto B217;
      243: goto B243;
      259: goto B259;
      272: goto B272;
      276: goto B276;
      283: goto B283;
      290: goto B290;
      303: goto B303;
      316: goto B316;
      323: goto B323;
    else D.Trap('invalid continuation') end;
  B176:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := Ord(v7 < 0);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(214); goto B214 end end else begin D.Step(191); goto B191 end;
  B191:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(214); goto B214 end end else begin D.Step(198); goto B198 end;
  B198:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(18)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 >= v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(214); goto B214 end end else begin D.Step(207); goto B207 end;
  B207:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(18)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 >= v5);
    D.ResultWord(v6);
    begin D.Step(214); goto B214 end;
  B214:
    v1 := D.Argument();
    if v1=0 then begin D.Step(217); goto B217 end else begin D.Step(216); goto B216 end;
  B216:
    D.ReturnFrame();
    Exit;
  B217:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v7) - (v9));
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := LongInt(Int64(v15) + (v17));
    D.ResultWord(v10);
    D.ResultWord(v14);
    D.ResultWord(v18);
    PC := 243;
    D.Enter(4,D.Frame^);
    Exit;
  B243:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Graphics(9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v10) + (v12));
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    PC := 259;
    D.Enter(4,D.Frame^);
    Exit;
  B259:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v5) - (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(Int64(v9) + (v11));
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 272;
    D.Enter(4,D.Frame^);
    Exit;
  B272:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(316); goto B316 end else begin D.Step(276); goto B276 end;
  B276:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(316); goto B316 end else begin D.Step(283); goto B283 end;
  B283:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(316); goto B316 end else begin D.Step(290); goto B290 end;
  B290:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := LongInt(Int64(v9) + (v11));
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 303;
    D.Enter(4,D.Frame^);
    Exit;
  B303:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v5) - (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := LongInt(Int64(v9) + (v11));
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 316;
    D.Enter(4,D.Frame^);
    Exit;
  B316:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(243); goto B243 end else begin D.Step(323); goto B323 end;
  B323:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B324, B338, B352, B357, B371, B390, B402, B407, B411, B413, B450, B464, B470, B476, B487, B490, B497, B508, B517, B554, B568, B574, B580, B591, B594, B601, B612, B621, B627, B630, B636, B639, B646, B653, B659, B662, B668, B673, B678, B679, B684, B721, B735, B741, B747, B758, B761, B768, B779, B788, B794, B799, B836, B850, B856, B862, B873, B876, B883, B894, B903, B909, B912, B925, B931;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      324: goto B324;
      338: goto B338;
      352: goto B352;
      357: goto B357;
      371: goto B371;
      390: goto B390;
      402: goto B402;
      407: goto B407;
      411: goto B411;
      413: goto B413;
      450: goto B450;
      464: goto B464;
      470: goto B470;
      476: goto B476;
      487: goto B487;
      490: goto B490;
      497: goto B497;
      508: goto B508;
      517: goto B517;
      554: goto B554;
      568: goto B568;
      574: goto B574;
      580: goto B580;
      591: goto B591;
      594: goto B594;
      601: goto B601;
      612: goto B612;
      621: goto B621;
      627: goto B627;
      630: goto B630;
      636: goto B636;
      639: goto B639;
      646: goto B646;
      653: goto B653;
      659: goto B659;
      662: goto B662;
      668: goto B668;
      673: goto B673;
      678: goto B678;
      679: goto B679;
      684: goto B684;
      721: goto B721;
      735: goto B735;
      741: goto B741;
      747: goto B747;
      758: goto B758;
      761: goto B761;
      768: goto B768;
      779: goto B779;
      788: goto B788;
      794: goto B794;
      799: goto B799;
      836: goto B836;
      850: goto B850;
      856: goto B856;
      862: goto B862;
      873: goto B873;
      876: goto B876;
      883: goto B883;
      894: goto B894;
      903: goto B903;
      909: goto B909;
      912: goto B912;
      925: goto B925;
      931: goto B931;
    else D.Trap('invalid continuation') end;
  B324:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Reserve(12);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(12);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(352); goto B352 end else begin D.Step(338); goto B338 end;
  B338:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^-1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(352); goto B352 end;
  B352:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(371); goto B371 end else begin D.Step(357); goto B357 end;
  B357:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^-1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(371); goto B371 end;
  B371:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v3) * (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := LongInt(Int64(v10) * (v13));
    v15 := Ord(v7 > v14);
    if v15=0 then begin D.Step(402); goto B402 end else begin D.Step(390); goto B390 end;
  B390:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(402); goto B402 end;
  B402:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(411); goto B411 end else begin D.Step(407); goto B407 end;
  B407:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(413); goto B413 end;
  B411:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(413); goto B413 end;
  B413:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v7)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^-1)];
    v14 := LongInt(Int64(v12) - (v13));
    D.Words[D.Check(Int64(v11)+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+14)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := LongInt(Int64(v16) - (v17));
    D.Words[D.Check(Int64(v15)+6)] := v18;
    v19 := D.Words[D.Check(D.Frame^+14)];
    v20 := D.Words[D.Check(Int64(v19)+5)];
    v21 := Ord(v20 < 0);
    if v21=0 then begin D.Step(464); goto B464 end else begin D.Step(450); goto B450 end;
  B450:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v6)+11)] := 1;
    begin D.Step(470); goto B470 end;
  B464:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+11)] := 0;
    begin D.Step(470); goto B470 end;
  B470:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(487); goto B487 end else begin D.Step(476); goto B476 end;
  B476:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+8)] := v5;
    begin D.Step(490); goto B490 end;
  B487:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(490); goto B490 end;
  B490:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(508); goto B508 end else begin D.Step(497); goto B497 end;
  B497:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(517); goto B517 end;
  B508:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(517); goto B517 end;
  B517:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v7)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^-1)];
    v14 := LongInt(Int64(v12) - (v13));
    D.Words[D.Check(Int64(v11)+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+14)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := LongInt(Int64(v16) - (v17));
    D.Words[D.Check(Int64(v15)+6)] := v18;
    v19 := D.Words[D.Check(D.Frame^+14)];
    v20 := D.Words[D.Check(Int64(v19)+5)];
    v21 := Ord(v20 < 0);
    if v21=0 then begin D.Step(568); goto B568 end else begin D.Step(554); goto B554 end;
  B554:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v6)+11)] := 0;
    begin D.Step(574); goto B574 end;
  B568:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+11)] := 1;
    begin D.Step(574); goto B574 end;
  B574:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(591); goto B591 end else begin D.Step(580); goto B580 end;
  B580:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+8)] := v5;
    begin D.Step(594); goto B594 end;
  B591:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(594); goto B594 end;
  B594:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(612); goto B612 end else begin D.Step(601); goto B601 end;
  B601:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(621); goto B621 end;
  B612:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(621); goto B621 end;
  B621:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(630); goto B630 end else begin D.Step(627); goto B627 end;
  B627:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.Graphics(8);
    begin D.Step(630); goto B630 end;
  B630:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(639); goto B639 end else begin D.Step(636); goto B636 end;
  B636:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.Graphics(8);
    begin D.Step(639); goto B639 end;
  B639:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 646;
    D.Enter(4,D.Frame^);
    Exit;
  B646:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 = v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(673); goto B673 end else begin D.Step(653); goto B653 end;
  B653:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(662); goto B662 end else begin D.Step(659); goto B659 end;
  B659:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.Graphics(8);
    begin D.Step(662); goto B662 end;
  B662:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(621); goto B621 end else begin D.Step(668); goto B668 end;
  B668:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.Graphics(8);
    begin D.Step(621); goto B621 end;
  B673:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(679); goto B679 end else begin D.Step(678); goto B678 end;
  B678:
    D.ReturnFrame();
    Exit;
  B679:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(799); goto B799 end else begin D.Step(684); goto B684 end;
  B684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+14)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := LongInt(Int64(v13) - (v14));
    D.Words[D.Check(Int64(v12)+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+14)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := LongInt(Int64(v17) - (v18));
    D.Words[D.Check(Int64(v16)+6)] := v19;
    v20 := D.Words[D.Check(D.Frame^+14)];
    v21 := D.Words[D.Check(Int64(v20)+5)];
    v22 := Ord(v21 < 0);
    if v22=0 then begin D.Step(735); goto B735 end else begin D.Step(721); goto B721 end;
  B721:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v6)+11)] := 1;
    begin D.Step(741); goto B741 end;
  B735:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+11)] := 0;
    begin D.Step(741); goto B741 end;
  B741:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(758); goto B758 end else begin D.Step(747); goto B747 end;
  B747:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+8)] := v5;
    begin D.Step(761); goto B761 end;
  B758:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(761); goto B761 end;
  B761:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(779); goto B779 end else begin D.Step(768); goto B768 end;
  B768:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(788); goto B788 end;
  B779:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(788); goto B788 end;
  B788:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(912); goto B912 end else begin D.Step(794); goto B794 end;
  B794:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.Graphics(8);
    begin D.Step(912); goto B912 end;
  B799:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+14)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := LongInt(Int64(v13) - (v14));
    D.Words[D.Check(Int64(v12)+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+14)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := LongInt(Int64(v17) - (v18));
    D.Words[D.Check(Int64(v16)+6)] := v19;
    v20 := D.Words[D.Check(D.Frame^+14)];
    v21 := D.Words[D.Check(Int64(v20)+5)];
    v22 := Ord(v21 < 0);
    if v22=0 then begin D.Step(850); goto B850 end else begin D.Step(836); goto B836 end;
  B836:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v6)+11)] := 0;
    begin D.Step(856); goto B856 end;
  B850:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+11)] := 1;
    begin D.Step(856); goto B856 end;
  B856:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(873); goto B873 end else begin D.Step(862); goto B862 end;
  B862:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+8)] := v5;
    begin D.Step(876); goto B876 end;
  B873:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(876); goto B876 end;
  B876:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(894); goto B894 end else begin D.Step(883); goto B883 end;
  B883:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(903); goto B903 end;
  B894:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(903); goto B903 end;
  B903:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(912); goto B912 end else begin D.Step(909); goto B909 end;
  B909:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.Graphics(8);
    begin D.Step(912); goto B912 end;
  B912:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.Graphics(8);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.Graphics(8);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 925;
    D.Enter(4,D.Frame^);
    Exit;
  B925:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(912); goto B912 end else begin D.Step(931); goto B931 end;
  B931:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B932, B940, B942, B946, B961;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      932: goto B932;
      940: goto B940;
      942: goto B942;
      946: goto B946;
      961: goto B961;
    else D.Trap('invalid continuation') end;
  B932:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 2);
    if v3=0 then begin D.Step(942); goto B942 end else begin D.Step(940); goto B940 end;
  B940:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B942:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(946); goto B946 end;
  B946:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v5,v6,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 >= v8);
    if v9=0 then begin D.Step(946); goto B946 end else begin D.Step(961); goto B961 end;
  B961:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B963, B991, B1007, B1012, B1018, B1023, B1029, B1065, B1102, B1103, B1178, B1196, B1212, B1238, B1239, B1275, B1279, B1290, B1303;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45: LongInt;
  begin
    case PC of
      963: goto B963;
      991: goto B991;
      1007: goto B1007;
      1012: goto B1012;
      1018: goto B1018;
      1023: goto B1023;
      1029: goto B1029;
      1065: goto B1065;
      1102: goto B1102;
      1103: goto B1103;
      1178: goto B1178;
      1196: goto B1196;
      1212: goto B1212;
      1238: goto B1238;
      1239: goto B1239;
      1275: goto B1275;
      1279: goto B1279;
      1290: goto B1290;
      1303: goto B1303;
    else D.Trap('invalid continuation') end;
  B963:
    D.Reserve(18);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.ExternalWord(D.Target(5),6);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := Ord(v7 < v8);
    if v9=0 then begin D.Step(1007); goto B1007 end else begin D.Step(991); goto B991 end;
  B991:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+21)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+21)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(1007); goto B1007 end;
  B1007:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1018); goto B1018 end else begin D.Step(1012); goto B1012 end;
  B1012:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(1103); goto B1103 end;
  B1018:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1029); goto B1029 end else begin D.Step(1023); goto B1023 end;
  B1023:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1103); goto B1103 end;
  B1029:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) * (v1));
    v3 := RealBits(v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v6) * (v9));
    v11 := RealBits(v10);
    v12 := RealBits(RealValue(v3) * RealValue(v11));
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := LongInt(Int64(v13) - (v14));
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := LongInt(Int64(v16) - (v17));
    v19 := LongInt(Int64(v15) * (v18));
    v20 := D.Words[D.Check(D.Frame^+8)];
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := LongInt(Int64(v20) - (v21));
    v23 := D.Words[D.Check(D.Frame^+8)];
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := LongInt(Int64(v23) - (v24));
    v26 := LongInt(Int64(v22) * (v25));
    v27 := LongInt(Int64(v19) + (v26));
    v28 := RealBits(v27);
    if RealValue(v28)=0 then D.Trap('real division by zero');
    v29 := RealBits(RealValue(v12) / RealValue(v28));
    v30 := Trunc(RealValue(v29));
    D.ResultWord(v30);
    PC := 1065;
    D.Enter(7,D.Frame^);
    Exit;
  B1065:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) * (v2));
    v4 := RealBits(v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v7) * (v10));
    v12 := RealBits(v11);
    v13 := RealBits(RealValue(v4) * RealValue(v12));
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := LongInt(Int64(v14) - (v15));
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := LongInt(Int64(v17) - (v18));
    v20 := LongInt(Int64(v16) * (v19));
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := LongInt(Int64(v21) - (v22));
    v24 := D.Words[D.Check(D.Frame^+8)];
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := LongInt(Int64(v24) - (v25));
    v27 := LongInt(Int64(v23) * (v26));
    v28 := LongInt(Int64(v20) + (v27));
    v29 := RealBits(v28);
    if RealValue(v29)=0 then D.Trap('real division by zero');
    v30 := RealBits(RealValue(v13) / RealValue(v29));
    v31 := Trunc(RealValue(v30));
    D.ResultWord(v31);
    PC := 1102;
    D.Enter(7,D.Frame^);
    Exit;
  B1102:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(1103); goto B1103 end;
  B1103:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(16)];
    v3 := SarLongInt(v2,1 and 31);
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(16)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v4,v5,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Global(16)];
    v9 := SarLongInt(v8,1 and 31);
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Global(16)];
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v10,v11,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Global(16)];
    v15 := SarLongInt(v14,1 and 31);
    v16 := LongInt(Int64(v13) + (v15));
    v17 := D.Words[D.Global(16)];
    if v17=0 then D.Trap('division by zero');
    v18 := KronosDivide(v16,v17,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Global(16)];
    v21 := SarLongInt(v20,1 and 31);
    v22 := LongInt(Int64(v19) + (v21));
    v23 := D.Words[D.Global(16)];
    if v23=0 then D.Trap('division by zero');
    v24 := KronosDivide(v22,v23,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v24;
    v25 := D.Words[D.Check(D.Frame^+11)];
    v26 := D.Words[D.Global(16)];
    v27 := SarLongInt(v26,1 and 31);
    v28 := LongInt(Int64(v25) + (v27));
    v29 := D.Words[D.Global(16)];
    if v29=0 then D.Trap('division by zero');
    v30 := KronosDivide(v28,v29,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v30;
    v31 := D.Words[D.Check(D.Frame^+10)];
    v32 := D.Words[D.Global(16)];
    v33 := SarLongInt(v32,1 and 31);
    v34 := LongInt(Int64(v31) + (v33));
    v35 := D.Words[D.Global(16)];
    if v35=0 then D.Trap('division by zero');
    v36 := KronosDivide(v34,v35,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v36;
    v37 := D.Words[D.Check(D.Frame^+9)];
    v38 := D.Words[D.Global(16)];
    v39 := SarLongInt(v38,1 and 31);
    v40 := LongInt(Int64(v37) + (v39));
    v41 := D.Words[D.Global(16)];
    if v41=0 then D.Trap('division by zero');
    v42 := KronosDivide(v40,v41,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v42;
    v43 := D.Words[D.Check(D.Frame^+6)];
    v44 := D.Words[D.Check(D.Frame^+5)];
    v45 := Ord(v43 > v44);
    if v45=0 then begin D.Step(1196); goto B1196 end else begin D.Step(1178); goto B1178 end;
  B1178:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := LongInt(Int64(v7) - (v8));
    D.Words[D.Check(D.Frame^+14)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(D.Frame^+15)] := v12;
    begin D.Step(1212); goto B1212 end;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+14)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(D.Frame^+15)] := v12;
    begin D.Step(1212); goto B1212 end;
  B1212:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+17)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+18)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(D.Frame^+19)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := Ord((Cardinal(v13)<32) and Odd(Cardinal(7) shr (v13 and 31)));
    v15 := Ord(v14=0);
    if v15=0 then begin D.Step(1239); goto B1239 end else begin D.Step(1238); goto B1238 end;
  B1238:
    D.ReturnFrame();
    Exit;
  B1239:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Global(19)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Global(7)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Global(7)];
    v9 := LongInt(Int64(v7) - (v8));
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Global(7)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(D.Frame^+12)] := v12;
    v13 := D.Words[D.Check(D.Frame^+14)];
    v14 := D.Words[D.Global(7)];
    v15 := LongInt(Int64(v13) - (v14));
    D.Words[D.Check(D.Frame^+14)] := v15;
    v16 := D.Words[D.Check(D.Frame^+13)];
    v17 := D.Words[D.Global(7)];
    v18 := LongInt(Int64(v16) - (v17));
    D.Words[D.Check(D.Frame^+13)] := v18;
    v19 := D.Words[D.Check(D.Frame^+15)];
    v20 := D.Words[D.Global(7)];
    v21 := LongInt(Int64(v19) - (v20));
    D.Words[D.Check(D.Frame^+15)] := v21;
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v22);
    D.ResultWord(v23);
    D.ResultWord(v24);
    PC := 1275;
    D.Enter(5,D.Frame^);
    Exit;
  B1275:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1279;
    D.Enter(5,D.Frame^);
    Exit;
  B1279:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1290;
    D.Enter(6,D.Frame^);
    Exit;
  B1290:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1303;
    D.Enter(6,D.Frame^);
    Exit;
  B1303:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1306, B1316, B1327, B1329, B1343, B1350, B1356, B1362, B1365, B1367, B1370;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1306: goto B1306;
      1316: goto B1316;
      1327: goto B1327;
      1329: goto B1329;
      1343: goto B1343;
      1350: goto B1350;
      1356: goto B1356;
      1362: goto B1362;
      1365: goto B1365;
      1367: goto B1367;
      1370: goto B1370;
    else D.Trap('invalid continuation') end;
  B1306:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1370); goto B1370 end else begin D.Step(1316); goto B1316 end;
  B1316:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 1327;
    D.Invoke(D.Target(2),1);
    Exit;
  B1327:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1370); goto B1370 end else begin D.Step(1329); goto B1329 end;
  B1329:
    v1 := D.Pool()+3;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1343;
    D.Invoke(D.Target(4),1);
    Exit;
  B1343:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1350;
    D.Invoke(D.Target(5),1);
    Exit;
  B1350:
    v1 := D.ExternalWord(D.Target(5),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1367); goto B1367 end else begin D.Step(1356); goto B1356 end;
  B1356:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    PC := 1362;
    D.Enter(8,D.Frame^);
    Exit;
  B1362:
    PC := 1365;
    D.Invoke(D.Target(5),2);
    Exit;
  B1365:
    begin D.Step(1350); goto B1350 end;
  B1367:
    PC := 1370;
    D.Invoke(D.Target(4),7);
    Exit;
  B1370:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1371, B1379, B1393, B1400, B1406;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1371: goto B1371;
      1379: goto B1379;
      1393: goto B1393;
      1400: goto B1400;
      1406: goto B1406;
    else D.Trap('invalid continuation') end;
  B1371:
    D.Reserve(1);
    v1 := D.Words[D.Global(24)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1406); goto B1406 end else begin D.Step(1379); goto B1379 end;
  B1379:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Global(25)];
    v3 := LongInt(Int64(1) + (v2));
    v4 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4096);
    PC := 1393;
    D.Invoke(D.Target(8),12);
    Exit;
  B1393:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1400;
    D.Invoke(D.Target(8),13);
    Exit;
  B1400:
    D.Words[D.Global(24)] := 0;
    v1 := D.Global(25);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1406); goto B1406 end;
  B1406:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1407, B1416, B1417;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1407: goto B1407;
      1416: goto B1416;
      1417: goto B1417;
    else D.Trap('invalid continuation') end;
  B1407:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(24)];
    v3 := Ord(v2 >= 1024);
    if v3=0 then begin D.Step(1417); goto B1417 end else begin D.Step(1416); goto B1416 end;
  B1416:
    PC := 1417;
    D.Enter(10,D.Frame^);
    Exit;
  B1417:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Global(24)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Global(24);
    Inc(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1431, B1441, B1469, B1500, B1507, B1514, B1523, B1530, B1542, B1555, B1565, B1574, B1583, B1584, B1590, B1601, B1614, B1624, B1633, B1642, B1643, B1655, B1658, B1667, B1674, B1679, B1686, B1687, B1715, B1746, B1753, B1760, B1769, B1776, B1787, B1800, B1810, B1819, B1828, B1829, B1841, B1844, B1853, B1860, B1865, B1872;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1431: goto B1431;
      1441: goto B1441;
      1469: goto B1469;
      1500: goto B1500;
      1507: goto B1507;
      1514: goto B1514;
      1523: goto B1523;
      1530: goto B1530;
      1542: goto B1542;
      1555: goto B1555;
      1565: goto B1565;
      1574: goto B1574;
      1583: goto B1583;
      1584: goto B1584;
      1590: goto B1590;
      1601: goto B1601;
      1614: goto B1614;
      1624: goto B1624;
      1633: goto B1633;
      1642: goto B1642;
      1643: goto B1643;
      1655: goto B1655;
      1658: goto B1658;
      1667: goto B1667;
      1674: goto B1674;
      1679: goto B1679;
      1686: goto B1686;
      1687: goto B1687;
      1715: goto B1715;
      1746: goto B1746;
      1753: goto B1753;
      1760: goto B1760;
      1769: goto B1769;
      1776: goto B1776;
      1787: goto B1787;
      1800: goto B1800;
      1810: goto B1810;
      1819: goto B1819;
      1828: goto B1828;
      1829: goto B1829;
      1841: goto B1841;
      1844: goto B1844;
      1853: goto B1853;
      1860: goto B1860;
      1865: goto B1865;
      1872: goto B1872;
    else D.Trap('invalid continuation') end;
  B1431:
    D.Reserve(5);
    v1 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(21)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1584); goto B1584 end else begin D.Step(1441); goto B1441 end;
  B1441:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+5;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Global(13)];
    v7 := LongInt(Int64(v6) + (11));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1469;
    D.Invoke(D.Target(9),1);
    Exit;
  B1469:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Pool()+7;
    v12 := D.Reserve(0);
    v13 := D.Words[D.Global(8)];
    D.Store(v13);
    D.ResultWord(v11);
    D.ResultWord(12);
    D.ResultWord(v12);
    D.ResultWord(0);
    PC := 1500;
    D.Invoke(D.Target(4),1);
    Exit;
  B1500:
    D.Release(1);
    v1 := D.Global(23);
    D.ResultWord(v1);
    PC := 1507;
    D.Invoke(D.Target(8),3);
    Exit;
  B1507:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1514;
    D.Invoke(D.Target(8),13);
    Exit;
  B1514:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(20);
    PC := 1523;
    D.Invoke(D.Target(8),12);
    Exit;
  B1523:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1530;
    D.Invoke(D.Target(8),13);
    Exit;
  B1530:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1872); goto B1872 end else begin D.Step(1542); goto B1542 end;
  B1542:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1574); goto B1574 end else begin D.Step(1555); goto B1555 end;
  B1555:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(18)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) * (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v1)+(v7))];
    D.ResultWord(v8);
    PC := 1565;
    D.Enter(11,D.Frame^);
    Exit;
  B1565:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1555); goto B1555 end else begin D.Step(1574); goto B1574 end;
  B1574:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1542); goto B1542 end else begin D.Step(1583); goto B1583 end;
  B1583:
    D.ReturnFrame();
    Exit;
  B1584:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1687); goto B1687 end else begin D.Step(1590); goto B1590 end;
  B1590:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1642); goto B1642 end else begin D.Step(1601); goto B1601 end;
  B1601:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1633); goto B1633 end else begin D.Step(1614); goto B1614 end;
  B1614:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(18)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) * (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v1)+(v7))];
    D.ResultWord(v8);
    PC := 1624;
    D.Enter(11,D.Frame^);
    Exit;
  B1624:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1614); goto B1614 end else begin D.Step(1633); goto B1633 end;
  B1633:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1601); goto B1601 end else begin D.Step(1642); goto B1642 end;
  B1642:
    PC := 1643;
    D.Enter(10,D.Frame^);
    Exit;
  B1643:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(4096) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1655;
    D.Invoke(D.Target(8),10);
    Exit;
  B1655:
    PC := 1658;
    D.Invoke(D.Target(8),1);
    Exit;
  B1658:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 1667;
    D.Invoke(D.Target(8),6);
    Exit;
  B1667:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1674;
    D.Invoke(D.Target(8),13);
    Exit;
  B1674:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    PC := 1679;
    D.Invoke(D.Target(8),2);
    Exit;
  B1679:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1686;
    D.Invoke(D.Target(8),13);
    Exit;
  B1686:
    D.ReturnFrame();
    Exit;
  B1687:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+11;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Global(13)];
    v7 := LongInt(Int64(v6) + (11));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1715;
    D.Invoke(D.Target(9),1);
    Exit;
  B1715:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Pool()+13;
    v12 := D.Reserve(0);
    v13 := D.Words[D.Global(8)];
    D.Store(v13);
    D.ResultWord(v11);
    D.ResultWord(12);
    D.ResultWord(v12);
    D.ResultWord(0);
    PC := 1746;
    D.Invoke(D.Target(4),1);
    Exit;
  B1746:
    D.Release(1);
    v1 := D.Global(23);
    D.ResultWord(v1);
    PC := 1753;
    D.Invoke(D.Target(8),3);
    Exit;
  B1753:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1760;
    D.Invoke(D.Target(8),13);
    Exit;
  B1760:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(20);
    PC := 1769;
    D.Invoke(D.Target(8),12);
    Exit;
  B1769:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1776;
    D.Invoke(D.Target(8),13);
    Exit;
  B1776:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1828); goto B1828 end else begin D.Step(1787); goto B1787 end;
  B1787:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1819); goto B1819 end else begin D.Step(1800); goto B1800 end;
  B1800:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(18)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) * (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v1)+(v7))];
    D.ResultWord(v8);
    PC := 1810;
    D.Enter(11,D.Frame^);
    Exit;
  B1810:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1800); goto B1800 end else begin D.Step(1819); goto B1819 end;
  B1819:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1787); goto B1787 end else begin D.Step(1828); goto B1828 end;
  B1828:
    PC := 1829;
    D.Enter(10,D.Frame^);
    Exit;
  B1829:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(4096) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1841;
    D.Invoke(D.Target(8),10);
    Exit;
  B1841:
    PC := 1844;
    D.Invoke(D.Target(8),1);
    Exit;
  B1844:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 1853;
    D.Invoke(D.Target(8),6);
    Exit;
  B1853:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1860;
    D.Invoke(D.Target(8),13);
    Exit;
  B1860:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    PC := 1865;
    D.Invoke(D.Target(8),2);
    Exit;
  B1865:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1872;
    D.Invoke(D.Target(8),13);
    Exit;
  B1872:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1873, B1895, B1921, B1951, B1962, B1971, B1975, B1980, B1997, B2006, B2015, B2056, B2087, B2092, B2105, B2130, B2139, B2196, B2249, B2254, B2267, B2292, B2301, B2306, B2319, B2337, B2346, B2350, B2366, B2379, B2392, B2398, B2404, B2414, B2415, B2424, B2430, B2434, B2439, B2458, B2467, B2476, B2480, B2491, B2500;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36: LongInt;
  begin
    case PC of
      1873: goto B1873;
      1895: goto B1895;
      1921: goto B1921;
      1951: goto B1951;
      1962: goto B1962;
      1971: goto B1971;
      1975: goto B1975;
      1980: goto B1980;
      1997: goto B1997;
      2006: goto B2006;
      2015: goto B2015;
      2056: goto B2056;
      2087: goto B2087;
      2092: goto B2092;
      2105: goto B2105;
      2130: goto B2130;
      2139: goto B2139;
      2196: goto B2196;
      2249: goto B2249;
      2254: goto B2254;
      2267: goto B2267;
      2292: goto B2292;
      2301: goto B2301;
      2306: goto B2306;
      2319: goto B2319;
      2337: goto B2337;
      2346: goto B2346;
      2350: goto B2350;
      2366: goto B2366;
      2379: goto B2379;
      2392: goto B2392;
      2398: goto B2398;
      2404: goto B2404;
      2414: goto B2414;
      2415: goto B2415;
      2424: goto B2424;
      2430: goto B2430;
      2434: goto B2434;
      2439: goto B2439;
      2458: goto B2458;
      2467: goto B2467;
      2476: goto B2476;
      2480: goto B2480;
      2491: goto B2491;
      2500: goto B2500;
    else D.Trap('invalid continuation') end;
  B1873:
    D.Reserve(5);
    v1 := D.Words[D.Global(9)];
    v2 := D.Check(Int64(v1)+31);
    v3 := SarLongInt(v2,5 and 31);
    v4 := D.Words[D.Global(10)];
    v5 := LongInt(Int64(v3) * (v4));
    D.Words[D.Global(3)] := v5;
    v6 := D.Pool()+17;
    v7 := D.Reserve(0);
    v8 := D.Words[D.Global(3)];
    D.Store(v8);
    D.ResultWord(v6);
    D.ResultWord(8);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 1895;
    D.Invoke(D.Target(4),1);
    Exit;
  B1895:
    D.Release(1);
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Global(11)] := v3;
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Global(11)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Global(12)] := v6;
    v7 := D.Words[D.Global(9)];
    v8 := D.Check(Int64(v7)+31);
    v9 := SarLongInt(v8,5 and 31);
    v10 := D.Words[D.Global(11)];
    v11 := LongInt(Int64(v9) * (v10));
    D.Words[D.Global(4)] := v11;
    v12 := D.Global(2);
    v13 := D.Words[D.Global(4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 1921;
    D.Invoke(D.Target(6),4);
    Exit;
  B1921:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(18)];
    v4 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(18)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Check(Int64(v6)+31);
    v8 := SarLongInt(v7,5 and 31);
    D.Words[D.Check(Int64(v5)+2)] := v8;
    v9 := D.Words[D.Global(18)];
    v10 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v9)+3)] := v10;
    v11 := D.Words[D.Global(18)];
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+4)] := v12;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(1951); goto B1951 end;
  B1951:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>2) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    D.ResultWord(33);
    PC := 1962;
    D.Invoke(D.Target(6),4);
    Exit;
  B1962:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1951); goto B1951 end else begin D.Step(1971); goto B1971 end;
  B1971:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(1975); goto B1975 end;
  B1975:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 31;
    begin D.Step(1980); goto B1980 end;
  B1980:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>32) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Global(18)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1997;
    D.Invoke(D.Target(6),4);
    Exit;
  B1997:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1980); goto B1980 end else begin D.Step(2006); goto B2006 end;
  B2006:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1975); goto B1975 end else begin D.Step(2015); goto B2015 end;
  B2015:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v3)+0)] := -1431655766;
    v4 := D.Words[D.Global(20)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Global(20)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(RolDWord(Cardinal(v10),1 and 31));
    D.Words[D.Check(Int64(v6)+0)] := v11;
    v12 := D.Words[D.Global(20)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v14)+0)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 1;
    v15 := D.Words[D.Global(18)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := LongInt(Int64(v16) - (1));
    D.Words[D.Check(D.Frame^+7)] := v17;
    v18 := Ord(v17 >= 1);
    if v18=0 then begin D.Step(2087); goto B2087 end else begin D.Step(2056); goto B2056 end;
  B2056:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(20)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v3)+(v4))] := v8;
    v9 := D.Words[D.Global(20)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Global(20)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.Words[D.Check(Int64(v11)+(v12))] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(D.Frame^+5)] := v18;
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := Ord(v18 > v19);
    if v20=0 then begin D.Step(2056); goto B2056 end else begin D.Step(2087); goto B2087 end;
  B2087:
    D.Words[D.Check(D.Frame^+5)] := 2;
    D.Words[D.Check(D.Frame^+7)] := 31;
    begin D.Step(2092); goto B2092 end;
  B2092:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2130); goto B2130 end else begin D.Step(2105); goto B2105 end;
  B2105:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(20)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := v8 and (1);
    v10 := D.Words[D.Check(Int64(v7)+(v9))];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v10)+(v11))];
    D.Words[D.Check(Int64(v4)+(v5))] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+6)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(2105); goto B2105 end else begin D.Step(2130); goto B2130 end;
  B2130:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2092); goto B2092 end else begin D.Step(2139); goto B2139 end;
  B2139:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v3)+0)] := 286331153;
    v4 := D.Words[D.Global(20)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Global(20)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(RorDWord(Cardinal(v10),2 and 31));
    D.Words[D.Check(Int64(v6)+0)] := v11;
    v12 := D.Words[D.Global(20)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Global(20)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := LongInt(RorDWord(Cardinal(v18),1 and 31));
    D.Words[D.Check(Int64(v14)+0)] := v19;
    v20 := D.Words[D.Global(20)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := D.Words[D.Check(Int64(v21)+3)];
    v23 := D.Words[D.Global(20)];
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := D.Words[D.Check(Int64(v24)+1)];
    v26 := D.Words[D.Check(Int64(v25)+0)];
    D.Words[D.Check(Int64(v22)+0)] := v26;
    D.Words[D.Check(D.Frame^+5)] := 1;
    v27 := D.Words[D.Global(18)];
    v28 := D.Words[D.Check(Int64(v27)+2)];
    v29 := LongInt(Int64(v28) - (1));
    D.Words[D.Check(D.Frame^+7)] := v29;
    v30 := Ord(v29 >= 1);
    if v30=0 then begin D.Step(2249); goto B2249 end else begin D.Step(2196); goto B2196 end;
  B2196:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(20)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v3)+(v4))] := v8;
    v9 := D.Words[D.Global(20)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Global(20)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.Words[D.Check(Int64(v11)+(v12))] := v16;
    v17 := D.Words[D.Global(20)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Global(20)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := D.Words[D.Check(Int64(v23)+0)];
    D.Words[D.Check(Int64(v19)+(v20))] := v24;
    v25 := D.Words[D.Global(20)];
    v26 := D.Words[D.Check(Int64(v25)+1)];
    v27 := D.Words[D.Check(Int64(v26)+3)];
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := D.Words[D.Global(20)];
    v30 := D.Words[D.Check(Int64(v29)+1)];
    v31 := D.Words[D.Check(Int64(v30)+3)];
    v32 := D.Words[D.Check(Int64(v31)+0)];
    D.Words[D.Check(Int64(v27)+(v28))] := v32;
    v33 := D.Words[D.Check(D.Frame^+5)];
    v34 := LongInt(Int64(v33) + (1));
    D.Words[D.Check(D.Frame^+5)] := v34;
    v35 := D.Words[D.Check(D.Frame^+7)];
    v36 := Ord(v34 > v35);
    if v36=0 then begin D.Step(2196); goto B2196 end else begin D.Step(2249); goto B2249 end;
  B2249:
    D.Words[D.Check(D.Frame^+5)] := 4;
    D.Words[D.Check(D.Frame^+7)] := 31;
    begin D.Step(2254); goto B2254 end;
  B2254:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2292); goto B2292 end else begin D.Step(2267); goto B2267 end;
  B2267:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(20)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := v8 and (3);
    v10 := D.Words[D.Check(Int64(v7)+(v9))];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v10)+(v11))];
    D.Words[D.Check(Int64(v4)+(v5))] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+6)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(2267); goto B2267 end else begin D.Step(2292); goto B2292 end;
  B2292:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2254); goto B2254 end else begin D.Step(2301); goto B2301 end;
  B2301:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 31;
    begin D.Step(2306); goto B2306 end;
  B2306:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2337); goto B2337 end else begin D.Step(2319); goto B2319 end;
  B2319:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := -(1);
    D.Words[D.Check(Int64(v4)+(v5))] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(2319); goto B2319 end else begin D.Step(2337); goto B2337 end;
  B2337:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2306); goto B2306 end else begin D.Step(2346); goto B2346 end;
  B2346:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(2350); goto B2350 end;
  B2350:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(21)] := v1;
    v2 := D.Pool()+20;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Global(21)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2366;
    D.Invoke(D.Target(4),1);
    Exit;
  B2366:
    D.Release(1);
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2392); goto B2392 end else begin D.Step(2379); goto B2379 end;
  B2379:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2379); goto B2379 end else begin D.Step(2392); goto B2392 end;
  B2392:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2404); goto B2404 end else begin D.Step(2398); goto B2398 end;
  B2398:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(11)];
    D.Words[D.Global(7)] := v3;
    begin D.Step(2404); goto B2404 end;
  B2404:
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2414;
    D.Invoke(D.Target(1),5);
    Exit;
  B2414:
    PC := 2415;
    D.Enter(12,D.Frame^);
    Exit;
  B2415:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2350); goto B2350 end else begin D.Step(2424); goto B2424 end;
  B2424:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2430;
    D.Invoke(D.Target(6),5);
    Exit;
  B2430:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(2434); goto B2434 end;
  B2434:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 31;
    begin D.Step(2439); goto B2439 end;
  B2439:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>32) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Global(9)];
    v7 := D.Check(Int64(v6)+31);
    v8 := SarLongInt(v7,5 and 31);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 2458;
    D.Invoke(D.Target(6),5);
    Exit;
  B2458:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2439); goto B2439 end else begin D.Step(2467); goto B2467 end;
  B2467:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2434); goto B2434 end else begin D.Step(2476); goto B2476 end;
  B2476:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(2480); goto B2480 end;
  B2480:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>2) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    D.ResultWord(33);
    PC := 2491;
    D.Invoke(D.Target(6),5);
    Exit;
  B2491:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2480); goto B2480 end else begin D.Step(2500); goto B2500 end;
  B2500:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B2501, B2572, B2573;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      2501: goto B2501;
      2572: goto B2572;
      2573: goto B2573;
    else D.Trap('invalid continuation') end;
  B2501:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(16)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Global(16)];
    v11 := SarLongInt(v10,1 and 31);
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Global(16)];
    if v13=0 then D.Trap('division by zero');
    v14 := KronosDivide(v12,v13,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    v17 := D.Words[D.Global(16)];
    v18 := SarLongInt(v17,1 and 31);
    v19 := LongInt(Int64(v16) + (v18));
    v20 := D.Words[D.Global(16)];
    if v20=0 then D.Trap('division by zero');
    v21 := KronosDivide(v19,v20,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v21;
    D.Words[D.Global(7)] := 0;
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := LongInt(Int64(v22) - (1));
    D.Words[D.Global(8)] := v23;
    D.Words[D.Global(5)] := 0;
    v24 := D.Words[D.Check(D.Frame^+8)];
    v25 := LongInt(Int64(v24) - (1));
    D.Words[D.Global(6)] := v25;
    v26 := D.Words[D.Global(5)];
    v27 := LongInt(Int64(v25) - (v26));
    v28 := LongInt(Int64(v27) + (1));
    D.Words[D.Global(9)] := v28;
    v29 := D.Words[D.Global(8)];
    v30 := D.Words[D.Global(7)];
    v31 := LongInt(Int64(v29) - (v30));
    v32 := LongInt(Int64(v31) + (1));
    D.Words[D.Global(10)] := v32;
    v33 := D.Words[D.Global(17)];
    v34 := D.Words[D.Check(D.Frame^+5)];
    v35 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v33);
    D.ResultWord(79);
    D.ResultWord(v34);
    D.ResultWord(v35);
    PC := 2572;
    D.Invoke(D.Target(3),3);
    Exit;
  B2572:
    PC := 2573;
    D.Enter(13,D.Frame^);
    Exit;
  B2573:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B2574;
  var v1, v2: LongInt;
  begin
    case PC of
      2574: goto B2574;
    else D.Trap('invalid continuation') end;
  B2574:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2579, B2587, B2592, B2597, B2598, B2603, B2608, B2613, B2618, B2623, B2628, B2629, B2634, B2639, B2644, B2671, B2676, B2681, B2686, B2687, B2692, B2697, B2700, B2709, B2718, B2723, B2728, B2733, B2738, B2743, B2744, B2749, B2754, B2757, B2766, B2775, B2780;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2579: goto B2579;
      2587: goto B2587;
      2592: goto B2592;
      2597: goto B2597;
      2598: goto B2598;
      2603: goto B2603;
      2608: goto B2608;
      2613: goto B2613;
      2618: goto B2618;
      2623: goto B2623;
      2628: goto B2628;
      2629: goto B2629;
      2634: goto B2634;
      2639: goto B2639;
      2644: goto B2644;
      2671: goto B2671;
      2676: goto B2676;
      2681: goto B2681;
      2686: goto B2686;
      2687: goto B2687;
      2692: goto B2692;
      2697: goto B2697;
      2700: goto B2700;
      2709: goto B2709;
      2718: goto B2718;
      2723: goto B2723;
      2728: goto B2728;
      2733: goto B2733;
      2738: goto B2738;
      2743: goto B2743;
      2744: goto B2744;
      2749: goto B2749;
      2754: goto B2754;
      2757: goto B2757;
      2766: goto B2766;
      2775: goto B2775;
      2780: goto B2780;
    else D.Trap('invalid continuation') end;
  B2579:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2613); goto B2613 end else begin D.Step(2587); goto B2587 end;
  B2587:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2592;
    D.IndirectCall();
    Exit;
  B2592:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2598); goto B2598 end else begin D.Step(2597); goto B2597 end;
  B2597:
    D.ReturnFrame();
    Exit;
  B2598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2608); goto B2608 end else begin D.Step(2603); goto B2603 end;
  B2603:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2587); goto B2587 end;
  B2608:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2587); goto B2587 end;
  B2613:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2644); goto B2644 end else begin D.Step(2618); goto B2618 end;
  B2618:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2623;
    D.IndirectCall();
    Exit;
  B2623:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2629); goto B2629 end else begin D.Step(2628); goto B2628 end;
  B2628:
    D.ReturnFrame();
    Exit;
  B2629:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2639); goto B2639 end else begin D.Step(2634); goto B2634 end;
  B2634:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2618); goto B2618 end;
  B2639:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2618); goto B2618 end;
  B2644:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := Abs(v7);
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := Abs(v9);
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := SarLongInt(v11,1 and 31);
    D.Words[D.Check(D.Frame^+10)] := v12;
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := SarLongInt(v13,1 and 31);
    D.Words[D.Check(D.Frame^+11)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(2728); goto B2728 end else begin D.Step(2671); goto B2671 end;
  B2671:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2676;
    D.IndirectCall();
    Exit;
  B2676:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2687); goto B2687 end else begin D.Step(2681); goto B2681 end;
  B2681:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2686;
    D.IndirectCall();
    Exit;
  B2686:
    D.ReturnFrame();
    Exit;
  B2687:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2697); goto B2697 end else begin D.Step(2692); goto B2692 end;
  B2692:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2700); goto B2700 end;
  B2697:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2700); goto B2700 end;
  B2700:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(2671); goto B2671 end else begin D.Step(2709); goto B2709 end;
  B2709:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(2723); goto B2723 end else begin D.Step(2718); goto B2718 end;
  B2718:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2671); goto B2671 end;
  B2723:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2671); goto B2671 end;
  B2728:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2733;
    D.IndirectCall();
    Exit;
  B2733:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2744); goto B2744 end else begin D.Step(2738); goto B2738 end;
  B2738:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2743;
    D.IndirectCall();
    Exit;
  B2743:
    D.ReturnFrame();
    Exit;
  B2744:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2754); goto B2754 end else begin D.Step(2749); goto B2749 end;
  B2749:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2757); goto B2757 end;
  B2754:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2757); goto B2757 end;
  B2757:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(2728); goto B2728 end else begin D.Step(2766); goto B2766 end;
  B2766:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+13)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(2780); goto B2780 end else begin D.Step(2775); goto B2775 end;
  B2775:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2728); goto B2728 end;
  B2780:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2728); goto B2728 end;
  end;
  procedure Routine15;
  label B2785, B2792, B2796, B2811, B2822, B2833, B2852, B2861, B2870, B2879, B2888;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      2785: goto B2785;
      2792: goto B2792;
      2796: goto B2796;
      2811: goto B2811;
      2822: goto B2822;
      2833: goto B2833;
      2852: goto B2852;
      2861: goto B2861;
      2870: goto B2870;
      2879: goto B2879;
      2888: goto B2888;
    else D.Trap('invalid continuation') end;
  B2785:
    D.SaveValues();
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 11;
    begin D.Step(2792); goto B2792 end;
  B2792:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 7;
    begin D.Step(2796); goto B2796 end;
  B2796:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>11) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v6) shr (v1 and 31)));
    if v7=0 then begin D.Step(2870); goto B2870 end else begin D.Step(2811); goto B2811 end;
  B2811:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2870); goto B2870 end else begin D.Step(2822); goto B2822 end;
  B2822:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2861); goto B2861 end else begin D.Step(2833); goto B2833 end;
  B2833:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := LongInt(Int64(11) - (v10));
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v11) * (v12));
    v14 := LongInt(Int64(v9) + (v13));
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := LongInt(Int64(v14) + (v15));
    D.ResultWord(v8);
    D.ResultWord(v16);
    PC := 2852;
    D.IndirectCall();
    Exit;
  B2852:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2833); goto B2833 end else begin D.Step(2861); goto B2861 end;
  B2861:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2822); goto B2822 end else begin D.Step(2870); goto B2870 end;
  B2870:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2796); goto B2796 end else begin D.Step(2879); goto B2879 end;
  B2879:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2792); goto B2792 end else begin D.Step(2888); goto B2888 end;
  B2888:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2889, B2896, B2901, B2908, B2917, B2927;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2889: goto B2889;
      2896: goto B2896;
      2901: goto B2901;
      2908: goto B2908;
      2917: goto B2917;
      2927: goto B2927;
    else D.Trap('invalid continuation') end;
  B2889:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(2896); goto B2896 end;
  B2896:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2927); goto B2927 end else begin D.Step(2901); goto B2901 end;
  B2901:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(2927); goto B2927 end else begin D.Step(2908); goto B2908 end;
  B2908:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v6);
    PC := 2917;
    D.Enter(15,D.Frame^);
    Exit;
  B2917:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],20);
    v2 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(2896); goto B2896 end;
  B2927:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2928, B2950, B2976, B2989, B3002, B3015, B3020, B3033, B3046;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      2928: goto B2928;
      2950: goto B2950;
      2976: goto B2976;
      2989: goto B2989;
      3002: goto B3002;
      3015: goto B3015;
      3020: goto B3020;
      3033: goto B3033;
      3046: goto B3046;
    else D.Trap('invalid continuation') end;
  B2928:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := LongInt(Int64(v5) + (3));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 2950;
    D.Invoke(D.Target(1),7);
    Exit;
  B2950:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(16)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Global(16)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v6,v7,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v9) - (8));
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v11) - (8));
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := LongInt(Int64(v13) + (8));
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := LongInt(Int64(v15) - (8));
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(v16);
    PC := 2976;
    D.Enter(14,D.Frame^);
    Exit;
  B2976:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) - (8));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) + (8));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 2989;
    D.Enter(14,D.Frame^);
    Exit;
  B2989:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) - (8));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) + (8));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3002;
    D.Enter(14,D.Frame^);
    Exit;
  B3002:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (8));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) - (8));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) - (8));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3015;
    D.Enter(14,D.Frame^);
    Exit;
  B3015:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3046); goto B3046 end else begin D.Step(3020); goto B3020 end;
  B3020:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (8));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) - (8));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) + (8));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3033;
    D.Enter(14,D.Frame^);
    Exit;
  B3033:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (8));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) - (8));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3046;
    D.Enter(14,D.Frame^);
    Exit;
  B3046:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B3047, B3068, B3095;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      3047: goto B3047;
      3068: goto B3068;
      3095: goto B3095;
    else D.Trap('invalid continuation') end;
  B3047:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(5)];
    v5 := Ord(v3 >= v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(6)];
    v8 := Ord(v6 <= v7);
    v9 := v5 and (v8);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Global(7)];
    v12 := Ord(v10 >= v11);
    v13 := v9 and (v12);
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Global(8)];
    v16 := Ord(v14 <= v15);
    v17 := v13 and (v16);
    if v17=0 then begin D.Step(3095); goto B3095 end else begin D.Step(3068); goto B3068 end;
  B3068:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(5)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Global(18)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Int64(v8) * (v10));
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := SarLongInt(v12,5 and 31);
    v14 := LongInt(Int64(v11) + (v13));
    v15 := LongInt(Int64(v7) + (v14));
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := v16 and (31);
    if (v17<0) or (v17>31) then D.Trap('range');
    v18 := D.Check(v15);
    if Cardinal(v17)>31 then D.Trap('set element');
    D.Words[v18] := D.Words[v18] or (1 shl v17);
    begin D.Step(3095); goto B3095 end;
  B3095:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B3096, B3113, B3116, B3128, B3140, B3152, B3164, B3168, B3172;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3096: goto B3096;
      3113: goto B3113;
      3116: goto B3116;
      3128: goto B3128;
      3140: goto B3140;
      3152: goto B3152;
      3164: goto B3164;
      3168: goto B3168;
      3172: goto B3172;
    else D.Trap('invalid continuation') end;
  B3096:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+23;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Global(29)];
    v5 := v4 and (3);
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(3164); goto B3164 end else begin D.Step(3113); goto B3113 end;
  B3113:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3116:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(27)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(3168); goto B3168 end;
  B3128:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(27)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(3168); goto B3168 end;
  B3140:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(27)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(3168); goto B3168 end;
  B3152:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(27)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(3168); goto B3168 end;
  B3164:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B3168:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3172;
    D.Enter(18,D.Frame^);
    Exit;
  B3172:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B3173, B3186, B3187, B3201, B3233, B3250, B3267, B3276, B3286, B3294;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      3173: goto B3173;
      3186: goto B3186;
      3187: goto B3187;
      3201: goto B3201;
      3233: goto B3233;
      3250: goto B3250;
      3267: goto B3267;
      3276: goto B3276;
      3286: goto B3286;
      3294: goto B3294;
    else D.Trap('invalid continuation') end;
  B3173:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 3);
    if v5=0 then begin D.Step(3187); goto B3187 end else begin D.Step(3186); goto B3186 end;
  B3186:
    D.ReturnFrame();
    Exit;
  B3187:
    v1 := D.Pool()+27;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3201;
    D.Invoke(D.Target(4),1);
    Exit;
  B3201:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(16)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.Words[D.Global(28)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Global(16)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v6,v7,kdDiv);
    D.Words[D.Global(27)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.Words[D.Global(29)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.Words[D.Check(D.Frame^+10)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := D.Words[D.Global(16)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v14,v15,kdDiv);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v16);
    D.ResultWord(0);
    PC := 3233;
    D.Enter(14,D.Frame^);
    Exit;
  B3233:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(16)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Global(16)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v6,v7,kdDiv);
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := D.Words[D.Global(16)];
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v10,v11,kdDiv);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 3250;
    D.Enter(14,D.Frame^);
    Exit;
  B3250:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(16)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Global(16)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v6,v7,kdDiv);
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := D.Words[D.Global(16)];
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v10,v11,kdDiv);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(v12);
    PC := 3267;
    D.Enter(14,D.Frame^);
    Exit;
  B3267:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Global(16)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3276;
    D.Enter(14,D.Frame^);
    Exit;
  B3276:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Token(0,17);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 3286;
    D.Invoke(D.Target(1),5);
    Exit;
  B3286:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(10);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 3294;
    D.Enter(16,D.Frame^);
    Exit;
  B3294:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B3295, B3311, B3322, B3335, B3345, B3363, B3380, B3401, B3410, B3411, B3417;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      3295: goto B3295;
      3311: goto B3311;
      3322: goto B3322;
      3335: goto B3335;
      3345: goto B3345;
      3363: goto B3363;
      3380: goto B3380;
      3401: goto B3401;
      3410: goto B3410;
      3411: goto B3411;
      3417: goto B3417;
    else D.Trap('invalid continuation') end;
  B3295:
    D.Reserve(2);
    v1 := D.Words[D.Global(9)];
    v2 := D.Check(Int64(v1)+31);
    v3 := SarLongInt(v2,5 and 31);
    v4 := D.Words[D.Global(10)];
    v5 := LongInt(Int64(v3) * (v4));
    D.Words[D.Global(3)] := v5;
    v6 := D.Global(2);
    v7 := D.Words[D.Global(3)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3311;
    D.Invoke(D.Target(6),4);
    Exit;
  B3311:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3335); goto B3335 end else begin D.Step(3322); goto B3322 end;
  B3322:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(3322); goto B3322 end else begin D.Step(3335); goto B3335 end;
  B3335:
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,20);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 3345;
    D.Invoke(D.Target(1),5);
    Exit;
  B3345:
    D.Words[D.Global(28)] := 0;
    D.Words[D.Global(27)] := 0;
    D.Words[D.Global(29)] := 0;
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(16)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 3363;
    D.Enter(14,D.Frame^);
    Exit;
  B3363:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(16)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    v5 := D.Words[D.Global(13)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Global(16)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v6,v7,kdDiv);
    v9 := D.Words[D.Global(13)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := D.Words[D.Global(16)];
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v10,v11,kdDiv);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 3380;
    D.Enter(14,D.Frame^);
    Exit;
  B3380:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(16)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    v5 := D.Words[D.Global(13)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Global(16)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v6,v7,kdDiv);
    v9 := LongInt(Int64(v8) - (1));
    v10 := D.Words[D.Global(13)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := D.Words[D.Global(16)];
    if v12=0 then D.Trap('division by zero');
    v13 := KronosDivide(v11,v12,kdDiv);
    v14 := LongInt(Int64(v13) - (1));
    D.ResultWord(v4);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(v14);
    PC := 3401;
    D.Enter(14,D.Frame^);
    Exit;
  B3401:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Global(16)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3410;
    D.Enter(14,D.Frame^);
    Exit;
  B3410:
    PC := 3411;
    D.Enter(12,D.Frame^);
    Exit;
  B3411:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3417;
    D.Invoke(D.Target(6),5);
    Exit;
  B3417:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B3418, B3429, B3438, B3445, B3454, B3461, B3465, B3472, B3553;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37: LongInt;
  begin
    case PC of
      3418: goto B3418;
      3429: goto B3429;
      3438: goto B3438;
      3445: goto B3445;
      3454: goto B3454;
      3461: goto B3461;
      3465: goto B3465;
      3472: goto B3472;
      3553: goto B3553;
    else D.Trap('invalid continuation') end;
  B3418:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+9)] := v3;
    PC := 3429;
    D.Invoke(D.Target(8),1);
    Exit;
  B3429:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Pool()+29;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 3438;
    D.Invoke(D.Target(8),4);
    Exit;
  B3438:
    v1 := D.Pool()+29;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 3445;
    D.Invoke(D.Target(8),13);
    Exit;
  B3445:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(3072);
    PC := 3454;
    D.Invoke(D.Target(8),11);
    Exit;
  B3454:
    v1 := D.Pool()+29;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 3461;
    D.Invoke(D.Target(8),13);
    Exit;
  B3461:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 3465;
    D.Invoke(D.Target(8),2);
    Exit;
  B3465:
    v1 := D.Pool()+29;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 3472;
    D.Invoke(D.Target(8),13);
    Exit;
  B3472:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Global(16)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v4,v5,kdDiv);
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Global(16)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v9,v10,kdDiv);
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+7)] := v12;
    D.Words[D.Global(7)] := 0;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := LongInt(Int64(v13) - (1));
    D.Words[D.Global(8)] := v14;
    D.Words[D.Global(5)] := 0;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := LongInt(Int64(v15) - (1));
    D.Words[D.Global(6)] := v16;
    v17 := D.Words[D.Global(5)];
    v18 := LongInt(Int64(v16) - (v17));
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Global(9)] := v19;
    v20 := D.Words[D.Global(8)];
    v21 := D.Words[D.Global(7)];
    v22 := LongInt(Int64(v20) - (v21));
    v23 := LongInt(Int64(v22) + (1));
    D.Words[D.Global(10)] := v23;
    v24 := D.Words[D.Global(18)];
    v25 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v24)+1)] := v25;
    v26 := D.Words[D.Global(18)];
    v27 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v26)+0)] := v27;
    v28 := D.Words[D.Global(18)];
    v29 := D.Words[D.Check(Int64(v28)+0)];
    v30 := D.Check(Int64(v29)+31);
    v31 := SarLongInt(v30,5 and 31);
    D.Words[D.Check(Int64(v28)+2)] := v31;
    v32 := D.Words[D.Global(18)];
    v33 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v32)+3)] := v33;
    v34 := D.Words[D.Global(18)];
    v35 := -(1);
    D.Words[D.Check(Int64(v34)+4)] := v35;
    v36 := D.Token(0,19);
    D.Words[D.Global(15)] := v36;
    v37 := -(1);
    D.Words[D.Global(21)] := v37;
    PC := 3553;
    D.Enter(21,D.Frame^);
    Exit;
  B3553:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3554;
  begin
    case PC of
      3554: goto B3554;
    else D.Trap('invalid continuation') end;
  B3554:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(19)] := 2147483520;
    D.Words[D.Global(24)] := 0;
    D.Words[D.Global(25)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    88..150: Routine4;
    176..323: Routine5;
    324..931: Routine6;
    932..961: Routine7;
    963..1303: Routine8;
    1306..1370: Routine9;
    1371..1406: Routine10;
    1407..1417: Routine11;
    1431..1872: Routine12;
    1873..2500: Routine13;
    2501..2573: Routine1;
    2574..2574: Routine2;
    2579..2780: Routine14;
    2785..2888: Routine15;
    2889..2927: Routine16;
    2928..3046: Routine17;
    3047..3095: Routine18;
    3096..3172: Routine19;
    3173..3294: Routine20;
    3295..3417: Routine21;
    3418..3553: Routine3;
    3554..3554: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
