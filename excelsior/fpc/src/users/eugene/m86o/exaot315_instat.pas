unit ExAot315_inStat;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86o/inStat.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init315(var Image: TCodeModule);
procedure Run315(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init315(var Image: TCodeModule);
  const DataBytes: array[0..891] of Byte = (
    105,110,83,116,97,116,0,0,101,114,114,111,114,32,105,110,32,99,111,109,112,105,108,101,114,0,0,0,105,108,108,101,
    103,97,108,32,116,121,112,101,0,0,0,0,114,97,110,103,101,32,99,104,101,99,107,32,101,114,114,111,114,0,0,0,
    14,1,0,0,20,1,0,0,26,1,0,0,32,1,0,0,108,101,102,116,32,115,105,122,101,32,108,101,115,115,32,116,
    104,101,110,32,114,105,103,104,116,32,111,110,101,0,0,0,36,77,111,118,66,121,116,0,99,97,108,108,94,46,108,61,
    78,73,76,0,109,117,115,116,32,98,101,32,112,114,111,99,101,100,117,114,101,32,111,114,32,105,110,108,105,110,101,0,
    99,97,115,101,32,119,105,116,104,111,117,116,32,101,108,115,101,0,0,0,108,97,98,101,108,32,97,108,114,101,97,100,
    121,32,101,120,105,115,116,0,102,15,0,0,113,15,0,0,146,15,0,0,124,15,0,0,32,15,0,0,43,15,0,0,
    76,15,0,0,54,15,0,0,151,16,0,0,151,16,0,0,45,17,0,0,45,17,0,0,45,17,0,0,45,17,0,0,
    45,17,0,0,242,16,0,0,109,117,115,116,32,98,101,32,112,114,111,99,101,100,117,114,101,0,0,0,109,117,115,116,
    32,98,101,32,100,121,110,97,114,114,32,111,114,32,112,111,105,110,116,101,114,0,0,0,103,101,110,32,114,101,115,105,
    122,101,58,32,109,117,115,116,32,98,101,32,100,121,110,97,114,114,0,0,109,117,115,116,32,98,101,32,100,121,110,97,
    114,114,32,111,114,32,112,111,105,110,116,101,114,0,0,0,19,20,0,0,188,20,0,0,244,19,0,0,188,20,0,0,
    188,20,0,0,188,20,0,0,188,20,0,0,188,20,0,0,188,20,0,0,188,20,0,0,188,20,0,0,188,20,0,0,
    188,20,0,0,188,20,0,0,178,20,0,0,188,20,0,0,188,20,0,0,188,20,0,0,188,20,0,0,188,20,0,0,
    188,20,0,0,188,20,0,0,188,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,
    178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,
    178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,
    178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,
    178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,
    178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,178,20,0,0,34,20,0,0,248,19,0,0,188,20,0,0,
    4,20,0,0,59,20,0,0,49,20,0,0,178,20,0,0,68,20,0,0,110,20,0,0,78,20,0,0,83,20,0,0,
    25,20,0,0,120,20,0,0,131,20,0,0,178,20,0,0,188,20,0,0,88,20,0,0,99,20,0,0,188,20,0,0,
    152,20,0,0,142,20,0,0,162,20,0,0,172,20,0,0,167,20,0,0,37,115,0,0,180,24,0,0,84,24,0,0,
    156,0,0,0,196,0,0,0,221,19,0,0,220,0,0,0,49,1,0,0,154,1,0,0,176,1,0,0,204,1,0,0,
    44,2,0,0,201,3,0,0,64,4,0,0,112,4,0,0,201,4,0,0,63,6,0,0,77,7,0,0,165,8,0,0,
    248,8,0,0,152,10,0,0,76,11,0,0,105,13,0,0,121,11,0,0,254,12,0,0,236,14,0,0,150,15,0,0,
    120,16,0,0,56,17,0,0,119,17,0,0,216,17,0,0,65,18,0,0,201,18,0,0,90,19,0,0,134,19,0,0,
    219,20,0,0,106,22,0,0,235,21,0,0,163,23,0,0,228,23,0,0,6,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'inStat'; Path := Name+'.pas';
    Pool := 182; Procs := 39; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 23; SetLength(Imports,15);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 306;
    Imports[1].Target := 309;
    Imports[2].Target := 310;
    Imports[3].Target := 311;
    Imports[4].Target := 307;
    Imports[5].Target := 316;
    Imports[6].Target := 332;
    Imports[7].Target := 312;
    Imports[8].Target := 333;
    Imports[9].Target := 334;
    Imports[10].Target := 331;
    Imports[11].Target := 327;
    Imports[12].Target := 7;
    Imports[13].Target := 35;
    Imports[14].Target := 328;
  end end;

procedure Run315(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B156, B166, B172, B178, B181, B193;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      156: goto B156;
      166: goto B166;
      172: goto B172;
      178: goto B178;
      181: goto B181;
      193: goto B193;
    else D.Trap('invalid continuation') end;
  B156:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(181); goto B181 end else begin D.Step(166); goto B166 end;
  B166:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(181); goto B181 end else begin D.Step(172); goto B172 end;
  B172:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(181); goto B181 end else begin D.Step(178); goto B178 end;
  B178:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(2)] := v2;
    begin D.Step(181); goto B181 end;
  B181:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.ExternalWord(D.Target(1),10);
    D.Store(v6);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 193;
    D.IndirectCall();
    Exit;
  B193:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B196, B208, B209, B219;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      196: goto B196;
      208: goto B208;
      209: goto B209;
      219: goto B219;
    else D.Trap('invalid continuation') end;
  B196:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(776) shr (v4 and 31)));
    if v5=0 then begin D.Step(209); goto B209 end else begin D.Step(208); goto B208 end;
  B208:
    D.ReturnFrame();
    Exit;
  B209:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 219;
    D.Enter(2,D.Frame^);
    Exit;
  B219:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B220, B236, B241, B247, B267, B270, B276, B282, B288, B294, B298, B303;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      220: goto B220;
      236: goto B236;
      241: goto B241;
      247: goto B247;
      267: goto B267;
      270: goto B270;
      276: goto B276;
      282: goto B282;
      288: goto B288;
      294: goto B294;
      298: goto B298;
      303: goto B303;
    else D.Trap('invalid continuation') end;
  B220:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+16;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(236); goto B236 end;
  B236:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(303); goto B303 end else begin D.Step(241); goto B241 end;
  B241:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(298); goto B298 end else begin D.Step(247); goto B247 end;
  B247:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) - (12));
    v9 := Ord((v8>=0) and (v8<=3));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(294); goto B294 end else begin D.Step(267); goto B267 end;
  B267:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B270:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(298); goto B298 end;
  B276:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],4);
    begin D.Step(298); goto B298 end;
  B282:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],8);
    begin D.Step(298); goto B298 end;
  B288:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],4);
    begin D.Step(298); goto B298 end;
  B294:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B298:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(236); goto B236 end;
  B303:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B305, B314, B317, B320, B336, B339, B343, B358, B371, B408;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      305: goto B305;
      314: goto B314;
      317: goto B317;
      320: goto B320;
      336: goto B336;
      339: goto B339;
      343: goto B343;
      358: goto B358;
      371: goto B371;
      408: goto B408;
    else D.Trap('invalid continuation') end;
  B305:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(317); goto B317 end else begin D.Step(314); goto B314 end;
  B314:
    D.Trap('TRAP 72');
    Exit;
  B317:
    PC := 320;
    D.Invoke(D.Target(10),1);
    Exit;
  B320:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(10),9);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 336;
    D.Invoke(D.Target(14),2);
    Exit;
  B336:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(408); goto B408 end else begin D.Step(339); goto B339 end;
  B339:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(358); goto B358 end else begin D.Step(343); goto B343 end;
  B343:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(10),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(Int64(v5)+0)] := 10;
    begin D.Step(371); goto B371 end;
  B358:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(10),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(Int64(v5)+0)] := 11;
    begin D.Step(371); goto B371 end;
  B371:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(10),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.ExternalWord(D.Target(10),9);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.ExternalWord(D.Target(10),10);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := LongInt(Cardinal(v7) shl (2 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+2)];
    D.Words[D.Check(Int64(v5)+1)] := v11;
    v12 := D.ExternalWord(D.Target(10),9);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.ExternalWord(D.Target(10),10);
    if (v13<0) or (v13>v14) then D.Trap('range');
    v15 := LongInt(Cardinal(v13) shl (2 and 31));
    v16 := LongInt(Int64(v12) + (v15));
    D.Words[D.Check(Int64(v16)+2)] := 0;
    begin D.Step(408); goto B408 end;
  B408:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B410, B416, B421, B422, B427, B431;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      410: goto B410;
      416: goto B416;
      421: goto B421;
      422: goto B422;
      427: goto B427;
      431: goto B431;
    else D.Trap('invalid continuation') end;
  B410:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(422); goto B422 end else begin D.Step(416); goto B416 end;
  B416:
    D.ResultWord(204);
    PC := 421;
    D.Invoke(D.Target(9),1);
    Exit;
  B421:
    D.ReturnFrame();
    Exit;
  B422:
    D.ResultWord(205);
    PC := 427;
    D.Invoke(D.Target(9),1);
    Exit;
  B427:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 431;
    D.Invoke(D.Target(9),1);
    Exit;
  B431:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B432, B438, B449, B454, B459;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      432: goto B432;
      438: goto B438;
      449: goto B449;
      454: goto B454;
      459: goto B459;
    else D.Trap('invalid continuation') end;
  B432:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(184);
    PC := 438;
    D.Invoke(D.Target(9),1);
    Exit;
  B438:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (255);
    v3 := LongInt(Int64(19456) + (v2));
    D.ResultWord(v3);
    PC := 449;
    D.Invoke(D.Target(9),2);
    Exit;
  B449:
    D.ResultWord(205);
    PC := 454;
    D.Invoke(D.Target(9),1);
    Exit;
  B454:
    D.ResultWord(33);
    PC := 459;
    D.Invoke(D.Target(9),1);
    Exit;
  B459:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B460, B471, B479, B499, B500, B508, B514, B516, B540, B549, B555;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      460: goto B460;
      471: goto B471;
      479: goto B479;
      499: goto B499;
      500: goto B500;
      508: goto B508;
      514: goto B514;
      516: goto B516;
      540: goto B540;
      549: goto B549;
      555: goto B555;
    else D.Trap('invalid continuation') end;
  B460:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(1),12);
    if v3=0 then begin D.Step(555); goto B555 end else begin D.Step(471); goto B471 end;
  B471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 25);
    if v4=0 then begin D.Step(500); goto B500 end else begin D.Step(479); goto B479 end;
  B479:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.ExternalWord(D.Target(10),9);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Global(6)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 499;
    D.Invoke(D.Target(11),20);
    Exit;
  B499:
    D.ReturnFrame();
    Exit;
  B500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 22);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(514); goto B514 end end else begin D.Step(508); goto B508 end;
  B508:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 17);
    D.ResultWord(v4);
    begin D.Step(514); goto B514 end;
  B514:
    v1 := D.Argument();
    if v1=0 then begin D.Step(555); goto B555 end else begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(10),9);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.ExternalWord(D.Target(10),10);
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := LongInt(Cardinal(v5) shl (2 and 31));
    v8 := LongInt(Int64(v3) + (v7));
    D.ForwardWords(v2,v8,4);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Global(6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 540;
    D.Invoke(D.Target(11),20);
    Exit;
  B540:
    v1 := D.Words[D.Global(6)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 549;
    D.Invoke(D.Target(14),1);
    Exit;
  B549:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 555;
    D.Invoke(D.Target(11),20);
    Exit;
  B555:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B556, B577, B583, B591, B597, B603, B606, B609, B615, B621, B627, B638, B644, B650, B657, B658, B665, B671, B672, B678, B684, B689, B692, B695, B701, B707, B713, B724, B731, B732, B740, B746, B754, B761, B771, B776, B778, B783, B788, B791, B798, B805, B814, B818, B823, B827, B834, B836, B841, B847, B855, B860, B869, B873, B878, B882, B887, B889, B894, B901, B908, B917, B921, B926, B930, B937, B943, B948, B954, B959, B968;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      556: goto B556;
      577: goto B577;
      583: goto B583;
      591: goto B591;
      597: goto B597;
      603: goto B603;
      606: goto B606;
      609: goto B609;
      615: goto B615;
      621: goto B621;
      627: goto B627;
      638: goto B638;
      644: goto B644;
      650: goto B650;
      657: goto B657;
      658: goto B658;
      665: goto B665;
      671: goto B671;
      672: goto B672;
      678: goto B678;
      684: goto B684;
      689: goto B689;
      692: goto B692;
      695: goto B695;
      701: goto B701;
      707: goto B707;
      713: goto B713;
      724: goto B724;
      731: goto B731;
      732: goto B732;
      740: goto B740;
      746: goto B746;
      754: goto B754;
      761: goto B761;
      771: goto B771;
      776: goto B776;
      778: goto B778;
      783: goto B783;
      788: goto B788;
      791: goto B791;
      798: goto B798;
      805: goto B805;
      814: goto B814;
      818: goto B818;
      823: goto B823;
      827: goto B827;
      834: goto B834;
      836: goto B836;
      841: goto B841;
      847: goto B847;
      855: goto B855;
      860: goto B860;
      869: goto B869;
      873: goto B873;
      878: goto B878;
      882: goto B882;
      887: goto B887;
      889: goto B889;
      894: goto B894;
      901: goto B901;
      908: goto B908;
      917: goto B917;
      921: goto B921;
      926: goto B926;
      930: goto B930;
      937: goto B937;
      943: goto B943;
      948: goto B948;
      954: goto B954;
      959: goto B959;
      968: goto B968;
    else D.Trap('invalid continuation') end;
  B556:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 577;
    D.Invoke(D.Target(14),9);
    Exit;
  B577:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 583;
    D.Invoke(D.Target(10),15);
    Exit;
  B583:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(672); goto B672 end else begin D.Step(591); goto B591 end;
  B591:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.ResultWord(0); begin D.Step(603); goto B603 end end else begin D.Step(597); goto B597 end;
  B597:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(272) shr (v2 and 31)));
    D.ResultWord(v3);
    begin D.Step(603); goto B603 end;
  B603:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(609); goto B609 end else begin D.Step(606); goto B606 end;
  B606:
    D.Trap('TRAP 72');
    Exit;
  B609:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 615;
    D.Invoke(D.Target(14),16);
    Exit;
  B615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 621;
    D.Invoke(D.Target(13),2);
    Exit;
  B621:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(11) shr (v2 and 31)));
    if v3=0 then begin D.Step(638); goto B638 end else begin D.Step(627); goto B627 end;
  B627:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 638;
    D.Enter(2,D.Frame^);
    Exit;
  B638:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(658); goto B658 end else begin D.Step(644); goto B644 end;
  B644:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(658); goto B658 end else begin D.Step(650); goto B650 end;
  B650:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 657;
    D.Invoke(D.Target(11),20);
    Exit;
  B657:
    D.ReturnFrame();
    Exit;
  B658:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 665;
    D.Invoke(D.Target(12),1);
    Exit;
  B665:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 671;
    D.Invoke(D.Target(12),4);
    Exit;
  B671:
    D.ReturnFrame();
    Exit;
  B672:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(159) shr (v1 and 31)));
    if v2=0 then begin D.Step(732); goto B732 end else begin D.Step(678); goto B678 end;
  B678:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.ResultWord(0); begin D.Step(689); goto B689 end end else begin D.Step(684); goto B684 end;
  B684:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    D.ResultWord(v3);
    begin D.Step(689); goto B689 end;
  B689:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(695); goto B695 end else begin D.Step(692); goto B692 end;
  B692:
    D.Trap('TRAP 72');
    Exit;
  B695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 701;
    D.Invoke(D.Target(14),16);
    Exit;
  B701:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 707;
    D.Invoke(D.Target(13),2);
    Exit;
  B707:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(11) shr (v2 and 31)));
    if v3=0 then begin D.Step(724); goto B724 end else begin D.Step(713); goto B713 end;
  B713:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 724;
    D.Enter(2,D.Frame^);
    Exit;
  B724:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 731;
    D.Invoke(D.Target(11),20);
    Exit;
  B731:
    D.ReturnFrame();
    Exit;
  B732:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(836); goto B836 end else begin D.Step(740); goto B740 end;
  B740:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 746;
    D.Invoke(D.Target(14),9);
    Exit;
  B746:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(778); goto B778 end else begin D.Step(754); goto B754 end;
  B754:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(771); goto B771 end else begin D.Step(761); goto B761 end;
  B761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+20;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 771;
    D.Enter(2,D.Frame^);
    Exit;
  B771:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 776;
    D.Invoke(D.Target(11),24);
    Exit;
  B776:
    begin D.Step(937); goto B937 end;
  B778:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 783;
    D.Invoke(D.Target(11),18);
    Exit;
  B783:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 788;
    D.Invoke(D.Target(11),18);
    Exit;
  B788:
    PC := 791;
    D.Invoke(D.Target(11),10);
    Exit;
  B791:
    v1 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 798;
    D.Invoke(D.Target(11),6);
    Exit;
  B798:
    v1 := D.ExternalAddress(D.Target(11),4);
    Inc(D.Words[D.Check(v1)],1);
    PC := 805;
    D.Invoke(D.Target(11),10);
    Exit;
  B805:
    v1 := D.ExternalAddress(D.Target(11),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ResultWord(115);
    PC := 814;
    D.Invoke(D.Target(9),1);
    Exit;
  B814:
    D.ResultWord(2);
    PC := 818;
    D.Invoke(D.Target(9),1);
    Exit;
  B818:
    D.ResultWord(205);
    PC := 823;
    D.Invoke(D.Target(9),1);
    Exit;
  B823:
    D.ResultWord(4);
    PC := 827;
    D.Invoke(D.Target(9),1);
    Exit;
  B827:
    v1 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 834;
    D.Invoke(D.Target(11),24);
    Exit;
  B834:
    begin D.Step(937); goto B937 end;
  B836:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 841;
    D.Invoke(D.Target(11),18);
    Exit;
  B841:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 847;
    D.Invoke(D.Target(14),9);
    Exit;
  B847:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(889); goto B889 end else begin D.Step(855); goto B855 end;
  B855:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 860;
    D.Invoke(D.Target(11),6);
    Exit;
  B860:
    v1 := D.ExternalAddress(D.Target(11),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ResultWord(115);
    PC := 869;
    D.Invoke(D.Target(9),1);
    Exit;
  B869:
    D.ResultWord(2);
    PC := 873;
    D.Invoke(D.Target(9),1);
    Exit;
  B873:
    D.ResultWord(205);
    PC := 878;
    D.Invoke(D.Target(9),1);
    Exit;
  B878:
    D.ResultWord(4);
    PC := 882;
    D.Invoke(D.Target(9),1);
    Exit;
  B882:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 887;
    D.Invoke(D.Target(11),24);
    Exit;
  B887:
    begin D.Step(937); goto B937 end;
  B889:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 894;
    D.Invoke(D.Target(11),18);
    Exit;
  B894:
    v1 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 901;
    D.Invoke(D.Target(11),6);
    Exit;
  B901:
    v1 := D.ExternalAddress(D.Target(11),4);
    Inc(D.Words[D.Check(v1)],1);
    PC := 908;
    D.Invoke(D.Target(11),10);
    Exit;
  B908:
    v1 := D.ExternalAddress(D.Target(11),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ResultWord(115);
    PC := 917;
    D.Invoke(D.Target(9),1);
    Exit;
  B917:
    D.ResultWord(2);
    PC := 921;
    D.Invoke(D.Target(9),1);
    Exit;
  B921:
    D.ResultWord(205);
    PC := 926;
    D.Invoke(D.Target(9),1);
    Exit;
  B926:
    D.ResultWord(4);
    PC := 930;
    D.Invoke(D.Target(9),1);
    Exit;
  B930:
    v1 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 937;
    D.Invoke(D.Target(11),24);
    Exit;
  B937:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 943;
    D.Invoke(D.Target(14),11);
    Exit;
  B943:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 948;
    D.Invoke(D.Target(11),24);
    Exit;
  B948:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 954;
    D.Invoke(D.Target(14),11);
    Exit;
  B954:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 959;
    D.Invoke(D.Target(11),24);
    Exit;
  B959:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Pool()+28;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(7);
    PC := 968;
    D.Invoke(D.Target(8),6);
    Exit;
  B968:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B969, B975, B981, B986, B1001, B1006, B1011, B1015, B1020, B1021, B1026, B1030, B1031, B1046, B1051, B1056, B1062, B1063, B1068, B1072, B1077, B1078, B1083, B1087;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      969: goto B969;
      975: goto B975;
      981: goto B981;
      986: goto B986;
      1001: goto B1001;
      1006: goto B1006;
      1011: goto B1011;
      1015: goto B1015;
      1020: goto B1020;
      1021: goto B1021;
      1026: goto B1026;
      1030: goto B1030;
      1031: goto B1031;
      1046: goto B1046;
      1051: goto B1051;
      1056: goto B1056;
      1062: goto B1062;
      1063: goto B1063;
      1068: goto B1068;
      1072: goto B1072;
      1077: goto B1077;
      1078: goto B1078;
      1083: goto B1083;
      1087: goto B1087;
    else D.Trap('invalid continuation') end;
  B969:
    D.Reserve(1);
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    PC := 975;
    D.Enter(5,D.Frame^);
    Exit;
  B975:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(139);
    PC := 981;
    D.Invoke(D.Target(9),1);
    Exit;
  B981:
    D.ResultWord(229);
    PC := 986;
    D.Invoke(D.Target(9),1);
    Exit;
  B986:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v1)+Int64(v4)*7);
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if v7=0 then begin D.Step(1031); goto B1031 end else begin D.Step(1001); goto B1001 end;
  B1001:
    D.ResultWord(93);
    PC := 1006;
    D.Invoke(D.Target(9),1);
    Exit;
  B1006:
    D.ResultWord(31);
    PC := 1011;
    D.Invoke(D.Target(9),1);
    Exit;
  B1011:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1021); goto B1021 end else begin D.Step(1015); goto B1015 end;
  B1015:
    D.ResultWord(203);
    PC := 1020;
    D.Invoke(D.Target(9),1);
    Exit;
  B1020:
    D.ReturnFrame();
    Exit;
  B1021:
    D.ResultWord(202);
    PC := 1026;
    D.Invoke(D.Target(9),1);
    Exit;
  B1026:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1030;
    D.Invoke(D.Target(9),2);
    Exit;
  B1030:
    D.ReturnFrame();
    Exit;
  B1031:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v1)+Int64(v4)*7);
    v7 := D.Words[D.Check(Int64(v6)+6)];
    if v7=0 then begin D.Step(1063); goto B1063 end else begin D.Step(1046); goto B1046 end;
  B1046:
    D.ResultWord(93);
    PC := 1051;
    D.Invoke(D.Target(9),1);
    Exit;
  B1051:
    D.ResultWord(194);
    PC := 1056;
    D.Invoke(D.Target(9),1);
    Exit;
  B1056:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1062;
    D.Invoke(D.Target(9),2);
    Exit;
  B1062:
    D.ReturnFrame();
    Exit;
  B1063:
    D.ResultWord(93);
    PC := 1068;
    D.Invoke(D.Target(9),1);
    Exit;
  B1068:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1078); goto B1078 end else begin D.Step(1072); goto B1072 end;
  B1072:
    D.ResultWord(195);
    PC := 1077;
    D.Invoke(D.Target(9),1);
    Exit;
  B1077:
    D.ReturnFrame();
    Exit;
  B1078:
    D.ResultWord(194);
    PC := 1083;
    D.Invoke(D.Target(9),1);
    Exit;
  B1083:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1087;
    D.Invoke(D.Target(9),2);
    Exit;
  B1087:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1088, B1105, B1113, B1119, B1125, B1128, B1129, B1132, B1135;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1088: goto B1088;
      1105: goto B1105;
      1113: goto B1113;
      1119: goto B1119;
      1125: goto B1125;
      1128: goto B1128;
      1129: goto B1129;
      1132: goto B1132;
      1135: goto B1135;
    else D.Trap('invalid continuation') end;
  B1088:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v7 <> 2147483520);
    if v8=0 then begin D.Step(1128); goto B1128 end else begin D.Step(1105); goto B1105 end;
  B1105:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1113;
    D.Invoke(D.Target(14),8);
    Exit;
  B1113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1119;
    D.Invoke(D.Target(13),2);
    Exit;
  B1119:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1125;
    D.Invoke(D.Target(11),18);
    Exit;
  B1125:
    PC := 1128;
    D.Invoke(D.Target(11),14);
    Exit;
  B1128:
    PC := 1129;
    D.Enter(11,D.Frame^);
    Exit;
  B1129:
    PC := 1132;
    D.Invoke(D.Target(8),1);
    Exit;
  B1132:
    PC := 1135;
    D.Invoke(D.Target(8),3);
    Exit;
  B1135:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1136, B1154, B1156, B1163, B1170, B1177, B1184, B1191, B1196, B1198, B1204, B1207, B1214, B1216, B1221, B1223;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1136: goto B1136;
      1154: goto B1154;
      1156: goto B1156;
      1163: goto B1163;
      1170: goto B1170;
      1177: goto B1177;
      1184: goto B1184;
      1191: goto B1191;
      1196: goto B1196;
      1198: goto B1198;
      1204: goto B1204;
      1207: goto B1207;
      1214: goto B1214;
      1216: goto B1216;
      1221: goto B1221;
      1223: goto B1223;
    else D.Trap('invalid continuation') end;
  B1136:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(1156); goto B1156 end else begin D.Step(1154); goto B1154 end;
  B1154:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1156:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 16);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1196); goto B1196 end end else begin D.Step(1163); goto B1163 end;
  B1163:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 21);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1196); goto B1196 end end else begin D.Step(1170); goto B1170 end;
  B1170:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 19);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1196); goto B1196 end end else begin D.Step(1177); goto B1177 end;
  B1177:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 23);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1196); goto B1196 end end else begin D.Step(1184); goto B1184 end;
  B1184:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 17);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1196); goto B1196 end end else begin D.Step(1191); goto B1191 end;
  B1191:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 22);
    D.ResultWord(v3);
    begin D.Step(1196); goto B1196 end;
  B1196:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1223); goto B1223 end else begin D.Step(1198); goto B1198 end;
  B1198:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1204;
    D.Invoke(D.Target(14),8);
    Exit;
  B1204:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1207;
    D.Enter(3,D.Frame^);
    Exit;
  B1207:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1216); goto B1216 end else begin D.Step(1214); goto B1214 end;
  B1214:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1216:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1221;
    D.Invoke(D.Target(14),6);
    Exit;
  B1221:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1223:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1225, B1252, B1255, B1257, B1263, B1271, B1283, B1293, B1296, B1301, B1311, B1313, B1320, B1325, B1332, B1337, B1341, B1343, B1360, B1363, B1369, B1372, B1376, B1379, B1384, B1390, B1401, B1406, B1415, B1423, B1428, B1433, B1438, B1440, B1457, B1462, B1465, B1471, B1481, B1486, B1492, B1494, B1511, B1516, B1522, B1527, B1532, B1537, B1539, B1556, B1561, B1563, B1568, B1570, B1575, B1580, B1582, B1592, B1598;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1225: goto B1225;
      1252: goto B1252;
      1255: goto B1255;
      1257: goto B1257;
      1263: goto B1263;
      1271: goto B1271;
      1283: goto B1283;
      1293: goto B1293;
      1296: goto B1296;
      1301: goto B1301;
      1311: goto B1311;
      1313: goto B1313;
      1320: goto B1320;
      1325: goto B1325;
      1332: goto B1332;
      1337: goto B1337;
      1341: goto B1341;
      1343: goto B1343;
      1360: goto B1360;
      1363: goto B1363;
      1369: goto B1369;
      1372: goto B1372;
      1376: goto B1376;
      1379: goto B1379;
      1384: goto B1384;
      1390: goto B1390;
      1401: goto B1401;
      1406: goto B1406;
      1415: goto B1415;
      1423: goto B1423;
      1428: goto B1428;
      1433: goto B1433;
      1438: goto B1438;
      1440: goto B1440;
      1457: goto B1457;
      1462: goto B1462;
      1465: goto B1465;
      1471: goto B1471;
      1481: goto B1481;
      1486: goto B1486;
      1492: goto B1492;
      1494: goto B1494;
      1511: goto B1511;
      1516: goto B1516;
      1522: goto B1522;
      1527: goto B1527;
      1532: goto B1532;
      1537: goto B1537;
      1539: goto B1539;
      1556: goto B1556;
      1561: goto B1561;
      1563: goto B1563;
      1568: goto B1568;
      1570: goto B1570;
      1575: goto B1575;
      1580: goto B1580;
      1582: goto B1582;
      1592: goto B1592;
      1598: goto B1598;
    else D.Trap('invalid continuation') end;
  B1225:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 <> 26);
    if v7=0 then begin D.Step(1255); goto B1255 end else begin D.Step(1252); goto B1252 end;
  B1252:
    D.Trap('TRAP 72');
    Exit;
  B1255:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1257); goto B1257 end;
  B1257:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1598); goto B1598 end else begin D.Step(1263); goto B1263 end;
  B1263:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 73);
    if v3=0 then begin D.Step(1592); goto B1592 end else begin D.Step(1271); goto B1271 end;
  B1271:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 <> 6);
    if v7=0 then begin D.Step(1293); goto B1293 end else begin D.Step(1283); goto B1283 end;
  B1283:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1293;
    D.Enter(2,D.Frame^);
    Exit;
  B1293:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1296); goto B1296 end;
  B1296:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1313); goto B1313 end else begin D.Step(1301); goto B1301 end;
  B1301:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1311;
    D.Enter(2,D.Frame^);
    Exit;
  B1311:
    begin D.Step(1296); goto B1296 end;
  B1313:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 28);
    if v3=0 then begin D.Step(1325); goto B1325 end else begin D.Step(1320); goto B1320 end;
  B1320:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1296); goto B1296 end;
  B1325:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 27);
    if v3=0 then begin D.Step(1337); goto B1337 end else begin D.Step(1332); goto B1332 end;
  B1332:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1296); goto B1296 end;
  B1337:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1341;
    D.Invoke(D.Target(10),11);
    Exit;
  B1341:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1440); goto B1440 end else begin D.Step(1343); goto B1343 end;
  B1343:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 <> 14);
    if v8=0 then begin D.Step(1363); goto B1363 end else begin D.Step(1360); goto B1360 end;
  B1360:
    D.Trap('TRAP 72');
    Exit;
  B1363:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1369;
    D.Invoke(D.Target(14),8);
    Exit;
  B1369:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1372;
    D.Enter(3,D.Frame^);
    Exit;
  B1372:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1376;
    D.Enter(13,D.Frame^);
    Exit;
  B1376:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1423); goto B1423 end else begin D.Step(1379); goto B1379 end;
  B1379:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1384;
    D.Invoke(D.Target(14),9);
    Exit;
  B1384:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1401); goto B1401 end else begin D.Step(1390); goto B1390 end;
  B1390:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v2,v4,kdDiv);
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(Int64(v1)+1)] := v6;
    begin D.Step(1423); goto B1423 end;
  B1401:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1406;
    D.Invoke(D.Target(11),18);
    Exit;
  B1406:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1415;
    D.Invoke(D.Target(11),26);
    Exit;
  B1415:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(6)];
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 1423;
    D.Invoke(D.Target(11),6);
    Exit;
  B1423:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1428;
    D.Invoke(D.Target(11),24);
    Exit;
  B1428:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1433;
    D.Invoke(D.Target(14),11);
    Exit;
  B1433:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1438;
    D.Invoke(D.Target(11),24);
    Exit;
  B1438:
    begin D.Step(1592); goto B1592 end;
  B1440:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 12);
    if v8=0 then begin D.Step(1494); goto B1494 end else begin D.Step(1457); goto B1457 end;
  B1457:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1462;
    D.Invoke(D.Target(14),8);
    Exit;
  B1462:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1465;
    D.Enter(3,D.Frame^);
    Exit;
  B1465:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 2);
    if v3=0 then begin D.Step(1481); goto B1481 end else begin D.Step(1471); goto B1471 end;
  B1471:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1481;
    D.Enter(2,D.Frame^);
    Exit;
  B1481:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1486;
    D.Invoke(D.Target(13),2);
    Exit;
  B1486:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1492;
    D.Invoke(D.Target(11),24);
    Exit;
  B1492:
    begin D.Step(1592); goto B1592 end;
  B1494:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 13);
    if v8=0 then begin D.Step(1539); goto B1539 end else begin D.Step(1511); goto B1511 end;
  B1511:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1516;
    D.Invoke(D.Target(13),2);
    Exit;
  B1516:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1532); goto B1532 end else begin D.Step(1522); goto B1522 end;
  B1522:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1527;
    D.Invoke(D.Target(14),2);
    Exit;
  B1527:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1532;
    D.Invoke(D.Target(12),4);
    Exit;
  B1532:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1537;
    D.Invoke(D.Target(11),24);
    Exit;
  B1537:
    begin D.Step(1592); goto B1592 end;
  B1539:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 15);
    if v8=0 then begin D.Step(1582); goto B1582 end else begin D.Step(1556); goto B1556 end;
  B1556:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1561;
    D.Invoke(D.Target(10),11);
    Exit;
  B1561:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1570); goto B1570 end else begin D.Step(1563); goto B1563 end;
  B1563:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1568;
    D.Invoke(D.Target(14),16);
    Exit;
  B1568:
    begin D.Step(1575); goto B1575 end;
  B1570:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1575;
    D.Invoke(D.Target(14),10);
    Exit;
  B1575:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1580;
    D.Invoke(D.Target(11),24);
    Exit;
  B1580:
    begin D.Step(1592); goto B1592 end;
  B1582:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1592;
    D.Enter(2,D.Frame^);
    Exit;
  B1592:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1257); goto B1257 end;
  B1598:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1599, B1610, B1613, B1627, B1645, B1648, B1653, B1656, B1664, B1667, B1672, B1677, B1682, B1683, B1697, B1711, B1714, B1734, B1737, B1744, B1749, B1751, B1756, B1761, B1766, B1770, B1772, B1777, B1782, B1786, B1797, B1802, B1807, B1812, B1816, B1825, B1830, B1835, B1840, B1844, B1847, B1868;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1599: goto B1599;
      1610: goto B1610;
      1613: goto B1613;
      1627: goto B1627;
      1645: goto B1645;
      1648: goto B1648;
      1653: goto B1653;
      1656: goto B1656;
      1664: goto B1664;
      1667: goto B1667;
      1672: goto B1672;
      1677: goto B1677;
      1682: goto B1682;
      1683: goto B1683;
      1697: goto B1697;
      1711: goto B1711;
      1714: goto B1714;
      1734: goto B1734;
      1737: goto B1737;
      1744: goto B1744;
      1749: goto B1749;
      1751: goto B1751;
      1756: goto B1756;
      1761: goto B1761;
      1766: goto B1766;
      1770: goto B1770;
      1772: goto B1772;
      1777: goto B1777;
      1782: goto B1782;
      1786: goto B1786;
      1797: goto B1797;
      1802: goto B1802;
      1807: goto B1807;
      1812: goto B1812;
      1816: goto B1816;
      1825: goto B1825;
      1830: goto B1830;
      1835: goto B1835;
      1840: goto B1840;
      1844: goto B1844;
      1847: goto B1847;
      1868: goto B1868;
    else D.Trap('invalid continuation') end;
  B1599:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(1613); goto B1613 end else begin D.Step(1610); goto B1610 end;
  B1610:
    D.Trap('TRAP 72');
    Exit;
  B1613:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(1683); goto B1683 end else begin D.Step(1627); goto B1627 end;
  B1627:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v7 < 0);
    if v8=0 then begin D.Step(1648); goto B1648 end else begin D.Step(1645); goto B1645 end;
  B1645:
    D.Trap('TRAP 72');
    Exit;
  B1648:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1656); goto B1656 end else begin D.Step(1653); goto B1653 end;
  B1653:
    D.Trap('TRAP 72');
    Exit;
  B1656:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 65532);
    if v3=0 then begin D.Step(1667); goto B1667 end else begin D.Step(1664); goto B1664 end;
  B1664:
    D.Trap('TRAP 72');
    Exit;
  B1667:
    D.ResultWord(255);
    PC := 1672;
    D.Invoke(D.Target(9),1);
    Exit;
  B1672:
    D.ResultWord(30);
    PC := 1677;
    D.Invoke(D.Target(9),1);
    Exit;
  B1677:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1682;
    D.Invoke(D.Target(9),2);
    Exit;
  B1682:
    D.ReturnFrame();
    Exit;
  B1683:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if v6=0 then begin D.Step(1844); goto B1844 end else begin D.Step(1697); goto B1697 end;
  B1697:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(1714); goto B1714 end else begin D.Step(1711); goto B1711 end;
  B1711:
    D.Trap('TRAP 72');
    Exit;
  B1714:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(5)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := Ord(v7 > v9);
    if v10=0 then begin D.Step(1737); goto B1737 end else begin D.Step(1734); goto B1734 end;
  B1734:
    D.Trap('TRAP 72');
    Exit;
  B1737:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(1751); goto B1751 end else begin D.Step(1744); goto B1744 end;
  B1744:
    D.ResultWord(85);
    PC := 1749;
    D.Invoke(D.Target(9),1);
    Exit;
  B1749:
    begin D.Step(1844); goto B1844 end;
  B1751:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1772); goto B1772 end else begin D.Step(1756); goto B1756 end;
  B1756:
    D.ResultWord(255);
    PC := 1761;
    D.Invoke(D.Target(9),1);
    Exit;
  B1761:
    D.ResultWord(118);
    PC := 1766;
    D.Invoke(D.Target(9),1);
    Exit;
  B1766:
    D.ResultWord(4);
    PC := 1770;
    D.Invoke(D.Target(9),1);
    Exit;
  B1770:
    begin D.Step(1844); goto B1844 end;
  B1772:
    D.ResultWord(139);
    PC := 1777;
    D.Invoke(D.Target(9),1);
    Exit;
  B1777:
    D.ResultWord(118);
    PC := 1782;
    D.Invoke(D.Target(9),1);
    Exit;
  B1782:
    D.ResultWord(4);
    PC := 1786;
    D.Invoke(D.Target(9),1);
    Exit;
  B1786:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) - (2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(1825); goto B1825 end else begin D.Step(1797); goto B1797 end;
  B1797:
    D.ResultWord(54);
    PC := 1802;
    D.Invoke(D.Target(9),1);
    Exit;
  B1802:
    D.ResultWord(139);
    PC := 1807;
    D.Invoke(D.Target(9),1);
    Exit;
  B1807:
    D.ResultWord(116);
    PC := 1812;
    D.Invoke(D.Target(9),1);
    Exit;
  B1812:
    D.ResultWord(4);
    PC := 1816;
    D.Invoke(D.Target(9),1);
    Exit;
  B1816:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1797); goto B1797 end else begin D.Step(1825); goto B1825 end;
  B1825:
    D.ResultWord(54);
    PC := 1830;
    D.Invoke(D.Target(9),1);
    Exit;
  B1830:
    D.ResultWord(255);
    PC := 1835;
    D.Invoke(D.Target(9),1);
    Exit;
  B1835:
    D.ResultWord(116);
    PC := 1840;
    D.Invoke(D.Target(9),1);
    Exit;
  B1840:
    D.ResultWord(4);
    PC := 1844;
    D.Invoke(D.Target(9),1);
    Exit;
  B1844:
    PC := 1847;
    D.Invoke(D.Target(8),1);
    Exit;
  B1847:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.ExternalWord(D.Target(8),2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v3)+2)] := v5;
    v6 := D.ExternalWord(D.Target(8),2);
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    PC := 1868;
    D.Invoke(D.Target(8),3);
    Exit;
  B1868:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1869, B1892, B1898, B1909, B1933, B1935, B1938, B1945, B1948, B1954, B1963, B1965, B1972, B1979, B1987, B1993, B1995, B2005, B2010, B2012, B2014, B2020, B2028, B2031, B2039, B2042, B2047, B2060, B2062, B2072, B2074, B2080, B2086, B2091, B2097, B2099, B2103, B2109, B2120, B2140, B2142, B2150, B2158, B2164, B2167, B2172, B2175, B2186, B2210, B2212;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1869: goto B1869;
      1892: goto B1892;
      1898: goto B1898;
      1909: goto B1909;
      1933: goto B1933;
      1935: goto B1935;
      1938: goto B1938;
      1945: goto B1945;
      1948: goto B1948;
      1954: goto B1954;
      1963: goto B1963;
      1965: goto B1965;
      1972: goto B1972;
      1979: goto B1979;
      1987: goto B1987;
      1993: goto B1993;
      1995: goto B1995;
      2005: goto B2005;
      2010: goto B2010;
      2012: goto B2012;
      2014: goto B2014;
      2020: goto B2020;
      2028: goto B2028;
      2031: goto B2031;
      2039: goto B2039;
      2042: goto B2042;
      2047: goto B2047;
      2060: goto B2060;
      2062: goto B2062;
      2072: goto B2072;
      2074: goto B2074;
      2080: goto B2080;
      2086: goto B2086;
      2091: goto B2091;
      2097: goto B2097;
      2099: goto B2099;
      2103: goto B2103;
      2109: goto B2109;
      2120: goto B2120;
      2140: goto B2140;
      2142: goto B2142;
      2150: goto B2150;
      2158: goto B2158;
      2164: goto B2164;
      2167: goto B2167;
      2172: goto B2172;
      2175: goto B2175;
      2186: goto B2186;
      2210: goto B2210;
      2212: goto B2212;
    else D.Trap('invalid continuation') end;
  B1869:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.ExternalWord(D.Target(12),2);
    v6 := Ord(v5 > 0);
    D.Words[D.Check(D.Frame^+9)] := v6;
    if v6=0 then begin D.Step(1935); goto B1935 end else begin D.Step(1892); goto B1892 end;
  B1892:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(94);
    PC := 1898;
    D.Invoke(D.Target(14),2);
    Exit;
  B1898:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1909;
    D.Invoke(D.Target(11),3);
    Exit;
  B1909:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(48);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v5)+0)] := 155;
    D.Words[D.Check(Int64(v5)+1)] := 221;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 1933;
    D.Invoke(D.Target(11),4);
    Exit;
  B1933:
    D.Release(3);
    begin D.Step(1935); goto B1935 end;
  B1935:
    PC := 1938;
    D.Invoke(D.Target(11),13);
    Exit;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 74);
    if v3=0 then begin D.Step(1948); goto B1948 end else begin D.Step(1945); goto B1945 end;
  B1945:
    D.Trap('TRAP 72');
    Exit;
  B1948:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1965); goto B1965 end else begin D.Step(1954); goto B1954 end;
  B1954:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+30;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1963;
    D.Enter(2,D.Frame^);
    Exit;
  B1963:
    begin D.Step(2142); goto B2142 end;
  B1965:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 3);
    if v4=0 then begin D.Step(2074); goto B2074 end else begin D.Step(1972); goto B1972 end;
  B1972:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(2074); goto B2074 end else begin D.Step(1979); goto B1979 end;
  B1979:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1993); goto B1993 end end else begin D.Step(1987); goto B1987 end;
  B1987:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 5);
    D.ResultWord(v5);
    begin D.Step(1993); goto B1993 end;
  B1993:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2074); goto B2074 end else begin D.Step(1995); goto B1995 end;
  B1995:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(2014); goto B2014 end else begin D.Step(2005); goto B2005 end;
  B2005:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2010;
    D.Enter(14,D.Frame^);
    Exit;
  B2010:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2012;
    D.Enter(15,D.Frame^);
    Exit;
  B2012:
    begin D.Step(2142); goto B2142 end;
  B2014:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(2062); goto B2062 end else begin D.Step(2020); goto B2020 end;
  B2020:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 71);
    if v4=0 then begin D.Step(2031); goto B2031 end else begin D.Step(2028); goto B2028 end;
  B2028:
    D.Trap('TRAP 72');
    Exit;
  B2031:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 2);
    if v5=0 then begin D.Step(2042); goto B2042 end else begin D.Step(2039); goto B2039 end;
  B2039:
    D.Trap('TRAP 72');
    Exit;
  B2042:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2047;
    D.Enter(14,D.Frame^);
    Exit;
  B2047:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2060;
    D.Invoke(D.Target(15),1);
    Exit;
  B2060:
    begin D.Step(2142); goto B2142 end;
  B2062:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+33;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2072;
    D.Enter(2,D.Frame^);
    Exit;
  B2072:
    begin D.Step(2142); goto B2142 end;
  B2074:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2080;
    D.Invoke(D.Target(13),2);
    Exit;
  B2080:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(2099); goto B2099 end else begin D.Step(2086); goto B2086 end;
  B2086:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2091;
    D.Invoke(D.Target(14),2);
    Exit;
  B2091:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2097;
    D.Invoke(D.Target(11),20);
    Exit;
  B2097:
    begin D.Step(2103); goto B2103 end;
  B2099:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,4);
    begin D.Step(2103); goto B2103 end;
  B2103:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2109;
    D.Enter(14,D.Frame^);
    Exit;
  B2109:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2120;
    D.Invoke(D.Target(11),3);
    Exit;
  B2120:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(24);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v5)+0)] := 255;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 2140;
    D.Invoke(D.Target(11),4);
    Exit;
  B2140:
    D.Release(2);
    begin D.Step(2142); goto B2142 end;
  B2142:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(2172); goto B2172 end else begin D.Step(2150); goto B2150 end;
  B2150:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2158;
    D.Invoke(D.Target(14),8);
    Exit;
  B2158:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(2167); goto B2167 end else begin D.Step(2164); goto B2164 end;
  B2164:
    D.Trap('TRAP 72');
    Exit;
  B2167:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 2172;
    D.Invoke(D.Target(11),16);
    Exit;
  B2172:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(2212); goto B2212 end else begin D.Step(2175); goto B2175 end;
  B2175:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2186;
    D.Invoke(D.Target(11),3);
    Exit;
  B2186:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(32);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v5)+0)] := 155;
    D.Words[D.Check(Int64(v5)+1)] := 221;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 2210;
    D.Invoke(D.Target(11),4);
    Exit;
  B2210:
    D.Release(3);
    begin D.Step(2212); goto B2212 end;
  B2212:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2213, B2227, B2231, B2235, B2243, B2247, B2250, B2255, B2257, B2262, B2271, B2274, B2279, B2281, B2286, B2295;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2213: goto B2213;
      2227: goto B2227;
      2231: goto B2231;
      2235: goto B2235;
      2243: goto B2243;
      2247: goto B2247;
      2250: goto B2250;
      2255: goto B2255;
      2257: goto B2257;
      2262: goto B2262;
      2271: goto B2271;
      2274: goto B2274;
      2279: goto B2279;
      2281: goto B2281;
      2286: goto B2286;
      2295: goto B2295;
    else D.Trap('invalid continuation') end;
  B2213:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 2227;
    D.Invoke(D.Target(8),1);
    Exit;
  B2227:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 2231;
    D.Invoke(D.Target(8),1);
    Exit;
  B2231:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 2235;
    D.Invoke(D.Target(8),1);
    Exit;
  B2235:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2243;
    D.Invoke(D.Target(13),1);
    Exit;
  B2243:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2247;
    D.Invoke(D.Target(8),3);
    Exit;
  B2247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2250); goto B2250 end;
  B2250:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2255); goto B2255 end;
  B2255:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2257;
    D.Enter(4,D.Frame^);
    Exit;
  B2257:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2250); goto B2250 end;
  B2262:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    PC := 2271;
    D.Invoke(D.Target(8),3);
    Exit;
  B2271:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2274); goto B2274 end;
  B2274:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2286); goto B2286 end else begin D.Step(2279); goto B2279 end;
  B2279:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2281;
    D.Enter(4,D.Frame^);
    Exit;
  B2281:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2274); goto B2274 end;
  B2286:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 2295;
    D.Invoke(D.Target(8),3);
    Exit;
  B2295:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2296, B2331, B2337, B2342, B2351, B2358, B2367, B2373, B2383, B2390, B2397, B2405, B2410, B2417, B2421, B2428, B2432, B2442, B2447, B2452, B2458, B2464, B2468, B2486, B2500, B2505, B2511, B2517, B2527, B2529, B2536, B2541, B2547, B2553, B2559, B2565, B2572, B2573, B2580, B2581, B2584, B2594, B2599, B2605, B2611, B2616, B2619, B2621, B2627, B2632, B2635, B2647, B2659, B2666, B2671, B2678, B2681, B2686, B2688, B2693, B2702, B2711;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2296: goto B2296;
      2331: goto B2331;
      2337: goto B2337;
      2342: goto B2342;
      2351: goto B2351;
      2358: goto B2358;
      2367: goto B2367;
      2373: goto B2373;
      2383: goto B2383;
      2390: goto B2390;
      2397: goto B2397;
      2405: goto B2405;
      2410: goto B2410;
      2417: goto B2417;
      2421: goto B2421;
      2428: goto B2428;
      2432: goto B2432;
      2442: goto B2442;
      2447: goto B2447;
      2452: goto B2452;
      2458: goto B2458;
      2464: goto B2464;
      2468: goto B2468;
      2486: goto B2486;
      2500: goto B2500;
      2505: goto B2505;
      2511: goto B2511;
      2517: goto B2517;
      2527: goto B2527;
      2529: goto B2529;
      2536: goto B2536;
      2541: goto B2541;
      2547: goto B2547;
      2553: goto B2553;
      2559: goto B2559;
      2565: goto B2565;
      2572: goto B2572;
      2573: goto B2573;
      2580: goto B2580;
      2581: goto B2581;
      2584: goto B2584;
      2594: goto B2594;
      2599: goto B2599;
      2605: goto B2605;
      2611: goto B2611;
      2616: goto B2616;
      2619: goto B2619;
      2621: goto B2621;
      2627: goto B2627;
      2632: goto B2632;
      2635: goto B2635;
      2647: goto B2647;
      2659: goto B2659;
      2666: goto B2666;
      2671: goto B2671;
      2678: goto B2678;
      2681: goto B2681;
      2686: goto B2686;
      2688: goto B2688;
      2693: goto B2693;
      2702: goto B2702;
      2711: goto B2711;
    else D.Trap('invalid continuation') end;
  B2296:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+14)] := v6;
    v7 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+17)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.ResultWord(v11);
    PC := 2331;
    D.Invoke(D.Target(10),15);
    Exit;
  B2331:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(2351); goto B2351 end else begin D.Step(2337); goto B2337 end;
  B2337:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(2351); goto B2351 end else begin D.Step(2342); goto B2342 end;
  B2342:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2351;
    D.Enter(2,D.Frame^);
    Exit;
  B2351:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 2358;
    D.Invoke(D.Target(13),3);
    Exit;
  B2358:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2367;
    D.Invoke(D.Target(14),16);
    Exit;
  B2367:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2383); goto B2383 end else begin D.Step(2373); goto B2373 end;
  B2373:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2383;
    D.Enter(2,D.Frame^);
    Exit;
  B2383:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2390;
    D.Invoke(D.Target(13),2);
    Exit;
  B2390:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2397;
    D.Invoke(D.Target(11),20);
    Exit;
  B2397:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    begin D.Step(2405); goto B2405 end;
  B2405:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2447); goto B2447 end else begin D.Step(2410); goto B2410 end;
  B2410:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 79);
    if v3=0 then begin D.Step(2421); goto B2421 end else begin D.Step(2417); goto B2417 end;
  B2417:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(2442); goto B2442 end;
  B2421:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 52);
    if v3=0 then begin D.Step(2432); goto B2432 end else begin D.Step(2428); goto B2428 end;
  B2428:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(2442); goto B2442 end;
  B2432:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2442;
    D.Enter(2,D.Frame^);
    Exit;
  B2442:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2405); goto B2405 end;
  B2447:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2500); goto B2500 end else begin D.Step(2452); goto B2452 end;
  B2452:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2458;
    D.Invoke(D.Target(13),2);
    Exit;
  B2458:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(2500); goto B2500 end else begin D.Step(2464); goto B2464 end;
  B2464:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2468;
    D.Enter(6,D.Frame^);
    Exit;
  B2468:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.ExternalWord(D.Target(10),9);
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2486;
    D.Invoke(D.Target(11),20);
    Exit;
  B2486:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.ExternalWord(D.Target(10),9);
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    D.ForwardWords(v1,v6,4);
    begin D.Step(2500); goto B2500 end;
  B2500:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2529); goto B2529 end else begin D.Step(2505); goto B2505 end;
  B2505:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2511;
    D.Invoke(D.Target(13),2);
    Exit;
  B2511:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(2536); goto B2536 end else begin D.Step(2517); goto B2517 end;
  B2517:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2527;
    D.Enter(2,D.Frame^);
    Exit;
  B2527:
    begin D.Step(2536); goto B2536 end;
  B2529:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v3)+1)] := 1;
    begin D.Step(2536); goto B2536 end;
  B2536:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2581); goto B2581 end else begin D.Step(2541); goto B2541 end;
  B2541:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2581); goto B2581 end else begin D.Step(2547); goto B2547 end;
  B2547:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2581); goto B2581 end else begin D.Step(2553); goto B2553 end;
  B2553:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2581); goto B2581 end else begin D.Step(2559); goto B2559 end;
  B2559:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2573); goto B2573 end else begin D.Step(2565); goto B2565 end;
  B2565:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(2581); goto B2581 end else begin D.Step(2572); goto B2572 end;
  B2572:
    D.ReturnFrame();
    Exit;
  B2573:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(2581); goto B2581 end else begin D.Step(2580); goto B2580 end;
  B2580:
    D.ReturnFrame();
    Exit;
  B2581:
    PC := 2584;
    D.Invoke(D.Target(8),1);
    Exit;
  B2584:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 2594;
    D.Invoke(D.Target(8),3);
    Exit;
  B2594:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2678); goto B2678 end else begin D.Step(2599); goto B2599 end;
  B2599:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2621); goto B2621 end else begin D.Step(2605); goto B2605 end;
  B2605:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2611;
    D.Invoke(D.Target(11),18);
    Exit;
  B2611:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2616;
    D.Invoke(D.Target(11),6);
    Exit;
  B2616:
    PC := 2619;
    D.Invoke(D.Target(11),11);
    Exit;
  B2619:
    begin D.Step(2635); goto B2635 end;
  B2621:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2627;
    D.Invoke(D.Target(11),18);
    Exit;
  B2627:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2632;
    D.Invoke(D.Target(11),6);
    Exit;
  B2632:
    PC := 2635;
    D.Invoke(D.Target(11),11);
    Exit;
  B2635:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v1)+1)] := 3;
    v2 := D.ExternalWord(D.Target(8),2);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 2647;
    D.Invoke(D.Target(8),1);
    Exit;
  B2647:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.ExternalWord(D.Target(8),2);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v6 = 1);
    if v7=0 then begin D.Step(2666); goto B2666 end else begin D.Step(2659); goto B2659 end;
  B2659:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v1)+2)] := 3;
    begin D.Step(2671); goto B2671 end;
  B2666:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v1)+2)] := 13;
    begin D.Step(2671); goto B2671 end;
  B2671:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 2678;
    D.Invoke(D.Target(8),3);
    Exit;
  B2678:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2681); goto B2681 end;
  B2681:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2693); goto B2693 end else begin D.Step(2686); goto B2686 end;
  B2686:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2688;
    D.Enter(4,D.Frame^);
    Exit;
  B2688:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2681); goto B2681 end;
  B2693:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2702;
    D.Invoke(D.Target(11),8);
    Exit;
  B2702:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 2711;
    D.Invoke(D.Target(8),3);
    Exit;
  B2711:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2712, B2726, B2736, B2744, B2748, B2750, B2753, B2757, B2767, B2774, B2778, B2781, B2786, B2788, B2793, B2802, B2804, B2810, B2813, B2823, B2826, B2831, B2833, B2838, B2845, B2849, B2851, B2854, B2864, B2867, B2872, B2874, B2879, B2888;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2712: goto B2712;
      2726: goto B2726;
      2736: goto B2736;
      2744: goto B2744;
      2748: goto B2748;
      2750: goto B2750;
      2753: goto B2753;
      2757: goto B2757;
      2767: goto B2767;
      2774: goto B2774;
      2778: goto B2778;
      2781: goto B2781;
      2786: goto B2786;
      2788: goto B2788;
      2793: goto B2793;
      2802: goto B2802;
      2804: goto B2804;
      2810: goto B2810;
      2813: goto B2813;
      2823: goto B2823;
      2826: goto B2826;
      2831: goto B2831;
      2833: goto B2833;
      2838: goto B2838;
      2845: goto B2845;
      2849: goto B2849;
      2851: goto B2851;
      2854: goto B2854;
      2864: goto B2864;
      2867: goto B2867;
      2872: goto B2872;
      2874: goto B2874;
      2879: goto B2879;
      2888: goto B2888;
    else D.Trap('invalid continuation') end;
  B2712:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 2726;
    D.Invoke(D.Target(8),1);
    Exit;
  B2726:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(2804); goto B2804 end else begin D.Step(2736); goto B2736 end;
  B2736:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 73);
    if v4=0 then begin D.Step(2750); goto B2750 end else begin D.Step(2744); goto B2744 end;
  B2744:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2748;
    D.Enter(18,D.Frame^);
    Exit;
  B2748:
    begin D.Step(2888); goto B2888 end;
  B2750:
    PC := 2753;
    D.Invoke(D.Target(8),1);
    Exit;
  B2753:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 2757;
    D.Invoke(D.Target(8),1);
    Exit;
  B2757:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 2767;
    D.Invoke(D.Target(8),3);
    Exit;
  B2767:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2774;
    D.Invoke(D.Target(13),1);
    Exit;
  B2774:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2778;
    D.Invoke(D.Target(8),3);
    Exit;
  B2778:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2781); goto B2781 end;
  B2781:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2793); goto B2793 end else begin D.Step(2786); goto B2786 end;
  B2786:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2788;
    D.Enter(4,D.Frame^);
    Exit;
  B2788:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2781); goto B2781 end;
  B2793:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 2802;
    D.Invoke(D.Target(8),3);
    Exit;
  B2802:
    begin D.Step(2888); goto B2888 end;
  B2804:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2851); goto B2851 end else begin D.Step(2810); goto B2810 end;
  B2810:
    PC := 2813;
    D.Invoke(D.Target(8),1);
    Exit;
  B2813:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 2823;
    D.Invoke(D.Target(8),3);
    Exit;
  B2823:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2826); goto B2826 end;
  B2826:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2838); goto B2838 end else begin D.Step(2831); goto B2831 end;
  B2831:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2833;
    D.Enter(4,D.Frame^);
    Exit;
  B2833:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2826); goto B2826 end;
  B2838:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2845;
    D.Invoke(D.Target(13),1);
    Exit;
  B2845:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2849;
    D.Invoke(D.Target(8),3);
    Exit;
  B2849:
    begin D.Step(2888); goto B2888 end;
  B2851:
    PC := 2854;
    D.Invoke(D.Target(8),1);
    Exit;
  B2854:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 2864;
    D.Invoke(D.Target(8),3);
    Exit;
  B2864:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2867); goto B2867 end;
  B2867:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2879); goto B2879 end else begin D.Step(2872); goto B2872 end;
  B2872:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2874;
    D.Enter(4,D.Frame^);
    Exit;
  B2874:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2867); goto B2867 end;
  B2879:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 2888;
    D.Invoke(D.Target(8),3);
    Exit;
  B2888:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2892, B2899, B2907, B2911, B2913, B2923, B2933, B2936;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2892: goto B2892;
      2899: goto B2899;
      2907: goto B2907;
      2911: goto B2911;
      2913: goto B2913;
      2923: goto B2923;
      2933: goto B2933;
      2936: goto B2936;
    else D.Trap('invalid continuation') end;
  B2892:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2911); goto B2911 end end else begin D.Step(2899); goto B2899 end;
  B2899:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 78);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2911); goto B2911 end end else begin D.Step(2907); goto B2907 end;
  B2907:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(2911); goto B2911 end;
  B2911:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2923); goto B2923 end else begin D.Step(2913); goto B2913 end;
  B2913:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2923;
    D.Enter(2,D.Frame^);
    Exit;
  B2923:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    PC := 2933;
    D.Invoke(D.Target(8),1);
    Exit;
  B2933:
    PC := 2936;
    D.Invoke(D.Target(8),3);
    Exit;
  B2936:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2937, B2957, B2961, B2971, B2975, B2982, B2987, B2999, B3013, B3019, B3024, B3027, B3043, B3048, B3053, B3055, B3060, B3065, B3079, B3082, B3099, B3113, B3144, B3158, B3165, B3170, B3179, B3190, B3197, B3202, B3204, B3209, B3219, B3223, B3232, B3235, B3237, B3242, B3244, B3249, B3258, B3268, B3287, B3296, B3307, B3316, B3325;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2937: goto B2937;
      2957: goto B2957;
      2961: goto B2961;
      2971: goto B2971;
      2975: goto B2975;
      2982: goto B2982;
      2987: goto B2987;
      2999: goto B2999;
      3013: goto B3013;
      3019: goto B3019;
      3024: goto B3024;
      3027: goto B3027;
      3043: goto B3043;
      3048: goto B3048;
      3053: goto B3053;
      3055: goto B3055;
      3060: goto B3060;
      3065: goto B3065;
      3079: goto B3079;
      3082: goto B3082;
      3099: goto B3099;
      3113: goto B3113;
      3144: goto B3144;
      3158: goto B3158;
      3165: goto B3165;
      3170: goto B3170;
      3179: goto B3179;
      3190: goto B3190;
      3197: goto B3197;
      3202: goto B3202;
      3204: goto B3204;
      3209: goto B3209;
      3219: goto B3219;
      3223: goto B3223;
      3232: goto B3232;
      3235: goto B3235;
      3237: goto B3237;
      3242: goto B3242;
      3244: goto B3244;
      3249: goto B3249;
      3258: goto B3258;
      3268: goto B3268;
      3287: goto B3287;
      3296: goto B3296;
      3307: goto B3307;
      3316: goto B3316;
      3325: goto B3325;
    else D.Trap('invalid continuation') end;
  B2937:
    D.Reserve(10);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    PC := 2957;
    D.Invoke(D.Target(8),1);
    Exit;
  B2957:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2961;
    D.Invoke(D.Target(8),1);
    Exit;
  B2961:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Global(6)];
    D.ResultWord(2);
    D.ResultWord(v5);
    PC := 2971;
    D.Invoke(D.Target(11),6);
    Exit;
  B2971:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    if v2=0 then begin D.Step(2982); goto B2982 end else begin D.Step(2975); goto B2975 end;
  B2975:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v1)+2)] := 13;
    begin D.Step(2987); goto B2987 end;
  B2982:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v1)+2)] := 3;
    begin D.Step(2987); goto B2987 end;
  B2987:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.ExternalWord(D.Target(8),2);
    D.ResultWord(v3);
    D.SaveValues();
    PC := 2999;
    D.Invoke(D.Target(8),1);
    Exit;
  B2999:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v4)+1)] := 3;
    v5 := D.ExternalWord(D.Target(8),2);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    PC := 3013;
    D.Invoke(D.Target(8),3);
    Exit;
  B3013:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3027); goto B3027 end else begin D.Step(3019); goto B3019 end;
  B3019:
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 3024;
    D.Invoke(D.Target(11),17);
    Exit;
  B3024:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+12)] := 2;
    begin D.Step(3027); goto B3027 end;
  B3027:
    v1 := D.ExternalWord(D.Target(11),5);
    v2 := D.ExternalWord(D.Target(11),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(3055); goto B3055 end else begin D.Step(3043); goto B3043 end;
  B3043:
    D.ResultWord(137);
    PC := 3048;
    D.Invoke(D.Target(9),1);
    Exit;
  B3048:
    D.ResultWord(198);
    PC := 3053;
    D.Invoke(D.Target(9),1);
    Exit;
  B3053:
    begin D.Step(3065); goto B3065 end;
  B3055:
    D.ResultWord(137);
    PC := 3060;
    D.Invoke(D.Target(9),1);
    Exit;
  B3060:
    D.ResultWord(206);
    PC := 3065;
    D.Invoke(D.Target(9),1);
    Exit;
  B3065:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v1)+1)] := v7;
    v8 := D.Words[D.Global(6)];
    D.ResultWord(2);
    D.ResultWord(v8);
    PC := 3079;
    D.Invoke(D.Target(11),6);
    Exit;
  B3079:
    PC := 3082;
    D.Invoke(D.Target(11),11);
    Exit;
  B3082:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.ExternalWord(D.Target(8),2);
    D.ResultWord(v4);
    D.SaveValues();
    PC := 3099;
    D.Invoke(D.Target(8),1);
    Exit;
  B3099:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v4)+1)] := 3;
    v5 := D.ExternalWord(D.Target(8),2);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    PC := 3113;
    D.Invoke(D.Target(8),3);
    Exit;
  B3113:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+1)] := 2;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := LongInt(Int64(v9) - (v11));
    v13 := LongInt(Int64(v12) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v13);
    D.ResultWord(4);
    PC := 3144;
    D.Invoke(D.Target(4),10);
    Exit;
  B3144:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 3158;
    D.Invoke(D.Target(4),10);
    Exit;
  B3158:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+10)] := 0;
    begin D.Step(3165); goto B3165 end;
  B3165:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3219); goto B3219 end else begin D.Step(3170); goto B3170 end;
  B3170:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.SaveValues();
    PC := 3179;
    D.Invoke(D.Target(8),1);
    Exit;
  B3179:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v5)+(v7))];
    D.ResultWord(v9);
    PC := 3190;
    D.Invoke(D.Target(8),3);
    Exit;
  B3190:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(3197); goto B3197 end;
  B3197:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3209); goto B3209 end else begin D.Step(3202); goto B3202 end;
  B3202:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3204;
    D.Enter(4,D.Frame^);
    Exit;
  B3204:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3197); goto B3197 end;
  B3209:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(3165); goto B3165 end;
  B3219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3223;
    D.Invoke(D.Target(8),3);
    Exit;
  B3223:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(3237); goto B3237 end else begin D.Step(3232); goto B3232 end;
  B3232:
    D.ResultWord(69);
    PC := 3235;
    D.Enter(8,D.Frame^);
    Exit;
  B3235:
    begin D.Step(3249); goto B3249 end;
  B3237:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3249); goto B3249 end else begin D.Step(3242); goto B3242 end;
  B3242:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3244;
    D.Enter(4,D.Frame^);
    Exit;
  B3244:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3237); goto B3237 end;
  B3249:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 3258;
    D.Invoke(D.Target(8),3);
    Exit;
  B3258:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3316); goto B3316 end else begin D.Step(3268); goto B3268 end;
  B3268:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    if (v9<0) or (v9>v11) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v2)+(v9))];
    D.Words[D.Check(D.Frame^+10)] := v12;
    v13 := Ord(v12 < 0);
    if v13=0 then begin D.Step(3296); goto B3296 end else begin D.Step(3287); goto B3287 end;
  B3287:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+(v3))] := v6;
    begin D.Step(3307); goto B3307 end;
  B3296:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v7))];
    D.Words[D.Check(Int64(v5)+(v3))] := v9;
    begin D.Step(3307); goto B3307 end;
  B3307:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3268); goto B3268 end else begin D.Step(3316); goto B3316 end;
  B3316:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3325;
    D.Invoke(D.Target(4),10);
    Exit;
  B3325:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B3326, B3337, B3341, B3343, B3348, B3359, B3364, B3370, B3373, B3380, B3386, B3395, B3400, B3409, B3420, B3425, B3427, B3432;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3326: goto B3326;
      3337: goto B3337;
      3341: goto B3341;
      3343: goto B3343;
      3348: goto B3348;
      3359: goto B3359;
      3364: goto B3364;
      3370: goto B3370;
      3373: goto B3373;
      3380: goto B3380;
      3386: goto B3386;
      3395: goto B3395;
      3400: goto B3400;
      3409: goto B3409;
      3420: goto B3420;
      3425: goto B3425;
      3427: goto B3427;
      3432: goto B3432;
    else D.Trap('invalid continuation') end;
  B3326:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 < v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(3341); goto B3341 end end else begin D.Step(3337); goto B3337 end;
  B3337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(3341); goto B3341 end;
  B3341:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3348); goto B3348 end else begin D.Step(3343); goto B3343 end;
  B3343:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3359); goto B3359 end;
  B3348:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    if (v6<0) or (v6>v8) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v2)+(v6))];
    D.Words[D.Check(D.Frame^+4)] := v9;
    begin D.Step(3359); goto B3359 end;
  B3359:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(3400); goto B3400 end else begin D.Step(3364); goto B3364 end;
  B3364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(3373); goto B3373 end else begin D.Step(3370); goto B3370 end;
  B3370:
    D.Trap('TRAP 72');
    Exit;
  B3373:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+10)] := 0;
    begin D.Step(3380); goto B3380 end;
  B3380:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(3395); goto B3395 end else begin D.Step(3386); goto B3386 end;
  B3386:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (10));
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(3380); goto B3380 end;
  B3395:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3420); goto B3420 end;
  B3400:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(3420); goto B3420 end else begin D.Step(3409); goto B3409 end;
  B3409:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Pool()+40;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3420;
    D.Enter(2,D.Frame^);
    Exit;
  B3420:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3432); goto B3432 end else begin D.Step(3425); goto B3425 end;
  B3425:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3427;
    D.Enter(4,D.Frame^);
    Exit;
  B3427:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3420); goto B3420 end;
  B3432:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B3433, B3462, B3470, B3478, B3484, B3487, B3490, B3510, B3530, B3540, B3546, B3549, B3558, B3559, B3564, B3571, B3574, B3579, B3585, B3591, B3597, B3600, B3614, B3620, B3626, B3629, B3633, B3640, B3646, B3649, B3655, B3658, B3664, B3672, B3679, B3691, B3701, B3715, B3717, B3722, B3727, B3729, B3734, B3739, B3747, B3754, B3763, B3780, B3785, B3791, B3797, B3801, B3803, B3808, B3810, B3819;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3433: goto B3433;
      3462: goto B3462;
      3470: goto B3470;
      3478: goto B3478;
      3484: goto B3484;
      3487: goto B3487;
      3490: goto B3490;
      3510: goto B3510;
      3530: goto B3530;
      3540: goto B3540;
      3546: goto B3546;
      3549: goto B3549;
      3558: goto B3558;
      3559: goto B3559;
      3564: goto B3564;
      3571: goto B3571;
      3574: goto B3574;
      3579: goto B3579;
      3585: goto B3585;
      3591: goto B3591;
      3597: goto B3597;
      3600: goto B3600;
      3614: goto B3614;
      3620: goto B3620;
      3626: goto B3626;
      3629: goto B3629;
      3633: goto B3633;
      3640: goto B3640;
      3646: goto B3646;
      3649: goto B3649;
      3655: goto B3655;
      3658: goto B3658;
      3664: goto B3664;
      3672: goto B3672;
      3679: goto B3679;
      3691: goto B3691;
      3701: goto B3701;
      3715: goto B3715;
      3717: goto B3717;
      3722: goto B3722;
      3727: goto B3727;
      3729: goto B3729;
      3734: goto B3734;
      3739: goto B3739;
      3747: goto B3747;
      3754: goto B3754;
      3763: goto B3763;
      3780: goto B3780;
      3785: goto B3785;
      3791: goto B3791;
      3797: goto B3797;
      3801: goto B3801;
      3803: goto B3803;
      3808: goto B3808;
      3810: goto B3810;
      3819: goto B3819;
    else D.Trap('invalid continuation') end;
  B3433:
    D.Reserve(16);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Check(D.Frame^+5);
    v5 := D.Check(D.Frame^+6);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(200);
    D.ResultWord(4);
    PC := 3462;
    D.Invoke(D.Target(4),10);
    Exit;
  B3462:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 3470;
    D.Invoke(D.Target(10),14);
    Exit;
  B3470:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3478;
    D.Invoke(D.Target(14),8);
    Exit;
  B3478:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(3487); goto B3487 end else begin D.Step(3484); goto B3484 end;
  B3484:
    D.Trap('TRAP 72');
    Exit;
  B3487:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(3490); goto B3490 end;
  B3490:
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+18)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+19)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(3530); goto B3530 end else begin D.Step(3510); goto B3510 end;
  B3510:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := -(1);
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+18)] := v6;
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(3510); goto B3510 end else begin D.Step(3530); goto B3530 end;
  B3530:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3559); goto B3559 end else begin D.Step(3540); goto B3540 end;
  B3540:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3546;
    D.Invoke(D.Target(13),2);
    Exit;
  B3546:
    D.ResultWord(0);
    PC := 3549;
    D.Enter(23,D.Frame^);
    Exit;
  B3549:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3558;
    D.Invoke(D.Target(4),10);
    Exit;
  B3558:
    D.ReturnFrame();
    Exit;
  B3559:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3734); goto B3734 end else begin D.Step(3564); goto B3564 end;
  B3564:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 75);
    if v3=0 then begin D.Step(3727); goto B3727 end else begin D.Step(3571); goto B3571 end;
  B3571:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    begin D.Step(3574); goto B3574 end;
  B3574:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3722); goto B3722 end else begin D.Step(3579); goto B3579 end;
  B3579:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(3715); goto B3715 end else begin D.Step(3585); goto B3585 end;
  B3585:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3591;
    D.Invoke(D.Target(13),2);
    Exit;
  B3591:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(3600); goto B3600 end else begin D.Step(3597); goto B3597 end;
  B3597:
    D.Trap('TRAP 72');
    Exit;
  B3600:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+17)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6 <> 2147483520);
    if v7=0 then begin D.Step(3633); goto B3633 end else begin D.Step(3614); goto B3614 end;
  B3614:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3620;
    D.Invoke(D.Target(13),2);
    Exit;
  B3620:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(3629); goto B3629 end else begin D.Step(3626); goto B3626 end;
  B3626:
    D.Trap('TRAP 72');
    Exit;
  B3629:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+16)] := v2;
    begin D.Step(3633); goto B3633 end;
  B3633:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3717); goto B3717 end else begin D.Step(3640); goto B3640 end;
  B3640:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3649); goto B3649 end else begin D.Step(3646); goto B3646 end;
  B3646:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(3649); goto B3649 end;
  B3649:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(3658); goto B3658 end else begin D.Step(3655); goto B3655 end;
  B3655:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(3658); goto B3658 end;
  B3658:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3717); goto B3717 end else begin D.Step(3664); goto B3664 end;
  B3664:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(3717); goto B3717 end else begin D.Step(3672); goto B3672 end;
  B3672:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3717); goto B3717 end else begin D.Step(3679); goto B3679 end;
  B3679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v4))];
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(3701); goto B3701 end else begin D.Step(3691); goto B3691 end;
  B3691:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Pool()+45;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3701;
    D.Enter(2,D.Frame^);
    Exit;
  B3701:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+(v4))] := v6;
    v7 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(3672); goto B3672 end;
  B3715:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3717;
    D.Enter(4,D.Frame^);
    Exit;
  B3717:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    begin D.Step(3574); goto B3574 end;
  B3722:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3729); goto B3729 end;
  B3727:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3729;
    D.Enter(4,D.Frame^);
    Exit;
  B3729:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(3559); goto B3559 end;
  B3734:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3747); goto B3747 end else begin D.Step(3739); goto B3739 end;
  B3739:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v1 <= v4);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(3785); goto B3785 end else begin D.Step(3747); goto B3747 end;
  B3747:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(3780); goto B3780 end else begin D.Step(3754); goto B3754 end;
  B3754:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3763;
    D.Invoke(D.Target(4),10);
    Exit;
  B3763:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 3780;
    D.Invoke(D.Target(4),10);
    Exit;
  B3780:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(3490); goto B3490 end;
  B3785:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3791;
    D.Invoke(D.Target(13),2);
    Exit;
  B3791:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(3803); goto B3803 end else begin D.Step(3797); goto B3797 end;
  B3797:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 3801;
    D.Enter(23,D.Frame^);
    Exit;
  B3801:
    begin D.Step(3810); goto B3810 end;
  B3803:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3808;
    D.Invoke(D.Target(11),18);
    Exit;
  B3808:
    PC := 3810;
    D.Enter(22,D.Frame^);
    Exit;
  B3810:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3819;
    D.Invoke(D.Target(4),10);
    Exit;
  B3819:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B3820, B3834, B3850, B3869, B3872, B3877, B3882, B3883, B3888, B3893, B3894, B3899, B3904, B3909, B3914, B3915, B3916, B3919, B3920, B3939, B3942, B3947, B3952, B3953, B3958, B3963, B3964, B3969, B3974, B3979, B3984, B3985, B3986, B3989;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3820: goto B3820;
      3834: goto B3834;
      3850: goto B3850;
      3869: goto B3869;
      3872: goto B3872;
      3877: goto B3877;
      3882: goto B3882;
      3883: goto B3883;
      3888: goto B3888;
      3893: goto B3893;
      3894: goto B3894;
      3899: goto B3899;
      3904: goto B3904;
      3909: goto B3909;
      3914: goto B3914;
      3915: goto B3915;
      3916: goto B3916;
      3919: goto B3919;
      3920: goto B3920;
      3939: goto B3939;
      3942: goto B3942;
      3947: goto B3947;
      3952: goto B3952;
      3953: goto B3953;
      3958: goto B3958;
      3963: goto B3963;
      3964: goto B3964;
      3969: goto B3969;
      3974: goto B3974;
      3979: goto B3979;
      3984: goto B3984;
      3985: goto B3985;
      3986: goto B3986;
      3989: goto B3989;
    else D.Trap('invalid continuation') end;
  B3820:
    D.Reserve(2);
    v1 := D.Pool()+50;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+54;
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.ResultWord(1);
    PC := 3834;
    D.Invoke(D.Target(11),1);
    Exit;
  B3834:
    v1 := D.ExternalWord(D.Target(11),5);
    v2 := D.ExternalWord(D.Target(11),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(3920); goto B3920 end else begin D.Step(3850); goto B3850 end;
  B3850:
    v1 := D.ExternalWord(D.Target(11),6);
    v2 := D.ExternalWord(D.Target(11),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(3915); goto B3915 end else begin D.Step(3869); goto B3869 end;
  B3869:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3872:
    D.ResultWord(246);
    PC := 3877;
    D.Invoke(D.Target(9),1);
    Exit;
  B3877:
    D.ResultWord(208);
    PC := 3882;
    D.Invoke(D.Target(9),1);
    Exit;
  B3882:
    D.ReturnFrame();
    Exit;
  B3883:
    D.ResultWord(247);
    PC := 3888;
    D.Invoke(D.Target(9),1);
    Exit;
  B3888:
    D.ResultWord(208);
    PC := 3893;
    D.Invoke(D.Target(9),1);
    Exit;
  B3893:
    D.ReturnFrame();
    Exit;
  B3894:
    D.ResultWord(247);
    PC := 3899;
    D.Invoke(D.Target(9),1);
    Exit;
  B3899:
    D.ResultWord(208);
    PC := 3904;
    D.Invoke(D.Target(9),1);
    Exit;
  B3904:
    D.ResultWord(247);
    PC := 3909;
    D.Invoke(D.Target(9),1);
    Exit;
  B3909:
    D.ResultWord(210);
    PC := 3914;
    D.Invoke(D.Target(9),1);
    Exit;
  B3914:
    D.ReturnFrame();
    Exit;
  B3915:
    v1 := D.Argument();
    begin D.Step(3916); goto B3916 end;
  B3916:
    D.Trap('TRAP 69');
    Exit;
  B3919:
    D.ReturnFrame();
    Exit;
  B3920:
    v1 := D.ExternalWord(D.Target(11),6);
    v2 := D.ExternalWord(D.Target(11),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(3985); goto B3985 end else begin D.Step(3939); goto B3939 end;
  B3939:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3942:
    D.ResultWord(246);
    PC := 3947;
    D.Invoke(D.Target(9),1);
    Exit;
  B3947:
    D.ResultWord(209);
    PC := 3952;
    D.Invoke(D.Target(9),1);
    Exit;
  B3952:
    D.ReturnFrame();
    Exit;
  B3953:
    D.ResultWord(247);
    PC := 3958;
    D.Invoke(D.Target(9),1);
    Exit;
  B3958:
    D.ResultWord(209);
    PC := 3963;
    D.Invoke(D.Target(9),1);
    Exit;
  B3963:
    D.ReturnFrame();
    Exit;
  B3964:
    D.ResultWord(247);
    PC := 3969;
    D.Invoke(D.Target(9),1);
    Exit;
  B3969:
    D.ResultWord(209);
    PC := 3974;
    D.Invoke(D.Target(9),1);
    Exit;
  B3974:
    D.ResultWord(247);
    PC := 3979;
    D.Invoke(D.Target(9),1);
    Exit;
  B3979:
    D.ResultWord(211);
    PC := 3984;
    D.Invoke(D.Target(9),1);
    Exit;
  B3984:
    D.ReturnFrame();
    Exit;
  B3985:
    v1 := D.Argument();
    begin D.Step(3986); goto B3986 end;
  B3986:
    D.Trap('TRAP 69');
    Exit;
  B3989:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B3990, B4012, B4023, B4029, B4039, B4046, B4048, B4054, B4058, B4074, B4079, B4087, B4094, B4099, B4101, B4112, B4114, B4124, B4130, B4136, B4140, B4142, B4146, B4151, B4155, B4158, B4166, B4178, B4179, B4181, B4186, B4189, B4190, B4198, B4206, B4207, B4212, B4215;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3990: goto B3990;
      4012: goto B4012;
      4023: goto B4023;
      4029: goto B4029;
      4039: goto B4039;
      4046: goto B4046;
      4048: goto B4048;
      4054: goto B4054;
      4058: goto B4058;
      4074: goto B4074;
      4079: goto B4079;
      4087: goto B4087;
      4094: goto B4094;
      4099: goto B4099;
      4101: goto B4101;
      4112: goto B4112;
      4114: goto B4114;
      4124: goto B4124;
      4130: goto B4130;
      4136: goto B4136;
      4140: goto B4140;
      4142: goto B4142;
      4146: goto B4146;
      4151: goto B4151;
      4155: goto B4155;
      4158: goto B4158;
      4166: goto B4166;
      4178: goto B4178;
      4179: goto B4179;
      4181: goto B4181;
      4186: goto B4186;
      4189: goto B4189;
      4190: goto B4190;
      4198: goto B4198;
      4206: goto B4206;
      4207: goto B4207;
      4212: goto B4212;
      4215: goto B4215;
    else D.Trap('invalid continuation') end;
  B3990:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := Ord(v8 <> 15);
    if v9=0 then begin D.Step(4023); goto B4023 end else begin D.Step(4012); goto B4012 end;
  B4012:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4023;
    D.Enter(2,D.Frame^);
    Exit;
  B4023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4029;
    D.Invoke(D.Target(14),17);
    Exit;
  B4029:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 31);
    D.Words[D.Check(D.Frame^+10)] := v4;
    if v4=0 then begin D.Step(4048); goto B4048 end else begin D.Step(4039); goto B4039 end;
  B4039:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4046;
    D.Invoke(D.Target(13),2);
    Exit;
  B4046:
    begin D.Step(4054); goto B4054 end;
  B4048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4054;
    D.Invoke(D.Target(13),2);
    Exit;
  B4054:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4058;
    D.Invoke(D.Target(13),3);
    Exit;
  B4058:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(10),19);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),20);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4074;
    D.Enter(3,D.Frame^);
    Exit;
  B4074:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4079;
    D.Enter(3,D.Frame^);
    Exit;
  B4079:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(4124); goto B4124 end else begin D.Step(4087); goto B4087 end;
  B4087:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 < v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4099); goto B4099 end end else begin D.Step(4094); goto B4094 end;
  B4094:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(4099); goto B4099 end;
  B4099:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4114); goto B4114 end else begin D.Step(4101); goto B4101 end;
  B4101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+11;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4112;
    D.Enter(2,D.Frame^);
    Exit;
  B4112:
    begin D.Step(4155); goto B4155 end;
  B4114:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    if Cardinal(v5)>31 then D.Trap('set element');
    v6 := LongInt(Cardinal(1) shl v5);
    D.Words[D.Check(Int64(v1)+1)] := v6;
    begin D.Step(4155); goto B4155 end;
  B4124:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4130;
    D.Invoke(D.Target(11),18);
    Exit;
  B4130:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if v2=0 then begin D.Step(4142); goto B4142 end else begin D.Step(4136); goto B4136 end;
  B4136:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4140;
    D.Invoke(D.Target(14),14);
    Exit;
  B4140:
    begin D.Step(4151); goto B4151 end;
  B4142:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(4151); goto B4151 end else begin D.Step(4146); goto B4146 end;
  B4146:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 4151;
    D.Invoke(D.Target(11),6);
    Exit;
  B4151:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4155;
    D.Invoke(D.Target(14),15);
    Exit;
  B4155:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4190); goto B4190 end else begin D.Step(4158); goto B4158 end;
  B4158:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(4179); goto B4179 end else begin D.Step(4166); goto B4166 end;
  B4166:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := -(1);
    v5 := v4 and not (v3);
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(5);
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4178;
    D.Invoke(D.Target(11),8);
    Exit;
  B4178:
    D.ReturnFrame();
    Exit;
  B4179:
    PC := 4181;
    D.Enter(24,D.Frame^);
    Exit;
  B4181:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(5);
    D.ResultWord(v1);
    PC := 4186;
    D.Invoke(D.Target(11),7);
    Exit;
  B4186:
    PC := 4189;
    D.Invoke(D.Target(11),11);
    Exit;
  B4189:
    D.ReturnFrame();
    Exit;
  B4190:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(4207); goto B4207 end else begin D.Step(4198); goto B4198 end;
  B4198:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4206;
    D.Invoke(D.Target(11),8);
    Exit;
  B4206:
    D.ReturnFrame();
    Exit;
  B4207:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(3);
    D.ResultWord(v1);
    PC := 4212;
    D.Invoke(D.Target(11),7);
    Exit;
  B4212:
    PC := 4215;
    D.Invoke(D.Target(11),11);
    Exit;
  B4215:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B4216, B4239, B4244, B4247, B4253, B4260, B4264, B4270, B4278, B4284, B4290, B4293, B4302, B4303, B4312, B4313, B4319, B4322, B4327, B4329, B4334, B4337, B4338, B4344, B4350, B4353, B4358, B4364, B4372, B4378, B4381, B4385, B4387, B4391, B4395, B4396, B4397, B4407;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4216: goto B4216;
      4239: goto B4239;
      4244: goto B4244;
      4247: goto B4247;
      4253: goto B4253;
      4260: goto B4260;
      4264: goto B4264;
      4270: goto B4270;
      4278: goto B4278;
      4284: goto B4284;
      4290: goto B4290;
      4293: goto B4293;
      4302: goto B4302;
      4303: goto B4303;
      4312: goto B4312;
      4313: goto B4313;
      4319: goto B4319;
      4322: goto B4322;
      4327: goto B4327;
      4329: goto B4329;
      4334: goto B4334;
      4337: goto B4337;
      4338: goto B4338;
      4344: goto B4344;
      4350: goto B4350;
      4353: goto B4353;
      4358: goto B4358;
      4364: goto B4364;
      4372: goto B4372;
      4378: goto B4378;
      4381: goto B4381;
      4385: goto B4385;
      4387: goto B4387;
      4391: goto B4391;
      4395: goto B4395;
      4396: goto B4396;
      4397: goto B4397;
      4407: goto B4407;
    else D.Trap('invalid continuation') end;
  B4216:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+58;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.ResultWord(v9);
    PC := 4239;
    D.Invoke(D.Target(10),15);
    Exit;
  B4239:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4396); goto B4396 end else begin D.Step(4244); goto B4244 end;
  B4244:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4253;
    D.Invoke(D.Target(14),17);
    Exit;
  B4253:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4260;
    D.Invoke(D.Target(14),8);
    Exit;
  B4260:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4264;
    D.Enter(3,D.Frame^);
    Exit;
  B4264:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(4278); goto B4278 end else begin D.Step(4270); goto B4270 end;
  B4270:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := 1;
    begin D.Step(4284); goto B4284 end;
  B4278:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4284;
    D.Invoke(D.Target(13),2);
    Exit;
  B4284:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(4313); goto B4313 end else begin D.Step(4290); goto B4290 end;
  B4290:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4303); goto B4303 end else begin D.Step(4293); goto B4293 end;
  B4293:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4302;
    D.Invoke(D.Target(11),8);
    Exit;
  B4302:
    D.ReturnFrame();
    Exit;
  B4303:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4312;
    D.Invoke(D.Target(11),8);
    Exit;
  B4312:
    D.ReturnFrame();
    Exit;
  B4313:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4319;
    D.Invoke(D.Target(11),18);
    Exit;
  B4319:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4329); goto B4329 end else begin D.Step(4322); goto B4322 end;
  B4322:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 4327;
    D.Invoke(D.Target(11),7);
    Exit;
  B4327:
    begin D.Step(4334); goto B4334 end;
  B4329:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 4334;
    D.Invoke(D.Target(11),7);
    Exit;
  B4334:
    PC := 4337;
    D.Invoke(D.Target(11),11);
    Exit;
  B4337:
    D.ReturnFrame();
    Exit;
  B4338:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4344;
    D.Invoke(D.Target(14),17);
    Exit;
  B4344:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(4353); goto B4353 end else begin D.Step(4350); goto B4350 end;
  B4350:
    PC := 4353;
    D.Invoke(D.Target(11),12);
    Exit;
  B4353:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4358;
    D.Invoke(D.Target(11),18);
    Exit;
  B4358:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(4372); goto B4372 end else begin D.Step(4364); goto B4364 end;
  B4364:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := 1;
    begin D.Step(4378); goto B4378 end;
  B4372:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4378;
    D.Invoke(D.Target(13),2);
    Exit;
  B4378:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4387); goto B4387 end else begin D.Step(4381); goto B4381 end;
  B4381:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4385;
    D.Invoke(D.Target(11),23);
    Exit;
  B4385:
    begin D.Step(4391); goto B4391 end;
  B4387:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4391;
    D.Invoke(D.Target(11),22);
    Exit;
  B4391:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4395;
    D.Invoke(D.Target(11),19);
    Exit;
  B4395:
    D.ReturnFrame();
    Exit;
  B4396:
    v1 := D.Argument();
    begin D.Step(4397); goto B4397 end;
  B4397:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4407;
    D.Enter(2,D.Frame^);
    Exit;
  B4407:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B4408, B4420, B4423, B4424, B4431, B4435, B4436, B4442, B4447, B4450, B4455, B4460, B4465, B4470;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4408: goto B4408;
      4420: goto B4420;
      4423: goto B4423;
      4424: goto B4424;
      4431: goto B4431;
      4435: goto B4435;
      4436: goto B4436;
      4442: goto B4442;
      4447: goto B4447;
      4450: goto B4450;
      4455: goto B4455;
      4460: goto B4460;
      4465: goto B4465;
      4470: goto B4470;
    else D.Trap('invalid continuation') end;
  B4408:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(4424); goto B4424 end else begin D.Step(4420); goto B4420 end;
  B4420:
    D.ResultWord(71);
    PC := 4423;
    D.Enter(8,D.Frame^);
    Exit;
  B4423:
    D.ReturnFrame();
    Exit;
  B4424:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(4436); goto B4436 end else begin D.Step(4431); goto B4431 end;
  B4431:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.ResultWord(v3);
    PC := 4435;
    D.Enter(8,D.Frame^);
    Exit;
  B4435:
    D.ReturnFrame();
    Exit;
  B4436:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4442;
    D.Invoke(D.Target(13),2);
    Exit;
  B4442:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4447;
    D.Invoke(D.Target(11),18);
    Exit;
  B4447:
    PC := 4450;
    D.Invoke(D.Target(11),14);
    Exit;
  B4450:
    D.ResultWord(180);
    PC := 4455;
    D.Invoke(D.Target(9),1);
    Exit;
  B4455:
    D.ResultWord(76);
    PC := 4460;
    D.Invoke(D.Target(9),1);
    Exit;
  B4460:
    D.ResultWord(205);
    PC := 4465;
    D.Invoke(D.Target(9),1);
    Exit;
  B4465:
    D.ResultWord(33);
    PC := 4470;
    D.Invoke(D.Target(9),1);
    Exit;
  B4470:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B4471, B4484, B4488, B4496, B4500, B4506, B4509, B4511, B4518, B4522, B4524, B4530, B4535, B4538, B4543, B4548, B4553, B4558, B4567;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4471: goto B4471;
      4484: goto B4484;
      4488: goto B4488;
      4496: goto B4496;
      4500: goto B4500;
      4506: goto B4506;
      4509: goto B4509;
      4511: goto B4511;
      4518: goto B4518;
      4522: goto B4522;
      4524: goto B4524;
      4530: goto B4530;
      4535: goto B4535;
      4538: goto B4538;
      4543: goto B4543;
      4548: goto B4548;
      4553: goto B4553;
      4558: goto B4558;
      4567: goto B4567;
    else D.Trap('invalid continuation') end;
  B4471:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v2;
    PC := 4484;
    D.Invoke(D.Target(8),1);
    Exit;
  B4484:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 4488;
    D.Invoke(D.Target(8),1);
    Exit;
  B4488:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4496;
    D.Invoke(D.Target(13),1);
    Exit;
  B4496:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4500;
    D.Invoke(D.Target(8),3);
    Exit;
  B4500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(4511); goto B4511 end else begin D.Step(4506); goto B4506 end;
  B4506:
    D.ResultWord(72);
    PC := 4509;
    D.Enter(8,D.Frame^);
    Exit;
  B4509:
    begin D.Step(4558); goto B4558 end;
  B4511:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(4524); goto B4524 end else begin D.Step(4518); goto B4518 end;
  B4518:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.ResultWord(v3);
    PC := 4522;
    D.Enter(8,D.Frame^);
    Exit;
  B4522:
    begin D.Step(4558); goto B4558 end;
  B4524:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4530;
    D.Invoke(D.Target(13),2);
    Exit;
  B4530:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4535;
    D.Invoke(D.Target(11),18);
    Exit;
  B4535:
    PC := 4538;
    D.Invoke(D.Target(11),14);
    Exit;
  B4538:
    D.ResultWord(180);
    PC := 4543;
    D.Invoke(D.Target(9),1);
    Exit;
  B4543:
    D.ResultWord(76);
    PC := 4548;
    D.Invoke(D.Target(9),1);
    Exit;
  B4548:
    D.ResultWord(205);
    PC := 4553;
    D.Invoke(D.Target(9),1);
    Exit;
  B4553:
    D.ResultWord(33);
    PC := 4558;
    D.Invoke(D.Target(9),1);
    Exit;
  B4558:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 4567;
    D.Invoke(D.Target(8),3);
    Exit;
  B4567:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B4568, B4583, B4589, B4596, B4599, B4600, B4610, B4611, B4616, B4622, B4627, B4633, B4635, B4639, B4650, B4670;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4568: goto B4568;
      4583: goto B4583;
      4589: goto B4589;
      4596: goto B4596;
      4599: goto B4599;
      4600: goto B4600;
      4610: goto B4610;
      4611: goto B4611;
      4616: goto B4616;
      4622: goto B4622;
      4627: goto B4627;
      4633: goto B4633;
      4635: goto B4635;
      4639: goto B4639;
      4650: goto B4650;
      4670: goto B4670;
    else D.Trap('invalid continuation') end;
  B4568:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 = 3);
    if v6=0 then begin D.Step(4611); goto B4611 end else begin D.Step(4583); goto B4583 end;
  B4583:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(4611); goto B4611 end else begin D.Step(4589); goto B4589 end;
  B4589:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(4600); goto B4600 end else begin D.Step(4596); goto B4596 end;
  B4596:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 4599;
    D.Enter(15,D.Frame^);
    Exit;
  B4599:
    D.ReturnFrame();
    Exit;
  B4600:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+66;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4610;
    D.Enter(2,D.Frame^);
    Exit;
  B4610:
    D.ReturnFrame();
    Exit;
  B4611:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4616;
    D.Invoke(D.Target(13),2);
    Exit;
  B4616:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(4635); goto B4635 end else begin D.Step(4622); goto B4622 end;
  B4622:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4627;
    D.Invoke(D.Target(14),2);
    Exit;
  B4627:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 4633;
    D.Invoke(D.Target(11),20);
    Exit;
  B4633:
    begin D.Step(4639); goto B4639 end;
  B4635:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,4);
    begin D.Step(4639); goto B4639 end;
  B4639:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4650;
    D.Invoke(D.Target(11),3);
    Exit;
  B4650:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(24);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+0)] := 255;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 4670;
    D.Invoke(D.Target(11),4);
    Exit;
  B4670:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B4673, B4684, B4693, B4703, B4709, B4713, B4717, B4735, B4757, B4760, B4770, B4776, B4781, B4783, B4791, B4799, B4804, B4808;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4673: goto B4673;
      4684: goto B4684;
      4693: goto B4693;
      4703: goto B4703;
      4709: goto B4709;
      4713: goto B4713;
      4717: goto B4717;
      4735: goto B4735;
      4757: goto B4757;
      4760: goto B4760;
      4770: goto B4770;
      4776: goto B4776;
      4781: goto B4781;
      4783: goto B4783;
      4791: goto B4791;
      4799: goto B4799;
      4804: goto B4804;
      4808: goto B4808;
    else D.Trap('invalid continuation') end;
  B4673:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=0 then begin D.Step(4713); goto B4713 end else begin D.Step(4684); goto B4684 end;
  B4684:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 4693;
    D.Invoke(D.Target(14),1);
    Exit;
  B4693:
    v1 := D.Words[D.Global(6)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4703;
    D.Invoke(D.Target(11),20);
    Exit;
  B4703:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4713); goto B4713 end else begin D.Step(4709); goto B4709 end;
  B4709:
    v1 := D.ExternalAddress(D.Target(11),4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4713); goto B4713 end;
  B4713:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4717;
    D.Invoke(D.Target(11),21);
    Exit;
  B4717:
    v1 := D.ExternalWord(D.Target(11),5);
    v2 := D.ExternalWord(D.Target(11),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    if (v4<0) or (v4>2) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v4;
    PC := 4735;
    D.Invoke(D.Target(11),13);
    Exit;
  B4735:
    v1 := D.ExternalWord(D.Target(11),5);
    v2 := D.ExternalWord(D.Target(11),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    v5 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v5)+1)] := 4;
    v6 := D.Words[D.Global(6)];
    D.ResultWord(v6);
    PC := 4757;
    D.Invoke(D.Target(11),22);
    Exit;
  B4757:
    PC := 4760;
    D.Invoke(D.Target(11),13);
    Exit;
  B4760:
    v1 := D.ExternalAddress(D.Target(11),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(4783); goto B4783 end else begin D.Step(4770); goto B4770 end;
  B4770:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4776;
    D.Invoke(D.Target(13),2);
    Exit;
  B4776:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4781;
    D.Invoke(D.Target(11),24);
    Exit;
  B4781:
    begin D.Step(4791); goto B4791 end;
  B4783:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 4791;
    D.Invoke(D.Target(11),24);
    Exit;
  B4791:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4799;
    D.Invoke(D.Target(14),8);
    Exit;
  B4799:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4804;
    D.Invoke(D.Target(11),24);
    Exit;
  B4804:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4808;
    D.Enter(29,D.Frame^);
    Exit;
  B4808:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B4809, B4824, B4830, B4832, B4838, B4843, B4851, B4856, B4860, B4861, B4867, B4873, B4875, B4881, B4887, B4894, B4899, B4901, B4910, B4916, B4920, B4925, B4935, B4936, B4941, B4942, B4953;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4809: goto B4809;
      4824: goto B4824;
      4830: goto B4830;
      4832: goto B4832;
      4838: goto B4838;
      4843: goto B4843;
      4851: goto B4851;
      4856: goto B4856;
      4860: goto B4860;
      4861: goto B4861;
      4867: goto B4867;
      4873: goto B4873;
      4875: goto B4875;
      4881: goto B4881;
      4887: goto B4887;
      4894: goto B4894;
      4899: goto B4899;
      4901: goto B4901;
      4910: goto B4910;
      4916: goto B4916;
      4920: goto B4920;
      4925: goto B4925;
      4935: goto B4935;
      4936: goto B4936;
      4941: goto B4941;
      4942: goto B4942;
      4953: goto B4953;
    else D.Trap('invalid continuation') end;
  B4809:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(4861); goto B4861 end else begin D.Step(4824); goto B4824 end;
  B4824:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4830;
    D.Invoke(D.Target(10),10);
    Exit;
  B4830:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4861); goto B4861 end else begin D.Step(4832); goto B4832 end;
  B4832:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4838;
    D.Invoke(D.Target(14),10);
    Exit;
  B4838:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4843;
    D.Invoke(D.Target(11),24);
    Exit;
  B4843:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4851;
    D.Invoke(D.Target(14),8);
    Exit;
  B4851:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4856;
    D.Invoke(D.Target(11),24);
    Exit;
  B4856:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4860;
    D.Enter(29,D.Frame^);
    Exit;
  B4860:
    D.ReturnFrame();
    Exit;
  B4861:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(4942); goto B4942 end else begin D.Step(4867); goto B4867 end;
  B4867:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4873;
    D.Invoke(D.Target(10),8);
    Exit;
  B4873:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4942); goto B4942 end else begin D.Step(4875); goto B4875 end;
  B4875:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4881;
    D.Invoke(D.Target(14),16);
    Exit;
  B4881:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4899); goto B4899 end end else begin D.Step(4887); goto B4887 end;
  B4887:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(4936); goto B4936 end else begin D.Step(4894); goto B4894 end;
  B4894:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3 <= 0);
    D.ResultWord(v4);
    begin D.Step(4899); goto B4899 end;
  B4899:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4936); goto B4936 end else begin D.Step(4901); goto B4901 end;
  B4901:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 4910;
    D.Invoke(D.Target(11),20);
    Exit;
  B4910:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4920); goto B4920 end else begin D.Step(4916); goto B4916 end;
  B4916:
    v1 := D.ExternalAddress(D.Target(11),4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4920); goto B4920 end;
  B4920:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4925;
    D.Invoke(D.Target(14),1);
    Exit;
  B4925:
    v1 := D.Words[D.Global(6)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4935;
    D.Invoke(D.Target(11),20);
    Exit;
  B4935:
    D.ReturnFrame();
    Exit;
  B4936:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4941;
    D.Enter(30,D.Frame^);
    Exit;
  B4941:
    D.ReturnFrame();
    Exit;
  B4942:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+71;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4953;
    D.Enter(2,D.Frame^);
    Exit;
  B4953:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B4954, B4966, B4972, B4974, B4980, B4985, B4986, B4997;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4954: goto B4954;
      4966: goto B4966;
      4972: goto B4972;
      4974: goto B4974;
      4980: goto B4980;
      4985: goto B4985;
      4986: goto B4986;
      4997: goto B4997;
    else D.Trap('invalid continuation') end;
  B4954:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(4986); goto B4986 end else begin D.Step(4966); goto B4966 end;
  B4966:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4972;
    D.Invoke(D.Target(10),8);
    Exit;
  B4972:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4986); goto B4986 end else begin D.Step(4974); goto B4974 end;
  B4974:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4980;
    D.Invoke(D.Target(14),16);
    Exit;
  B4980:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4985;
    D.Enter(30,D.Frame^);
    Exit;
  B4985:
    D.ReturnFrame();
    Exit;
  B4986:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+78;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4997;
    D.Enter(2,D.Frame^);
    Exit;
  B4997:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B4998, B5010, B5016, B5018, B5024, B5029, B5037, B5042, B5046, B5047, B5053, B5059, B5061, B5067, B5072, B5073, B5084;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4998: goto B4998;
      5010: goto B5010;
      5016: goto B5016;
      5018: goto B5018;
      5024: goto B5024;
      5029: goto B5029;
      5037: goto B5037;
      5042: goto B5042;
      5046: goto B5046;
      5047: goto B5047;
      5053: goto B5053;
      5059: goto B5059;
      5061: goto B5061;
      5067: goto B5067;
      5072: goto B5072;
      5073: goto B5073;
      5084: goto B5084;
    else D.Trap('invalid continuation') end;
  B4998:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(5047); goto B5047 end else begin D.Step(5010); goto B5010 end;
  B5010:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 5016;
    D.Invoke(D.Target(10),10);
    Exit;
  B5016:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5047); goto B5047 end else begin D.Step(5018); goto B5018 end;
  B5018:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5024;
    D.Invoke(D.Target(14),10);
    Exit;
  B5024:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5029;
    D.Invoke(D.Target(11),24);
    Exit;
  B5029:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5037;
    D.Invoke(D.Target(14),8);
    Exit;
  B5037:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5042;
    D.Invoke(D.Target(11),24);
    Exit;
  B5042:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5046;
    D.Enter(29,D.Frame^);
    Exit;
  B5046:
    D.ReturnFrame();
    Exit;
  B5047:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(5073); goto B5073 end else begin D.Step(5053); goto B5053 end;
  B5053:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 5059;
    D.Invoke(D.Target(10),8);
    Exit;
  B5059:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5073); goto B5073 end else begin D.Step(5061); goto B5061 end;
  B5061:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5067;
    D.Invoke(D.Target(14),16);
    Exit;
  B5067:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5072;
    D.Enter(30,D.Frame^);
    Exit;
  B5072:
    D.ReturnFrame();
    Exit;
  B5073:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+85;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5084;
    D.Enter(2,D.Frame^);
    Exit;
  B5084:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B5085, B5105, B5108, B5110, B5112, B5124, B5127, B5132, B5134, B5139, B5145, B5150, B5152, B5154, B5157, B5162, B5164, B5169, B5174, B5177, B5179, B5184, B5186, B5188, B5193, B5196, B5198, B5201, B5203, B5206, B5208, B5213, B5217, B5219, B5224, B5228, B5230, B5235, B5238, B5240, B5245, B5249, B5251, B5256, B5260, B5262, B5267, B5270, B5272, B5277, B5280, B5282, B5285, B5287, B5290, B5292, B5295, B5297, B5298, B5308, B5313, B5323, B5328, B5338;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5085: goto B5085;
      5105: goto B5105;
      5108: goto B5108;
      5110: goto B5110;
      5112: goto B5112;
      5124: goto B5124;
      5127: goto B5127;
      5132: goto B5132;
      5134: goto B5134;
      5139: goto B5139;
      5145: goto B5145;
      5150: goto B5150;
      5152: goto B5152;
      5154: goto B5154;
      5157: goto B5157;
      5162: goto B5162;
      5164: goto B5164;
      5169: goto B5169;
      5174: goto B5174;
      5177: goto B5177;
      5179: goto B5179;
      5184: goto B5184;
      5186: goto B5186;
      5188: goto B5188;
      5193: goto B5193;
      5196: goto B5196;
      5198: goto B5198;
      5201: goto B5201;
      5203: goto B5203;
      5206: goto B5206;
      5208: goto B5208;
      5213: goto B5213;
      5217: goto B5217;
      5219: goto B5219;
      5224: goto B5224;
      5228: goto B5228;
      5230: goto B5230;
      5235: goto B5235;
      5238: goto B5238;
      5240: goto B5240;
      5245: goto B5245;
      5249: goto B5249;
      5251: goto B5251;
      5256: goto B5256;
      5260: goto B5260;
      5262: goto B5262;
      5267: goto B5267;
      5270: goto B5270;
      5272: goto B5272;
      5277: goto B5277;
      5280: goto B5280;
      5282: goto B5282;
      5285: goto B5285;
      5287: goto B5287;
      5290: goto B5290;
      5292: goto B5292;
      5295: goto B5295;
      5297: goto B5297;
      5298: goto B5298;
      5308: goto B5308;
      5313: goto B5313;
      5323: goto B5323;
      5328: goto B5328;
      5338: goto B5338;
    else D.Trap('invalid continuation') end;
  B5085:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+92;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Global(2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (4));
    v8 := Ord((v7>=0) and (v7<=88));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(5297); goto B5297 end else begin D.Step(5105); goto B5105 end;
  B5105:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5108:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5110;
    D.Enter(9,D.Frame^);
    Exit;
  B5110:
    begin D.Step(5308); goto B5308 end;
  B5112:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (6));
    D.Words[D.Global(4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+6)] := 2147483520;
    begin D.Step(5308); goto B5308 end;
  B5124:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5127); goto B5127 end;
  B5127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5308); goto B5308 end else begin D.Step(5132); goto B5132 end;
  B5132:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5134;
    D.Enter(4,D.Frame^);
    Exit;
  B5134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5127); goto B5127 end;
  B5139:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+6)] := v3;
    begin D.Step(5308); goto B5308 end;
  B5145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5150;
    D.Invoke(D.Target(8),5);
    Exit;
  B5150:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5152;
    D.Enter(12,D.Frame^);
    Exit;
  B5152:
    begin D.Step(5308); goto B5308 end;
  B5154:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5157); goto B5157 end;
  B5157:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5308); goto B5308 end else begin D.Step(5162); goto B5162 end;
  B5162:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5164;
    D.Enter(4,D.Frame^);
    Exit;
  B5164:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5157); goto B5157 end;
  B5169:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5174;
    D.Invoke(D.Target(8),5);
    Exit;
  B5174:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5177;
    D.Enter(16,D.Frame^);
    Exit;
  B5177:
    begin D.Step(5308); goto B5308 end;
  B5179:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5184;
    D.Invoke(D.Target(8),5);
    Exit;
  B5184:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5186;
    D.Enter(10,D.Frame^);
    Exit;
  B5186:
    begin D.Step(5308); goto B5308 end;
  B5188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5193;
    D.Invoke(D.Target(8),5);
    Exit;
  B5193:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5196;
    D.Enter(17,D.Frame^);
    Exit;
  B5196:
    begin D.Step(5308); goto B5308 end;
  B5198:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5201;
    D.Enter(19,D.Frame^);
    Exit;
  B5201:
    begin D.Step(5308); goto B5308 end;
  B5203:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5206;
    D.Enter(20,D.Frame^);
    Exit;
  B5206:
    begin D.Step(5308); goto B5308 end;
  B5208:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5213;
    D.Invoke(D.Target(8),5);
    Exit;
  B5213:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 5217;
    D.Enter(26,D.Frame^);
    Exit;
  B5217:
    begin D.Step(5308); goto B5308 end;
  B5219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5224;
    D.Invoke(D.Target(8),5);
    Exit;
  B5224:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 5228;
    D.Enter(26,D.Frame^);
    Exit;
  B5228:
    begin D.Step(5308); goto B5308 end;
  B5230:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5235;
    D.Invoke(D.Target(8),5);
    Exit;
  B5235:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5238;
    D.Enter(21,D.Frame^);
    Exit;
  B5238:
    begin D.Step(5308); goto B5308 end;
  B5240:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5245;
    D.Invoke(D.Target(8),5);
    Exit;
  B5245:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 5249;
    D.Enter(25,D.Frame^);
    Exit;
  B5249:
    begin D.Step(5308); goto B5308 end;
  B5251:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5256;
    D.Invoke(D.Target(8),5);
    Exit;
  B5256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 5260;
    D.Enter(25,D.Frame^);
    Exit;
  B5260:
    begin D.Step(5308); goto B5308 end;
  B5262:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5267;
    D.Invoke(D.Target(8),5);
    Exit;
  B5267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5270;
    D.Enter(27,D.Frame^);
    Exit;
  B5270:
    begin D.Step(5308); goto B5308 end;
  B5272:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5277;
    D.Invoke(D.Target(8),5);
    Exit;
  B5277:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5280;
    D.Enter(28,D.Frame^);
    Exit;
  B5280:
    begin D.Step(5308); goto B5308 end;
  B5282:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5285;
    D.Enter(31,D.Frame^);
    Exit;
  B5285:
    begin D.Step(5308); goto B5308 end;
  B5287:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5290;
    D.Enter(32,D.Frame^);
    Exit;
  B5290:
    begin D.Step(5308); goto B5308 end;
  B5292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5295;
    D.Enter(33,D.Frame^);
    Exit;
  B5295:
    begin D.Step(5308); goto B5308 end;
  B5297:
    v1 := D.Argument();
    begin D.Step(5298); goto B5298 end;
  B5298:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5308;
    D.Enter(2,D.Frame^);
    Exit;
  B5308:
    v1 := D.ExternalWord(D.Target(11),4);
    if v1=0 then begin D.Step(5323); goto B5323 end else begin D.Step(5313); goto B5313 end;
  B5313:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5323;
    D.Enter(2,D.Frame^);
    Exit;
  B5323:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=0 then begin D.Step(5338); goto B5338 end else begin D.Step(5328); goto B5328 end;
  B5328:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5338;
    D.Enter(2,D.Frame^);
    Exit;
  B5338:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B5339, B5345, B5350, B5355, B5360, B5365, B5369, B5373, B5379, B5383, B5387, B5392, B5397, B5401, B5406, B5411, B5416, B5420, B5424, B5429, B5442, B5445, B5487, B5497, B5500, B5505, B5510, B5515, B5524, B5525, B5542, B5547, B5552, B5557, B5562, B5566, B5571, B5576, B5581, B5585, B5591, B5595, B5600, B5605, B5610;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      5339: goto B5339;
      5345: goto B5345;
      5350: goto B5350;
      5355: goto B5355;
      5360: goto B5360;
      5365: goto B5365;
      5369: goto B5369;
      5373: goto B5373;
      5379: goto B5379;
      5383: goto B5383;
      5387: goto B5387;
      5392: goto B5392;
      5397: goto B5397;
      5401: goto B5401;
      5406: goto B5406;
      5411: goto B5411;
      5416: goto B5416;
      5420: goto B5420;
      5424: goto B5424;
      5429: goto B5429;
      5442: goto B5442;
      5445: goto B5445;
      5487: goto B5487;
      5497: goto B5497;
      5500: goto B5500;
      5505: goto B5505;
      5510: goto B5510;
      5515: goto B5515;
      5524: goto B5524;
      5525: goto B5525;
      5542: goto B5542;
      5547: goto B5547;
      5552: goto B5552;
      5557: goto B5557;
      5562: goto B5562;
      5566: goto B5566;
      5571: goto B5571;
      5576: goto B5576;
      5581: goto B5581;
      5585: goto B5585;
      5591: goto B5591;
      5595: goto B5595;
      5600: goto B5600;
      5605: goto B5605;
      5610: goto B5610;
    else D.Trap('invalid continuation') end;
  B5339:
    D.Reserve(5);
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5525); goto B5525 end else begin D.Step(5345); goto B5345 end;
  B5345:
    D.ResultWord(30);
    PC := 5350;
    D.Invoke(D.Target(9),1);
    Exit;
  B5350:
    D.ResultWord(46);
    PC := 5355;
    D.Invoke(D.Target(9),1);
    Exit;
  B5355:
    D.ResultWord(142);
    PC := 5360;
    D.Invoke(D.Target(9),1);
    Exit;
  B5360:
    D.ResultWord(30);
    PC := 5365;
    D.Invoke(D.Target(9),1);
    Exit;
  B5365:
    D.ResultWord(0);
    PC := 5369;
    D.Invoke(D.Target(9),2);
    Exit;
  B5369:
    D.ResultWord(1);
    PC := 5373;
    D.Invoke(D.Target(10),4);
    Exit;
  B5373:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(246);
    PC := 5379;
    D.Invoke(D.Target(9),1);
    Exit;
  B5379:
    D.ResultWord(6);
    PC := 5383;
    D.Invoke(D.Target(9),1);
    Exit;
  B5383:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5387;
    D.Invoke(D.Target(9),2);
    Exit;
  B5387:
    D.ResultWord(255);
    PC := 5392;
    D.Invoke(D.Target(9),1);
    Exit;
  B5392:
    D.ResultWord(116);
    PC := 5397;
    D.Invoke(D.Target(9),1);
    Exit;
  B5397:
    D.ResultWord(2);
    PC := 5401;
    D.Invoke(D.Target(9),1);
    Exit;
  B5401:
    D.ResultWord(31);
    PC := 5406;
    D.Invoke(D.Target(9),1);
    Exit;
  B5406:
    D.ResultWord(203);
    PC := 5411;
    D.Invoke(D.Target(9),1);
    Exit;
  B5411:
    D.ResultWord(198);
    PC := 5416;
    D.Invoke(D.Target(9),1);
    Exit;
  B5416:
    D.ResultWord(6);
    PC := 5420;
    D.Invoke(D.Target(9),1);
    Exit;
  B5420:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5424;
    D.Invoke(D.Target(9),2);
    Exit;
  B5424:
    D.ResultWord(255);
    PC := 5429;
    D.Invoke(D.Target(9),1);
    Exit;
  B5429:
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.ExternalWord(D.Target(10),23);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(5610); goto B5610 end else begin D.Step(5442); goto B5442 end;
  B5442:
    PC := 5445;
    D.Invoke(D.Target(10),2);
    Exit;
  B5445:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(10),13);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(10),14);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.ExternalWord(D.Target(10),17);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.ExternalWord(D.Target(10),18);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(Int64(v2)+(v3))] := v8;
    v9 := D.ExternalWord(D.Target(10),11);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.ExternalWord(D.Target(10),12);
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := D.Check(Int64(v9)+Int64(v10)*7);
    D.Words[D.Check(D.Frame^+8)] := v12;
    D.Words[D.Check(Int64(v12)+5)] := 1;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v13)+0)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v15);
    D.SaveValues();
    D.ResultWord(4);
    PC := 5487;
    D.Invoke(D.Target(10),4);
    Exit;
  B5487:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 > 65532);
    if v6=0 then begin D.Step(5500); goto B5500 end else begin D.Step(5497); goto B5497 end;
  B5497:
    D.Trap('TRAP 72');
    Exit;
  B5500:
    D.ResultWord(255);
    PC := 5505;
    D.Invoke(D.Target(9),1);
    Exit;
  B5505:
    D.ResultWord(30);
    PC := 5510;
    D.Invoke(D.Target(9),1);
    Exit;
  B5510:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5515;
    D.Invoke(D.Target(9),2);
    Exit;
  B5515:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5442); goto B5442 end else begin D.Step(5524); goto B5524 end;
  B5524:
    D.ReturnFrame();
    Exit;
  B5525:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v1)+Int64(v4)*7);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if v7=0 then begin D.Step(5566); goto B5566 end else begin D.Step(5542); goto B5542 end;
  B5542:
    D.ResultWord(30);
    PC := 5547;
    D.Invoke(D.Target(9),1);
    Exit;
  B5547:
    D.ResultWord(46);
    PC := 5552;
    D.Invoke(D.Target(9),1);
    Exit;
  B5552:
    D.ResultWord(142);
    PC := 5557;
    D.Invoke(D.Target(9),1);
    Exit;
  B5557:
    D.ResultWord(30);
    PC := 5562;
    D.Invoke(D.Target(9),1);
    Exit;
  B5562:
    D.ResultWord(0);
    PC := 5566;
    D.Invoke(D.Target(9),2);
    Exit;
  B5566:
    D.ResultWord(85);
    PC := 5571;
    D.Invoke(D.Target(9),1);
    Exit;
  B5571:
    D.ResultWord(139);
    PC := 5576;
    D.Invoke(D.Target(9),1);
    Exit;
  B5576:
    D.ResultWord(236);
    PC := 5581;
    D.Invoke(D.Target(9),1);
    Exit;
  B5581:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(5610); goto B5610 end else begin D.Step(5585); goto B5585 end;
  B5585:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(5595); goto B5595 end else begin D.Step(5591); goto B5591 end;
  B5591:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(5595); goto B5595 end;
  B5595:
    D.ResultWord(129);
    PC := 5600;
    D.Invoke(D.Target(9),1);
    Exit;
  B5600:
    D.ResultWord(236);
    PC := 5605;
    D.Invoke(D.Target(9),1);
    Exit;
  B5605:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5610;
    D.Invoke(D.Target(9),2);
    Exit;
  B5610:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B5611, B5617, B5622, B5627, B5632, B5636, B5641, B5646, B5650, B5655, B5660, B5665, B5670, B5675, B5681, B5686, B5691, B5697, B5702, B5707, B5712, B5717, B5722, B5727, B5732, B5737;
  var v1, v2: LongInt;
  begin
    case PC of
      5611: goto B5611;
      5617: goto B5617;
      5622: goto B5622;
      5627: goto B5627;
      5632: goto B5632;
      5636: goto B5636;
      5641: goto B5641;
      5646: goto B5646;
      5650: goto B5650;
      5655: goto B5655;
      5660: goto B5660;
      5665: goto B5665;
      5670: goto B5670;
      5675: goto B5675;
      5681: goto B5681;
      5686: goto B5686;
      5691: goto B5691;
      5697: goto B5697;
      5702: goto B5702;
      5707: goto B5707;
      5712: goto B5712;
      5717: goto B5717;
      5722: goto B5722;
      5727: goto B5727;
      5732: goto B5732;
      5737: goto B5737;
    else D.Trap('invalid continuation') end;
  B5611:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(43);
    PC := 5617;
    D.Invoke(D.Target(9),1);
    Exit;
  B5617:
    D.ResultWord(225);
    PC := 5622;
    D.Invoke(D.Target(9),1);
    Exit;
  B5622:
    D.ResultWord(139);
    PC := 5627;
    D.Invoke(D.Target(9),1);
    Exit;
  B5627:
    D.ResultWord(182);
    PC := 5632;
    D.Invoke(D.Target(9),1);
    Exit;
  B5632:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5636;
    D.Invoke(D.Target(9),2);
    Exit;
  B5636:
    D.ResultWord(137);
    PC := 5641;
    D.Invoke(D.Target(9),1);
    Exit;
  B5641:
    D.ResultWord(166);
    PC := 5646;
    D.Invoke(D.Target(9),1);
    Exit;
  B5646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5650;
    D.Invoke(D.Target(9),2);
    Exit;
  B5650:
    D.ResultWord(139);
    PC := 5655;
    D.Invoke(D.Target(9),1);
    Exit;
  B5655:
    D.ResultWord(252);
    PC := 5660;
    D.Invoke(D.Target(9),1);
    Exit;
  B5660:
    D.ResultWord(30);
    PC := 5665;
    D.Invoke(D.Target(9),1);
    Exit;
  B5665:
    D.ResultWord(142);
    PC := 5670;
    D.Invoke(D.Target(9),1);
    Exit;
  B5670:
    D.ResultWord(158);
    PC := 5675;
    D.Invoke(D.Target(9),1);
    Exit;
  B5675:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 5681;
    D.Invoke(D.Target(9),2);
    Exit;
  B5681:
    D.ResultWord(140);
    PC := 5686;
    D.Invoke(D.Target(9),1);
    Exit;
  B5686:
    D.ResultWord(150);
    PC := 5691;
    D.Invoke(D.Target(9),1);
    Exit;
  B5691:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 5697;
    D.Invoke(D.Target(9),2);
    Exit;
  B5697:
    D.ResultWord(140);
    PC := 5702;
    D.Invoke(D.Target(9),1);
    Exit;
  B5702:
    D.ResultWord(211);
    PC := 5707;
    D.Invoke(D.Target(9),1);
    Exit;
  B5707:
    D.ResultWord(142);
    PC := 5712;
    D.Invoke(D.Target(9),1);
    Exit;
  B5712:
    D.ResultWord(195);
    PC := 5717;
    D.Invoke(D.Target(9),1);
    Exit;
  B5717:
    D.ResultWord(252);
    PC := 5722;
    D.Invoke(D.Target(9),1);
    Exit;
  B5722:
    D.ResultWord(243);
    PC := 5727;
    D.Invoke(D.Target(9),1);
    Exit;
  B5727:
    D.ResultWord(164);
    PC := 5732;
    D.Invoke(D.Target(9),1);
    Exit;
  B5732:
    D.ResultWord(31);
    PC := 5737;
    D.Invoke(D.Target(9),1);
    Exit;
  B5737:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B5738, B5751, B5752, B5757, B5763, B5769, B5771, B5774, B5782, B5792, B5794, B5802, B5810, B5814, B5816, B5833, B5836, B5856, B5862, B5868, B5871, B5877, B5882, B5886, B5890, B5895, B5901, B5906, B5911, B5916, B5921, B5926, B5931, B5933, B5938, B5942, B5946, B5951, B5957, B5960, B5962, B5979, B5994, B5997, B6017, B6022, B6028, B6031, B6036, B6041, B6044, B6050;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5738: goto B5738;
      5751: goto B5751;
      5752: goto B5752;
      5757: goto B5757;
      5763: goto B5763;
      5769: goto B5769;
      5771: goto B5771;
      5774: goto B5774;
      5782: goto B5782;
      5792: goto B5792;
      5794: goto B5794;
      5802: goto B5802;
      5810: goto B5810;
      5814: goto B5814;
      5816: goto B5816;
      5833: goto B5833;
      5836: goto B5836;
      5856: goto B5856;
      5862: goto B5862;
      5868: goto B5868;
      5871: goto B5871;
      5877: goto B5877;
      5882: goto B5882;
      5886: goto B5886;
      5890: goto B5890;
      5895: goto B5895;
      5901: goto B5901;
      5906: goto B5906;
      5911: goto B5911;
      5916: goto B5916;
      5921: goto B5921;
      5926: goto B5926;
      5931: goto B5931;
      5933: goto B5933;
      5938: goto B5938;
      5942: goto B5942;
      5946: goto B5946;
      5951: goto B5951;
      5957: goto B5957;
      5960: goto B5960;
      5962: goto B5962;
      5979: goto B5979;
      5994: goto B5994;
      5997: goto B5997;
      6017: goto B6017;
      6022: goto B6022;
      6028: goto B6028;
      6031: goto B6031;
      6036: goto B6036;
      6041: goto B6041;
      6044: goto B6044;
      6050: goto B6050;
    else D.Trap('invalid continuation') end;
  B5738:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5752); goto B5752 end else begin D.Step(5751); goto B5751 end;
  B5751:
    D.ReturnFrame();
    Exit;
  B5752:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(5757); goto B5757 end;
  B5757:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6050); goto B6050 end else begin D.Step(5763); goto B5763 end;
  B5763:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 6);
    if v3=0 then begin D.Step(5774); goto B5774 end else begin D.Step(5769); goto B5769 end;
  B5769:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5771;
    D.Enter(4,D.Frame^);
    Exit;
  B5771:
    begin D.Step(6044); goto B6044 end;
  B5774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(5794); goto B5794 end else begin D.Step(5782); goto B5782 end;
  B5782:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5792;
    D.Enter(2,D.Frame^);
    Exit;
  B5792:
    begin D.Step(6044); goto B6044 end;
  B5794:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 27);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6044); goto B6044 end else begin D.Step(5802); goto B5802 end;
  B5802:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 28);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6044); goto B6044 end else begin D.Step(5810); goto B5810 end;
  B5810:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5814;
    D.Invoke(D.Target(10),11);
    Exit;
  B5814:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5962); goto B5962 end else begin D.Step(5816); goto B5816 end;
  B5816:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 <> 14);
    if v8=0 then begin D.Step(5836); goto B5836 end else begin D.Step(5833); goto B5833 end;
  B5833:
    D.Trap('TRAP 72');
    Exit;
  B5836:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Check(D.Frame^+6);
    v9 := D.Words[D.Global(5)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5856;
    D.Invoke(D.Target(11),9);
    Exit;
  B5856:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5862;
    D.Invoke(D.Target(14),8);
    Exit;
  B5862:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(5871); goto B5871 end else begin D.Step(5868); goto B5868 end;
  B5868:
    D.Trap('TRAP 72');
    Exit;
  B5871:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(5933); goto B5933 end else begin D.Step(5877); goto B5877 end;
  B5877:
    D.ResultWord(184);
    PC := 5882;
    D.Invoke(D.Target(9),1);
    Exit;
  B5882:
    D.ResultWord(1);
    PC := 5886;
    D.Invoke(D.Target(9),2);
    Exit;
  B5886:
    D.ResultWord(3);
    PC := 5890;
    D.Invoke(D.Target(9),1);
    Exit;
  B5890:
    D.ResultWord(134);
    PC := 5895;
    D.Invoke(D.Target(9),1);
    Exit;
  B5895:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 5901;
    D.Invoke(D.Target(9),2);
    Exit;
  B5901:
    D.ResultWord(185);
    PC := 5906;
    D.Invoke(D.Target(9),1);
    Exit;
  B5906:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5911;
    D.Invoke(D.Target(9),2);
    Exit;
  B5911:
    D.ResultWord(247);
    PC := 5916;
    D.Invoke(D.Target(9),1);
    Exit;
  B5916:
    D.ResultWord(225);
    PC := 5921;
    D.Invoke(D.Target(9),1);
    Exit;
  B5921:
    D.ResultWord(139);
    PC := 5926;
    D.Invoke(D.Target(9),1);
    Exit;
  B5926:
    D.ResultWord(200);
    PC := 5931;
    D.Invoke(D.Target(9),1);
    Exit;
  B5931:
    begin D.Step(5957); goto B5957 end;
  B5933:
    D.ResultWord(185);
    PC := 5938;
    D.Invoke(D.Target(9),1);
    Exit;
  B5938:
    D.ResultWord(1);
    PC := 5942;
    D.Invoke(D.Target(9),2);
    Exit;
  B5942:
    D.ResultWord(3);
    PC := 5946;
    D.Invoke(D.Target(9),1);
    Exit;
  B5946:
    D.ResultWord(142);
    PC := 5951;
    D.Invoke(D.Target(9),1);
    Exit;
  B5951:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 5957;
    D.Invoke(D.Target(9),2);
    Exit;
  B5957:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5960;
    D.Enter(36,D.Frame^);
    Exit;
  B5960:
    begin D.Step(6044); goto B6044 end;
  B5962:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 15);
    if v8=0 then begin D.Step(6044); goto B6044 end else begin D.Step(5979); goto B5979 end;
  B5979:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+2)];
    if v7=0 then begin D.Step(5997); goto B5997 end else begin D.Step(5994); goto B5994 end;
  B5994:
    D.Trap('TRAP 72');
    Exit;
  B5997:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Check(D.Frame^+6);
    v9 := D.Words[D.Global(5)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 6017;
    D.Invoke(D.Target(11),9);
    Exit;
  B6017:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6022;
    D.Invoke(D.Target(14),8);
    Exit;
  B6022:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(6031); goto B6031 end else begin D.Step(6028); goto B6028 end;
  B6028:
    D.Trap('TRAP 72');
    Exit;
  B6031:
    D.ResultWord(185);
    PC := 6036;
    D.Invoke(D.Target(9),1);
    Exit;
  B6036:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 6041;
    D.Invoke(D.Target(9),2);
    Exit;
  B6041:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 6044;
    D.Enter(36,D.Frame^);
    Exit;
  B6044:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5757); goto B5757 end;
  B6050:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B6051, B6063, B6066, B6069, B6074, B6076, B6081, B6085, B6090, B6093, B6095, B6096, B6101, B6102, B6110, B6113, B6114, B6115;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6051: goto B6051;
      6063: goto B6063;
      6066: goto B6066;
      6069: goto B6069;
      6074: goto B6074;
      6076: goto B6076;
      6081: goto B6081;
      6085: goto B6085;
      6090: goto B6090;
      6093: goto B6093;
      6095: goto B6095;
      6096: goto B6096;
      6101: goto B6101;
      6102: goto B6102;
      6110: goto B6110;
      6113: goto B6113;
      6114: goto B6114;
      6115: goto B6115;
    else D.Trap('invalid continuation') end;
  B6051:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 70);
    if v4=0 then begin D.Step(6066); goto B6066 end else begin D.Step(6063); goto B6063 end;
  B6063:
    D.Trap('TRAP 72');
    Exit;
  B6066:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6069); goto B6069 end;
  B6069:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6081); goto B6081 end else begin D.Step(6074); goto B6074 end;
  B6074:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6076;
    D.Enter(4,D.Frame^);
    Exit;
  B6076:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6069); goto B6069 end;
  B6081:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6102); goto B6102 end else begin D.Step(6085); goto B6085 end;
  B6085:
    D.ResultWord(31);
    PC := 6090;
    D.Invoke(D.Target(9),1);
    Exit;
  B6090:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(6096); goto B6096 end else begin D.Step(6093); goto B6093 end;
  B6093:
    D.ResultWord(0);
    PC := 6095;
    D.Enter(8,D.Frame^);
    Exit;
  B6095:
    D.ReturnFrame();
    Exit;
  B6096:
    D.ResultWord(203);
    PC := 6101;
    D.Invoke(D.Target(9),1);
    Exit;
  B6101:
    D.ReturnFrame();
    Exit;
  B6102:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(6114); goto B6114 end else begin D.Step(6110); goto B6110 end;
  B6110:
    D.ResultWord(70);
    PC := 6113;
    D.Enter(8,D.Frame^);
    Exit;
  B6113:
    D.ReturnFrame();
    Exit;
  B6114:
    PC := 6115;
    D.Enter(11,D.Frame^);
    Exit;
  B6115:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B6116, B6128, B6131, B6138, B6141, B6148, B6151, B6166, B6169, B6193, B6198, B6201, B6204, B6209, B6214, B6216, B6218, B6226;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      6116: goto B6116;
      6128: goto B6128;
      6131: goto B6131;
      6138: goto B6138;
      6141: goto B6141;
      6148: goto B6148;
      6151: goto B6151;
      6166: goto B6166;
      6169: goto B6169;
      6193: goto B6193;
      6198: goto B6198;
      6201: goto B6201;
      6204: goto B6204;
      6209: goto B6209;
      6214: goto B6214;
      6216: goto B6216;
      6218: goto B6218;
      6226: goto B6226;
    else D.Trap('invalid continuation') end;
  B6116:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(6131); goto B6131 end else begin D.Step(6128); goto B6128 end;
  B6128:
    D.Trap('TRAP 72');
    Exit;
  B6131:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 70);
    if v3=0 then begin D.Step(6141); goto B6141 end else begin D.Step(6138); goto B6138 end;
  B6138:
    D.Trap('TRAP 72');
    Exit;
  B6141:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(6151); goto B6151 end else begin D.Step(6148); goto B6148 end;
  B6148:
    D.Trap('TRAP 72');
    Exit;
  B6151:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v1)+Int64(v4)*7);
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=0 then begin D.Step(6169); goto B6169 end else begin D.Step(6166); goto B6166 end;
  B6166:
    D.Trap('TRAP 72');
    Exit;
  B6169:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v1)+Int64(v4)*7);
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Global(5)] := v7;
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Global(2)] := v9;
    D.Words[D.ExternalAddress(D.Target(8),2)] := 2147483520;
    PC := 6193;
    D.Invoke(D.Target(8),1);
    Exit;
  B6193:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(v1);
    PC := 6198;
    D.Invoke(D.Target(8),3);
    Exit;
  B6198:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6201;
    D.Enter(37,D.Frame^);
    Exit;
  B6201:
    PC := 6204;
    D.Invoke(D.Target(8),1);
    Exit;
  B6204:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    PC := 6209;
    D.Invoke(D.Target(8),3);
    Exit;
  B6209:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 6214;
    D.Invoke(D.Target(8),5);
    Exit;
  B6214:
    PC := 6216;
    D.Enter(34,D.Frame^);
    Exit;
  B6216:
    PC := 6218;
    D.Enter(35,D.Frame^);
    Exit;
  B6218:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    PC := 6226;
    D.Invoke(D.Target(8),2);
    Exit;
  B6226:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B6228, B6247, B6252, B6263, B6275, B6281, B6285, B6307, B6323;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6228: goto B6228;
      6247: goto B6247;
      6252: goto B6252;
      6263: goto B6263;
      6275: goto B6275;
      6281: goto B6281;
      6285: goto B6285;
      6307: goto B6307;
      6323: goto B6323;
    else D.Trap('invalid continuation') end;
  B6228:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(3)] := v4;
    D.Words[D.Check(Int64(v4)+6)] := 2147483520;
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v5) + (6));
    D.Words[D.Global(4)] := v6;
    begin D.Step(6247); goto B6247 end;
  B6247:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6323); goto B6323 end else begin D.Step(6252); goto B6252 end;
  B6252:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(79);
    PC := 6263;
    D.IndirectCall();
    Exit;
  B6263:
    v1 := D.Pool()+181;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6275;
    D.Invoke(D.Target(3),5);
    Exit;
  B6275:
    D.Release(1);
    D.ResultWord(0);
    PC := 6281;
    D.Invoke(D.Target(3),13);
    Exit;
  B6281:
    D.ResultWord(13);
    PC := 6285;
    D.Invoke(D.Target(3),1);
    Exit;
  B6285:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.ExternalAddress(D.Target(11),3)] := v2;
    v3 := D.ExternalWord(D.Target(10),11);
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(10),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v3)+Int64(v6)*7);
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    PC := 6307;
    D.Enter(38,D.Frame^);
    Exit;
  B6307:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalWord(D.Target(8),3);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(8),4);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+(v3))] := v5;
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Global(3)] := v7;
    begin D.Step(6247); goto B6247 end;
  B6323:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B6324;
  var v1, v2: LongInt;
  begin
    case PC of
      6324: goto B6324;
    else D.Trap('invalid continuation') end;
  B6324:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Token(0,16);
    D.Words[D.ExternalAddress(D.Target(13),2)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    156..193: Routine2;
    196..219: Routine3;
    220..303: Routine5;
    305..408: Routine6;
    410..431: Routine7;
    432..459: Routine8;
    460..555: Routine9;
    556..968: Routine10;
    969..1087: Routine11;
    1088..1135: Routine12;
    1136..1223: Routine13;
    1225..1598: Routine14;
    1599..1868: Routine15;
    1869..2212: Routine16;
    2213..2295: Routine17;
    2296..2711: Routine18;
    2712..2888: Routine19;
    2892..2936: Routine20;
    2937..3325: Routine22;
    3326..3432: Routine23;
    3433..3819: Routine21;
    3820..3989: Routine24;
    3990..4215: Routine25;
    4216..4407: Routine26;
    4408..4470: Routine27;
    4471..4567: Routine28;
    4568..4670: Routine29;
    4673..4808: Routine30;
    4809..4953: Routine31;
    4954..4997: Routine32;
    4998..5084: Routine33;
    5085..5338: Routine4;
    5339..5610: Routine34;
    5611..5737: Routine36;
    5738..6050: Routine35;
    6051..6115: Routine37;
    6116..6226: Routine38;
    6228..6323: Routine1;
    6324..6324: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
