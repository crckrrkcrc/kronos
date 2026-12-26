unit ExAot623_pedTopology;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.1/pedTopology.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init623(var Image: TCodeModule);
procedure Run623(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init623(var Image: TCodeModule);
  const DataBytes: array[0..151] of Byte = (
    112,101,100,84,111,112,111,108,111,103,121,0,237,12,0,0,216,1,0,0,232,1,0,0,8,4,0,0,47,4,0,0,
    62,4,0,0,113,4,0,0,199,4,0,0,77,4,0,0,16,5,0,0,175,7,0,0,175,8,0,0,175,9,0,0,
    88,10,0,0,180,10,0,0,204,6,0,0,194,11,0,0,12,7,0,0,140,0,0,0,86,1,0,0,16,2,0,0,
    223,2,0,0,64,3,0,0,116,3,0,0,130,5,0,0,75,6,0,0,124,7,0,0,136,7,0,0,157,7,0,0,
    136,9,0,0,157,9,0,0,134,10,0,0,243,10,0,0,0,11,0,0,13,11,0,0);

  begin with Image do begin
    Name := 'pedTopology'; Path := Name+'.pas';
    Pool := 3; Procs := 35; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 51; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 736;
    Imports[1].Target := 854;
    Imports[2].Target := 55;
    Imports[3].Target := 853;
    Imports[4].Target := 620;
  end end;

procedure Run623(var PC: Integer; const D: TDirectContext);
  procedure Routine18;
  label B140, B153, B166, B182, B192, B205, B215, B229, B234, B236, B241, B243, B248, B250, B255, B257, B264, B268, B275, B279, B286, B290, B297, B301, B304, B310;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      140: goto B140;
      153: goto B153;
      166: goto B166;
      182: goto B182;
      192: goto B192;
      205: goto B205;
      215: goto B215;
      229: goto B229;
      234: goto B234;
      236: goto B236;
      241: goto B241;
      243: goto B243;
      248: goto B248;
      250: goto B250;
      255: goto B255;
      257: goto B257;
      264: goto B264;
      268: goto B268;
      275: goto B275;
      279: goto B279;
      286: goto B286;
      290: goto B290;
      297: goto B297;
      301: goto B301;
      304: goto B304;
      310: goto B310;
    else D.Trap('invalid continuation') end;
  B140:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(192); goto B192 end else begin D.Step(153); goto B153 end;
  B153:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Global(5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(182); goto B182 end else begin D.Step(166); goto B166 end;
  B166:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := v8 or (2);
    D.Words[D.Check(Int64(v7)+2)] := v9;
    begin D.Step(229); goto B229 end;
  B182:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    begin D.Step(229); goto B229 end;
  B192:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Global(5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(215); goto B215 end else begin D.Step(205); goto B205 end;
  B205:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    begin D.Step(229); goto B229 end;
  B215:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := v8 or (2);
    D.Words[D.Check(Int64(v7)+2)] := v9;
    begin D.Step(229); goto B229 end;
  B229:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(236); goto B236 end else begin D.Step(234); goto B234 end;
  B234:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(236); goto B236 end;
  B236:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(243); goto B243 end else begin D.Step(241); goto B241 end;
  B241:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(243); goto B243 end;
  B243:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(250); goto B250 end else begin D.Step(248); goto B248 end;
  B248:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(250); goto B250 end;
  B250:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(257); goto B257 end else begin D.Step(255); goto B255 end;
  B255:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(257); goto B257 end;
  B257:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(268); goto B268 end else begin D.Step(264); goto B264 end;
  B264:
    D.Words[D.Check(D.Frame^+5)] := 65535;
    begin D.Step(268); goto B268 end;
  B268:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(279); goto B279 end else begin D.Step(275); goto B275 end;
  B275:
    D.Words[D.Check(D.Frame^+6)] := 65535;
    begin D.Step(279); goto B279 end;
  B279:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(290); goto B290 end else begin D.Step(286); goto B286 end;
  B286:
    D.Words[D.Check(D.Frame^+7)] := 65535;
    begin D.Step(290); goto B290 end;
  B290:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(301); goto B301 end else begin D.Step(297); goto B297 end;
  B297:
    D.Words[D.Check(D.Frame^+8)] := 65535;
    begin D.Step(301); goto B301 end;
  B301:
    v1 := D.Words[D.Global(13)];
    if v1=0 then begin D.Step(310); goto B310 end else begin D.Step(304); goto B304 end;
  B304:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 or (1);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(310); goto B310 end;
  B310:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(RorDWord(Cardinal(v3),12 and 31));
    v5 := D.Words[D.Global(8)];
    v6 := LongInt(RolDWord(Cardinal(v5),12 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Global(7)];
    v9 := LongInt(RolDWord(Cardinal(v8),4 and 31));
    v10 := LongInt(Int64(v7) + (v9));
    Inc(D.Words[D.Check(v2)],v10);
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := LongInt(RolDWord(Cardinal(v13),16 and 31));
    v15 := LongInt(Int64(v12) + (v14));
    D.Words[D.Check(Int64(v11)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := LongInt(RolDWord(Cardinal(v18),16 and 31));
    v20 := LongInt(Int64(v17) + (v19));
    D.Words[D.Check(Int64(v16)+1)] := v20;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B342, B352, B355, B370, B410, B448;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      342: goto B342;
      352: goto B352;
      355: goto B355;
      370: goto B370;
      410: goto B410;
      448: goto B448;
    else D.Trap('invalid continuation') end;
  B342:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(355); goto B355 end else begin D.Step(352); goto B352 end;
  B352:
    D.Words[D.Global(15)] := 1;
    D.ReturnFrame();
    Exit;
  B355:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(RolDWord(Cardinal(v2),12 and 31));
    v4 := v3 and (4095);
    D.Words[D.Global(6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord((Cardinal(1)<32) and Odd(Cardinal(v6) shr (1 and 31)));
    if v7=0 then begin D.Step(410); goto B410 end else begin D.Step(370); goto B370 end;
  B370:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(21)];
    v4 := v2 and (v3);
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Global(2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(RorDWord(Cardinal(v8),16 and 31));
    v10 := D.Words[D.Global(21)];
    v11 := v9 and (v10);
    v12 := D.Words[D.Global(6)];
    v13 := LongInt(Int64(v11) + (v12));
    D.Words[D.Global(3)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Global(21)];
    v17 := v15 and (v16);
    v18 := D.Words[D.Global(6)];
    v19 := LongInt(Int64(v17) - (v18));
    D.Words[D.Global(4)] := v19;
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(RorDWord(Cardinal(v21),16 and 31));
    v23 := D.Words[D.Global(21)];
    v24 := v22 and (v23);
    v25 := D.Words[D.Global(6)];
    v26 := LongInt(Int64(v24) - (v25));
    D.Words[D.Global(5)] := v26;
    begin D.Step(448); goto B448 end;
  B410:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(21)];
    v4 := v2 and (v3);
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Global(2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(RorDWord(Cardinal(v8),16 and 31));
    v10 := D.Words[D.Global(21)];
    v11 := v9 and (v10);
    v12 := D.Words[D.Global(6)];
    v13 := LongInt(Int64(v11) + (v12));
    D.Words[D.Global(5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Global(21)];
    v17 := v15 and (v16);
    v18 := D.Words[D.Global(6)];
    v19 := LongInt(Int64(v17) - (v18));
    D.Words[D.Global(4)] := v19;
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(RorDWord(Cardinal(v21),16 and 31));
    v23 := D.Words[D.Global(21)];
    v24 := v22 and (v23);
    v25 := D.Words[D.Global(6)];
    v26 := LongInt(Int64(v24) - (v25));
    D.Words[D.Global(3)] := v26;
    begin D.Step(448); goto B448 end;
  B448:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(RorDWord(Cardinal(v2),12 and 31));
    v4 := v3 and (255);
    D.Words[D.Global(8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(RorDWord(Cardinal(v6),4 and 31));
    v8 := v7 and (255);
    D.Words[D.Global(7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := Ord((Cardinal(0)<32) and Odd(Cardinal(v10) shr (0 and 31)));
    D.Words[D.Global(13)] := v11;
    D.Words[D.Global(15)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B472, B487;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      472: goto B472;
      487: goto B487;
    else D.Trap('invalid continuation') end;
  B472:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Global(20)] := v4;
    v5 := -(1);
    D.Words[D.Global(16)] := v5;
    D.Words[D.Global(14)] := 0;
    PC := 487;
    D.Enter(2,D.Frame^);
    Exit;
  B487:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B488, B491, B492, B503, B509, B523, B527;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      488: goto B488;
      491: goto B491;
      492: goto B492;
      503: goto B503;
      509: goto B509;
      523: goto B523;
      527: goto B527;
    else D.Trap('invalid continuation') end;
  B488:
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(492); goto B492 end else begin D.Step(491); goto B491 end;
  B491:
    D.ReturnFrame();
    Exit;
  B492:
    v1 := D.Global(16);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(17)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(509); goto B509 end else begin D.Step(503); goto B503 end;
  B503:
    D.Words[D.Global(14)] := 1;
    D.Words[D.Global(15)] := 1;
    begin D.Step(523); goto B523 end;
  B509:
    D.Words[D.Global(14)] := 0;
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(16)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.ResultWord(v3);
    PC := 523;
    D.Enter(19,D.Frame^);
    Exit;
  B523:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(488); goto B488 end else begin D.Step(527); goto B527 end;
  B527:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B528, B538, B544, B546, B549, B555, B561, B574, B594, B596, B599, B612, B617, B631, B648, B659, B676, B695, B705, B718, B730;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      528: goto B528;
      538: goto B538;
      544: goto B544;
      546: goto B546;
      549: goto B549;
      555: goto B555;
      561: goto B561;
      574: goto B574;
      594: goto B594;
      596: goto B596;
      599: goto B599;
      612: goto B612;
      617: goto B617;
      631: goto B631;
      648: goto B648;
      659: goto B659;
      676: goto B676;
      695: goto B695;
      705: goto B705;
      718: goto B718;
      730: goto B730;
    else D.Trap('invalid continuation') end;
  B528:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(544); goto B544 end end else begin D.Step(538); goto B538 end;
  B538:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(544); goto B544 end;
  B544:
    v1 := D.Argument();
    if v1=0 then begin D.Step(549); goto B549 end else begin D.Step(546); goto B546 end;
  B546:
    D.Words[D.Global(16)] := 0;
    begin D.Step(549); goto B549 end;
  B549:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(596); goto B596 end else begin D.Step(555); goto B555 end;
  B555:
    v1 := D.Global(20);
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 561;
    D.Invoke(D.Target(4),1);
    Exit;
  B561:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v3)+3)] := 4;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 3;
    begin D.Step(574); goto B574 end;
  B574:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(574); goto B574 end else begin D.Step(594); goto B594 end;
  B594:
    begin D.Step(718); goto B718 end;
  B596:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(599); goto B599 end;
  B599:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(617); goto B617 end else begin D.Step(612); goto B612 end;
  B612:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(16)] := v1;
    begin D.Step(718); goto B718 end;
  B617:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(17)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v2,v4,kdMod);
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Global(16)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(599); goto B599 end else begin D.Step(631); goto B631 end;
  B631:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Global(16)] := v2;
    v3 := D.Check(D.Frame^+5);
    v4 := D.Words[D.Global(17)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := LongInt(Int64(3) * (v6));
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 648;
    D.Invoke(D.Target(4),1);
    Exit;
  B648:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(17)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(3) * (v4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 659;
    D.Invoke(D.Target(2),1);
    Exit;
  B659:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := Ord(v2 <= v6);
    if v7=0 then begin D.Step(695); goto B695 end else begin D.Step(676); goto B676 end;
  B676:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(676); goto B676 end else begin D.Step(695); goto B695 end;
  B695:
    v1 := D.Global(20);
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(3) * (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 705;
    D.Invoke(D.Target(4),3);
    Exit;
  B705:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := LongInt(Int64(v3) + (3));
    Inc(D.Words[D.Check(v4)],4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(20)] := v5;
    begin D.Step(718); goto B718 end;
  B718:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(16)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.ResultWord(v3);
    PC := 730;
    D.Enter(18,D.Frame^);
    Exit;
  B730:
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(15)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B735, B748, B751, B758, B759, B767, B778, B791, B810, B820, B831;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      735: goto B735;
      748: goto B748;
      751: goto B751;
      758: goto B758;
      759: goto B759;
      767: goto B767;
      778: goto B778;
      791: goto B791;
      810: goto B810;
      820: goto B820;
      831: goto B831;
    else D.Trap('invalid continuation') end;
  B735:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Global(20)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(751); goto B751 end else begin D.Step(748); goto B748 end;
  B748:
    D.Trap('TRAP 72');
    Exit;
  B751:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(759); goto B759 end else begin D.Step(758); goto B758 end;
  B758:
    D.ReturnFrame();
    Exit;
  B759:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(3) * (v2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 767;
    D.Invoke(D.Target(4),1);
    Exit;
  B767:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(17)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) * (3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 778;
    D.Invoke(D.Target(2),1);
    Exit;
  B778:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(810); goto B810 end else begin D.Step(791); goto B791 end;
  B791:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(791); goto B791 end else begin D.Step(810); goto B810 end;
  B810:
    v1 := D.Global(20);
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) * (3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 820;
    D.Invoke(D.Target(4),3);
    Exit;
  B820:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Global(17)];
    D.ResultWord(v5);
    PC := 831;
    D.Enter(1,D.Frame^);
    Exit;
  B831:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B832, B837, B838, B840, B841, B849, B852, B858, B861;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      832: goto B832;
      837: goto B837;
      838: goto B838;
      840: goto B840;
      841: goto B841;
      849: goto B849;
      852: goto B852;
      858: goto B858;
      861: goto B861;
    else D.Trap('invalid continuation') end;
  B832:
    D.Reserve(1);
    v1 := D.Words[D.Global(14)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(838); goto B838 end end else begin D.Step(837); goto B837 end;
  B837:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    begin D.Step(838); goto B838 end;
  B838:
    v1 := D.Argument();
    if v1=0 then begin D.Step(841); goto B841 end else begin D.Step(840); goto B840 end;
  B840:
    D.ReturnFrame();
    Exit;
  B841:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(852); goto B852 end else begin D.Step(849); goto B849 end;
  B849:
    D.Trap('TRAP 72');
    Exit;
  B852:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(861); goto B861 end else begin D.Step(858); goto B858 end;
  B858:
    D.Trap('TRAP 72');
    Exit;
  B861:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(16)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+2)] := 0;
    D.Words[D.Global(15)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B884, B896, B899, B912, B924, B927, B936, B944, B959, B971, B993, B1002, B1007, B1010, B1020, B1031;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      884: goto B884;
      896: goto B896;
      899: goto B899;
      912: goto B912;
      924: goto B924;
      927: goto B927;
      936: goto B936;
      944: goto B944;
      959: goto B959;
      971: goto B971;
      993: goto B993;
      1002: goto B1002;
      1007: goto B1007;
      1010: goto B1010;
      1020: goto B1020;
      1031: goto B1031;
    else D.Trap('invalid continuation') end;
  B884:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(20)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(899); goto B899 end else begin D.Step(896); goto B896 end;
  B896:
    D.Trap('TRAP 72');
    Exit;
  B899:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(936); goto B936 end else begin D.Step(912); goto B912 end;
  B912:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    if v4=0 then begin D.Step(927); goto B927 end else begin D.Step(924); goto B924 end;
  B924:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(927); goto B927 end;
  B927:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(912); goto B912 end else begin D.Step(936); goto B936 end;
  B936:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) * (3));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 944;
    D.Invoke(D.Target(4),1);
    Exit;
  B944:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1002); goto B1002 end else begin D.Step(959); goto B959 end;
  B959:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    if v4=0 then begin D.Step(993); goto B993 end else begin D.Step(971); goto B971 end;
  B971:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Global(20)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>65535) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*3);
    D.ForwardWords(v3,v6,3);
    v7 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(993); goto B993 end;
  B993:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(959); goto B959 end else begin D.Step(1002); goto B1002 end;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1010); goto B1010 end else begin D.Step(1007); goto B1007 end;
  B1007:
    D.Trap('TRAP 72');
    Exit;
  B1010:
    v1 := D.Global(20);
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) * (3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1020;
    D.Invoke(D.Target(4),3);
    Exit;
  B1020:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Global(17)];
    D.ResultWord(v5);
    PC := 1031;
    D.Enter(1,D.Frame^);
    Exit;
  B1031:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1032, B1043, B1049, B1051, B1056, B1070;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1032: goto B1032;
      1043: goto B1043;
      1049: goto B1049;
      1051: goto B1051;
      1056: goto B1056;
      1070: goto B1070;
    else D.Trap('invalid continuation') end;
  B1032:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(16)] := v2;
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1049); goto B1049 end end else begin D.Step(1043); goto B1043 end;
  B1043:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(1049); goto B1049 end;
  B1049:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1056); goto B1056 end else begin D.Step(1051); goto B1051 end;
  B1051:
    D.Words[D.Global(14)] := 1;
    D.Words[D.Global(15)] := 1;
    D.ReturnFrame();
    Exit;
  B1056:
    D.Words[D.Global(14)] := 0;
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(16)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.ResultWord(v3);
    PC := 1070;
    D.Enter(19,D.Frame^);
    Exit;
  B1070:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1071, B1081, B1085;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1071: goto B1071;
      1081: goto B1081;
      1085: goto B1085;
    else D.Trap('invalid continuation') end;
  B1071:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1081;
    D.Invoke(D.Target(5),6);
    Exit;
  B1081:
    D.Release(1);
    PC := 1085;
    D.Enter(20,D.Frame^);
    Exit;
  B1085:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1086, B1096, B1100;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1086: goto B1086;
      1096: goto B1096;
      1100: goto B1100;
    else D.Trap('invalid continuation') end;
  B1086:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1096;
    D.Invoke(D.Target(5),7);
    Exit;
  B1096:
    D.Release(1);
    PC := 1100;
    D.Enter(22,D.Frame^);
    Exit;
  B1100:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1101, B1125, B1136;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1101: goto B1101;
      1125: goto B1125;
      1136: goto B1136;
    else D.Trap('invalid continuation') end;
  B1101:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Global(10)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Global(9)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Global(10)];
    v14 := LongInt(Int64(v12) - (v13));
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := LongInt(Int64(v14) * (v15));
    v17 := Ord(v11 = v16);
    if v17=0 then begin D.ResultWord(0); begin D.Step(1136); goto B1136 end end else begin D.Step(1125); goto B1125 end;
  B1125:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(10)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := Ord(v5 = v10);
    D.ResultWord(v11);
    begin D.Step(1136); goto B1136 end;
  B1136:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1137, B1153, B1157, B1163, B1168, B1170, B1172, B1206, B1211, B1213, B1218, B1221;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      1137: goto B1137;
      1153: goto B1153;
      1157: goto B1157;
      1163: goto B1163;
      1168: goto B1168;
      1170: goto B1170;
      1172: goto B1172;
      1206: goto B1206;
      1211: goto B1211;
      1213: goto B1213;
      1218: goto B1218;
      1221: goto B1221;
    else D.Trap('invalid continuation') end;
  B1137:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(1172); goto B1172 end else begin D.Step(1153); goto B1153 end;
  B1153:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1172); goto B1172 end else begin D.Step(1157); goto B1157 end;
  B1157:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1170); goto B1170 end else begin D.Step(1163); goto B1163 end;
  B1163:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1170); goto B1170 end else begin D.Step(1168); goto B1168 end;
  B1168:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1170:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1172:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(v7) - (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) - (v14));
    D.Words[D.Check(D.Frame^+11)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := LongInt(Int64(v16) * (v17));
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v19) * (v20));
    v22 := LongInt(Int64(v18) + (v21));
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := LongInt(Int64(v22) - (v23));
    D.Words[D.Check(D.Frame^+12)] := v24;
    v25 := D.Words[D.Check(D.Frame^+11)];
    v26 := Ord(v25 >= 0);
    if v26=0 then begin D.Step(1213); goto B1213 end else begin D.Step(1206); goto B1206 end;
  B1206:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1213); goto B1213 end else begin D.Step(1211); goto B1211 end;
  B1211:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1213:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1221); goto B1221 end else begin D.Step(1218); goto B1218 end;
  B1218:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1221:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1223, B1239, B1243, B1245, B1279, B1284, B1286, B1291, B1294;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      1223: goto B1223;
      1239: goto B1239;
      1243: goto B1243;
      1245: goto B1245;
      1279: goto B1279;
      1284: goto B1284;
      1286: goto B1286;
      1291: goto B1291;
      1294: goto B1294;
    else D.Trap('invalid continuation') end;
  B1223:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(1245); goto B1245 end else begin D.Step(1239); goto B1239 end;
  B1239:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1245); goto B1245 end else begin D.Step(1243); goto B1243 end;
  B1243:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1245:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(v7) - (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) - (v14));
    D.Words[D.Check(D.Frame^+11)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := LongInt(Int64(v16) * (v17));
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v19) * (v20));
    v22 := LongInt(Int64(v18) + (v21));
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := LongInt(Int64(v22) - (v23));
    D.Words[D.Check(D.Frame^+12)] := v24;
    v25 := D.Words[D.Check(D.Frame^+11)];
    v26 := Ord(v25 > 0);
    if v26=0 then begin D.Step(1286); goto B1286 end else begin D.Step(1279); goto B1279 end;
  B1279:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1286); goto B1286 end else begin D.Step(1284); goto B1284 end;
  B1284:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1286:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1294); goto B1294 end else begin D.Step(1291); goto B1291 end;
  B1291:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1294:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1296, B1314, B1327, B1336, B1344, B1357, B1362, B1374;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      1296: goto B1296;
      1314: goto B1314;
      1327: goto B1327;
      1336: goto B1336;
      1344: goto B1344;
      1357: goto B1357;
      1362: goto B1362;
      1374: goto B1374;
    else D.Trap('invalid continuation') end;
  B1296:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := v6 or (v7);
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(1327); goto B1327 end else begin D.Step(1314); goto B1314 end;
  B1314:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  B1327:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1336;
    D.Enter(6,D.Frame^);
    Exit;
  B1336:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1357); goto B1357 end else begin D.Step(1344); goto B1344 end;
  B1344:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  B1357:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1374); goto B1374 end else begin D.Step(1362); goto B1362 end;
  B1362:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  B1374:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := -(v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v4) - (v7));
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) + (v14));
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := LongInt(Int64(v15) + (v16));
    v18 := RealBits(v17);
    v19 := RealBits(RealValue(v18) * RealValue(v18));
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v20) * (v20));
    v22 := D.Words[D.Check(D.Frame^+11)];
    v23 := LongInt(Int64(v22) * (v22));
    v24 := LongInt(Int64(v21) + (v23));
    v25 := RealBits(v24);
    if RealValue(v25)=0 then D.Trap('real division by zero');
    v26 := RealBits(RealValue(v19) / RealValue(v25));
    v27 := Trunc(RealValue(v26));
    D.ResultWord(v27);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1410, B1419, B1425, B1432, B1437, B1439, B1441, B1495, B1526, B1528, B1540, B1546, B1558, B1564, B1574, B1580, B1590, B1594, B1596, B1609;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36: LongInt;
  begin
    case PC of
      1410: goto B1410;
      1419: goto B1419;
      1425: goto B1425;
      1432: goto B1432;
      1437: goto B1437;
      1439: goto B1439;
      1441: goto B1441;
      1495: goto B1495;
      1526: goto B1526;
      1528: goto B1528;
      1540: goto B1540;
      1546: goto B1546;
      1558: goto B1558;
      1564: goto B1564;
      1574: goto B1574;
      1580: goto B1580;
      1590: goto B1590;
      1594: goto B1594;
      1596: goto B1596;
      1609: goto B1609;
    else D.Trap('invalid continuation') end;
  B1410:
    D.Reserve(3);
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Global(23)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1609); goto B1609 end else begin D.Step(1419); goto B1419 end;
  B1419:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(24)];
    v3 := v1 and (v2);
    if v3=0 then begin D.Step(1609); goto B1609 end else begin D.Step(1425); goto B1425 end;
  B1425:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1437); goto B1437 end end else begin D.Step(1432); goto B1432 end;
  B1432:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    D.ResultWord(v3);
    begin D.Step(1437); goto B1437 end;
  B1437:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1439); goto B1439 end;
  B1439:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1441:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(8) + (v1));
    v3 := D.Words[D.Global(25)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) * (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Global(2)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Global(5)];
    v10 := D.Words[D.Global(3)];
    v11 := LongInt(Int64(v9) - (v10));
    D.Words[D.Check(D.Frame^+6)] := v11;
    v12 := D.Words[D.Global(26)];
    v13 := D.Words[D.Global(3)];
    v14 := D.Words[D.Global(30)];
    v15 := LongInt(Int64(v13) - (v14));
    v16 := LongInt(Int64(v12) * (v15));
    v17 := D.Words[D.Global(27)];
    v18 := D.Words[D.Global(2)];
    v19 := D.Words[D.Global(28)];
    v20 := LongInt(Int64(v18) - (v19));
    v21 := LongInt(Int64(v17) * (v20));
    v22 := LongInt(Int64(v16) - (v21));
    v23 := Ord(v22 >= 0);
    v24 := D.Words[D.Global(26)];
    v25 := D.Words[D.Global(5)];
    v26 := D.Words[D.Global(30)];
    v27 := LongInt(Int64(v25) - (v26));
    v28 := LongInt(Int64(v24) * (v27));
    v29 := D.Words[D.Global(27)];
    v30 := D.Words[D.Global(4)];
    v31 := D.Words[D.Global(28)];
    v32 := LongInt(Int64(v30) - (v31));
    v33 := LongInt(Int64(v29) * (v32));
    v34 := LongInt(Int64(v28) - (v33));
    v35 := Ord(v34 >= 0);
    v36 := Ord(v23 <> v35);
    if v36=0 then begin D.ResultWord(0); begin D.Step(1526); goto B1526 end end else begin D.Step(1495); goto B1495 end;
  B1495:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(30)];
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v1) * (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Global(28)];
    v8 := D.Words[D.Global(2)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v6) * (v9));
    v11 := LongInt(Int64(v5) - (v10));
    v12 := Ord(v11 >= 0);
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Global(31)];
    v15 := D.Words[D.Global(3)];
    v16 := LongInt(Int64(v14) - (v15));
    v17 := LongInt(Int64(v13) * (v16));
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Global(29)];
    v20 := D.Words[D.Global(2)];
    v21 := LongInt(Int64(v19) - (v20));
    v22 := LongInt(Int64(v18) * (v21));
    v23 := LongInt(Int64(v17) - (v22));
    v24 := Ord(v23 >= 0);
    v25 := Ord(v12 <> v24);
    D.ResultWord(v25);
    begin D.Step(1526); goto B1526 end;
  B1526:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1594); goto B1594 end end else begin D.Step(1528); goto B1528 end;
  B1528:
    v1 := D.Words[D.Global(28)];
    D.Store(v1);
    v2 := D.Words[D.Global(30)];
    v3 := D.Words[D.Global(29)];
    v4 := D.Words[D.Global(31)];
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1540;
    D.Enter(9,D.Frame^);
    Exit;
  B1540:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1594); goto B1594 end end else begin D.Step(1546); goto B1546 end;
  B1546:
    v1 := D.Words[D.Global(28)];
    D.Store(v1);
    v2 := D.Words[D.Global(30)];
    v3 := D.Words[D.Global(29)];
    v4 := D.Words[D.Global(31)];
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1558;
    D.Enter(9,D.Frame^);
    Exit;
  B1558:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1594); goto B1594 end end else begin D.Step(1564); goto B1564 end;
  B1564:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(28)];
    v6 := D.Words[D.Global(30)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1574;
    D.Enter(9,D.Frame^);
    Exit;
  B1574:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1594); goto B1594 end end else begin D.Step(1580); goto B1580 end;
  B1580:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(29)];
    v6 := D.Words[D.Global(31)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1590;
    D.Enter(9,D.Frame^);
    Exit;
  B1590:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    D.ResultWord(v3);
    begin D.Step(1594); goto B1594 end;
  B1594:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1609); goto B1609 end else begin D.Step(1596); goto B1596 end;
  B1596:
    D.Words[D.Global(22)] := 1;
    v1 := D.Words[D.Global(17)];
    D.Words[D.Global(18)] := v1;
    v2 := D.Words[D.Global(16)];
    D.Words[D.Global(19)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1609:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1611, B1627, B1628, B1647, B1651, B1690, B1718, B1722, B1727, B1728, B1733, B1734;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      1611: goto B1611;
      1627: goto B1627;
      1628: goto B1628;
      1647: goto B1647;
      1651: goto B1651;
      1690: goto B1690;
      1718: goto B1718;
      1722: goto B1722;
      1727: goto B1727;
      1728: goto B1728;
      1733: goto B1733;
      1734: goto B1734;
    else D.Trap('invalid continuation') end;
  B1611:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1628); goto B1628 end else begin D.Step(1627); goto B1627 end;
  B1627:
    D.ReturnFrame();
    Exit;
  B1628:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>65535) then D.Trap('range');
    v7 := D.Check(Int64(v3)+Int64(v6)*3);
    D.Words[D.Check(D.Frame^+9)] := v7;
    begin D.Step(1647); goto B1647 end;
  B1647:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1728); goto B1728 end else begin D.Step(1651); goto B1651 end;
  B1651:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(21)];
    v4 := v2 and (v3);
    v5 := D.Words[D.Global(11)];
    v6 := Ord(v4 <= v5);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(RorDWord(Cardinal(v8),16 and 31));
    v10 := D.Words[D.Global(21)];
    v11 := v9 and (v10);
    v12 := D.Words[D.Global(12)];
    v13 := Ord(v11 <= v12);
    v14 := v6 and (v13);
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Global(21)];
    v18 := v16 and (v17);
    v19 := D.Words[D.Global(9)];
    v20 := Ord(v18 >= v19);
    v21 := v14 and (v20);
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := LongInt(RorDWord(Cardinal(v23),16 and 31));
    v25 := D.Words[D.Global(21)];
    v26 := v24 and (v25);
    v27 := D.Words[D.Global(10)];
    v28 := Ord(v26 >= v27);
    v29 := v21 and (v28);
    if v29=0 then begin D.Step(1728); goto B1728 end else begin D.Step(1690); goto B1690 end;
  B1690:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Global(20)] := v3;
    D.Words[D.Global(14)] := 0;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := KronosDivide(v6,3,kdDiv);
    D.Words[D.Global(16)] := v7;
    v8 := D.Words[D.Global(20)];
    v9 := D.Words[D.Global(16)];
    if (v9<0) or (v9>65535) then D.Trap('range');
    v10 := D.Check(Int64(v8)+Int64(v9)*3);
    D.ResultWord(v10);
    PC := 1718;
    D.Enter(19,D.Frame^);
    Exit;
  B1718:
    v1 := D.Words[D.Global(32)];
    D.Store(v1);
    PC := 1722;
    D.IndirectCall();
    Exit;
  B1722:
    v1 := D.Argument();
    D.Words[D.Global(33)] := v1;
    if v1=0 then begin D.Step(1728); goto B1728 end else begin D.Step(1727); goto B1727 end;
  B1727:
    D.ReturnFrame();
    Exit;
  B1728:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1734); goto B1734 end else begin D.Step(1733); goto B1733 end;
  B1733:
    D.ReturnFrame();
    Exit;
  B1734:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1647); goto B1647 end;
  end;
  procedure Routine15;
  label B1740, B1749, B1755, B1760, B1766, B1784, B1794, B1803;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1740: goto B1740;
      1749: goto B1749;
      1755: goto B1755;
      1760: goto B1760;
      1766: goto B1766;
      1784: goto B1784;
      1794: goto B1794;
      1803: goto B1803;
    else D.Trap('invalid continuation') end;
  B1740:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Global(11)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1755); goto B1755 end else begin D.Step(1749); goto B1749 end;
  B1749:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(11)];
    D.Words[D.Global(9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(11)] := v3;
    begin D.Step(1755); goto B1755 end;
  B1755:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1766); goto B1766 end else begin D.Step(1760); goto B1760 end;
  B1760:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(12)];
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(12)] := v3;
    begin D.Step(1766); goto B1766 end;
  B1766:
    D.Words[D.Global(33)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(32)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1803); goto B1803 end else begin D.Step(1784); goto B1784 end;
  B1784:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v4);
    PC := 1794;
    D.Enter(25,D.Frame^);
    Exit;
  B1794:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1784); goto B1784 end else begin D.Step(1803); goto B1803 end;
  B1803:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1804, B1861, B1867, B1874, B1880, B1901;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1804: goto B1804;
      1861: goto B1861;
      1867: goto B1867;
      1874: goto B1874;
      1880: goto B1880;
      1901: goto B1901;
    else D.Trap('invalid continuation') end;
  B1804:
    D.SaveValues();
    D.Words[D.Global(22)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(23)] := v1;
    D.Words[D.Global(24)] := 0;
    v2 := D.Global(24);
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v2);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(25)] := v5;
    v6 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v6)],8);
    v7 := D.Words[D.Global(9)];
    D.Words[D.Global(28)] := v7;
    v8 := D.Words[D.Global(11)];
    D.Words[D.Global(29)] := v8;
    v9 := D.Words[D.Global(10)];
    D.Words[D.Global(30)] := v9;
    v10 := D.Words[D.Global(12)];
    D.Words[D.Global(31)] := v10;
    v11 := D.Words[D.Global(29)];
    v12 := D.Words[D.Global(28)];
    v13 := LongInt(Int64(v11) - (v12));
    D.Words[D.Global(26)] := v13;
    v14 := D.Words[D.Global(31)];
    v15 := D.Words[D.Global(30)];
    v16 := LongInt(Int64(v14) - (v15));
    D.Words[D.Global(27)] := v16;
    v17 := D.Words[D.Global(28)];
    v18 := D.Words[D.Global(29)];
    v19 := Ord(v17 > v18);
    if v19=0 then begin D.Step(1867); goto B1867 end else begin D.Step(1861); goto B1861 end;
  B1861:
    v1 := D.Words[D.Global(29)];
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Global(28)];
    D.Words[D.Global(11)] := v2;
    begin D.Step(1867); goto B1867 end;
  B1867:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Global(31)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1880); goto B1880 end else begin D.Step(1874); goto B1874 end;
  B1874:
    v1 := D.Words[D.Global(31)];
    D.Words[D.Global(10)] := v1;
    v2 := D.Words[D.Global(30)];
    D.Words[D.Global(12)] := v2;
    begin D.Step(1880); goto B1880 end;
  B1880:
    v1 := D.Global(9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Global(10);
    v4 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v3)],v4);
    v5 := D.Global(11);
    v6 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Global(12);
    v8 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v7)],v8);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Token(0,24);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1901;
    D.Enter(15,D.Frame^);
    Exit;
  B1901:
    v1 := D.Words[D.Global(28)];
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Global(29)];
    D.Words[D.Global(11)] := v2;
    v3 := D.Words[D.Global(30)];
    D.Words[D.Global(10)] := v3;
    v4 := D.Words[D.Global(31)];
    D.Words[D.Global(12)] := v4;
    v5 := D.Words[D.Global(22)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1916, B1918, B1927;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1916: goto B1916;
      1918: goto B1918;
      1927: goto B1927;
    else D.Trap('invalid continuation') end;
  B1916:
    D.SaveValues();
    PC := 1918;
    D.Enter(5,D.Frame^);
    Exit;
  B1918:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(5)] := v4;
    PC := 1927;
    D.Enter(4,D.Frame^);
    Exit;
  B1927:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1928;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1928: goto B1928;
    else D.Trap('invalid continuation') end;
  B1928:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Global(16)];
    v4 := SarLongInt(v3,5 and 31);
    if (v4<0) or (v4>499) then D.Trap('range');
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(16)];
    v7 := v6 and (31);
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := D.Check(v5);
    if Cardinal(v7)>31 then D.Trap('set element');
    D.Words[v8] := D.Words[v8] or (1 shl v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1949;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1949: goto B1949;
    else D.Trap('invalid continuation') end;
  B1949:
    v1 := D.Words[D.Global(16)];
    v2 := v1 and (31);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := D.Words[D.Global(16)];
    v6 := SarLongInt(v5,5 and 31);
    if (v6<0) or (v6>499) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v7) shr (v2 and 31)));
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1967, B1980, B1985, B1987, B1993, B2010, B2021, B2025, B2032, B2036, B2041, B2043, B2046, B2051, B2053, B2061, B2072, B2079, B2083, B2088, B2090, B2094, B2099, B2104, B2112, B2120, B2124, B2129, B2134, B2142, B2150, B2159, B2164, B2166, B2169, B2171, B2173, B2175, B2176, B2178, B2184, B2186, B2188, B2190, B2194, B2196, B2198, B2199, B2200, B2202, B2204, B2221;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1967: goto B1967;
      1980: goto B1980;
      1985: goto B1985;
      1987: goto B1987;
      1993: goto B1993;
      2010: goto B2010;
      2021: goto B2021;
      2025: goto B2025;
      2032: goto B2032;
      2036: goto B2036;
      2041: goto B2041;
      2043: goto B2043;
      2046: goto B2046;
      2051: goto B2051;
      2053: goto B2053;
      2061: goto B2061;
      2072: goto B2072;
      2079: goto B2079;
      2083: goto B2083;
      2088: goto B2088;
      2090: goto B2090;
      2094: goto B2094;
      2099: goto B2099;
      2104: goto B2104;
      2112: goto B2112;
      2120: goto B2120;
      2124: goto B2124;
      2129: goto B2129;
      2134: goto B2134;
      2142: goto B2142;
      2150: goto B2150;
      2159: goto B2159;
      2164: goto B2164;
      2166: goto B2166;
      2169: goto B2169;
      2171: goto B2171;
      2173: goto B2173;
      2175: goto B2175;
      2176: goto B2176;
      2178: goto B2178;
      2184: goto B2184;
      2186: goto B2186;
      2188: goto B2188;
      2190: goto B2190;
      2194: goto B2194;
      2196: goto B2196;
      2198: goto B2198;
      2199: goto B2199;
      2200: goto B2200;
      2202: goto B2202;
      2204: goto B2204;
      2221: goto B2221;
    else D.Trap('invalid continuation') end;
  B1967:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Reserve(500);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1987); goto B1987 end else begin D.Step(1980); goto B1980 end;
  B1980:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1987); goto B1987 end else begin D.Step(1985); goto B1985 end;
  B1985:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1987:
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 499;
    begin D.Step(1993); goto B1993 end;
  B1993:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>499) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1993); goto B1993 end else begin D.Step(2010); goto B2010 end;
  B2010:
    D.Words[D.Check(D.Frame^+14)] := 0;
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 2021;
    D.Enter(1,D.Frame^);
    Exit;
  B2021:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2178); goto B2178 end else begin D.Step(2025); goto B2025 end;
  B2025:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2166); goto B2166 end else begin D.Step(2032); goto B2032 end;
  B2032:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2166); goto B2166 end else begin D.Step(2036); goto B2036 end;
  B2036:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2166); goto B2166 end else begin D.Step(2041); goto B2041 end;
  B2041:
    PC := 2043;
    D.Enter(28,D.Frame^);
    Exit;
  B2043:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2166); goto B2166 end else begin D.Step(2046); goto B2046 end;
  B2046:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2051;
    D.Enter(8,D.Frame^);
    Exit;
  B2051:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2166); goto B2166 end else begin D.Step(2053); goto B2053 end;
  B2053:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(9)];
    v6 := D.Words[D.Global(10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2061;
    D.Enter(6,D.Frame^);
    Exit;
  B2061:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(2)];
    D.Store(v2);
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(11)];
    v7 := D.Words[D.Global(12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2072;
    D.Enter(6,D.Frame^);
    Exit;
  B2072:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2090); goto B2090 end else begin D.Step(2079); goto B2079 end;
  B2079:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2090); goto B2090 end else begin D.Step(2083); goto B2083 end;
  B2083:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2166); goto B2166 end else begin D.Step(2088); goto B2088 end;
  B2088:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2090:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2120); goto B2120 end else begin D.Step(2094); goto B2094 end;
  B2094:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2166); goto B2166 end else begin D.Step(2099); goto B2099 end;
  B2099:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2112); goto B2112 end else begin D.Step(2104); goto B2104 end;
  B2104:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Global(10)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 1;
    begin D.Step(2166); goto B2166 end;
  B2112:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Global(10)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 1;
    begin D.Step(2166); goto B2166 end;
  B2120:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2150); goto B2150 end else begin D.Step(2124); goto B2124 end;
  B2124:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2166); goto B2166 end else begin D.Step(2129); goto B2129 end;
  B2129:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2142); goto B2142 end else begin D.Step(2134); goto B2134 end;
  B2134:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Global(11)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Global(12)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 1;
    begin D.Step(2166); goto B2166 end;
  B2142:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(11)] := v1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Global(12)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 1;
    begin D.Step(2166); goto B2166 end;
  B2150:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v3 < 0);
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2166); goto B2166 end else begin D.Step(2159); goto B2159 end;
  B2159:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2166); goto B2166 end else begin D.Step(2164); goto B2164 end;
  B2164:
    D.Words[D.Check(D.Frame^+13)] := 1;
    begin D.Step(2166); goto B2166 end;
  B2166:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(2175); goto B2175 end else begin D.Step(2169); goto B2169 end;
  B2169:
    PC := 2171;
    D.Enter(27,D.Frame^);
    Exit;
  B2171:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2173;
    D.Enter(1,D.Frame^);
    Exit;
  B2173:
    begin D.Step(2021); goto B2021 end;
  B2175:
    PC := 2176;
    D.Enter(2,D.Frame^);
    Exit;
  B2176:
    begin D.Step(2021); goto B2021 end;
  B2178:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2184;
    D.Enter(17,D.Frame^);
    Exit;
  B2184:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2188); goto B2188 end else begin D.Step(2186); goto B2186 end;
  B2186:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2190;
    D.Enter(1,D.Frame^);
    Exit;
  B2190:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2202); goto B2202 end else begin D.Step(2194); goto B2194 end;
  B2194:
    PC := 2196;
    D.Enter(28,D.Frame^);
    Exit;
  B2196:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2199); goto B2199 end else begin D.Step(2198); goto B2198 end;
  B2198:
    PC := 2199;
    D.Enter(5,D.Frame^);
    Exit;
  B2199:
    PC := 2200;
    D.Enter(2,D.Frame^);
    Exit;
  B2200:
    begin D.Step(2190); goto B2190 end;
  B2202:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2204;
    D.Enter(1,D.Frame^);
    Exit;
  B2204:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Global(10)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(11)];
    D.Words[D.Global(4)] := v3;
    v4 := D.Words[D.Global(12)];
    D.Words[D.Global(5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Global(8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(6)] := v6;
    D.Words[D.Global(7)] := 0;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(13)] := v7;
    PC := 2221;
    D.Enter(4,D.Frame^);
    Exit;
  B2221:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B2223, B2232, B2237, B2238, B2240, B2244, B2249, B2254, B2256, B2264, B2275, B2282, B2286, B2323, B2333, B2342, B2344, B2354, B2363, B2365, B2369, B2374, B2380, B2382, B2388, B2390, B2394, B2399, B2405, B2407, B2413, B2415, B2424, B2429, B2432, B2435, B2436, B2437, B2439;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      2223: goto B2223;
      2232: goto B2232;
      2237: goto B2237;
      2238: goto B2238;
      2240: goto B2240;
      2244: goto B2244;
      2249: goto B2249;
      2254: goto B2254;
      2256: goto B2256;
      2264: goto B2264;
      2275: goto B2275;
      2282: goto B2282;
      2286: goto B2286;
      2323: goto B2323;
      2333: goto B2333;
      2342: goto B2342;
      2344: goto B2344;
      2354: goto B2354;
      2363: goto B2363;
      2365: goto B2365;
      2369: goto B2369;
      2374: goto B2374;
      2380: goto B2380;
      2382: goto B2382;
      2388: goto B2388;
      2390: goto B2390;
      2394: goto B2394;
      2399: goto B2399;
      2405: goto B2405;
      2407: goto B2407;
      2413: goto B2413;
      2415: goto B2415;
      2424: goto B2424;
      2429: goto B2429;
      2432: goto B2432;
      2435: goto B2435;
      2436: goto B2436;
      2437: goto B2437;
      2439: goto B2439;
    else D.Trap('invalid continuation') end;
  B2223:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Global(11)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2238); goto B2238 end else begin D.Step(2232); goto B2232 end;
  B2232:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2238); goto B2238 end else begin D.Step(2237); goto B2237 end;
  B2237:
    D.ReturnFrame();
    Exit;
  B2238:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2240;
    D.Enter(1,D.Frame^);
    Exit;
  B2240:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2439); goto B2439 end else begin D.Step(2244); goto B2244 end;
  B2244:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(2436); goto B2436 end else begin D.Step(2249); goto B2249 end;
  B2249:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2254;
    D.Enter(8,D.Frame^);
    Exit;
  B2254:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2436); goto B2436 end else begin D.Step(2256); goto B2256 end;
  B2256:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(9)];
    v6 := D.Words[D.Global(10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2264;
    D.Enter(7,D.Frame^);
    Exit;
  B2264:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Global(2)];
    D.Store(v2);
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(11)];
    v7 := D.Words[D.Global(12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2275;
    D.Enter(7,D.Frame^);
    Exit;
  B2275:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2365); goto B2365 end else begin D.Step(2282); goto B2282 end;
  B2282:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2365); goto B2365 end else begin D.Step(2286); goto B2286 end;
  B2286:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Global(9)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v3) * (v6));
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Global(10)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.Words[D.Global(3)];
    v12 := D.Words[D.Global(10)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := LongInt(Int64(v10) * (v13));
    v15 := LongInt(Int64(v7) + (v14));
    D.Words[D.Check(D.Frame^+6)] := v15;
    v16 := D.Words[D.Global(2)];
    v17 := D.Words[D.Global(11)];
    v18 := LongInt(Int64(v16) - (v17));
    v19 := D.Words[D.Global(2)];
    v20 := D.Words[D.Global(11)];
    v21 := LongInt(Int64(v19) - (v20));
    v22 := LongInt(Int64(v18) * (v21));
    v23 := D.Words[D.Global(3)];
    v24 := D.Words[D.Global(12)];
    v25 := LongInt(Int64(v23) - (v24));
    v26 := D.Words[D.Global(3)];
    v27 := D.Words[D.Global(12)];
    v28 := LongInt(Int64(v26) - (v27));
    v29 := LongInt(Int64(v25) * (v28));
    v30 := LongInt(Int64(v22) + (v29));
    D.Words[D.Check(D.Frame^+7)] := v30;
    v31 := D.Words[D.Check(D.Frame^+6)];
    v32 := D.Words[D.Check(D.Frame^+7)];
    v33 := Ord(v31 < v32);
    if v33=0 then begin D.Step(2344); goto B2344 end else begin D.Step(2323); goto B2323 end;
  B2323:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Global(9)];
    v6 := D.Words[D.Global(10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2333;
    D.Enter(26,D.Frame^);
    Exit;
  B2333:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Global(12)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(5)] := v4;
    PC := 2342;
    D.Enter(4,D.Frame^);
    Exit;
  B2342:
    begin D.Step(2436); goto B2436 end;
  B2344:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Global(11)];
    v6 := D.Words[D.Global(12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2354;
    D.Enter(26,D.Frame^);
    Exit;
  B2354:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Global(10)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(5)] := v4;
    PC := 2363;
    D.Enter(4,D.Frame^);
    Exit;
  B2363:
    begin D.Step(2436); goto B2436 end;
  B2365:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2390); goto B2390 end else begin D.Step(2369); goto B2369 end;
  B2369:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2382); goto B2382 end else begin D.Step(2374); goto B2374 end;
  B2374:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2380;
    D.Enter(26,D.Frame^);
    Exit;
  B2380:
    begin D.Step(2436); goto B2436 end;
  B2382:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2388;
    D.Enter(26,D.Frame^);
    Exit;
  B2388:
    begin D.Step(2436); goto B2436 end;
  B2390:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2415); goto B2415 end else begin D.Step(2394); goto B2394 end;
  B2394:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2407); goto B2407 end else begin D.Step(2399); goto B2399 end;
  B2399:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2405;
    D.Enter(26,D.Frame^);
    Exit;
  B2405:
    begin D.Step(2436); goto B2436 end;
  B2407:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2413;
    D.Enter(26,D.Frame^);
    Exit;
  B2413:
    begin D.Step(2436); goto B2436 end;
  B2415:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 0);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v3 < 0);
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2436); goto B2436 end else begin D.Step(2424); goto B2424 end;
  B2424:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2432); goto B2432 end end else begin D.Step(2429); goto B2429 end;
  B2429:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(2432); goto B2432 end;
  B2432:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2436); goto B2436 end else begin D.Step(2435); goto B2435 end;
  B2435:
    PC := 2436;
    D.Enter(5,D.Frame^);
    Exit;
  B2436:
    PC := 2437;
    D.Enter(2,D.Frame^);
    Exit;
  B2437:
    begin D.Step(2240); goto B2240 end;
  B2439:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2440;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2440: goto B2440;
    else D.Trap('invalid continuation') end;
  B2440:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Global(16)];
    v4 := SarLongInt(v3,5 and 31);
    if (v4<0) or (v4>499) then D.Trap('range');
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(16)];
    v7 := v6 and (31);
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := D.Check(v5);
    if Cardinal(v7)>31 then D.Trap('set element');
    D.Words[v8] := D.Words[v8] or (1 shl v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2461;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2461: goto B2461;
    else D.Trap('invalid continuation') end;
  B2461:
    v1 := D.Words[D.Global(16)];
    v2 := v1 and (31);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Global(16)];
    v6 := SarLongInt(v5,5 and 31);
    if (v6<0) or (v6>499) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v7) shr (v2 and 31)));
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B2479, B2492, B2495, B2498, B2501, B2507, B2524, B2526, B2530, B2535, B2537, B2540, B2545, B2550, B2555, B2560, B2565, B2567, B2572, B2577, B2582, B2584, B2586, B2588, B2590, B2591, B2593, B2599, B2601, B2603, B2609, B2611, B2613, B2615, B2619, B2621, B2623, B2624, B2625, B2627, B2629, B2646;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2479: goto B2479;
      2492: goto B2492;
      2495: goto B2495;
      2498: goto B2498;
      2501: goto B2501;
      2507: goto B2507;
      2524: goto B2524;
      2526: goto B2526;
      2530: goto B2530;
      2535: goto B2535;
      2537: goto B2537;
      2540: goto B2540;
      2545: goto B2545;
      2550: goto B2550;
      2555: goto B2555;
      2560: goto B2560;
      2565: goto B2565;
      2567: goto B2567;
      2572: goto B2572;
      2577: goto B2577;
      2582: goto B2582;
      2584: goto B2584;
      2586: goto B2586;
      2588: goto B2588;
      2590: goto B2590;
      2591: goto B2591;
      2593: goto B2593;
      2599: goto B2599;
      2601: goto B2601;
      2603: goto B2603;
      2609: goto B2609;
      2611: goto B2611;
      2613: goto B2613;
      2615: goto B2615;
      2619: goto B2619;
      2621: goto B2621;
      2623: goto B2623;
      2624: goto B2624;
      2625: goto B2625;
      2627: goto B2627;
      2629: goto B2629;
      2646: goto B2646;
    else D.Trap('invalid continuation') end;
  B2479:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(500);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(2495); goto B2495 end end else begin D.Step(2492); goto B2492 end;
  B2492:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(2495); goto B2495 end;
  B2495:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2501); goto B2501 end else begin D.Step(2498); goto B2498 end;
  B2498:
    D.Trap('TRAP 72');
    Exit;
  B2501:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 499;
    begin D.Step(2507); goto B2507 end;
  B2507:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>499) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2507); goto B2507 end else begin D.Step(2524); goto B2524 end;
  B2524:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2526;
    D.Enter(1,D.Frame^);
    Exit;
  B2526:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2593); goto B2593 end else begin D.Step(2530); goto B2530 end;
  B2530:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2590); goto B2590 end else begin D.Step(2535); goto B2535 end;
  B2535:
    PC := 2537;
    D.Enter(30,D.Frame^);
    Exit;
  B2537:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2590); goto B2590 end else begin D.Step(2540); goto B2540 end;
  B2540:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2590); goto B2590 end else begin D.Step(2545); goto B2545 end;
  B2545:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2590); goto B2590 end else begin D.Step(2550); goto B2550 end;
  B2550:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2590); goto B2590 end else begin D.Step(2555); goto B2555 end;
  B2555:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2590); goto B2590 end else begin D.Step(2560); goto B2560 end;
  B2560:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2567); goto B2567 end else begin D.Step(2565); goto B2565 end;
  B2565:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(2567); goto B2567 end;
  B2567:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(2584); goto B2584 end else begin D.Step(2572); goto B2572 end;
  B2572:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2584); goto B2584 end else begin D.Step(2577); goto B2577 end;
  B2577:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2584); goto B2584 end else begin D.Step(2582); goto B2582 end;
  B2582:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2584:
    PC := 2586;
    D.Enter(29,D.Frame^);
    Exit;
  B2586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2588;
    D.Enter(1,D.Frame^);
    Exit;
  B2588:
    begin D.Step(2526); goto B2526 end;
  B2590:
    PC := 2591;
    D.Enter(2,D.Frame^);
    Exit;
  B2591:
    begin D.Step(2526); goto B2526 end;
  B2593:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2599;
    D.Enter(17,D.Frame^);
    Exit;
  B2599:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2603); goto B2603 end else begin D.Step(2601); goto B2601 end;
  B2601:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2603:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2609;
    D.Enter(17,D.Frame^);
    Exit;
  B2609:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2613); goto B2613 end else begin D.Step(2611); goto B2611 end;
  B2611:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2613:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2615;
    D.Enter(1,D.Frame^);
    Exit;
  B2615:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2627); goto B2627 end else begin D.Step(2619); goto B2619 end;
  B2619:
    PC := 2621;
    D.Enter(30,D.Frame^);
    Exit;
  B2621:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2624); goto B2624 end else begin D.Step(2623); goto B2623 end;
  B2623:
    PC := 2624;
    D.Enter(5,D.Frame^);
    Exit;
  B2624:
    PC := 2625;
    D.Enter(2,D.Frame^);
    Exit;
  B2625:
    begin D.Step(2615); goto B2615 end;
  B2627:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2629;
    D.Enter(1,D.Frame^);
    Exit;
  B2629:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Global(10)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(11)];
    D.Words[D.Global(4)] := v3;
    v4 := D.Words[D.Global(12)];
    D.Words[D.Global(5)] := v4;
    D.Words[D.Global(8)] := 3;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(13)] := v7;
    PC := 2646;
    D.Enter(4,D.Frame^);
    Exit;
  B2646:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2648, B2654, B2657, B2660, B2663, B2665, B2669, B2674, B2679, B2684, B2689, B2690, B2691, B2693;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2648: goto B2648;
      2654: goto B2654;
      2657: goto B2657;
      2660: goto B2660;
      2663: goto B2663;
      2665: goto B2665;
      2669: goto B2669;
      2674: goto B2674;
      2679: goto B2679;
      2684: goto B2684;
      2689: goto B2689;
      2690: goto B2690;
      2691: goto B2691;
      2693: goto B2693;
    else D.Trap('invalid continuation') end;
  B2648:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(2657); goto B2657 end end else begin D.Step(2654); goto B2654 end;
  B2654:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(2657); goto B2657 end;
  B2657:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2663); goto B2663 end else begin D.Step(2660); goto B2660 end;
  B2660:
    D.Trap('TRAP 72');
    Exit;
  B2663:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2665;
    D.Enter(1,D.Frame^);
    Exit;
  B2665:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2693); goto B2693 end else begin D.Step(2669); goto B2669 end;
  B2669:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2690); goto B2690 end else begin D.Step(2674); goto B2674 end;
  B2674:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2690); goto B2690 end else begin D.Step(2679); goto B2679 end;
  B2679:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2690); goto B2690 end else begin D.Step(2684); goto B2684 end;
  B2684:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2690); goto B2690 end else begin D.Step(2689); goto B2689 end;
  B2689:
    PC := 2690;
    D.Enter(5,D.Frame^);
    Exit;
  B2690:
    PC := 2691;
    D.Enter(2,D.Frame^);
    Exit;
  B2691:
    begin D.Step(2665); goto B2665 end;
  B2693:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2694, B2707, B2717, B2725, B2732, B2738;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2694: goto B2694;
      2707: goto B2707;
      2717: goto B2717;
      2725: goto B2725;
      2732: goto B2732;
      2738: goto B2738;
    else D.Trap('invalid continuation') end;
  B2694:
    D.Reserve(1);
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(34)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Global(24)];
    v6 := v4 and (v5);
    if v6=0 then begin D.Step(2738); goto B2738 end else begin D.Step(2707); goto B2707 end;
  B2707:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(35)];
    v6 := D.Words[D.Global(36)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2717;
    D.Enter(9,D.Frame^);
    Exit;
  B2717:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) * (v1));
    v3 := D.Argument();
    v4 := Ord(v3 <= v2);
    if v4=0 then begin D.Step(2738); goto B2738 end else begin D.Step(2725); goto B2725 end;
  B2725:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Global(37)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2738); goto B2738 end else begin D.Step(2732); goto B2732 end;
  B2732:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Global(18)] := v1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2738:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2740, B2793, B2799, B2802;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      2740: goto B2740;
      2793: goto B2793;
      2799: goto B2799;
      2802: goto B2802;
    else D.Trap('invalid continuation') end;
  B2740:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Global(9)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Global(11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) - (v8));
    D.Words[D.Global(10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Global(12)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(34)] := v13;
    v14 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Global(35)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(36)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(37)] := v16;
    D.Words[D.Global(24)] := 0;
    v17 := D.Global(24);
    v18 := D.Words[D.Check(D.Frame^+7)];
    if (v18<0) or (v18>31) then D.Trap('range');
    v19 := D.Check(v17);
    if Cardinal(v18)>31 then D.Trap('set element');
    D.Words[v19] := D.Words[v19] or (1 shl v18);
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Token(0,31);
    D.ResultWord(v20);
    D.ResultWord(v21);
    PC := 2793;
    D.Enter(15,D.Frame^);
    Exit;
  B2793:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2802); goto B2802 end else begin D.Step(2799); goto B2799 end;
  B2799:
    D.Words[D.Global(17)] := 2147483520;
    begin D.Step(2802); goto B2802 end;
  B2802:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2803, B2812, B2814;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2803: goto B2803;
      2812: goto B2812;
      2814: goto B2814;
    else D.Trap('invalid continuation') end;
  B2803:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(2814); goto B2814 end else begin D.Step(2812); goto B2812 end;
  B2812:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2814:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2816, B2825, B2827;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2816: goto B2816;
      2825: goto B2825;
      2827: goto B2827;
    else D.Trap('invalid continuation') end;
  B2816:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2827); goto B2827 end else begin D.Step(2825); goto B2825 end;
  B2825:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2827:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2829, B2902, B2935, B2937, B2949, B2955, B2967, B2973, B2987, B2993, B3005, B3009;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51: LongInt;
  begin
    case PC of
      2829: goto B2829;
      2902: goto B2902;
      2935: goto B2935;
      2937: goto B2937;
      2949: goto B2949;
      2955: goto B2955;
      2967: goto B2967;
      2973: goto B2973;
      2987: goto B2987;
      2993: goto B2993;
      3005: goto B3005;
      3009: goto B3009;
    else D.Trap('invalid continuation') end;
  B2829:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (2));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := LongInt(Int64(v5) * (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := LongInt(Int64(v8) - (v10));
    D.Words[D.Check(D.Frame^+11)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    v16 := LongInt(Int64(v13) - (v15));
    D.Words[D.Check(D.Frame^+12)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(D.Frame^-2)];
    v19 := LongInt(Int64(v17) - (v18));
    D.Words[D.Check(D.Frame^+13)] := v19;
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(D.Frame^-1)];
    v22 := LongInt(Int64(v20) - (v21));
    D.Words[D.Check(D.Frame^+14)] := v22;
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Words[D.Check(Int64(v24)+7)];
    v26 := D.Words[D.Check(D.Frame^-1)];
    v27 := LongInt(Int64(v25) - (v26));
    v28 := LongInt(Int64(v23) * (v27));
    v29 := D.Words[D.Check(D.Frame^+14)];
    v30 := D.Words[D.Check(D.Frame^+4)];
    v31 := D.Words[D.Check(Int64(v30)+5)];
    v32 := D.Words[D.Check(D.Frame^-2)];
    v33 := LongInt(Int64(v31) - (v32));
    v34 := LongInt(Int64(v29) * (v33));
    v35 := LongInt(Int64(v28) - (v34));
    v36 := Ord(v35 >= 0);
    v37 := D.Words[D.Check(D.Frame^+13)];
    v38 := D.Words[D.Check(D.Frame^+4)];
    v39 := D.Words[D.Check(Int64(v38)+8)];
    v40 := D.Words[D.Check(D.Frame^-1)];
    v41 := LongInt(Int64(v39) - (v40));
    v42 := LongInt(Int64(v37) * (v41));
    v43 := D.Words[D.Check(D.Frame^+14)];
    v44 := D.Words[D.Check(D.Frame^+4)];
    v45 := D.Words[D.Check(Int64(v44)+6)];
    v46 := D.Words[D.Check(D.Frame^-2)];
    v47 := LongInt(Int64(v45) - (v46));
    v48 := LongInt(Int64(v43) * (v47));
    v49 := LongInt(Int64(v42) - (v48));
    v50 := Ord(v49 >= 0);
    v51 := Ord(v36 <> v50);
    if v51=0 then begin D.ResultWord(0); begin D.Step(2935); goto B2935 end end else begin D.Step(2902); goto B2902 end;
  B2902:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v1) * (v5));
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^-2)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := LongInt(Int64(v7) * (v11));
    v13 := LongInt(Int64(v6) - (v12));
    v14 := Ord(v13 >= 0);
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+7)];
    v19 := LongInt(Int64(v16) - (v18));
    v20 := LongInt(Int64(v15) * (v19));
    v21 := D.Words[D.Check(D.Frame^+12)];
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := D.Words[D.Check(Int64(v23)+5)];
    v25 := LongInt(Int64(v22) - (v24));
    v26 := LongInt(Int64(v21) * (v25));
    v27 := LongInt(Int64(v20) - (v26));
    v28 := Ord(v27 >= 0);
    v29 := Ord(v14 <> v28);
    D.ResultWord(v29);
    begin D.Step(2935); goto B2935 end;
  B2935:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3009); goto B3009 end end else begin D.Step(2937); goto B2937 end;
  B2937:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 2949;
    D.Enter(9,D.Frame^);
    Exit;
  B2949:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3009); goto B3009 end end else begin D.Step(2955); goto B2955 end;
  B2955:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 2967;
    D.Enter(9,D.Frame^);
    Exit;
  B2967:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3009); goto B3009 end end else begin D.Step(2973); goto B2973 end;
  B2973:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^-2)];
    v10 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 2987;
    D.Enter(9,D.Frame^);
    Exit;
  B2987:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3009); goto B3009 end end else begin D.Step(2993); goto B2993 end;
  B2993:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3005;
    D.Enter(9,D.Frame^);
    Exit;
  B3005:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    D.ResultWord(v3);
    begin D.Step(3009); goto B3009 end;
  B3009:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B3010, B3027, B3029, B3033, B3037, B3039, B3044, B3046, B3054, B3056, B3058, B3062, B3067, B3070, B3100, B3110, B3120, B3130, B3148, B3150, B3167, B3181, B3186, B3193, B3200, B3207, B3214, B3221, B3226, B3229, B3249, B3253, B3262, B3268, B3271, B3280, B3283, B3289, B3298, B3306;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      3010: goto B3010;
      3027: goto B3027;
      3029: goto B3029;
      3033: goto B3033;
      3037: goto B3037;
      3039: goto B3039;
      3044: goto B3044;
      3046: goto B3046;
      3054: goto B3054;
      3056: goto B3056;
      3058: goto B3058;
      3062: goto B3062;
      3067: goto B3067;
      3070: goto B3070;
      3100: goto B3100;
      3110: goto B3110;
      3120: goto B3120;
      3130: goto B3130;
      3148: goto B3148;
      3150: goto B3150;
      3167: goto B3167;
      3181: goto B3181;
      3186: goto B3186;
      3193: goto B3193;
      3200: goto B3200;
      3207: goto B3207;
      3214: goto B3214;
      3221: goto B3221;
      3226: goto B3226;
      3229: goto B3229;
      3249: goto B3249;
      3253: goto B3253;
      3262: goto B3262;
      3268: goto B3268;
      3271: goto B3271;
      3280: goto B3280;
      3283: goto B3283;
      3289: goto B3289;
      3298: goto B3298;
      3306: goto B3306;
    else D.Trap('invalid continuation') end;
  B3010:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Global(39)] := 0;
    D.Words[D.Global(40)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 3027;
    D.Enter(1,D.Frame^);
    Exit;
  B3027:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(3029); goto B3029 end;
  B3029:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3039); goto B3039 end else begin D.Step(3033); goto B3033 end;
  B3033:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    PC := 3037;
    D.Enter(2,D.Frame^);
    Exit;
  B3037:
    begin D.Step(3029); goto B3029 end;
  B3039:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 1);
    if v2=0 then begin D.Step(3046); goto B3046 end else begin D.Step(3044); goto B3044 end;
  B3044:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3046:
    v1 := D.Global(38);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) * (11));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3054;
    D.Invoke(D.Target(4),1);
    Exit;
  B3054:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3056;
    D.Enter(1,D.Frame^);
    Exit;
  B3056:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(3058); goto B3058 end;
  B3058:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3150); goto B3150 end else begin D.Step(3062); goto B3062 end;
  B3062:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3070); goto B3070 end else begin D.Step(3067); goto B3067 end;
  B3067:
    D.Trap('TRAP 72');
    Exit;
  B3070:
    v1 := D.Words[D.Global(38)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v7)+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v9)+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v11)+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v13)+10)] := v14;
    v15 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v15);
    D.SaveValues();
    v16 := D.Words[D.Global(2)];
    v17 := D.Words[D.Global(4)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 3100;
    D.Enter(32,D.Frame^);
    Exit;
  B3100:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Global(6)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Global(4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3110;
    D.Enter(33,D.Frame^);
    Exit;
  B3110:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Global(6)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+2)] := v4;
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Global(5)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3120;
    D.Enter(32,D.Frame^);
    Exit;
  B3120:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Global(6)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+1)] := v4;
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Global(5)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3130;
    D.Enter(33,D.Frame^);
    Exit;
  B3130:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Global(6)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+3)] := v4;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Global(40)];
    D.Words[D.Check(Int64(v6)+4)] := v7;
    v8 := D.Global(40);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Global(39);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v10)],1);
    PC := 3148;
    D.Enter(2,D.Frame^);
    Exit;
  B3148:
    begin D.Step(3058); goto B3058 end;
  B3150:
    v1 := D.Words[D.Global(38)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(3298); goto B3298 end else begin D.Step(3167); goto B3167 end;
  B3167:
    v1 := D.Words[D.Global(38)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Global(38)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Check(Int64(v4)+Int64(v6)*11);
    D.Words[D.Check(D.Frame^+9)] := v7;
    begin D.Step(3181); goto B3181 end;
  B3181:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3289); goto B3289 end else begin D.Step(3186); goto B3186 end;
  B3186:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(3283); goto B3283 end else begin D.Step(3193); goto B3193 end;
  B3193:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := v2 and (v4);
    if v5=0 then begin D.Step(3283); goto B3283 end else begin D.Step(3200); goto B3200 end;
  B3200:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(3226); goto B3226 end end else begin D.Step(3207); goto B3207 end;
  B3207:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(3226); goto B3226 end end else begin D.Step(3214); goto B3214 end;
  B3214:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(3226); goto B3226 end end else begin D.Step(3221); goto B3221 end;
  B3221:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    D.ResultWord(v5);
    begin D.Step(3226); goto B3226 end;
  B3226:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3283); goto B3283 end else begin D.Step(3229); goto B3229 end;
  B3229:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := D.Words[D.Check(Int64(v12)+10)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 3249;
    D.Enter(34,D.Frame^);
    Exit;
  B3249:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(3283); goto B3283 end else begin D.Step(3253); goto B3253 end;
  B3253:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(38)];
    D.Words[D.Check(D.Frame^+10)] := v5;
    begin D.Step(3262); goto B3262 end;
  B3262:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3271); goto B3271 end else begin D.Step(3268); goto B3268 end;
  B3268:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(3271); goto B3271 end;
  B3271:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (11));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(3262); goto B3262 end else begin D.Step(3280); goto B3280 end;
  B3280:
    v1 := D.Global(39);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(3283); goto B3283 end;
  B3283:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (11));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(3181); goto B3181 end;
  B3289:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3167); goto B3167 end else begin D.Step(3298); goto B3298 end;
  B3298:
    v1 := D.Global(38);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) * (11));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3306;
    D.Invoke(D.Target(4),3);
    Exit;
  B3306:
    v1 := D.Words[D.Global(39)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3309;
  begin
    case PC of
      3309: goto B3309;
    else D.Trap('invalid continuation') end;
  B3309:
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(20)] := 2147483520;
    D.Words[D.Global(23)] := 2147483520;
    D.Words[D.Global(37)] := 2147483520;
    D.Words[D.Global(38)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(20)] := 2147483520;
    D.Words[D.Global(14)] := 1;
    D.Words[D.Global(21)] := 65535;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    140..310: Routine18;
    342..448: Routine19;
    472..487: Routine1;
    488..527: Routine2;
    528..730: Routine20;
    735..831: Routine21;
    832..861: Routine22;
    884..1031: Routine23;
    1032..1070: Routine3;
    1071..1085: Routine4;
    1086..1100: Routine5;
    1101..1136: Routine8;
    1137..1221: Routine6;
    1223..1294: Routine7;
    1296..1374: Routine9;
    1410..1609: Routine24;
    1611..1734: Routine25;
    1740..1803: Routine15;
    1804..1901: Routine17;
    1916..1927: Routine26;
    1928..1928: Routine27;
    1949..1949: Routine28;
    1967..2221: Routine10;
    2223..2439: Routine11;
    2440..2440: Routine29;
    2461..2461: Routine30;
    2479..2646: Routine12;
    2648..2693: Routine13;
    2694..2738: Routine31;
    2740..2802: Routine14;
    2803..2814: Routine32;
    2816..2827: Routine33;
    2829..3009: Routine34;
    3010..3306: Routine16;
    3309..3309: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
