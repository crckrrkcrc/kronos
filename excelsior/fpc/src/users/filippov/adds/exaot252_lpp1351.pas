unit ExAot252_LPp1351;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from adds/LPp1351.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init252(var Image: TCodeModule);
procedure Run252(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init252(var Image: TCodeModule);
  const DataBytes: array[0..595] of Byte = (
    76,80,112,49,51,53,49,0,126,96,97,118,100,101,116,99,117,104,105,106,107,108,109,110,111,32,112,113,114,115,102,98,
    124,123,103,120,125,121,119,122,94,64,65,86,68,69,84,67,85,72,73,74,75,76,77,78,79,95,80,81,82,83,70,66,
    92,91,71,88,93,89,87,90,0,0,0,0,27,74,27,34,27,42,49,0,27,42,49,0,27,42,53,0,47,117,115,114,
    47,101,116,99,47,116,49,51,53,49,46,112,114,110,0,0,114,0,0,0,27,73,0,0,27,74,0,0,27,33,0,0,
    27,34,0,0,27,86,80,64,72,0,0,0,27,86,80,64,68,0,0,0,27,86,64,64,68,0,0,0,27,86,64,64,
    72,0,0,0,10,13,0,0,12,0,0,0,85,2,0,0,102,2,0,0,105,2,0,0,39,3,0,0,39,3,0,0,
    39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,
    39,3,0,0,39,3,0,0,39,3,0,0,121,2,0,0,121,2,0,0,147,2,0,0,169,2,0,0,175,2,0,0,
    181,2,0,0,39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,
    39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,
    39,3,0,0,188,2,0,0,194,2,0,0,200,2,0,0,206,2,0,0,39,3,0,0,39,3,0,0,39,3,0,0,
    39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,
    39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,39,3,0,0,
    39,3,0,0,39,3,0,0,39,3,0,0,221,2,0,0,224,2,0,0,227,2,0,0,230,2,0,0,233,2,0,0,
    241,2,0,0,249,2,0,0,1,3,0,0,9,3,0,0,17,3,0,0,25,3,0,0,29,3,0,0,218,2,0,0,
    32,3,0,0,35,3,0,0,140,3,0,0,140,3,0,0,140,3,0,0,140,3,0,0,109,3,0,0,140,3,0,0,
    140,3,0,0,89,3,0,0,119,0,0,0,0,0,0,0,244,3,0,0,52,0,0,0,64,0,0,0,226,0,0,0,
    69,1,0,0,90,1,0,0,116,1,0,0,27,2,0,0,194,1,0,0,211,1,0,0,53,3,0,0,141,3,0,0,
    166,3,0,0,5,0,0,0,64,0,0,0,3,0,0,0,21,0,0,0);

  begin with Image do begin
    Name := 'LPp1351'; Path := Name+'.pas';
    Pool := 132; Procs := 13; Code := Procs;
    Multi := 2; Extra := 85;
    Globals := 17; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 45;
    Imports[1].Target := 35;
    Imports[2].Target := 55;
    Imports[3].Target := 36;
    Imports[4].Target := 46;
    Imports[5].Target := 70;
    Imports[6].Target := 0;
    Imports[7].Target := 58;
    Imports[8].Target := 50;
    Imports[9].Target := 56;
  end end;

procedure Run252(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B52, B63;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      52: goto B52;
      63: goto B63;
    else D.Trap('invalid continuation') end;
  B52:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 63;
    D.Invoke(D.Target(7),31);
    Exit;
  B63:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B64, B68, B72, B78, B84, B88, B114, B119;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      64: goto B64;
      68: goto B68;
      72: goto B72;
      78: goto B78;
      84: goto B84;
      88: goto B88;
      114: goto B114;
      119: goto B119;
    else D.Trap('invalid continuation') end;
  B64:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(0);
    begin D.Step(68); goto B68 end;
  B68:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(88); goto B88 end else begin D.Step(72); goto B72 end;
  B72:
    v1 := D.Pool()+19;
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(7);
    PC := 78;
    D.Enter(1,D.Frame^);
    Exit;
  B78:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(88); goto B88 end else begin D.Step(84); goto B84 end;
  B84:
    v1 := D.ExternalWord(D.Target(7),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B88:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(Int64(v1)+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+8)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+9)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+10)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+11)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+0)] := 3;
    begin D.Step(114); goto B114 end;
  B114:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(0);
    begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+2)] := v1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := 9;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := -(9);
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+12)] := 1;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+13)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+14)] := 164;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+15)] := 165;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Check(Int64(v10)+16);
    D.Bytes[D.ByteIndex(v11,0)] := Byte(160);
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Check(Int64(v12)+16);
    D.Bytes[D.ByteIndex(v13,1)] := Byte(166);
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Check(Int64(v14)+16);
    D.Bytes[D.ByteIndex(v15,2)] := Byte(161);
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Check(Int64(v16)+16);
    v18 := LongInt(Int64(v17) + (1));
    D.Bytes[D.ByteIndex(v18,0)] := Byte(169);
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Check(Int64(v19)+16);
    v21 := LongInt(Int64(v20) + (1));
    D.Bytes[D.ByteIndex(v21,1)] := Byte(170);
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Check(Int64(v22)+16);
    v24 := LongInt(Int64(v23) + (1));
    D.Bytes[D.ByteIndex(v24,2)] := Byte(167);
    v25 := D.Words[D.Check(D.Frame^+5)];
    v26 := D.Check(Int64(v25)+16);
    v27 := LongInt(Int64(v26) + (2));
    D.Bytes[D.ByteIndex(v27,0)] := Byte(163);
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := D.Check(Int64(v28)+16);
    v30 := LongInt(Int64(v29) + (2));
    D.Bytes[D.ByteIndex(v30,1)] := Byte(168);
    v31 := D.Words[D.Check(D.Frame^+5)];
    v32 := D.Check(Int64(v31)+16);
    v33 := LongInt(Int64(v32) + (2));
    D.Bytes[D.ByteIndex(v33,2)] := Byte(162);
    v34 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v34)+19)] := 1;
    v35 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v35)+20)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B226, B239, B245, B251, B257, B263, B269, B272, B280, B282, B290, B293, B299, B304, B316, B324;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      226: goto B226;
      239: goto B239;
      245: goto B245;
      251: goto B251;
      257: goto B257;
      263: goto B263;
      269: goto B269;
      272: goto B272;
      280: goto B280;
      282: goto B282;
      290: goto B290;
      293: goto B293;
      299: goto B299;
      304: goto B304;
      316: goto B316;
      324: goto B324;
    else D.Trap('invalid continuation') end;
  B226:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 192);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(290); goto B290 end else begin D.Step(239); goto B239 end;
  B239:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 32);
    if v2=0 then begin D.Step(290); goto B290 end else begin D.Step(245); goto B245 end;
  B245:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(290); goto B290 end else begin D.Step(251); goto B251 end;
  B251:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 44);
    if v2=0 then begin D.Step(290); goto B290 end else begin D.Step(257); goto B257 end;
  B257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 40);
    if v2=0 then begin D.Step(290); goto B290 end else begin D.Step(263); goto B263 end;
  B263:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 41);
    if v2=0 then begin D.Step(290); goto B290 end else begin D.Step(269); goto B269 end;
  B269:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(282); goto B282 end else begin D.Step(272); goto B272 end;
  B272:
    D.Words[D.Global(4)] := 0;
    v1 := D.Pool()+21;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 280;
    D.Enter(1,D.Frame^);
    Exit;
  B280:
    begin D.Step(290); goto B290 end;
  B282:
    D.Words[D.Global(4)] := 1;
    v1 := D.Pool()+22;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 290;
    D.Enter(1,D.Frame^);
    Exit;
  B290:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(316); goto B316 end else begin D.Step(293); goto B293 end;
  B293:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 209);
    if v2=0 then begin D.Step(304); goto B304 end else begin D.Step(299); goto B299 end;
  B299:
    D.Words[D.Check(D.Frame^+4)] := 160;
    begin D.Step(316); goto B316 end;
  B304:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (192));
    if (v3<0) or (v3>64) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(316); goto B316 end;
  B316:
    v1 := D.Words[D.Global(2)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 324;
    D.Invoke(D.Target(7),33);
    Exit;
  B324:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B325, B326, B331, B337, B345;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      325: goto B325;
      326: goto B326;
      331: goto B331;
      337: goto B337;
      345: goto B345;
    else D.Trap('invalid continuation') end;
  B325:
    D.SaveValues();
    begin D.Step(326); goto B326 end;
  B326:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(345); goto B345 end else begin D.Step(331); goto B331 end;
  B331:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v4);
    PC := 337;
    D.Enter(3,D.Frame^);
    Exit;
  B337:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(326); goto B326 end;
  B345:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B346, B359, B361, B370;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      346: goto B346;
      359: goto B359;
      361: goto B361;
      370: goto B370;
    else D.Trap('invalid continuation') end;
  B346:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 1);
    if v4=0 then begin D.Step(370); goto B370 end else begin D.Step(359); goto B359 end;
  B359:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 361;
    D.Enter(3,D.Frame^);
    Exit;
  B361:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(359); goto B359 end else begin D.Step(370); goto B370 end;
  B370:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B372, B390, B396, B397, B401, B408, B409, B414, B423, B427, B435, B443, B449;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      372: goto B372;
      390: goto B390;
      396: goto B396;
      397: goto B397;
      401: goto B401;
      408: goto B408;
      409: goto B409;
      414: goto B414;
      423: goto B423;
      427: goto B427;
      435: goto B435;
      443: goto B443;
      449: goto B449;
    else D.Trap('invalid continuation') end;
  B372:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+23;
    v3 := D.Pool()+28;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 390;
    D.Invoke(D.Target(7),1);
    Exit;
  B390:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(397); goto B397 end else begin D.Step(396); goto B396 end;
  B396:
    D.ReturnFrame();
    Exit;
  B397:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 401;
    D.Invoke(D.Target(7),18);
    Exit;
  B401:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(7),8);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(409); goto B409 end else begin D.Step(408); goto B408 end;
  B408:
    D.ReturnFrame();
    Exit;
  B409:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(449); goto B449 end else begin D.Step(414); goto B414 end;
  B414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 > 256);
    if v2=0 then begin D.Step(427); goto B427 end else begin D.Step(423); goto B423 end;
  B423:
    D.Words[D.Check(D.Frame^+6)] := 256;
    begin D.Step(427); goto B427 end;
  B427:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    D.ResultWord(v3);
    PC := 435;
    D.Invoke(D.Target(7),34);
    Exit;
  B435:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    D.ResultWord(v3);
    PC := 443;
    D.Invoke(D.Target(7),35);
    Exit;
  B443:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(409); goto B409 end;
  B449:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B450, B459, B463, B466;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      450: goto B450;
      459: goto B459;
      463: goto B463;
      466: goto B466;
    else D.Trap('invalid continuation') end;
  B450:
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
    PC := 459;
    D.Enter(7,D.Frame^);
    Exit;
  B459:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(466); goto B466 end else begin D.Step(463); goto B463 end;
  B463:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    begin D.Step(466); goto B466 end;
  B466:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B467, B482, B494, B496, B503, B515, B517, B524, B536, B538;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      467: goto B467;
      482: goto B482;
      494: goto B494;
      496: goto B496;
      503: goto B503;
      515: goto B515;
      517: goto B517;
      524: goto B524;
      536: goto B536;
      538: goto B538;
    else D.Trap('invalid continuation') end;
  B467:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+7)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v5 <> v7);
    if v8=0 then begin D.Step(496); goto B496 end else begin D.Step(482); goto B482 end;
  B482:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(32);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 494;
    D.Enter(8,v4);
    Exit;
  B494:
    D.Release(1);
    begin D.Step(496); goto B496 end;
  B496:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(517); goto B517 end else begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(33);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 515;
    D.Enter(8,v4);
    Exit;
  B515:
    D.Release(1);
    begin D.Step(517); goto B517 end;
  B517:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(538); goto B538 end else begin D.Step(524); goto B524 end;
  B524:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(34);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 536;
    D.Enter(8,v4);
    Exit;
  B536:
    D.Release(1);
    begin D.Step(538); goto B538 end;
  B538:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B539, B563, B569, B576, B582, B594, B597, B602, B605, B614, B616, B617, B622, B625, B631, B633, B643, B649, B651, B657, B659, B665, B671, B673, B679, B681, B684, B687, B690, B693, B697, B700, B703, B706, B709, B712, B715, B718, B721, B727, B730, B731, B733, B736, B739, B742, B745, B751, B753, B759, B761, B767, B769, B775, B777, B783, B785, B791, B793, B796, B797, B800, B803, B806, B807, B810, B815, B817;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      539: goto B539;
      563: goto B563;
      569: goto B569;
      576: goto B576;
      582: goto B582;
      594: goto B594;
      597: goto B597;
      602: goto B602;
      605: goto B605;
      614: goto B614;
      616: goto B616;
      617: goto B617;
      622: goto B622;
      625: goto B625;
      631: goto B631;
      633: goto B633;
      643: goto B643;
      649: goto B649;
      651: goto B651;
      657: goto B657;
      659: goto B659;
      665: goto B665;
      671: goto B671;
      673: goto B673;
      679: goto B679;
      681: goto B681;
      684: goto B684;
      687: goto B687;
      690: goto B690;
      693: goto B693;
      697: goto B697;
      700: goto B700;
      703: goto B703;
      706: goto B706;
      709: goto B709;
      712: goto B712;
      715: goto B715;
      718: goto B718;
      721: goto B721;
      727: goto B727;
      730: goto B730;
      731: goto B731;
      733: goto B733;
      736: goto B736;
      739: goto B739;
      742: goto B742;
      745: goto B745;
      751: goto B751;
      753: goto B753;
      759: goto B759;
      761: goto B761;
      767: goto B767;
      769: goto B769;
      775: goto B775;
      777: goto B777;
      783: goto B783;
      785: goto B785;
      791: goto B791;
      793: goto B793;
      796: goto B796;
      797: goto B797;
      800: goto B800;
      803: goto B803;
      806: goto B806;
      807: goto B807;
      810: goto B810;
      815: goto B815;
      817: goto B817;
    else D.Trap('invalid continuation') end;
  B539:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+43;
    D.Words[D.Check(D.Frame^+15)] := v4;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(569); goto B569 end else begin D.Step(563); goto B563 end;
  B563:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(569); goto B569 end;
  B569:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(582); goto B582 end else begin D.Step(576); goto B576 end;
  B576:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(1))];
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(582); goto B582 end;
  B582:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (16));
    v4 := Ord((v3>=0) and (v3<=78));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(806); goto B806 end else begin D.Step(594); goto B594 end;
  B594:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B597:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(605); goto B605 end else begin D.Step(602); goto B602 end;
  B602:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B605:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B614:
    D.ResultWord(1);
    PC := 616;
    D.Enter(2,D.Frame^);
    Exit;
  B616:
    D.ReturnFrame();
    Exit;
  B617:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(625); goto B625 end else begin D.Step(622); goto B622 end;
  B622:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B625:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.ResultWord(v1);
    PC := 631;
    D.Enter(9,D.Frame^);
    Exit;
  B631:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B633:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    if v5=0 then begin D.Step(651); goto B651 end else begin D.Step(643); goto B643 end;
  B643:
    v1 := D.Pool()+29;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 649;
    D.Enter(1,D.Frame^);
    Exit;
  B649:
    begin D.Step(810); goto B810 end;
  B651:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 657;
    D.Enter(1,D.Frame^);
    Exit;
  B657:
    begin D.Step(810); goto B810 end;
  B659:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    if v3=0 then begin D.Step(673); goto B673 end else begin D.Step(665); goto B665 end;
  B665:
    v1 := D.Pool()+31;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 671;
    D.Enter(1,D.Frame^);
    Exit;
  B671:
    begin D.Step(810); goto B810 end;
  B673:
    v1 := D.Pool()+32;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 679;
    D.Enter(1,D.Frame^);
    Exit;
  B679:
    begin D.Step(810); goto B810 end;
  B681:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(810); goto B810 end else begin D.Step(684); goto B684 end;
  B684:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B687:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(810); goto B810 end else begin D.Step(690); goto B690 end;
  B690:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B693:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(810); goto B810 end else begin D.Step(697); goto B697 end;
  B697:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B700:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(810); goto B810 end else begin D.Step(703); goto B703 end;
  B703:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B706:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(810); goto B810 end else begin D.Step(709); goto B709 end;
  B709:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B712:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(810); goto B810 end else begin D.Step(715); goto B715 end;
  B715:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B718:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(810); goto B810 end else begin D.Step(721); goto B721 end;
  B721:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <> 48);
    if v2=0 then begin D.Step(810); goto B810 end else begin D.Step(727); goto B727 end;
  B727:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B730:
    PC := 731;
    D.Enter(6,D.Frame^);
    Exit;
  B731:
    begin D.Step(810); goto B810 end;
  B733:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B736:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B739:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B742:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B745:
    v1 := D.Pool()+33;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(5);
    PC := 751;
    D.Enter(1,D.Frame^);
    Exit;
  B751:
    begin D.Step(810); goto B810 end;
  B753:
    v1 := D.Pool()+35;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(5);
    PC := 759;
    D.Enter(1,D.Frame^);
    Exit;
  B759:
    begin D.Step(810); goto B810 end;
  B761:
    v1 := D.Pool()+37;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(5);
    PC := 767;
    D.Enter(1,D.Frame^);
    Exit;
  B767:
    begin D.Step(810); goto B810 end;
  B769:
    v1 := D.Pool()+39;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(5);
    PC := 775;
    D.Enter(1,D.Frame^);
    Exit;
  B775:
    begin D.Step(810); goto B810 end;
  B777:
    v1 := D.Pool()+41;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 783;
    D.Enter(1,D.Frame^);
    Exit;
  B783:
    begin D.Step(810); goto B810 end;
  B785:
    v1 := D.Pool()+42;
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 791;
    D.Enter(1,D.Frame^);
    Exit;
  B791:
    begin D.Step(810); goto B810 end;
  B793:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 796;
    D.Enter(5,D.Frame^);
    Exit;
  B796:
    D.ReturnFrame();
    Exit;
  B797:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B800:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B803:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B806:
    v1 := D.Argument();
    begin D.Step(807); goto B807 end;
  B807:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B810:
    v1 := D.ExternalWord(D.Target(7),8);
    if v1=0 then begin D.Step(817); goto B817 end else begin D.Step(815); goto B815 end;
  B815:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B817:
    v1 := D.ExternalWord(D.Target(7),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B821, B853, B856, B857, B874, B877, B895, B901, B907, B908;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      821: goto B821;
      853: goto B853;
      856: goto B856;
      857: goto B857;
      874: goto B874;
      877: goto B877;
      895: goto B895;
      901: goto B901;
      907: goto B907;
      908: goto B908;
    else D.Trap('invalid continuation') end;
  B821:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+122;
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    D.Words[D.Check(Int64(v5)+2)] := 0;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := v7 and (255);
    v9 := Ord((v8>=0) and (v8<=7));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(907); goto B907 end else begin D.Step(853); goto B853 end;
  B853:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B856:
    D.ReturnFrame();
    Exit;
  B857:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := SarLongInt(v8,8 and 31);
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 874;
    D.Enter(7,D.Frame^);
    Exit;
  B874:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B877:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 895;
    D.Enter(4,D.Frame^);
    Exit;
  B895:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(908); goto B908 end else begin D.Step(901); goto B901 end;
  B901:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B907:
    v1 := D.Argument();
    begin D.Step(908); goto B908 end;
  B908:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B909, B927, B933;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      909: goto B909;
      927: goto B927;
      933: goto B933;
    else D.Trap('invalid continuation') end;
  B909:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 927;
    D.Invoke(D.Target(2),34);
    Exit;
  B927:
    v1 := D.Argument();
    v2 := D.Global(2);
    D.ResultWord(v2);
    PC := 933;
    D.Invoke(D.Target(7),3);
    Exit;
  B933:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B934, B938, B949, B955, B961, B982, B988, B992, B1004, B1007, B1009;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      934: goto B934;
      938: goto B938;
      949: goto B949;
      955: goto B955;
      961: goto B961;
      982: goto B982;
      988: goto B988;
      992: goto B992;
      1004: goto B1004;
      1007: goto B1007;
      1009: goto B1009;
    else D.Trap('invalid continuation') end;
  B934:
    D.SaveValues();
    D.Reserve(1);
    PC := 938;
    D.Enter(6,D.Frame^);
    Exit;
  B938:
    v1 := D.Global(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+130;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 949;
    D.Invoke(D.Target(7),1);
    Exit;
  B949:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(961); goto B961 end else begin D.Step(955); goto B955 end;
  B955:
    v1 := D.ExternalWord(D.Target(7),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B961:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Pool()+131;
    v5 := D.Token(0,10);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(256);
    D.ResultWord(v5);
    PC := 982;
    D.Invoke(D.Target(2),33);
    Exit;
  B982:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(992); goto B992 end else begin D.Step(988); goto B988 end;
  B988:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B992:
    v1 := D.ExternalWord(D.Target(6),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1004;
    D.Invoke(D.Target(6),4);
    Exit;
  B1004:
    PC := 1007;
    D.Invoke(D.Target(6),8);
    Exit;
  B1007:
    D.ResultWord(0);
    PC := 1009;
    D.Enter(2,D.Frame^);
    Exit;
  B1009:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1012, B1023, B1037, B1039, B1044, B1050, B1081, B1084, B1089;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1012: goto B1012;
      1023: goto B1023;
      1037: goto B1037;
      1039: goto B1039;
      1044: goto B1044;
      1050: goto B1050;
      1081: goto B1081;
      1084: goto B1084;
      1089: goto B1089;
    else D.Trap('invalid continuation') end;
  B1012:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(4)] := 0;
    v1 := D.ExternalWord(D.Target(10),3);
    v2 := Ord(v1 < 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1037); goto B1037 end end else begin D.Step(1023); goto B1023 end;
  B1023:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 > 7);
    D.ResultWord(v6);
    begin D.Step(1037); goto B1037 end;
  B1037:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1044); goto B1044 end else begin D.Step(1039); goto B1039 end;
  B1039:
    D.ResultWord(132);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1044:
    v1 := D.Token(0,11);
    D.ResultWord(v1);
    PC := 1050;
    D.Invoke(D.Target(6),6);
    Exit;
  B1050:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    v7 := D.ExternalWord(D.Target(10),2);
    v8 := D.ExternalWord(D.Target(10),3);
    if (1<0) or (1>v8) then D.Trap('range');
    v9 := LongInt(Int64(1) + (1));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v10)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1081;
    D.Enter(12,D.Frame^);
    Exit;
  B1081:
    PC := 1084;
    D.Invoke(D.Target(4),1);
    Exit;
  B1084:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1089;
    D.Invoke(D.Target(4),9);
    Exit;
  B1089:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    52..63: Routine1;
    64..119: Routine2;
    226..324: Routine3;
    325..345: Routine4;
    346..370: Routine5;
    372..449: Routine6;
    450..466: Routine8;
    467..538: Routine9;
    539..817: Routine7;
    821..908: Routine10;
    909..933: Routine11;
    934..1009: Routine12;
    1012..1089: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
