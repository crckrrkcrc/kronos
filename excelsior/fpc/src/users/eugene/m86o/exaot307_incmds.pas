unit ExAot307_inCmds;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86o/inCmds.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init307(var Image: TCodeModule);
procedure Run307(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init307(var Image: TCodeModule);
  const DataBytes: array[0..899] of Byte = (
    105,110,67,109,100,115,0,0,136,0,0,0,0,0,0,0,40,0,0,0,8,0,0,0,48,0,0,0,32,0,0,0,
    56,0,0,0,136,0,0,0,16,0,0,0,24,0,0,0,8,0,0,0,48,0,0,0,32,0,0,0,56,0,0,0,
    115,116,97,99,107,58,92,110,0,0,0,0,37,100,32,0,100,120,32,97,120,92,110,0,98,120,32,99,120,92,110,0,
    115,97,118,101,92,110,0,0,46,46,46,46,46,46,46,92,110,0,0,0,83,3,0,0,93,3,0,0,126,3,0,0,
    103,3,0,0,18,3,0,0,28,3,0,0,61,3,0,0,38,3,0,0,251,7,0,0,69,8,0,0,139,9,0,0,
    147,8,0,0,205,7,0,0,215,7,0,0,131,7,0,0,141,7,0,0,32,7,0,0,79,7,0,0,43,7,0,0,
    170,6,0,0,185,6,0,0,247,6,0,0,200,6,0,0,224,11,0,0,35,12,0,0,181,13,0,0,144,12,0,0,
    146,11,0,0,159,11,0,0,201,11,0,0,172,11,0,0,103,101,110,32,97,99,99,101,115,115,44,32,97,109,32,61,
    32,37,100,92,110,0,0,0,54,18,0,0,21,16,0,0,29,16,0,0,91,16,0,0,91,16,0,0,140,16,0,0,
    21,16,0,0,21,16,0,0,66,17,0,0,65,18,0,0,140,16,0,0,140,16,0,0,140,16,0,0,65,18,0,0,
    146,19,0,0,157,19,0,0,190,19,0,0,168,19,0,0,80,19,0,0,91,19,0,0,124,19,0,0,102,19,0,0,
    70,20,0,0,86,20,0,0,140,20,0,0,104,20,0,0,236,19,0,0,252,19,0,0,50,20,0,0,14,20,0,0,
    195,23,0,0,207,23,0,0,231,23,0,0,219,23,0,0,136,23,0,0,148,23,0,0,172,23,0,0,160,23,0,0,
    108,111,97,100,32,97,100,114,44,32,109,111,100,101,32,37,100,92,110,0,137,24,0,0,181,24,0,0,181,24,0,0,
    49,25,0,0,181,24,0,0,49,25,0,0,72,26,0,0,21,27,0,0,49,25,0,0,49,25,0,0,49,25,0,0,
    21,27,0,0,3,28,0,0,18,28,0,0,81,28,0,0,33,28,0,0,134,28,0,0,169,28,0,0,45,29,0,0,
    204,28,0,0,98,29,0,0,133,29,0,0,254,29,0,0,168,29,0,0,36,83,103,110,68,105,118,66,121,116,0,0,
    36,83,103,110,68,105,118,87,114,100,0,0,36,83,103,110,68,105,118,0,143,30,0,0,153,30,0,0,174,30,0,0,
    163,30,0,0,36,83,103,110,77,117,108,0,180,31,0,0,176,31,0,0,176,31,0,0,170,31,0,0,176,31,0,0,
    176,31,0,0,176,31,0,0,176,31,0,0,170,31,0,0,170,31,0,0,217,32,0,0,213,32,0,0,213,32,0,0,
    207,32,0,0,213,32,0,0,213,32,0,0,213,32,0,0,213,32,0,0,207,32,0,0,207,32,0,0,195,35,0,0,
    74,2,0,0,68,1,0,0,1,16,0,0,121,4,0,0,254,18,0,0,221,20,0,0,246,21,0,0,94,22,0,0,
    126,15,0,0,15,23,0,0,227,33,0,0,29,19,0,0,241,33,0,0,138,35,0,0,94,23,0,0,134,35,0,0,
    130,3,0,0,189,22,0,0,212,22,0,0,220,22,0,0,64,24,0,0,151,31,0,0,188,32,0,0,225,34,0,0,
    190,30,0,0,34,30,0,0,208,0,0,0,226,2,0,0,233,2,0,0,119,5,0,0,12,5,0,0,147,9,0,0,
    208,9,0,0,17,10,0,0,84,10,0,0,155,10,0,0,236,10,0,0,65,11,0,0,185,13,0,0,210,13,0,0,
    225,13,0,0,66,14,0,0,227,14,0,0,194,19,0,0,144,20,0,0,246,23,0,0,27,24,0,0,211,27,0,0,
    85,28,0,0,49,29,0,0,2,30,0,0,6,0,0,0,100,0,0,0,5,0,0,0,100,0,0,0,2,0,0,0,
    4,0,0,0);

  begin with Image do begin
    Name := 'inCmds'; Path := Name+'.pas';
    Pool := 167; Procs := 52; Code := Procs;
    Multi := 3; Extra := 204;
    Globals := 16; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 309;
    Imports[2].Target := 312;
    Imports[3].Target := 311;
    Imports[4].Target := 316;
    Imports[5].Target := 332;
    Imports[6].Target := 328;
    Imports[7].Target := 333;
  end end;

procedure Run307(var PC: Integer; const D: TDirectContext);
  procedure Routine27;
  label B208, B220, B231, B248, B260, B270, B272, B282, B292, B294, B304, B313, B323;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      208: goto B208;
      220: goto B220;
      231: goto B231;
      248: goto B248;
      260: goto B260;
      270: goto B270;
      272: goto B272;
      282: goto B282;
      292: goto B292;
      294: goto B294;
      304: goto B304;
      313: goto B313;
      323: goto B323;
    else D.Trap('invalid continuation') end;
  B208:
    D.Reserve(2);
    v1 := D.Pool()+16;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 220;
    D.Invoke(D.Target(8),5);
    Exit;
  B220:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(313); goto B313 end else begin D.Step(231); goto B231 end;
  B231:
    v1 := D.Pool()+19;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 248;
    D.Invoke(D.Target(8),5);
    Exit;
  B248:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(272); goto B272 end else begin D.Step(260); goto B260 end;
  B260:
    v1 := D.Pool()+20;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 270;
    D.Invoke(D.Target(8),5);
    Exit;
  B270:
    begin D.Step(304); goto B304 end;
  B272:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(294); goto B294 end else begin D.Step(282); goto B282 end;
  B282:
    v1 := D.Pool()+22;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 292;
    D.Invoke(D.Target(8),5);
    Exit;
  B292:
    begin D.Step(304); goto B304 end;
  B294:
    v1 := D.Pool()+24;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 304;
    D.Invoke(D.Target(8),5);
    Exit;
  B304:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(231); goto B231 end else begin D.Step(313); goto B313 end;
  B313:
    v1 := D.Pool()+26;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 323;
    D.Invoke(D.Target(8),5);
    Exit;
  B323:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B324, B332, B335, B339, B344, B351, B353, B371, B381, B389, B396, B398, B416, B426, B436, B441, B446, B471, B474, B476, B486, B494, B501, B503, B521, B531, B541, B546, B551, B576, B579, B581;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      324: goto B324;
      332: goto B332;
      335: goto B335;
      339: goto B339;
      344: goto B344;
      351: goto B351;
      353: goto B353;
      371: goto B371;
      381: goto B381;
      389: goto B389;
      396: goto B396;
      398: goto B398;
      416: goto B416;
      426: goto B426;
      436: goto B436;
      441: goto B441;
      446: goto B446;
      471: goto B471;
      474: goto B474;
      476: goto B476;
      486: goto B486;
      494: goto B494;
      501: goto B501;
      503: goto B503;
      521: goto B521;
      531: goto B531;
      541: goto B541;
      546: goto B546;
      551: goto B551;
      576: goto B576;
      579: goto B579;
      581: goto B581;
    else D.Trap('invalid continuation') end;
  B324:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(335); goto B335 end else begin D.Step(332); goto B332 end;
  B332:
    D.Trap('TRAP 72');
    Exit;
  B335:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(339); goto B339 end;
  B339:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(351); goto B351 end end else begin D.Step(344); goto B344 end;
  B344:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(351); goto B351 end;
  B351:
    v1 := D.Argument();
    if v1=0 then begin D.Step(371); goto B371 end else begin D.Step(353); goto B353 end;
  B353:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(4)];
    if (v5<0) or (v5>99) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 1;
    v6 := D.Global(4);
    Inc(D.Words[D.Check(v6)],1);
    D.ReturnFrame();
    Exit;
  B371:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(476); goto B476 end else begin D.Step(381); goto B381 end;
  B381:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(396); goto B396 end end else begin D.Step(389); goto B389 end;
  B389:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(396); goto B396 end;
  B396:
    v1 := D.Argument();
    if v1=0 then begin D.Step(416); goto B416 end else begin D.Step(398); goto B398 end;
  B398:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(4)];
    if (v5<0) or (v5>99) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 2;
    v6 := D.Global(4);
    Inc(D.Words[D.Check(v6)],1);
    D.ReturnFrame();
    Exit;
  B416:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(471); goto B471 end else begin D.Step(426); goto B426 end;
  B426:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(441); goto B441 end else begin D.Step(436); goto B436 end;
  B436:
    D.ResultWord(83);
    PC := 441;
    D.Invoke(D.Target(3),1);
    Exit;
  B441:
    D.ResultWord(81);
    PC := 446;
    D.Invoke(D.Target(3),1);
    Exit;
  B446:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(4)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Global(4)];
    if (v7<0) or (v7>99) then D.Trap('range');
    D.Words[D.Check(Int64(v6)+(v7))] := 2;
    v8 := D.Global(4);
    Inc(D.Words[D.Check(v8)],1);
    D.ReturnFrame();
    Exit;
  B471:
    D.Trap('TRAP 72');
    Exit;
  B474:
    begin D.Step(381); goto B381 end;
  B476:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(581); goto B581 end else begin D.Step(486); goto B486 end;
  B486:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(501); goto B501 end end else begin D.Step(494); goto B494 end;
  B494:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(501); goto B501 end;
  B501:
    v1 := D.Argument();
    if v1=0 then begin D.Step(521); goto B521 end else begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(4)];
    if (v5<0) or (v5>99) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 1;
    v6 := D.Global(4);
    Inc(D.Words[D.Check(v6)],1);
    D.ReturnFrame();
    Exit;
  B521:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(576); goto B576 end else begin D.Step(531); goto B531 end;
  B531:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(546); goto B546 end else begin D.Step(541); goto B541 end;
  B541:
    D.ResultWord(82);
    PC := 546;
    D.Invoke(D.Target(3),1);
    Exit;
  B546:
    D.ResultWord(80);
    PC := 551;
    D.Invoke(D.Target(3),1);
    Exit;
  B551:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(4)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Global(4)];
    if (v7<0) or (v7>99) then D.Trap('range');
    D.Words[D.Check(Int64(v6)+(v7))] := 1;
    v8 := D.Global(4);
    Inc(D.Words[D.Check(v8)],1);
    D.ReturnFrame();
    Exit;
  B576:
    D.Trap('TRAP 72');
    Exit;
  B579:
    begin D.Step(486); goto B486 end;
  B581:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(339); goto B339 end;
  end;
  procedure Routine1;
  label B586, B593, B596, B601, B604, B615, B620, B632, B637, B646, B651, B662, B674, B679, B691, B696, B706, B711, B723, B728, B737;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      586: goto B586;
      593: goto B593;
      596: goto B596;
      601: goto B601;
      604: goto B604;
      615: goto B615;
      620: goto B620;
      632: goto B632;
      637: goto B637;
      646: goto B646;
      651: goto B651;
      662: goto B662;
      674: goto B674;
      679: goto B679;
      691: goto B691;
      696: goto B696;
      706: goto B706;
      711: goto B711;
      723: goto B723;
      728: goto B728;
      737: goto B737;
    else D.Trap('invalid continuation') end;
  B586:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(6) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(596); goto B596 end else begin D.Step(593); goto B593 end;
  B593:
    D.Trap('TRAP 72');
    Exit;
  B596:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(604); goto B604 end else begin D.Step(601); goto B601 end;
  B601:
    D.Trap('TRAP 72');
    Exit;
  B604:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(646); goto B646 end else begin D.Step(615); goto B615 end;
  B615:
    D.ResultWord(88);
    PC := 620;
    D.Invoke(D.Target(3),1);
    Exit;
  B620:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(637); goto B637 end else begin D.Step(632); goto B632 end;
  B632:
    D.ResultWord(90);
    PC := 637;
    D.Invoke(D.Target(3),1);
    Exit;
  B637:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 1;
    begin D.Step(646); goto B646 end;
  B646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(737); goto B737 end else begin D.Step(651); goto B651 end;
  B651:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(737); goto B737 end else begin D.Step(662); goto B662 end;
  B662:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(706); goto B706 end else begin D.Step(674); goto B674 end;
  B674:
    D.ResultWord(88);
    PC := 679;
    D.Invoke(D.Target(3),1);
    Exit;
  B679:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(696); goto B696 end else begin D.Step(691); goto B691 end;
  B691:
    D.ResultWord(90);
    PC := 696;
    D.Invoke(D.Target(3),1);
    Exit;
  B696:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 1;
    D.ReturnFrame();
    Exit;
  B706:
    D.ResultWord(89);
    PC := 711;
    D.Invoke(D.Target(3),1);
    Exit;
  B711:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(728); goto B728 end else begin D.Step(723); goto B723 end;
  B723:
    D.ResultWord(91);
    PC := 728;
    D.Invoke(D.Target(3),1);
    Exit;
  B728:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 2;
    begin D.Step(737); goto B737 end;
  B737:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B738, B741, B743, B744;
  var v1: LongInt;
  begin
    case PC of
      738: goto B738;
      741: goto B741;
      743: goto B743;
      744: goto B744;
    else D.Trap('invalid continuation') end;
  B738:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(1);
    PC := 741;
    D.Enter(1,D.Frame^);
    Exit;
  B741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 743;
    D.Enter(2,D.Frame^);
    Exit;
  B743:
    PC := 744;
    D.Enter(10,D.Frame^);
    Exit;
  B744:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B745, B768, B783, B786, B791, B795, B796, B801, B805, B806, B811, B815, B820, B827, B828, B829, B832, B833, B848, B851, B856, B860, B861, B866, B870, B871, B876, B880, B885, B892, B893, B894, B897;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      745: goto B745;
      768: goto B768;
      783: goto B783;
      786: goto B786;
      791: goto B791;
      795: goto B795;
      796: goto B796;
      801: goto B801;
      805: goto B805;
      806: goto B806;
      811: goto B811;
      815: goto B815;
      820: goto B820;
      827: goto B827;
      828: goto B828;
      829: goto B829;
      832: goto B832;
      833: goto B833;
      848: goto B848;
      851: goto B851;
      856: goto B856;
      860: goto B860;
      861: goto B861;
      866: goto B866;
      870: goto B870;
      871: goto B871;
      876: goto B876;
      880: goto B880;
      885: goto B885;
      892: goto B892;
      893: goto B893;
      894: goto B894;
      897: goto B897;
    else D.Trap('invalid continuation') end;
  B745:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+29;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Pool()+33;
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>99) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := Ord(v7 = 1);
    if v8=0 then begin D.Step(833); goto B833 end else begin D.Step(768); goto B768 end;
  B768:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(828); goto B828 end else begin D.Step(783); goto B783 end;
  B783:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B786:
    D.ResultWord(176);
    PC := 791;
    D.Invoke(D.Target(3),1);
    Exit;
  B791:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 795;
    D.Invoke(D.Target(3),1);
    Exit;
  B795:
    D.ReturnFrame();
    Exit;
  B796:
    D.ResultWord(184);
    PC := 801;
    D.Invoke(D.Target(3),1);
    Exit;
  B801:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 805;
    D.Invoke(D.Target(3),2);
    Exit;
  B805:
    D.ReturnFrame();
    Exit;
  B806:
    D.ResultWord(184);
    PC := 811;
    D.Invoke(D.Target(3),1);
    Exit;
  B811:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 815;
    D.Invoke(D.Target(3),2);
    Exit;
  B815:
    D.ResultWord(186);
    PC := 820;
    D.Invoke(D.Target(3),1);
    Exit;
  B820:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    D.ResultWord(v2);
    PC := 827;
    D.Invoke(D.Target(3),2);
    Exit;
  B827:
    D.ReturnFrame();
    Exit;
  B828:
    v1 := D.Argument();
    begin D.Step(829); goto B829 end;
  B829:
    D.Trap('TRAP 69');
    Exit;
  B832:
    D.ReturnFrame();
    Exit;
  B833:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(893); goto B893 end else begin D.Step(848); goto B848 end;
  B848:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B851:
    D.ResultWord(177);
    PC := 856;
    D.Invoke(D.Target(3),1);
    Exit;
  B856:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 860;
    D.Invoke(D.Target(3),1);
    Exit;
  B860:
    D.ReturnFrame();
    Exit;
  B861:
    D.ResultWord(185);
    PC := 866;
    D.Invoke(D.Target(3),1);
    Exit;
  B866:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 870;
    D.Invoke(D.Target(3),2);
    Exit;
  B870:
    D.ReturnFrame();
    Exit;
  B871:
    D.ResultWord(185);
    PC := 876;
    D.Invoke(D.Target(3),1);
    Exit;
  B876:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 880;
    D.Invoke(D.Target(3),2);
    Exit;
  B880:
    D.ResultWord(187);
    PC := 885;
    D.Invoke(D.Target(3),1);
    Exit;
  B885:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    D.ResultWord(v2);
    PC := 892;
    D.Invoke(D.Target(3),2);
    Exit;
  B892:
    D.ReturnFrame();
    Exit;
  B893:
    v1 := D.Argument();
    begin D.Step(894); goto B894 end;
  B894:
    D.Trap('TRAP 69');
    Exit;
  B897:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B898, B925, B926, B928, B931, B943, B955, B960, B972, B982, B984, B989, B994, B999, B1013, B1025, B1034, B1039, B1044, B1046, B1051, B1056, B1061, B1064, B1069, B1081, B1086, B1090, B1092, B1097, B1101, B1103, B1108, B1113, B1125, B1130, B1134, B1135, B1140, B1144;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      898: goto B898;
      925: goto B925;
      926: goto B926;
      928: goto B928;
      931: goto B931;
      943: goto B943;
      955: goto B955;
      960: goto B960;
      972: goto B972;
      982: goto B982;
      984: goto B984;
      989: goto B989;
      994: goto B994;
      999: goto B999;
      1013: goto B1013;
      1025: goto B1025;
      1034: goto B1034;
      1039: goto B1039;
      1044: goto B1044;
      1046: goto B1046;
      1051: goto B1051;
      1056: goto B1056;
      1061: goto B1061;
      1064: goto B1064;
      1069: goto B1069;
      1081: goto B1081;
      1086: goto B1086;
      1090: goto B1090;
      1092: goto B1092;
      1097: goto B1097;
      1101: goto B1101;
      1103: goto B1103;
      1108: goto B1108;
      1113: goto B1113;
      1125: goto B1125;
      1130: goto B1130;
      1134: goto B1134;
      1135: goto B1135;
      1140: goto B1140;
      1144: goto B1144;
    else D.Trap('invalid continuation') end;
  B898:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>99) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Global(4)];
    v9 := LongInt(Int64(v8) - (1));
    if (v9<0) or (v9>99) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+(v9))] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := Ord(v11 >= v12);
    if v13=0 then begin D.Step(926); goto B926 end else begin D.Step(925); goto B925 end;
  B925:
    D.ReturnFrame();
    Exit;
  B926:
    D.ResultWord(1);
    PC := 928;
    D.Enter(1,D.Frame^);
    Exit;
  B928:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1064); goto B1064 end else begin D.Step(931); goto B931 end;
  B931:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 <> 1);
    if v5=0 then begin D.Step(1034); goto B1034 end else begin D.Step(943); goto B943 end;
  B943:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(982); goto B982 end end else begin D.Step(955); goto B955 end;
  B955:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(994); goto B994 end else begin D.Step(960); goto B960 end;
  B960:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(994); goto B994 end else begin D.Step(972); goto B972 end;
  B972:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    D.ResultWord(v5);
    begin D.Step(982); goto B982 end;
  B982:
    v1 := D.Argument();
    if v1=0 then begin D.Step(994); goto B994 end else begin D.Step(984); goto B984 end;
  B984:
    D.ResultWord(135);
    PC := 989;
    D.Invoke(D.Target(3),1);
    Exit;
  B989:
    D.ResultWord(211);
    PC := 994;
    D.Invoke(D.Target(3),1);
    Exit;
  B994:
    D.ResultWord(145);
    PC := 999;
    D.Invoke(D.Target(3),1);
    Exit;
  B999:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 1;
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v4 > 1);
    if v5=0 then begin D.Step(1034); goto B1034 end else begin D.Step(1013); goto B1013 end;
  B1013:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(1034); goto B1034 end else begin D.Step(1025); goto B1025 end;
  B1025:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 2;
    begin D.Step(1034); goto B1034 end;
  B1034:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1046); goto B1046 end else begin D.Step(1039); goto B1039 end;
  B1039:
    D.ResultWord(152);
    PC := 1044;
    D.Invoke(D.Target(3),1);
    Exit;
  B1044:
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(1046); goto B1046 end;
  B1046:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(1144); goto B1144 end else begin D.Step(1051); goto B1051 end;
  B1051:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(1144); goto B1144 end else begin D.Step(1056); goto B1056 end;
  B1056:
    D.ResultWord(153);
    PC := 1061;
    D.Invoke(D.Target(3),1);
    Exit;
  B1061:
    D.Words[D.Check(D.Frame^+6)] := 4;
    D.ReturnFrame();
    Exit;
  B1064:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1103); goto B1103 end else begin D.Step(1069); goto B1069 end;
  B1069:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(1092); goto B1092 end else begin D.Step(1081); goto B1081 end;
  B1081:
    D.ResultWord(180);
    PC := 1086;
    D.Invoke(D.Target(3),1);
    Exit;
  B1086:
    D.ResultWord(0);
    PC := 1090;
    D.Invoke(D.Target(3),1);
    Exit;
  B1090:
    begin D.Step(1101); goto B1101 end;
  B1092:
    D.ResultWord(181);
    PC := 1097;
    D.Invoke(D.Target(3),1);
    Exit;
  B1097:
    D.ResultWord(0);
    PC := 1101;
    D.Invoke(D.Target(3),1);
    Exit;
  B1101:
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(1103); goto B1103 end;
  B1103:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(1144); goto B1144 end else begin D.Step(1108); goto B1108 end;
  B1108:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(1144); goto B1144 end else begin D.Step(1113); goto B1113 end;
  B1113:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(1135); goto B1135 end else begin D.Step(1125); goto B1125 end;
  B1125:
    D.ResultWord(186);
    PC := 1130;
    D.Invoke(D.Target(3),1);
    Exit;
  B1130:
    D.ResultWord(0);
    PC := 1134;
    D.Invoke(D.Target(3),2);
    Exit;
  B1134:
    D.ReturnFrame();
    Exit;
  B1135:
    D.ResultWord(187);
    PC := 1140;
    D.Invoke(D.Target(3),1);
    Exit;
  B1140:
    D.ResultWord(0);
    PC := 1144;
    D.Invoke(D.Target(3),2);
    Exit;
  B1144:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1145, B1155, B1158, B1160, B1168, B1171, B1175, B1184, B1193, B1201, B1210, B1222, B1228, B1232, B1233, B1239, B1243, B1250, B1251, B1257, B1262, B1264, B1273, B1277, B1278, B1287, B1291;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1145: goto B1145;
      1155: goto B1155;
      1158: goto B1158;
      1160: goto B1160;
      1168: goto B1168;
      1171: goto B1171;
      1175: goto B1175;
      1184: goto B1184;
      1193: goto B1193;
      1201: goto B1201;
      1210: goto B1210;
      1222: goto B1222;
      1228: goto B1228;
      1232: goto B1232;
      1233: goto B1233;
      1239: goto B1239;
      1243: goto B1243;
      1250: goto B1250;
      1251: goto B1251;
      1257: goto B1257;
      1262: goto B1262;
      1264: goto B1264;
      1273: goto B1273;
      1277: goto B1277;
      1278: goto B1278;
      1287: goto B1287;
      1291: goto B1291;
    else D.Trap('invalid continuation') end;
  B1145:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(76) shr (v1 and 31)));
    if v2=0 then begin D.ResultWord(0); begin D.Step(1158); goto B1158 end end else begin D.Step(1155); goto B1155 end;
  B1155:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2);
    D.ResultWord(v2);
    begin D.Step(1158); goto B1158 end;
  B1158:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1171); goto B1171 end end else begin D.Step(1160); goto B1160 end;
  B1160:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(435) shr (v1 and 31)));
    if v2=0 then begin D.ResultWord(0); begin D.Step(1171); goto B1171 end end else begin D.Step(1168); goto B1168 end;
  B1168:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 3);
    D.ResultWord(v2);
    begin D.Step(1171); goto B1171 end;
  B1171:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(1184); goto B1184 end else begin D.Step(1175); goto B1175 end;
  B1175:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 1184;
    D.Invoke(D.Target(3),1);
    Exit;
  B1184:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1210); goto B1210 end else begin D.Step(1193); goto B1193 end;
  B1193:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v4);
    PC := 1201;
    D.Invoke(D.Target(3),1);
    Exit;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1193); goto B1193 end else begin D.Step(1210); goto B1210 end;
  B1210:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (65535);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := Ord(v3 = 8);
    if v4=0 then begin D.Step(1233); goto B1233 end else begin D.Step(1222); goto B1222 end;
  B1222:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(6) + (v1));
    D.ResultWord(v2);
    PC := 1228;
    D.Invoke(D.Target(3),1);
    Exit;
  B1228:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1232;
    D.Invoke(D.Target(3),2);
    Exit;
  B1232:
    D.ReturnFrame();
    Exit;
  B1233:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 <> 6);
    if v2=0 then begin D.Step(1251); goto B1251 end else begin D.Step(1239); goto B1239 end;
  B1239:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1251); goto B1251 end else begin D.Step(1243); goto B1243 end;
  B1243:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 1250;
    D.Invoke(D.Target(3),1);
    Exit;
  B1250:
    D.ReturnFrame();
    Exit;
  B1251:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 128);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1262); goto B1262 end end else begin D.Step(1257); goto B1257 end;
  B1257:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(1262); goto B1262 end;
  B1262:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1278); goto B1278 end else begin D.Step(1264); goto B1264 end;
  B1264:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Check(Int64(v3)+64);
    D.ResultWord(v4);
    PC := 1273;
    D.Invoke(D.Target(3),1);
    Exit;
  B1273:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1277;
    D.Invoke(D.Target(3),1);
    Exit;
  B1277:
    D.ReturnFrame();
    Exit;
  B1278:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Check(Int64(v3)+128);
    D.ResultWord(v4);
    PC := 1287;
    D.Invoke(D.Target(3),1);
    Exit;
  B1287:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1291;
    D.Invoke(D.Target(3),2);
    Exit;
  B1291:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1292, B1308, B1314, B1318, B1319, B1326, B1335, B1339, B1340, B1346, B1350, B1357, B1358, B1364, B1369, B1371, B1380, B1384, B1385, B1394, B1398;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1292: goto B1292;
      1308: goto B1308;
      1314: goto B1314;
      1318: goto B1318;
      1319: goto B1319;
      1326: goto B1326;
      1335: goto B1335;
      1339: goto B1339;
      1340: goto B1340;
      1346: goto B1346;
      1350: goto B1350;
      1357: goto B1357;
      1358: goto B1358;
      1364: goto B1364;
      1369: goto B1369;
      1371: goto B1371;
      1380: goto B1380;
      1384: goto B1384;
      1385: goto B1385;
      1394: goto B1394;
      1398: goto B1398;
    else D.Trap('invalid continuation') end;
  B1292:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 and (65535);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6 = 8);
    if v7=0 then begin D.Step(1319); goto B1319 end else begin D.Step(1308); goto B1308 end;
  B1308:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(6) + (v1));
    D.ResultWord(v2);
    PC := 1314;
    D.Invoke(D.Target(3),1);
    Exit;
  B1314:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1318;
    D.Invoke(D.Target(3),2);
    Exit;
  B1318:
    D.ReturnFrame();
    Exit;
  B1319:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 6);
    if v4=0 then begin D.Step(1340); goto B1340 end else begin D.Step(1326); goto B1326 end;
  B1326:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Check(Int64(v4)+128);
    D.ResultWord(v5);
    PC := 1335;
    D.Invoke(D.Target(3),1);
    Exit;
  B1335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1339;
    D.Invoke(D.Target(3),2);
    Exit;
  B1339:
    D.ReturnFrame();
    Exit;
  B1340:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 6);
    if v3=0 then begin D.Step(1358); goto B1358 end else begin D.Step(1346); goto B1346 end;
  B1346:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1358); goto B1358 end else begin D.Step(1350); goto B1350 end;
  B1350:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v4);
    PC := 1357;
    D.Invoke(D.Target(3),1);
    Exit;
  B1357:
    D.ReturnFrame();
    Exit;
  B1358:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 128);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1369); goto B1369 end end else begin D.Step(1364); goto B1364 end;
  B1364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(1369); goto B1369 end;
  B1369:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1385); goto B1385 end else begin D.Step(1371); goto B1371 end;
  B1371:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Check(Int64(v4)+64);
    D.ResultWord(v5);
    PC := 1380;
    D.Invoke(D.Target(3),1);
    Exit;
  B1380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1384;
    D.Invoke(D.Target(3),1);
    Exit;
  B1384:
    D.ReturnFrame();
    Exit;
  B1385:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Check(Int64(v4)+128);
    D.ResultWord(v5);
    PC := 1394;
    D.Invoke(D.Target(3),1);
    Exit;
  B1394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1398;
    D.Invoke(D.Target(3),2);
    Exit;
  B1398:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1399, B1429, B1439, B1442, B1445, B1451, B1454, B1456, B1463, B1466, B1490, B1494, B1496, B1501, B1506, B1509, B1527, B1533, B1536, B1545, B1551, B1560, B1565, B1568, B1572, B1574, B1578, B1581, B1590, B1593, B1610, B1614, B1616, B1622, B1629, B1636, B1643, B1646, B1655, B1661, B1670, B1671, B1677, B1682, B1685, B1694, B1703, B1706, B1711, B1715, B1720, B1721, B1726, B1730, B1735, B1736, B1741, B1745, B1750, B1753, B1762, B1767, B1773, B1781, B1782, B1783, B1786, B1787, B1793, B1797, B1800, B1803, B1812, B1821, B1824, B1829, B1834, B1835, B1840, B1847, B1850, B1859, B1864, B1869, B1870, B1871, B1874, B1875, B1881, B1887, B1893, B1899, B1902, B1911, B1920, B1923;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1399: goto B1399;
      1429: goto B1429;
      1439: goto B1439;
      1442: goto B1442;
      1445: goto B1445;
      1451: goto B1451;
      1454: goto B1454;
      1456: goto B1456;
      1463: goto B1463;
      1466: goto B1466;
      1490: goto B1490;
      1494: goto B1494;
      1496: goto B1496;
      1501: goto B1501;
      1506: goto B1506;
      1509: goto B1509;
      1527: goto B1527;
      1533: goto B1533;
      1536: goto B1536;
      1545: goto B1545;
      1551: goto B1551;
      1560: goto B1560;
      1565: goto B1565;
      1568: goto B1568;
      1572: goto B1572;
      1574: goto B1574;
      1578: goto B1578;
      1581: goto B1581;
      1590: goto B1590;
      1593: goto B1593;
      1610: goto B1610;
      1614: goto B1614;
      1616: goto B1616;
      1622: goto B1622;
      1629: goto B1629;
      1636: goto B1636;
      1643: goto B1643;
      1646: goto B1646;
      1655: goto B1655;
      1661: goto B1661;
      1670: goto B1670;
      1671: goto B1671;
      1677: goto B1677;
      1682: goto B1682;
      1685: goto B1685;
      1694: goto B1694;
      1703: goto B1703;
      1706: goto B1706;
      1711: goto B1711;
      1715: goto B1715;
      1720: goto B1720;
      1721: goto B1721;
      1726: goto B1726;
      1730: goto B1730;
      1735: goto B1735;
      1736: goto B1736;
      1741: goto B1741;
      1745: goto B1745;
      1750: goto B1750;
      1753: goto B1753;
      1762: goto B1762;
      1767: goto B1767;
      1773: goto B1773;
      1781: goto B1781;
      1782: goto B1782;
      1783: goto B1783;
      1786: goto B1786;
      1787: goto B1787;
      1793: goto B1793;
      1797: goto B1797;
      1800: goto B1800;
      1803: goto B1803;
      1812: goto B1812;
      1821: goto B1821;
      1824: goto B1824;
      1829: goto B1829;
      1834: goto B1834;
      1835: goto B1835;
      1840: goto B1840;
      1847: goto B1847;
      1850: goto B1850;
      1859: goto B1859;
      1864: goto B1864;
      1869: goto B1869;
      1870: goto B1870;
      1871: goto B1871;
      1874: goto B1874;
      1875: goto B1875;
      1881: goto B1881;
      1887: goto B1887;
      1893: goto B1893;
      1899: goto B1899;
      1902: goto B1902;
      1911: goto B1911;
      1920: goto B1920;
      1923: goto B1923;
    else D.Trap('invalid continuation') end;
  B1399:
    D.SaveValues();
    D.Reserve(9);
    v1 := D.Pool()+37;
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Pool()+41;
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Pool()+43;
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Pool()+45;
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Pool()+48;
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.ResultWord(0); begin D.Step(1439); goto B1439 end end else begin D.Step(1429); goto B1429 end;
  B1429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(65536) - (v3));
    v5 := Ord(v1 <= v4);
    D.ResultWord(v5);
    begin D.Step(1439); goto B1439 end;
  B1439:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1445); goto B1445 end else begin D.Step(1442); goto B1442 end;
  B1442:
    D.Trap('TRAP 72');
    Exit;
  B1445:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(76) shr (v1 and 31)));
    if v2=0 then begin D.ResultWord(0); begin D.Step(1454); goto B1454 end end else begin D.Step(1451); goto B1451 end;
  B1451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2);
    D.ResultWord(v2);
    begin D.Step(1454); goto B1454 end;
  B1454:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1466); goto B1466 end end else begin D.Step(1456); goto B1456 end;
  B1456:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(435) shr (v1 and 31)));
    if v2=0 then begin D.ResultWord(0); begin D.Step(1466); goto B1466 end end else begin D.Step(1463); goto B1463 end;
  B1463:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 3);
    D.ResultWord(v2);
    begin D.Step(1466); goto B1466 end;
  B1466:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Pool()+2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>6) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Pool()+9;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v8<0) or (v8>6) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := Ord(v11=0);
    if v12<>0 then begin D.ResultWord(1); begin D.Step(1494); goto B1494 end end else begin D.Step(1490); goto B1490 end;
  B1490:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(1494); goto B1494 end;
  B1494:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1671); goto B1671 end else begin D.Step(1496); goto B1496 end;
  B1496:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1509); goto B1509 end end else begin D.Step(1501); goto B1501 end;
  B1501:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1509); goto B1509 end end else begin D.Step(1506); goto B1506 end;
  B1506:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 8);
    D.ResultWord(v2);
    begin D.Step(1509); goto B1509 end;
  B1509:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 > 1);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6=0);
    v8 := LongInt(Int64(v7) + (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := Ord(v11 > 2);
    if v12=0 then begin D.Step(1578); goto B1578 end else begin D.Step(1527); goto B1527 end;
  B1527:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(1578); goto B1578 end else begin D.Step(1533); goto B1533 end;
  B1533:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1545); goto B1545 end else begin D.Step(1536); goto B1536 end;
  B1536:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 1545;
    D.Invoke(D.Target(3),1);
    Exit;
  B1545:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 1551;
    D.Invoke(D.Target(3),1);
    Exit;
  B1551:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1560;
    D.Enter(31,D.Frame^);
    Exit;
  B1560:
    D.ResultWord(117);
    PC := 1565;
    D.Invoke(D.Target(3),1);
    Exit;
  B1565:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1574); goto B1574 end else begin D.Step(1568); goto B1568 end;
  B1568:
    D.ResultWord(5);
    PC := 1572;
    D.Invoke(D.Target(3),1);
    Exit;
  B1572:
    begin D.Step(1578); goto B1578 end;
  B1574:
    D.ResultWord(4);
    PC := 1578;
    D.Invoke(D.Target(3),1);
    Exit;
  B1578:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1590); goto B1590 end else begin D.Step(1581); goto B1581 end;
  B1581:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 1590;
    D.Invoke(D.Target(3),1);
    Exit;
  B1590:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(1616); goto B1616 end else begin D.Step(1593); goto B1593 end;
  B1593:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 1);
    v4 := LongInt(Int64(160) + (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6 = 1);
    v8 := LongInt(Int64(v7) + (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.ResultWord(v9);
    PC := 1610;
    D.Invoke(D.Target(3),1);
    Exit;
  B1610:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1614;
    D.Invoke(D.Target(3),2);
    Exit;
  B1614:
    begin D.Step(1629); goto B1629 end;
  B1616:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 1622;
    D.Invoke(D.Target(3),1);
    Exit;
  B1622:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1629;
    D.Enter(31,D.Frame^);
    Exit;
  B1629:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 2);
    if v3=0 then begin PC := 2450; Exit end else begin D.Step(1636); goto B1636 end;
  B1636:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 6);
    if v3=0 then begin PC := 2450; Exit end else begin D.Step(1643); goto B1643 end;
  B1643:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1655); goto B1655 end else begin D.Step(1646); goto B1646 end;
  B1646:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 1655;
    D.Invoke(D.Target(3),1);
    Exit;
  B1655:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 1661;
    D.Invoke(D.Target(3),1);
    Exit;
  B1661:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1670;
    D.Enter(31,D.Frame^);
    Exit;
  B1670:
    D.ReturnFrame();
    Exit;
  B1671:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1787); goto B1787 end else begin D.Step(1677); goto B1677 end;
  B1677:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1787); goto B1787 end else begin D.Step(1682); goto B1682 end;
  B1682:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1694); goto B1694 end else begin D.Step(1685); goto B1685 end;
  B1685:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 1694;
    D.Invoke(D.Target(3),1);
    Exit;
  B1694:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=3));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1782); goto B1782 end else begin D.Step(1703); goto B1703 end;
  B1703:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1706:
    D.ResultWord(198);
    PC := 1711;
    D.Invoke(D.Target(3),1);
    Exit;
  B1711:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 1715;
    D.Enter(31,D.Frame^);
    Exit;
  B1715:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1720;
    D.Invoke(D.Target(3),1);
    Exit;
  B1720:
    D.ReturnFrame();
    Exit;
  B1721:
    D.ResultWord(199);
    PC := 1726;
    D.Invoke(D.Target(3),1);
    Exit;
  B1726:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 1730;
    D.Enter(31,D.Frame^);
    Exit;
  B1730:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1735;
    D.Invoke(D.Target(3),2);
    Exit;
  B1735:
    D.ReturnFrame();
    Exit;
  B1736:
    D.ResultWord(199);
    PC := 1741;
    D.Invoke(D.Target(3),1);
    Exit;
  B1741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 1745;
    D.Enter(31,D.Frame^);
    Exit;
  B1745:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1750;
    D.Invoke(D.Target(3),2);
    Exit;
  B1750:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1762); goto B1762 end else begin D.Step(1753); goto B1753 end;
  B1753:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 1762;
    D.Invoke(D.Target(3),1);
    Exit;
  B1762:
    D.ResultWord(199);
    PC := 1767;
    D.Invoke(D.Target(3),1);
    Exit;
  B1767:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 1773;
    D.Enter(31,D.Frame^);
    Exit;
  B1773:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(RorDWord(Cardinal(v2),16 and 31));
    D.ResultWord(v3);
    PC := 1781;
    D.Invoke(D.Target(3),2);
    Exit;
  B1781:
    D.ReturnFrame();
    Exit;
  B1782:
    v1 := D.Argument();
    begin D.Step(1783); goto B1783 end;
  B1783:
    D.Trap('TRAP 69');
    Exit;
  B1786:
    D.ReturnFrame();
    Exit;
  B1787:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(1875); goto B1875 end else begin D.Step(1793); goto B1793 end;
  B1793:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1800); goto B1800 end else begin D.Step(1797); goto B1797 end;
  B1797:
    D.Trap('TRAP 72');
    Exit;
  B1800:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1812); goto B1812 end else begin D.Step(1803); goto B1803 end;
  B1803:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 1812;
    D.Invoke(D.Target(3),1);
    Exit;
  B1812:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=2));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1870); goto B1870 end else begin D.Step(1821); goto B1821 end;
  B1821:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1824:
    D.ResultWord(255);
    PC := 1829;
    D.Invoke(D.Target(3),1);
    Exit;
  B1829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(48);
    D.ResultWord(v1);
    PC := 1834;
    D.Enter(31,D.Frame^);
    Exit;
  B1834:
    D.ReturnFrame();
    Exit;
  B1835:
    D.ResultWord(255);
    PC := 1840;
    D.Invoke(D.Target(3),1);
    Exit;
  B1840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(48);
    D.ResultWord(v2);
    PC := 1847;
    D.Enter(31,D.Frame^);
    Exit;
  B1847:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1859); goto B1859 end else begin D.Step(1850); goto B1850 end;
  B1850:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 1859;
    D.Invoke(D.Target(3),1);
    Exit;
  B1859:
    D.ResultWord(255);
    PC := 1864;
    D.Invoke(D.Target(3),1);
    Exit;
  B1864:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(48);
    D.ResultWord(v1);
    PC := 1869;
    D.Enter(31,D.Frame^);
    Exit;
  B1869:
    D.ReturnFrame();
    Exit;
  B1870:
    v1 := D.Argument();
    begin D.Step(1871); goto B1871 end;
  B1871:
    D.Trap('TRAP 69');
    Exit;
  B1874:
    D.ReturnFrame();
    Exit;
  B1875:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin PC := 1948; Exit end else begin D.Step(1881); goto B1881 end;
  B1881:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin PC := 1948; Exit end else begin D.Step(1887); goto B1887 end;
  B1887:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 < 4);
    if v3=0 then begin PC := 1948; Exit end else begin D.Step(1893); goto B1893 end;
  B1893:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin PC := 1948; Exit end else begin D.Step(1899); goto B1899 end;
  B1899:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1911); goto B1911 end else begin D.Step(1902); goto B1902 end;
  B1902:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 1911;
    D.Invoke(D.Target(3),1);
    Exit;
  B1911:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=1));
    D.ResultWord(v3);
    if v4=0 then begin PC := 1943; Exit end else begin D.Step(1920); goto B1920 end;
  B1920:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1923:
    D.ResultWord(254);
    PC := 1928;
    D.Invoke(D.Target(3),1);
    Exit;
  end;
  procedure Routine30_1;
  label B1928, B1932, B1933, B1938, B1942, B1943, B1947, B1948, B1954, B1960, B1966, B1972, B1975, B1984, B1993, B1997, B2002, B2006, B2007, B2012, B2016, B2017, B2021, B2022, B2029, B2039, B2043, B2049, B2057, B2058, B2064, B2072, B2073, B2079, B2089, B2090, B2093, B2102, B2107, B2111, B2116, B2117, B2123, B2132, B2133, B2139, B2148, B2149, B2155, B2167, B2168, B2171, B2180, B2185, B2189, B2194, B2195, B2201, B2204, B2213, B2218, B2224, B2232, B2237, B2240, B2244, B2253, B2255, B2259, B2264, B2268, B2273, B2274, B2280, B2290, B2296, B2306, B2312, B2325, B2328, B2337, B2342, B2346, B2351, B2357, B2368, B2369, B2375, B2386, B2387, B2393, B2409, B2410, B2413, B2422, B2427;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1928: goto B1928;
      1932: goto B1932;
      1933: goto B1933;
      1938: goto B1938;
      1942: goto B1942;
      1943: goto B1943;
      1947: goto B1947;
      1948: goto B1948;
      1954: goto B1954;
      1960: goto B1960;
      1966: goto B1966;
      1972: goto B1972;
      1975: goto B1975;
      1984: goto B1984;
      1993: goto B1993;
      1997: goto B1997;
      2002: goto B2002;
      2006: goto B2006;
      2007: goto B2007;
      2012: goto B2012;
      2016: goto B2016;
      2017: goto B2017;
      2021: goto B2021;
      2022: goto B2022;
      2029: goto B2029;
      2039: goto B2039;
      2043: goto B2043;
      2049: goto B2049;
      2057: goto B2057;
      2058: goto B2058;
      2064: goto B2064;
      2072: goto B2072;
      2073: goto B2073;
      2079: goto B2079;
      2089: goto B2089;
      2090: goto B2090;
      2093: goto B2093;
      2102: goto B2102;
      2107: goto B2107;
      2111: goto B2111;
      2116: goto B2116;
      2117: goto B2117;
      2123: goto B2123;
      2132: goto B2132;
      2133: goto B2133;
      2139: goto B2139;
      2148: goto B2148;
      2149: goto B2149;
      2155: goto B2155;
      2167: goto B2167;
      2168: goto B2168;
      2171: goto B2171;
      2180: goto B2180;
      2185: goto B2185;
      2189: goto B2189;
      2194: goto B2194;
      2195: goto B2195;
      2201: goto B2201;
      2204: goto B2204;
      2213: goto B2213;
      2218: goto B2218;
      2224: goto B2224;
      2232: goto B2232;
      2237: goto B2237;
      2240: goto B2240;
      2244: goto B2244;
      2253: goto B2253;
      2255: goto B2255;
      2259: goto B2259;
      2264: goto B2264;
      2268: goto B2268;
      2273: goto B2273;
      2274: goto B2274;
      2280: goto B2280;
      2290: goto B2290;
      2296: goto B2296;
      2306: goto B2306;
      2312: goto B2312;
      2325: goto B2325;
      2328: goto B2328;
      2337: goto B2337;
      2342: goto B2342;
      2346: goto B2346;
      2351: goto B2351;
      2357: goto B2357;
      2368: goto B2368;
      2369: goto B2369;
      2375: goto B2375;
      2386: goto B2386;
      2387: goto B2387;
      2393: goto B2393;
      2409: goto B2409;
      2410: goto B2410;
      2413: goto B2413;
      2422: goto B2422;
      2427: goto B2427;
    else D.Trap('invalid continuation') end;
  B1928:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 1932;
    D.Enter(31,D.Frame^);
    Exit;
  B1932:
    D.ReturnFrame();
    Exit;
  B1933:
    D.ResultWord(255);
    PC := 1938;
    D.Invoke(D.Target(3),1);
    Exit;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 1942;
    D.Enter(31,D.Frame^);
    Exit;
  B1942:
    D.ReturnFrame();
    Exit;
  B1943:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1947:
    D.ReturnFrame();
    Exit;
  B1948:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2022); goto B2022 end else begin D.Step(1954); goto B1954 end;
  B1954:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2022); goto B2022 end else begin D.Step(1960); goto B1960 end;
  B1960:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 < 4);
    if v3=0 then begin D.Step(2022); goto B2022 end else begin D.Step(1966); goto B1966 end;
  B1966:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2022); goto B2022 end else begin D.Step(1972); goto B1972 end;
  B1972:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1984); goto B1984 end else begin D.Step(1975); goto B1975 end;
  B1975:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 1984;
    D.Invoke(D.Target(3),1);
    Exit;
  B1984:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=1));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2017); goto B2017 end else begin D.Step(1993); goto B1993 end;
  B1993:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1997:
    D.ResultWord(254);
    PC := 2002;
    D.Invoke(D.Target(3),1);
    Exit;
  B2002:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 2006;
    D.Enter(31,D.Frame^);
    Exit;
  B2006:
    D.ReturnFrame();
    Exit;
  B2007:
    D.ResultWord(255);
    PC := 2012;
    D.Invoke(D.Target(3),1);
    Exit;
  B2012:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 2016;
    D.Enter(31,D.Frame^);
    Exit;
  B2016:
    D.ReturnFrame();
    Exit;
  B2017:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2021:
    D.ReturnFrame();
    Exit;
  B2022:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin PC := 2447; Exit end else begin D.Step(2029); goto B2029 end;
  B2029:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=3));
    D.ResultWord(v3);
    if v4=0 then begin PC := 2442; Exit end else begin D.Step(2039); goto B2039 end;
  B2039:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2043:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2058); goto B2058 end else begin D.Step(2049); goto B2049 end;
  B2049:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (255);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2058); goto B2058 end else begin D.Step(2057); goto B2057 end;
  B2057:
    D.ReturnFrame();
    Exit;
  B2058:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2073); goto B2073 end else begin D.Step(2064); goto B2064 end;
  B2064:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (255);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2073); goto B2073 end else begin D.Step(2072); goto B2072 end;
  B2072:
    D.ReturnFrame();
    Exit;
  B2073:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(2090); goto B2090 end else begin D.Step(2079); goto B2079 end;
  B2079:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (255);
    v4 := Ord(v3 = 255);
    if v4=0 then begin D.Step(2090); goto B2090 end else begin D.Step(2089); goto B2089 end;
  B2089:
    D.ReturnFrame();
    Exit;
  B2090:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2102); goto B2102 end else begin D.Step(2093); goto B2093 end;
  B2093:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 2102;
    D.Invoke(D.Target(3),1);
    Exit;
  B2102:
    D.ResultWord(128);
    PC := 2107;
    D.Invoke(D.Target(3),1);
    Exit;
  B2107:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2111;
    D.Enter(31,D.Frame^);
    Exit;
  B2111:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2116;
    D.Invoke(D.Target(3),1);
    Exit;
  B2116:
    D.ReturnFrame();
    Exit;
  B2117:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2133); goto B2133 end else begin D.Step(2123); goto B2123 end;
  B2123:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (65535);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2133); goto B2133 end else begin D.Step(2132); goto B2132 end;
  B2132:
    D.ReturnFrame();
    Exit;
  B2133:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2149); goto B2149 end else begin D.Step(2139); goto B2139 end;
  B2139:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (65535);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2149); goto B2149 end else begin D.Step(2148); goto B2148 end;
  B2148:
    D.ReturnFrame();
    Exit;
  B2149:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(2168); goto B2168 end else begin D.Step(2155); goto B2155 end;
  B2155:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (65535);
    v4 := Ord(v3 = 65535);
    if v4=0 then begin D.Step(2168); goto B2168 end else begin D.Step(2167); goto B2167 end;
  B2167:
    D.ReturnFrame();
    Exit;
  B2168:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2180); goto B2180 end else begin D.Step(2171); goto B2171 end;
  B2171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 2180;
    D.Invoke(D.Target(3),1);
    Exit;
  B2180:
    D.ResultWord(129);
    PC := 2185;
    D.Invoke(D.Target(3),1);
    Exit;
  B2185:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2189;
    D.Enter(31,D.Frame^);
    Exit;
  B2189:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2194;
    D.Invoke(D.Target(3),2);
    Exit;
  B2194:
    D.ReturnFrame();
    Exit;
  B2195:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(2274); goto B2274 end else begin D.Step(2201); goto B2201 end;
  B2201:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2213); goto B2213 end else begin D.Step(2204); goto B2204 end;
  B2204:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 2213;
    D.Invoke(D.Target(3),1);
    Exit;
  B2213:
    D.ResultWord(129);
    PC := 2218;
    D.Invoke(D.Target(3),1);
    Exit;
  B2218:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2224;
    D.Enter(31,D.Frame^);
    Exit;
  B2224:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(RorDWord(Cardinal(v2),16 and 31));
    D.ResultWord(v3);
    PC := 2232;
    D.Invoke(D.Target(3),2);
    Exit;
  B2232:
    D.ResultWord(117);
    PC := 2237;
    D.Invoke(D.Target(3),1);
    Exit;
  B2237:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2255); goto B2255 end else begin D.Step(2240); goto B2240 end;
  B2240:
    D.ResultWord(7);
    PC := 2244;
    D.Invoke(D.Target(3),1);
    Exit;
  B2244:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 2253;
    D.Invoke(D.Target(3),1);
    Exit;
  B2253:
    begin D.Step(2259); goto B2259 end;
  B2255:
    D.ResultWord(6);
    PC := 2259;
    D.Invoke(D.Target(3),1);
    Exit;
  B2259:
    D.ResultWord(129);
    PC := 2264;
    D.Invoke(D.Target(3),1);
    Exit;
  B2264:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2268;
    D.Enter(31,D.Frame^);
    Exit;
  B2268:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2273;
    D.Invoke(D.Target(3),2);
    Exit;
  B2273:
    D.ReturnFrame();
    Exit;
  B2274:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2290); goto B2290 end else begin D.Step(2280); goto B2280 end;
  B2280:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (65535);
    v4 := Ord(v3=0);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2351); goto B2351 end else begin D.Step(2290); goto B2290 end;
  B2290:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2306); goto B2306 end else begin D.Step(2296); goto B2296 end;
  B2296:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (65535);
    v4 := Ord(v3=0);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2351); goto B2351 end else begin D.Step(2306); goto B2306 end;
  B2306:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(2325); goto B2325 end else begin D.Step(2312); goto B2312 end;
  B2312:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (65535);
    v4 := Ord(v3 = 65535);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2351); goto B2351 end else begin D.Step(2325); goto B2325 end;
  B2325:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2337); goto B2337 end else begin D.Step(2328); goto B2328 end;
  B2328:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 2337;
    D.Invoke(D.Target(3),1);
    Exit;
  B2337:
    D.ResultWord(129);
    PC := 2342;
    D.Invoke(D.Target(3),1);
    Exit;
  B2342:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2346;
    D.Enter(31,D.Frame^);
    Exit;
  B2346:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2351;
    D.Invoke(D.Target(3),2);
    Exit;
  B2351:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2369); goto B2369 end else begin D.Step(2357); goto B2357 end;
  B2357:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (-65536);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2369); goto B2369 end else begin D.Step(2368); goto B2368 end;
  B2368:
    D.ReturnFrame();
    Exit;
  B2369:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2387); goto B2387 end else begin D.Step(2375); goto B2375 end;
  B2375:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (-65536);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2387); goto B2387 end else begin D.Step(2386); goto B2386 end;
  B2386:
    D.ReturnFrame();
    Exit;
  B2387:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(2410); goto B2410 end else begin D.Step(2393); goto B2393 end;
  B2393:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (-65536);
    v4 := Ord(v3 = -65536);
    if v4=0 then begin D.Step(2410); goto B2410 end else begin D.Step(2409); goto B2409 end;
  B2409:
    D.ReturnFrame();
    Exit;
  B2410:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2422); goto B2422 end else begin D.Step(2413); goto B2413 end;
  B2413:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 2422;
    D.Invoke(D.Target(3),1);
    Exit;
  B2422:
    D.ResultWord(129);
    PC := 2427;
    D.Invoke(D.Target(3),1);
    Exit;
  B2427:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2433;
    D.Enter(31,D.Frame^);
    Exit;
  end;
  procedure Routine30_2;
  label B2433, B2441, B2442, B2443, B2446, B2447, B2450;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2433: goto B2433;
      2441: goto B2441;
      2442: goto B2442;
      2443: goto B2443;
      2446: goto B2446;
      2447: goto B2447;
      2450: goto B2450;
    else D.Trap('invalid continuation') end;
  B2433:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(RorDWord(Cardinal(v2),16 and 31));
    D.ResultWord(v3);
    PC := 2441;
    D.Invoke(D.Target(3),2);
    Exit;
  B2441:
    D.ReturnFrame();
    Exit;
  B2442:
    v1 := D.Argument();
    begin D.Step(2443); goto B2443 end;
  B2443:
    D.Trap('TRAP 69');
    Exit;
  B2446:
    D.ReturnFrame();
    Exit;
  B2447:
    D.Trap('TRAP 72');
    Exit;
  B2450:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2451, B2458, B2463, B2467, B2472, B2479, B2485, B2486, B2491, B2495, B2500, B2507, B2511;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2451: goto B2451;
      2458: goto B2458;
      2463: goto B2463;
      2467: goto B2467;
      2472: goto B2472;
      2479: goto B2479;
      2485: goto B2485;
      2486: goto B2486;
      2491: goto B2491;
      2495: goto B2495;
      2500: goto B2500;
      2507: goto B2507;
      2511: goto B2511;
    else D.Trap('invalid continuation') end;
  B2451:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(2),14);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2486); goto B2486 end else begin D.Step(2458); goto B2458 end;
  B2458:
    D.ResultWord(115);
    PC := 2463;
    D.Invoke(D.Target(3),1);
    Exit;
  B2463:
    D.ResultWord(4);
    PC := 2467;
    D.Invoke(D.Target(3),1);
    Exit;
  B2467:
    D.ResultWord(129);
    PC := 2472;
    D.Invoke(D.Target(3),1);
    Exit;
  B2472:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 2479;
    D.Invoke(D.Target(3),1);
    Exit;
  B2479:
    D.ResultWord(4096);
    PC := 2485;
    D.Invoke(D.Target(3),2);
    Exit;
  B2485:
    D.ReturnFrame();
    Exit;
  B2486:
    D.ResultWord(115);
    PC := 2491;
    D.Invoke(D.Target(3),1);
    Exit;
  B2491:
    D.ResultWord(3);
    PC := 2495;
    D.Invoke(D.Target(3),1);
    Exit;
  B2495:
    D.ResultWord(131);
    PC := 2500;
    D.Invoke(D.Target(3),1);
    Exit;
  B2500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 2507;
    D.Invoke(D.Target(3),1);
    Exit;
  B2507:
    D.ResultWord(8);
    PC := 2511;
    D.Invoke(D.Target(3),1);
    Exit;
  B2511:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2512, B2519, B2524, B2528, B2533, B2542, B2548, B2549, B2554, B2558, B2563, B2572, B2576;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2512: goto B2512;
      2519: goto B2519;
      2524: goto B2524;
      2528: goto B2528;
      2533: goto B2533;
      2542: goto B2542;
      2548: goto B2548;
      2549: goto B2549;
      2554: goto B2554;
      2558: goto B2558;
      2563: goto B2563;
      2572: goto B2572;
      2576: goto B2576;
    else D.Trap('invalid continuation') end;
  B2512:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(2),14);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2549); goto B2549 end else begin D.Step(2519); goto B2519 end;
  B2519:
    D.ResultWord(115);
    PC := 2524;
    D.Invoke(D.Target(3),1);
    Exit;
  B2524:
    D.ResultWord(4);
    PC := 2528;
    D.Invoke(D.Target(3),1);
    Exit;
  B2528:
    D.ResultWord(129);
    PC := 2533;
    D.Invoke(D.Target(3),1);
    Exit;
  B2533:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+40);
    D.ResultWord(v3);
    PC := 2542;
    D.Invoke(D.Target(3),1);
    Exit;
  B2542:
    D.ResultWord(4096);
    PC := 2548;
    D.Invoke(D.Target(3),2);
    Exit;
  B2548:
    D.ReturnFrame();
    Exit;
  B2549:
    D.ResultWord(115);
    PC := 2554;
    D.Invoke(D.Target(3),1);
    Exit;
  B2554:
    D.ResultWord(3);
    PC := 2558;
    D.Invoke(D.Target(3),1);
    Exit;
  B2558:
    D.ResultWord(131);
    PC := 2563;
    D.Invoke(D.Target(3),1);
    Exit;
  B2563:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+40);
    D.ResultWord(v3);
    PC := 2572;
    D.Invoke(D.Target(3),1);
    Exit;
  B2572:
    D.ResultWord(8);
    PC := 2576;
    D.Invoke(D.Target(3),1);
    Exit;
  B2576:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2577, B2594, B2601, B2606, B2613, B2617, B2620, B2621, B2624, B2629, B2636, B2640, B2643;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2577: goto B2577;
      2594: goto B2594;
      2601: goto B2601;
      2606: goto B2606;
      2613: goto B2613;
      2617: goto B2617;
      2620: goto B2620;
      2621: goto B2621;
      2624: goto B2624;
      2629: goto B2629;
      2636: goto B2636;
      2640: goto B2640;
      2643: goto B2643;
    else D.Trap('invalid continuation') end;
  B2577:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (65535);
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := Ord(v5 >= 128);
    if v6=0 then begin D.Step(2621); goto B2621 end else begin D.Step(2594); goto B2594 end;
  B2594:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 65408);
    if v2=0 then begin D.Step(2621); goto B2621 end else begin D.Step(2601); goto B2601 end;
  B2601:
    D.ResultWord(129);
    PC := 2606;
    D.Invoke(D.Target(3),1);
    Exit;
  B2606:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 2613;
    D.Invoke(D.Target(3),1);
    Exit;
  B2613:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2617;
    D.Invoke(D.Target(3),2);
    Exit;
  B2617:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2620;
    D.Enter(32,D.Frame^);
    Exit;
  B2620:
    D.ReturnFrame();
    Exit;
  B2621:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2643); goto B2643 end else begin D.Step(2624); goto B2624 end;
  B2624:
    D.ResultWord(131);
    PC := 2629;
    D.Invoke(D.Target(3),1);
    Exit;
  B2629:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 2636;
    D.Invoke(D.Target(3),1);
    Exit;
  B2636:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2640;
    D.Invoke(D.Target(3),1);
    Exit;
  B2640:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2643;
    D.Enter(32,D.Frame^);
    Exit;
  B2643:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2644, B2661, B2668, B2673, B2682, B2686, B2689, B2690, B2693, B2698, B2707, B2711, B2714;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2644: goto B2644;
      2661: goto B2661;
      2668: goto B2668;
      2673: goto B2673;
      2682: goto B2682;
      2686: goto B2686;
      2689: goto B2689;
      2690: goto B2690;
      2693: goto B2693;
      2698: goto B2698;
      2707: goto B2707;
      2711: goto B2711;
      2714: goto B2714;
    else D.Trap('invalid continuation') end;
  B2644:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (65535);
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := Ord(v5 >= 128);
    if v6=0 then begin D.Step(2690); goto B2690 end else begin D.Step(2661); goto B2661 end;
  B2661:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 65408);
    if v2=0 then begin D.Step(2690); goto B2690 end else begin D.Step(2668); goto B2668 end;
  B2668:
    D.ResultWord(129);
    PC := 2673;
    D.Invoke(D.Target(3),1);
    Exit;
  B2673:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+40);
    D.ResultWord(v3);
    PC := 2682;
    D.Invoke(D.Target(3),1);
    Exit;
  B2682:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2686;
    D.Invoke(D.Target(3),2);
    Exit;
  B2686:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2689;
    D.Enter(33,D.Frame^);
    Exit;
  B2689:
    D.ReturnFrame();
    Exit;
  B2690:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2714); goto B2714 end else begin D.Step(2693); goto B2693 end;
  B2693:
    D.ResultWord(131);
    PC := 2698;
    D.Invoke(D.Target(3),1);
    Exit;
  B2698:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+40);
    D.ResultWord(v3);
    PC := 2707;
    D.Invoke(D.Target(3),1);
    Exit;
  B2707:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2711;
    D.Invoke(D.Target(3),1);
    Exit;
  B2711:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2714;
    D.Enter(33,D.Frame^);
    Exit;
  B2714:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2715, B2730, B2736, B2740, B2752, B2759, B2764, B2771, B2775, B2776, B2779, B2784, B2791, B2795;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2715: goto B2715;
      2730: goto B2730;
      2736: goto B2736;
      2740: goto B2740;
      2752: goto B2752;
      2759: goto B2759;
      2764: goto B2764;
      2771: goto B2771;
      2775: goto B2775;
      2776: goto B2776;
      2779: goto B2779;
      2784: goto B2784;
      2791: goto B2791;
      2795: goto B2795;
    else D.Trap('invalid continuation') end;
  B2715:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,16 and 31);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.ExternalWord(D.Target(2),14);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2736); goto B2736 end else begin D.Step(2730); goto B2730 end;
  B2730:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (12 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2740); goto B2740 end;
  B2736:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2740); goto B2740 end;
  B2740:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (65535);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 128);
    if v3=0 then begin D.Step(2776); goto B2776 end else begin D.Step(2752); goto B2752 end;
  B2752:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 65408);
    if v2=0 then begin D.Step(2776); goto B2776 end else begin D.Step(2759); goto B2759 end;
  B2759:
    D.ResultWord(129);
    PC := 2764;
    D.Invoke(D.Target(3),1);
    Exit;
  B2764:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 2771;
    D.Invoke(D.Target(3),1);
    Exit;
  B2771:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2775;
    D.Invoke(D.Target(3),2);
    Exit;
  B2775:
    D.ReturnFrame();
    Exit;
  B2776:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2795); goto B2795 end else begin D.Step(2779); goto B2779 end;
  B2779:
    D.ResultWord(131);
    PC := 2784;
    D.Invoke(D.Target(3),1);
    Exit;
  B2784:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 2791;
    D.Invoke(D.Target(3),1);
    Exit;
  B2791:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2795;
    D.Invoke(D.Target(3),1);
    Exit;
  B2795:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2796, B2811, B2817, B2821, B2833, B2840, B2845, B2854, B2858, B2859, B2862, B2867, B2876, B2880;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2796: goto B2796;
      2811: goto B2811;
      2817: goto B2817;
      2821: goto B2821;
      2833: goto B2833;
      2840: goto B2840;
      2845: goto B2845;
      2854: goto B2854;
      2858: goto B2858;
      2859: goto B2859;
      2862: goto B2862;
      2867: goto B2867;
      2876: goto B2876;
      2880: goto B2880;
    else D.Trap('invalid continuation') end;
  B2796:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,16 and 31);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.ExternalWord(D.Target(2),14);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2817); goto B2817 end else begin D.Step(2811); goto B2811 end;
  B2811:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (12 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2821); goto B2821 end;
  B2817:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2821); goto B2821 end;
  B2821:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (65535);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 128);
    if v3=0 then begin D.Step(2859); goto B2859 end else begin D.Step(2833); goto B2833 end;
  B2833:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 65408);
    if v2=0 then begin D.Step(2859); goto B2859 end else begin D.Step(2840); goto B2840 end;
  B2840:
    D.ResultWord(129);
    PC := 2845;
    D.Invoke(D.Target(3),1);
    Exit;
  B2845:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+40);
    D.ResultWord(v3);
    PC := 2854;
    D.Invoke(D.Target(3),1);
    Exit;
  B2854:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2858;
    D.Invoke(D.Target(3),2);
    Exit;
  B2858:
    D.ReturnFrame();
    Exit;
  B2859:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2880); goto B2880 end else begin D.Step(2862); goto B2862 end;
  B2862:
    D.ResultWord(131);
    PC := 2867;
    D.Invoke(D.Target(3),1);
    Exit;
  B2867:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+40);
    D.ResultWord(v3);
    PC := 2876;
    D.Invoke(D.Target(3),1);
    Exit;
  B2876:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2880;
    D.Invoke(D.Target(3),1);
    Exit;
  B2880:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B2881, B2899, B2905, B2910, B2917, B2922, B2926, B2927, B2933, B2938, B2942, B2945, B2950, B2959, B2962, B2970, B2974, B2975, B2983, B2987, B2988, B2996, B3000, B3008, B3015, B3016, B3017, B3020, B3021, B3037, B3040, B3051, B3055, B3056, B3062, B3066, B3067, B3073, B3079, B3080, B3085, B3102, B3106, B3107, B3119, B3123, B3124, B3130, B3134, B3135, B3141, B3148, B3149, B3155, B3160, B3162, B3167, B3184, B3188, B3189, B3194, B3211, B3215, B3216, B3222, B3227, B3244, B3251, B3256, B3260, B3265, B3282, B3286, B3287, B3308, B3313, B3319, B3324, B3330, B3338, B3344, B3349, B3351, B3356, B3373, B3377, B3379, B3384, B3401, B3405, B3411, B3415, B3416, B3422, B3426, B3427;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2881: goto B2881;
      2899: goto B2899;
      2905: goto B2905;
      2910: goto B2910;
      2917: goto B2917;
      2922: goto B2922;
      2926: goto B2926;
      2927: goto B2927;
      2933: goto B2933;
      2938: goto B2938;
      2942: goto B2942;
      2945: goto B2945;
      2950: goto B2950;
      2959: goto B2959;
      2962: goto B2962;
      2970: goto B2970;
      2974: goto B2974;
      2975: goto B2975;
      2983: goto B2983;
      2987: goto B2987;
      2988: goto B2988;
      2996: goto B2996;
      3000: goto B3000;
      3008: goto B3008;
      3015: goto B3015;
      3016: goto B3016;
      3017: goto B3017;
      3020: goto B3020;
      3021: goto B3021;
      3037: goto B3037;
      3040: goto B3040;
      3051: goto B3051;
      3055: goto B3055;
      3056: goto B3056;
      3062: goto B3062;
      3066: goto B3066;
      3067: goto B3067;
      3073: goto B3073;
      3079: goto B3079;
      3080: goto B3080;
      3085: goto B3085;
      3102: goto B3102;
      3106: goto B3106;
      3107: goto B3107;
      3119: goto B3119;
      3123: goto B3123;
      3124: goto B3124;
      3130: goto B3130;
      3134: goto B3134;
      3135: goto B3135;
      3141: goto B3141;
      3148: goto B3148;
      3149: goto B3149;
      3155: goto B3155;
      3160: goto B3160;
      3162: goto B3162;
      3167: goto B3167;
      3184: goto B3184;
      3188: goto B3188;
      3189: goto B3189;
      3194: goto B3194;
      3211: goto B3211;
      3215: goto B3215;
      3216: goto B3216;
      3222: goto B3222;
      3227: goto B3227;
      3244: goto B3244;
      3251: goto B3251;
      3256: goto B3256;
      3260: goto B3260;
      3265: goto B3265;
      3282: goto B3282;
      3286: goto B3286;
      3287: goto B3287;
      3308: goto B3308;
      3313: goto B3313;
      3319: goto B3319;
      3324: goto B3324;
      3330: goto B3330;
      3338: goto B3338;
      3344: goto B3344;
      3349: goto B3349;
      3351: goto B3351;
      3356: goto B3356;
      3373: goto B3373;
      3377: goto B3377;
      3379: goto B3379;
      3384: goto B3384;
      3401: goto B3401;
      3405: goto B3405;
      3411: goto B3411;
      3415: goto B3415;
      3416: goto B3416;
      3422: goto B3422;
      3426: goto B3426;
      3427: goto B3427;
    else D.Trap('invalid continuation') end;
  B2881:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+52;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Pool()+56;
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6 = 4);
    if v7=0 then begin D.Step(2927); goto B2927 end else begin D.Step(2899); goto B2899 end;
  B2899:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2917); goto B2917 end else begin D.Step(2905); goto B2905 end;
  B2905:
    D.ResultWord(104);
    PC := 2910;
    D.Invoke(D.Target(3),1);
    Exit;
  B2910:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    D.ResultWord(v2);
    PC := 2917;
    D.Invoke(D.Target(3),2);
    Exit;
  B2917:
    D.ResultWord(104);
    PC := 2922;
    D.Invoke(D.Target(3),1);
    Exit;
  B2922:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2926;
    D.Invoke(D.Target(3),2);
    Exit;
  B2926:
    D.ReturnFrame();
    Exit;
  B2927:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2938); goto B2938 end else begin D.Step(2933); goto B2933 end;
  B2933:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(2945); goto B2945 end;
  B2938:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(2945); goto B2945 end else begin D.Step(2942); goto B2942 end;
  B2942:
    D.Trap('TRAP 72');
    Exit;
  B2945:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3021); goto B3021 end else begin D.Step(2950); goto B2950 end;
  B2950:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=3));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3016); goto B3016 end else begin D.Step(2959); goto B2959 end;
  B2959:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2962:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(176) + (v2));
    D.ResultWord(v3);
    PC := 2970;
    D.Invoke(D.Target(3),1);
    Exit;
  B2970:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2974;
    D.Invoke(D.Target(3),1);
    Exit;
  B2974:
    D.ReturnFrame();
    Exit;
  B2975:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(184) + (v2));
    D.ResultWord(v3);
    PC := 2983;
    D.Invoke(D.Target(3),1);
    Exit;
  B2983:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2987;
    D.Invoke(D.Target(3),2);
    Exit;
  B2987:
    D.ReturnFrame();
    Exit;
  B2988:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(184) + (v2));
    D.ResultWord(v3);
    PC := 2996;
    D.Invoke(D.Target(3),1);
    Exit;
  B2996:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3000;
    D.Invoke(D.Target(3),2);
    Exit;
  B3000:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(184) + (v2));
    D.ResultWord(v3);
    PC := 3008;
    D.Invoke(D.Target(3),1);
    Exit;
  B3008:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    D.ResultWord(v2);
    PC := 3015;
    D.Invoke(D.Target(3),2);
    Exit;
  B3015:
    D.ReturnFrame();
    Exit;
  B3016:
    v1 := D.Argument();
    begin D.Step(3017); goto B3017 end;
  B3017:
    D.Trap('TRAP 69');
    Exit;
  B3020:
    D.ReturnFrame();
    Exit;
  B3021:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin PC := 3508; Exit end else begin D.Step(3037); goto B3037 end;
  B3037:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3040:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (255);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(3056); goto B3056 end else begin D.Step(3051); goto B3051 end;
  B3051:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3056); goto B3056 end else begin D.Step(3055); goto B3055 end;
  B3055:
    D.ReturnFrame();
    Exit;
  B3056:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(3067); goto B3067 end else begin D.Step(3062); goto B3062 end;
  B3062:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3067); goto B3067 end else begin D.Step(3066); goto B3066 end;
  B3066:
    D.ReturnFrame();
    Exit;
  B3067:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(3080); goto B3080 end else begin D.Step(3073); goto B3073 end;
  B3073:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 255);
    if v2=0 then begin D.Step(3080); goto B3080 end else begin D.Step(3079); goto B3079 end;
  B3079:
    D.ReturnFrame();
    Exit;
  B3080:
    D.ResultWord(128);
    PC := 3085;
    D.Invoke(D.Target(3),1);
    Exit;
  B3085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Pool()+2;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := LongInt(Int64(v3) + (v7));
    D.ResultWord(v8);
    PC := 3102;
    D.Invoke(D.Target(3),1);
    Exit;
  B3102:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3106;
    D.Invoke(D.Target(3),1);
    Exit;
  B3106:
    D.ReturnFrame();
    Exit;
  B3107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (65535);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(3124); goto B3124 end else begin D.Step(3119); goto B3119 end;
  B3119:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3124); goto B3124 end else begin D.Step(3123); goto B3123 end;
  B3123:
    D.ReturnFrame();
    Exit;
  B3124:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(3135); goto B3135 end else begin D.Step(3130); goto B3130 end;
  B3130:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3135); goto B3135 end else begin D.Step(3134); goto B3134 end;
  B3134:
    D.ReturnFrame();
    Exit;
  B3135:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(3149); goto B3149 end else begin D.Step(3141); goto B3141 end;
  B3141:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 65535);
    if v2=0 then begin D.Step(3149); goto B3149 end else begin D.Step(3148); goto B3148 end;
  B3148:
    D.ReturnFrame();
    Exit;
  B3149:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3160); goto B3160 end end else begin D.Step(3155); goto B3155 end;
  B3155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(3160); goto B3160 end;
  B3160:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3189); goto B3189 end else begin D.Step(3162); goto B3162 end;
  B3162:
    D.ResultWord(131);
    PC := 3167;
    D.Invoke(D.Target(3),1);
    Exit;
  B3167:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Pool()+2;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := LongInt(Int64(v3) + (v7));
    D.ResultWord(v8);
    PC := 3184;
    D.Invoke(D.Target(3),1);
    Exit;
  B3184:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3188;
    D.Invoke(D.Target(3),1);
    Exit;
  B3188:
    D.ReturnFrame();
    Exit;
  B3189:
    D.ResultWord(129);
    PC := 3194;
    D.Invoke(D.Target(3),1);
    Exit;
  B3194:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Pool()+2;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := LongInt(Int64(v3) + (v7));
    D.ResultWord(v8);
    PC := 3211;
    D.Invoke(D.Target(3),1);
    Exit;
  B3211:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3215;
    D.Invoke(D.Target(3),2);
    Exit;
  B3215:
    D.ReturnFrame();
    Exit;
  B3216:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(3287); goto B3287 end else begin D.Step(3222); goto B3222 end;
  B3222:
    D.ResultWord(129);
    PC := 3227;
    D.Invoke(D.Target(3),1);
    Exit;
  B3227:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Pool()+9;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := LongInt(Int64(v3) + (v7));
    D.ResultWord(v8);
    PC := 3244;
    D.Invoke(D.Target(3),1);
    Exit;
  B3244:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    D.ResultWord(v2);
    PC := 3251;
    D.Invoke(D.Target(3),2);
    Exit;
  B3251:
    D.ResultWord(117);
    PC := 3256;
    D.Invoke(D.Target(3),1);
    Exit;
  B3256:
    D.ResultWord(4);
    PC := 3260;
    D.Invoke(D.Target(3),1);
    Exit;
  B3260:
    D.ResultWord(129);
    PC := 3265;
    D.Invoke(D.Target(3),1);
    Exit;
  B3265:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Pool()+2;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := LongInt(Int64(v3) + (v7));
    D.ResultWord(v8);
    PC := 3282;
    D.Invoke(D.Target(3),1);
    Exit;
  B3282:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3286;
    D.Invoke(D.Target(3),2);
    Exit;
  B3286:
    D.ReturnFrame();
    Exit;
  B3287:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (65535);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(RorDWord(Cardinal(v3),16 and 31));
    v5 := v4 and (65535);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 4);
    if v8=0 then begin D.Step(3313); goto B3313 end else begin D.Step(3308); goto B3308 end;
  B3308:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3405); goto B3405 end else begin D.Step(3313); goto B3313 end;
  B3313:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(3324); goto B3324 end else begin D.Step(3319); goto B3319 end;
  B3319:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3405); goto B3405 end else begin D.Step(3324); goto B3324 end;
  B3324:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(3338); goto B3338 end else begin D.Step(3330); goto B3330 end;
  B3330:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 65535);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3405); goto B3405 end else begin D.Step(3338); goto B3338 end;
  B3338:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3349); goto B3349 end end else begin D.Step(3344); goto B3344 end;
  B3344:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(3349); goto B3349 end;
  B3349:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3379); goto B3379 end else begin D.Step(3351); goto B3351 end;
  B3351:
    D.ResultWord(131);
    PC := 3356;
    D.Invoke(D.Target(3),1);
    Exit;
  B3356:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Pool()+2;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := LongInt(Int64(v3) + (v7));
    D.ResultWord(v8);
    PC := 3373;
    D.Invoke(D.Target(3),1);
    Exit;
  B3373:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3377;
    D.Invoke(D.Target(3),1);
    Exit;
  B3377:
    begin D.Step(3405); goto B3405 end;
  B3379:
    D.ResultWord(129);
    PC := 3384;
    D.Invoke(D.Target(3),1);
    Exit;
  B3384:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Pool()+2;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := LongInt(Int64(v3) + (v7));
    D.ResultWord(v8);
    PC := 3401;
    D.Invoke(D.Target(3),1);
    Exit;
  B3401:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3405;
    D.Invoke(D.Target(3),2);
    Exit;
  B3405:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(3416); goto B3416 end else begin D.Step(3411); goto B3411 end;
  B3411:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3416); goto B3416 end else begin D.Step(3415); goto B3415 end;
  B3415:
    D.ReturnFrame();
    Exit;
  B3416:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(3427); goto B3427 end else begin D.Step(3422); goto B3422 end;
  B3422:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3427); goto B3427 end else begin D.Step(3426); goto B3426 end;
  B3426:
    D.ReturnFrame();
    Exit;
  B3427:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin PC := 3441; Exit end else begin PC := 3433; Exit end;
  end;
  procedure Routine38_1;
  label B3433, B3440, B3441, B3447, B3452, B3454, B3459, B3476, B3480, B3481, B3486, B3503, B3507, B3508, B3509, B3512;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3433: goto B3433;
      3440: goto B3440;
      3441: goto B3441;
      3447: goto B3447;
      3452: goto B3452;
      3454: goto B3454;
      3459: goto B3459;
      3476: goto B3476;
      3480: goto B3480;
      3481: goto B3481;
      3486: goto B3486;
      3503: goto B3503;
      3507: goto B3507;
      3508: goto B3508;
      3509: goto B3509;
      3512: goto B3512;
    else D.Trap('invalid continuation') end;
  B3433:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 65535);
    if v2=0 then begin D.Step(3441); goto B3441 end else begin D.Step(3440); goto B3440 end;
  B3440:
    D.ReturnFrame();
    Exit;
  B3441:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3452); goto B3452 end end else begin D.Step(3447); goto B3447 end;
  B3447:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(3452); goto B3452 end;
  B3452:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3481); goto B3481 end else begin D.Step(3454); goto B3454 end;
  B3454:
    D.ResultWord(131);
    PC := 3459;
    D.Invoke(D.Target(3),1);
    Exit;
  B3459:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Pool()+9;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := LongInt(Int64(v3) + (v7));
    D.ResultWord(v8);
    PC := 3476;
    D.Invoke(D.Target(3),1);
    Exit;
  B3476:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3480;
    D.Invoke(D.Target(3),1);
    Exit;
  B3480:
    D.ReturnFrame();
    Exit;
  B3481:
    D.ResultWord(129);
    PC := 3486;
    D.Invoke(D.Target(3),1);
    Exit;
  B3486:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Pool()+9;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := LongInt(Int64(v3) + (v7));
    D.ResultWord(v8);
    PC := 3503;
    D.Invoke(D.Target(3),1);
    Exit;
  B3503:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3507;
    D.Invoke(D.Target(3),2);
    Exit;
  B3507:
    D.ReturnFrame();
    Exit;
  B3508:
    v1 := D.Argument();
    begin D.Step(3509); goto B3509 end;
  B3509:
    D.Trap('TRAP 69');
    Exit;
  B3512:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3513, B3519, B3524, B3529;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3513: goto B3513;
      3519: goto B3519;
      3524: goto B3524;
      3529: goto B3529;
    else D.Trap('invalid continuation') end;
  B3513:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(6);
    D.ResultWord(v3);
    PC := 3519;
    D.Enter(36,D.Frame^);
    Exit;
  B3519:
    D.ResultWord(142);
    PC := 3524;
    D.Invoke(D.Target(3),1);
    Exit;
  B3524:
    D.ResultWord(198);
    PC := 3529;
    D.Invoke(D.Target(3),1);
    Exit;
  B3529:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (65535);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B3538, B3544, B3549, B3552;
  var v1: LongInt;
  begin
    case PC of
      3538: goto B3538;
      3544: goto B3544;
      3549: goto B3549;
      3552: goto B3552;
    else D.Trap('invalid continuation') end;
  B3538:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(140);
    PC := 3544;
    D.Invoke(D.Target(3),1);
    Exit;
  B3544:
    D.ResultWord(222);
    PC := 3549;
    D.Invoke(D.Target(3),1);
    Exit;
  B3549:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3552;
    D.Enter(39,D.Frame^);
    Exit;
  B3552:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B3553, B3563, B3566, B3570, B3576, B3581, B3583, B3588, B3593, B3597, B3602, B3608, B3618, B3623, B3627, B3631, B3632, B3637, B3642, B3646, B3649;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3553: goto B3553;
      3563: goto B3563;
      3566: goto B3566;
      3570: goto B3570;
      3576: goto B3576;
      3581: goto B3581;
      3583: goto B3583;
      3588: goto B3588;
      3593: goto B3593;
      3597: goto B3597;
      3602: goto B3602;
      3608: goto B3608;
      3618: goto B3618;
      3623: goto B3623;
      3627: goto B3627;
      3631: goto B3631;
      3632: goto B3632;
      3637: goto B3637;
      3642: goto B3642;
      3646: goto B3646;
      3649: goto B3649;
    else D.Trap('invalid continuation') end;
  B3553:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(3566); goto B3566 end else begin D.Step(3563); goto B3563 end;
  B3563:
    D.Trap('TRAP 72');
    Exit;
  B3566:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3570;
    D.Invoke(D.Target(4),7);
    Exit;
  B3570:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3581); goto B3581 end end else begin D.Step(3576); goto B3576 end;
  B3576:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 65534);
    D.ResultWord(v2);
    begin D.Step(3581); goto B3581 end;
  B3581:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3602); goto B3602 end else begin D.Step(3583); goto B3583 end;
  B3583:
    D.ResultWord(140);
    PC := 3588;
    D.Invoke(D.Target(3),1);
    Exit;
  B3588:
    D.ResultWord(222);
    PC := 3593;
    D.Invoke(D.Target(3),1);
    Exit;
  B3593:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3597;
    D.Enter(39,D.Frame^);
    Exit;
  B3597:
    D.ResultWord(38);
    PC := 3602;
    D.Invoke(D.Target(3),1);
    Exit;
  B3602:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3632); goto B3632 end else begin D.Step(3608); goto B3608 end;
  B3608:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 65536);
    if v3=0 then begin D.Step(3632); goto B3632 end else begin D.Step(3618); goto B3618 end;
  B3618:
    D.ResultWord(142);
    PC := 3623;
    D.Invoke(D.Target(3),1);
    Exit;
  B3623:
    D.ResultWord(6);
    PC := 3627;
    D.Invoke(D.Target(3),1);
    Exit;
  B3627:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3631;
    D.Invoke(D.Target(3),2);
    Exit;
  B3631:
    D.ReturnFrame();
    Exit;
  B3632:
    D.ResultWord(139);
    PC := 3637;
    D.Invoke(D.Target(3),1);
    Exit;
  B3637:
    D.ResultWord(54);
    PC := 3642;
    D.Invoke(D.Target(3),1);
    Exit;
  B3642:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3646;
    D.Invoke(D.Target(3),2);
    Exit;
  B3646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3649;
    D.Enter(39,D.Frame^);
    Exit;
  B3649:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B3650, B3660, B3670, B3676, B3686, B3692, B3697, B3704, B3706, B3711, B3717, B3719, B3729, B3735, B3745, B3751, B3756, B3762, B3765, B3770, B3775, B3782, B3787, B3792, B3801;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3650: goto B3650;
      3660: goto B3660;
      3670: goto B3670;
      3676: goto B3676;
      3686: goto B3686;
      3692: goto B3692;
      3697: goto B3697;
      3704: goto B3704;
      3706: goto B3706;
      3711: goto B3711;
      3717: goto B3717;
      3719: goto B3719;
      3729: goto B3729;
      3735: goto B3735;
      3745: goto B3745;
      3751: goto B3751;
      3756: goto B3756;
      3762: goto B3762;
      3765: goto B3765;
      3770: goto B3770;
      3775: goto B3775;
      3782: goto B3782;
      3787: goto B3787;
      3792: goto B3792;
      3801: goto B3801;
    else D.Trap('invalid continuation') end;
  B3650:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=0 then begin D.Step(3719); goto B3719 end else begin D.Step(3660); goto B3660 end;
  B3660:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(3676); goto B3676 end else begin D.Step(3670); goto B3670 end;
  B3670:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(3706); goto B3706 end;
  B3676:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(3692); goto B3692 end else begin D.Step(3686); goto B3686 end;
  B3686:
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(3706); goto B3706 end;
  B3692:
    D.ResultWord(94);
    PC := 3697;
    D.Invoke(D.Target(3),1);
    Exit;
  B3697:
    D.Words[D.Check(D.Frame^+8)] := 6;
    D.ResultWord(95);
    PC := 3704;
    D.Invoke(D.Target(3),1);
    Exit;
  B3704:
    D.Words[D.Check(D.Frame^+9)] := 7;
    begin D.Step(3706); goto B3706 end;
  B3706:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3711;
    D.Enter(36,D.Frame^);
    Exit;
  B3711:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3717;
    D.Enter(34,D.Frame^);
    Exit;
  B3717:
    begin D.Step(3765); goto B3765 end;
  B3719:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(3735); goto B3735 end else begin D.Step(3729); goto B3729 end;
  B3729:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(3765); goto B3765 end;
  B3735:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(3751); goto B3751 end else begin D.Step(3745); goto B3745 end;
  B3745:
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(3765); goto B3765 end;
  B3751:
    D.ResultWord(94);
    PC := 3756;
    D.Invoke(D.Target(3),1);
    Exit;
  B3756:
    D.Words[D.Check(D.Frame^+8)] := 6;
    D.ResultWord(7);
    PC := 3762;
    D.Invoke(D.Target(3),1);
    Exit;
  B3762:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(3765); goto B3765 end;
  B3765:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(3782); goto B3782 end else begin D.Step(3770); goto B3770 end;
  B3770:
    D.ResultWord(142);
    PC := 3775;
    D.Invoke(D.Target(3),1);
    Exit;
  B3775:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 3782;
    D.Invoke(D.Target(3),1);
    Exit;
  B3782:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 6);
    if v2=0 then begin D.Step(3801); goto B3801 end else begin D.Step(3787); goto B3787 end;
  B3787:
    D.ResultWord(139);
    PC := 3792;
    D.Invoke(D.Target(3),1);
    Exit;
  B3792:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+48);
    D.ResultWord(v3);
    PC := 3801;
    D.Invoke(D.Target(3),1);
    Exit;
  B3801:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B3811, B3824, B3831, B3833, B3835, B3840, B3845, B3851, B3856, B3858, B3867, B3871, B3873, B3882, B3886, B3888, B3893, B3902, B3908, B3913, B3917, B3922, B3927, B3936, B3940, B3946, B3954, B3959;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3811: goto B3811;
      3824: goto B3824;
      3831: goto B3831;
      3833: goto B3833;
      3835: goto B3835;
      3840: goto B3840;
      3845: goto B3845;
      3851: goto B3851;
      3856: goto B3856;
      3858: goto B3858;
      3867: goto B3867;
      3871: goto B3871;
      3873: goto B3873;
      3882: goto B3882;
      3886: goto B3886;
      3888: goto B3888;
      3893: goto B3893;
      3902: goto B3902;
      3908: goto B3908;
      3913: goto B3913;
      3917: goto B3917;
      3922: goto B3922;
      3927: goto B3927;
      3936: goto B3936;
      3940: goto B3940;
      3946: goto B3946;
      3954: goto B3954;
      3959: goto B3959;
    else D.Trap('invalid continuation') end;
  B3811:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (65535);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    if v3=0 then begin D.Step(3833); goto B3833 end else begin D.Step(3824); goto B3824 end;
  B3824:
    D.Words[D.Check(D.Frame^+10)] := 4;
    D.ResultWord(54);
    PC := 3831;
    D.Invoke(D.Target(3),1);
    Exit;
  B3831:
    begin D.Step(3835); goto B3835 end;
  B3833:
    D.Words[D.Check(D.Frame^+10)] := 6;
    begin D.Step(3835); goto B3835 end;
  B3835:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3888); goto B3888 end else begin D.Step(3840); goto B3840 end;
  B3840:
    D.ResultWord(196);
    PC := 3845;
    D.Invoke(D.Target(3),1);
    Exit;
  B3845:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 128);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3856); goto B3856 end end else begin D.Step(3851); goto B3851 end;
  B3851:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(3856); goto B3856 end;
  B3856:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3873); goto B3873 end else begin D.Step(3858); goto B3858 end;
  B3858:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(64) + (v1));
    v3 := D.Check(Int64(v2)+48);
    D.ResultWord(v3);
    PC := 3867;
    D.Invoke(D.Target(3),1);
    Exit;
  B3867:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3871;
    D.Invoke(D.Target(3),1);
    Exit;
  B3871:
    begin D.Step(3959); goto B3959 end;
  B3873:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(128) + (v1));
    v3 := D.Check(Int64(v2)+48);
    D.ResultWord(v3);
    PC := 3882;
    D.Invoke(D.Target(3),1);
    Exit;
  B3882:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3886;
    D.Invoke(D.Target(3),2);
    Exit;
  B3886:
    begin D.Step(3959); goto B3959 end;
  B3888:
    D.ResultWord(139);
    PC := 3893;
    D.Invoke(D.Target(3),1);
    Exit;
  B3893:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(128) + (v1));
    v3 := D.Check(Int64(v2)+56);
    D.ResultWord(v3);
    PC := 3902;
    D.Invoke(D.Target(3),1);
    Exit;
  B3902:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 3908;
    D.Invoke(D.Target(3),2);
    Exit;
  B3908:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(7);
    D.ResultWord(v2);
    PC := 3913;
    D.Enter(36,D.Frame^);
    Exit;
  B3913:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=0 then begin D.Step(3922); goto B3922 end else begin D.Step(3917); goto B3917 end;
  B3917:
    D.ResultWord(54);
    PC := 3922;
    D.Invoke(D.Target(3),1);
    Exit;
  B3922:
    D.ResultWord(139);
    PC := 3927;
    D.Invoke(D.Target(3),1);
    Exit;
  B3927:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(128) + (v1));
    v3 := D.Check(Int64(v2)+48);
    D.ResultWord(v3);
    PC := 3936;
    D.Invoke(D.Target(3),1);
    Exit;
  B3936:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3940;
    D.Invoke(D.Target(3),2);
    Exit;
  B3940:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(6);
    D.ResultWord(7);
    D.ResultWord(v2);
    PC := 3946;
    D.Enter(34,D.Frame^);
    Exit;
  B3946:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ResultWord(142);
    PC := 3954;
    D.Invoke(D.Target(3),1);
    Exit;
  B3954:
    D.ResultWord(199);
    PC := 3959;
    D.Invoke(D.Target(3),1);
    Exit;
  B3959:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B3966, B3974, B3980, B3983, B3997, B4000, B4017, B4032, B4035, B4049, B4052, B4057, B4071, B4075, B4089, B4093;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3966: goto B3966;
      3974: goto B3974;
      3980: goto B3980;
      3983: goto B3983;
      3997: goto B3997;
      4000: goto B4000;
      4017: goto B4017;
      4032: goto B4032;
      4035: goto B4035;
      4049: goto B4049;
      4052: goto B4052;
      4057: goto B4057;
      4071: goto B4071;
      4075: goto B4075;
      4089: goto B4089;
      4093: goto B4093;
    else D.Trap('invalid continuation') end;
  B3966:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(3974); goto B3974 end;
  B3974:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(3983); goto B3983 end else begin D.Step(3980); goto B3980 end;
  B3980:
    D.Trap('TRAP 72');
    Exit;
  B3983:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(4000); goto B4000 end else begin D.Step(3997); goto B3997 end;
  B3997:
    D.Trap('TRAP 72');
    Exit;
  B4000:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v6 = v7);
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(4057); goto B4057 end else begin D.Step(4017); goto B4017 end;
  B4017:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(4035); goto B4035 end else begin D.Step(4032); goto B4032 end;
  B4032:
    D.Trap('TRAP 72');
    Exit;
  B4035:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=0 then begin D.Step(4052); goto B4052 end else begin D.Step(4049); goto B4049 end;
  B4049:
    D.Trap('TRAP 72');
    Exit;
  B4052:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(3974); goto B3974 end;
  B4057:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=0 then begin D.Step(4075); goto B4075 end else begin D.Step(4071); goto B4071 end;
  B4071:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],8);
    D.ReturnFrame();
    Exit;
  B4075:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if v6=0 then begin D.Step(4093); goto B4093 end else begin D.Step(4089); goto B4089 end;
  B4089:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],6);
    D.ReturnFrame();
    Exit;
  B4093:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B4097, B4114, B4117, B4125, B4137, B4143, B4147, B4166, B4170, B4175, B4180, B4187, B4199, B4205, B4215, B4219, B4222, B4226, B4232, B4236, B4242, B4245, B4255, B4259, B4265, B4269, B4275, B4279, B4304, B4311, B4326, B4329, B4343, B4346, B4351, B4356, B4360, B4383, B4388, B4393, B4398, B4402, B4411, B4418, B4430, B4434, B4441, B4446, B4448, B4453, B4458, B4460, B4464, B4469, B4474, B4479, B4483, B4490, B4494, B4501, B4506, B4511, B4516, B4520, B4525, B4530, B4535, B4541, B4543, B4548, B4553, B4555, B4559, B4564, B4569, B4574, B4578, B4583, B4588, B4593, B4599, B4601, B4606, B4611, B4615, B4620, B4625, B4631, B4636, B4642, B4647, B4652, B4662, B4672, B4673, B4679;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      4097: goto B4097;
      4114: goto B4114;
      4117: goto B4117;
      4125: goto B4125;
      4137: goto B4137;
      4143: goto B4143;
      4147: goto B4147;
      4166: goto B4166;
      4170: goto B4170;
      4175: goto B4175;
      4180: goto B4180;
      4187: goto B4187;
      4199: goto B4199;
      4205: goto B4205;
      4215: goto B4215;
      4219: goto B4219;
      4222: goto B4222;
      4226: goto B4226;
      4232: goto B4232;
      4236: goto B4236;
      4242: goto B4242;
      4245: goto B4245;
      4255: goto B4255;
      4259: goto B4259;
      4265: goto B4265;
      4269: goto B4269;
      4275: goto B4275;
      4279: goto B4279;
      4304: goto B4304;
      4311: goto B4311;
      4326: goto B4326;
      4329: goto B4329;
      4343: goto B4343;
      4346: goto B4346;
      4351: goto B4351;
      4356: goto B4356;
      4360: goto B4360;
      4383: goto B4383;
      4388: goto B4388;
      4393: goto B4393;
      4398: goto B4398;
      4402: goto B4402;
      4411: goto B4411;
      4418: goto B4418;
      4430: goto B4430;
      4434: goto B4434;
      4441: goto B4441;
      4446: goto B4446;
      4448: goto B4448;
      4453: goto B4453;
      4458: goto B4458;
      4460: goto B4460;
      4464: goto B4464;
      4469: goto B4469;
      4474: goto B4474;
      4479: goto B4479;
      4483: goto B4483;
      4490: goto B4490;
      4494: goto B4494;
      4501: goto B4501;
      4506: goto B4506;
      4511: goto B4511;
      4516: goto B4516;
      4520: goto B4520;
      4525: goto B4525;
      4530: goto B4530;
      4535: goto B4535;
      4541: goto B4541;
      4543: goto B4543;
      4548: goto B4548;
      4553: goto B4553;
      4555: goto B4555;
      4559: goto B4559;
      4564: goto B4564;
      4569: goto B4569;
      4574: goto B4574;
      4578: goto B4578;
      4583: goto B4583;
      4588: goto B4588;
      4593: goto B4593;
      4599: goto B4599;
      4601: goto B4601;
      4606: goto B4606;
      4611: goto B4611;
      4615: goto B4615;
      4620: goto B4620;
      4625: goto B4625;
      4631: goto B4631;
      4636: goto B4636;
      4642: goto B4642;
      4647: goto B4647;
      4652: goto B4652;
      4662: goto B4662;
      4672: goto B4672;
      4673: goto B4673;
      4679: goto B4679;
    else D.Trap('invalid continuation') end;
  B4097:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Pool()+66;
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := Ord((v4>=0) and (v4<=13));
    D.ResultWord(v4);
    if v5=0 then begin PC := 4841; Exit end else begin D.Step(4114); goto B4114 end;
  B4114:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4117:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 9;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B4125:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,16 and 31);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.ExternalWord(D.Target(2),14);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(4143); goto B4143 end else begin D.Step(4137); goto B4137 end;
  B4137:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Cardinal(v1) shl (12 and 31));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(4147); goto B4147 end;
  B4143:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(4147); goto B4147 end;
  B4147:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 and (65535);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := v5 and (65535);
    D.Words[D.Check(Int64(v3)+0)] := v6;
    D.ResultWord(190);
    PC := 4166;
    D.Invoke(D.Target(3),1);
    Exit;
  B4166:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 4170;
    D.Invoke(D.Target(3),2);
    Exit;
  B4170:
    D.ResultWord(142);
    PC := 4175;
    D.Invoke(D.Target(3),1);
    Exit;
  B4175:
    D.ResultWord(198);
    PC := 4180;
    D.Invoke(D.Target(3),1);
    Exit;
  B4180:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4187:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(4226); goto B4226 end else begin D.Step(4199); goto B4199 end;
  B4199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4219); goto B4219 end else begin D.Step(4205); goto B4205 end;
  B4205:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 65536);
    if v3=0 then begin D.Step(4219); goto B4219 end else begin D.Step(4215); goto B4215 end;
  B4215:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B4219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4222;
    D.Enter(40,D.Frame^);
    Exit;
  B4222:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4226:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4232;
    D.Enter(41,D.Frame^);
    Exit;
  B4232:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4236:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(4245); goto B4245 end else begin D.Step(4242); goto B4242 end;
  B4242:
    D.Trap('TRAP 72');
    Exit;
  B4245:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 12);
    if v6=0 then begin D.Step(4259); goto B4259 end else begin D.Step(4255); goto B4255 end;
  B4255:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4259;
    D.Enter(9,D.Frame^);
    Exit;
  B4259:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(4269); goto B4269 end else begin D.Step(4265); goto B4265 end;
  B4265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4269;
    D.Enter(9,D.Frame^);
    Exit;
  B4269:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 14);
    if v3=0 then begin D.Step(4279); goto B4279 end else begin D.Step(4275); goto B4275 end;
  B4275:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4279;
    D.Enter(9,D.Frame^);
    Exit;
  B4279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (65535);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.ExternalWord(D.Target(4),11);
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.ExternalWord(D.Target(4),12);
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Check(Int64(v6)+Int64(v8)*7);
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := Ord(v5 = v11);
    if v12=0 then begin D.Step(4311); goto B4311 end else begin D.Step(4304); goto B4304 end;
  B4304:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B4311:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(4329); goto B4329 end else begin D.Step(4326); goto B4326 end;
  B4326:
    D.Trap('TRAP 72');
    Exit;
  B4329:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=0 then begin D.Step(4346); goto B4346 end else begin D.Step(4343); goto B4343 end;
  B4343:
    D.Trap('TRAP 72');
    Exit;
  B4346:
    D.ResultWord(139);
    PC := 4351;
    D.Invoke(D.Target(3),1);
    Exit;
  B4351:
    D.ResultWord(118);
    PC := 4356;
    D.Invoke(D.Target(3),1);
    Exit;
  B4356:
    D.ResultWord(4);
    PC := 4360;
    D.Invoke(D.Target(3),1);
    Exit;
  B4360:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.ExternalWord(D.Target(4),11);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(4),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*7);
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Check(D.Frame^+13)] := v9;
    v10 := Ord(v3 <= v9);
    if v10=0 then begin D.Step(4411); goto B4411 end else begin D.Step(4383); goto B4383 end;
  B4383:
    D.ResultWord(54);
    PC := 4388;
    D.Invoke(D.Target(3),1);
    Exit;
  B4388:
    D.ResultWord(139);
    PC := 4393;
    D.Invoke(D.Target(3),1);
    Exit;
  B4393:
    D.ResultWord(116);
    PC := 4398;
    D.Invoke(D.Target(3),1);
    Exit;
  B4398:
    D.ResultWord(4);
    PC := 4402;
    D.Invoke(D.Target(3),1);
    Exit;
  B4402:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4383); goto B4383 end else begin D.Step(4411); goto B4411 end;
  B4411:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B4418:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(4490); goto B4490 end else begin D.Step(4430); goto B4430 end;
  B4430:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(4448); goto B4448 end else begin D.Step(4434); goto B4434 end;
  B4434:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    PC := 4441;
    D.Enter(41,D.Frame^);
    Exit;
  B4441:
    D.ResultWord(38);
    PC := 4446;
    D.Invoke(D.Target(3),1);
    Exit;
  B4446:
    begin D.Step(4469); goto B4469 end;
  B4448:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4458); goto B4458 end end else begin D.Step(4453); goto B4453 end;
  B4453:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 65535);
    D.ResultWord(v2);
    begin D.Step(4458); goto B4458 end;
  B4458:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4469); goto B4469 end else begin D.Step(4460); goto B4460 end;
  B4460:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 4464;
    D.Enter(40,D.Frame^);
    Exit;
  B4464:
    D.ResultWord(38);
    PC := 4469;
    D.Invoke(D.Target(3),1);
    Exit;
  B4469:
    D.ResultWord(196);
    PC := 4474;
    D.Invoke(D.Target(3),1);
    Exit;
  B4474:
    D.ResultWord(54);
    PC := 4479;
    D.Invoke(D.Target(3),1);
    Exit;
  B4479:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4483;
    D.Invoke(D.Target(3),2);
    Exit;
  B4483:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4490:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(4543); goto B4543 end else begin D.Step(4494); goto B4494 end;
  B4494:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    PC := 4501;
    D.Enter(41,D.Frame^);
    Exit;
  B4501:
    D.ResultWord(38);
    PC := 4506;
    D.Invoke(D.Target(3),1);
    Exit;
  B4506:
    D.ResultWord(139);
    PC := 4511;
    D.Invoke(D.Target(3),1);
    Exit;
  B4511:
    D.ResultWord(54);
    PC := 4516;
    D.Invoke(D.Target(3),1);
    Exit;
  B4516:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4520;
    D.Invoke(D.Target(3),2);
    Exit;
  B4520:
    D.ResultWord(38);
    PC := 4525;
    D.Invoke(D.Target(3),1);
    Exit;
  B4525:
    D.ResultWord(139);
    PC := 4530;
    D.Invoke(D.Target(3),1);
    Exit;
  B4530:
    D.ResultWord(62);
    PC := 4535;
    D.Invoke(D.Target(3),1);
    Exit;
  B4535:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 4541;
    D.Invoke(D.Target(3),2);
    Exit;
  B4541:
    begin D.Step(4631); goto B4631 end;
  B4543:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4553); goto B4553 end end else begin D.Step(4548); goto B4548 end;
  B4548:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 65535);
    D.ResultWord(v2);
    begin D.Step(4553); goto B4553 end;
  B4553:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4601); goto B4601 end else begin D.Step(4555); goto B4555 end;
  B4555:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 4559;
    D.Enter(40,D.Frame^);
    Exit;
  B4559:
    D.ResultWord(38);
    PC := 4564;
    D.Invoke(D.Target(3),1);
    Exit;
  B4564:
    D.ResultWord(139);
    PC := 4569;
    D.Invoke(D.Target(3),1);
    Exit;
  B4569:
    D.ResultWord(54);
    PC := 4574;
    D.Invoke(D.Target(3),1);
    Exit;
  B4574:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4578;
    D.Invoke(D.Target(3),2);
    Exit;
  B4578:
    D.ResultWord(38);
    PC := 4583;
    D.Invoke(D.Target(3),1);
    Exit;
  B4583:
    D.ResultWord(139);
    PC := 4588;
    D.Invoke(D.Target(3),1);
    Exit;
  B4588:
    D.ResultWord(62);
    PC := 4593;
    D.Invoke(D.Target(3),1);
    Exit;
  B4593:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 4599;
    D.Invoke(D.Target(3),2);
    Exit;
  B4599:
    begin D.Step(4631); goto B4631 end;
  B4601:
    D.ResultWord(139);
    PC := 4606;
    D.Invoke(D.Target(3),1);
    Exit;
  B4606:
    D.ResultWord(54);
    PC := 4611;
    D.Invoke(D.Target(3),1);
    Exit;
  B4611:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4615;
    D.Invoke(D.Target(3),2);
    Exit;
  B4615:
    D.ResultWord(139);
    PC := 4620;
    D.Invoke(D.Target(3),1);
    Exit;
  B4620:
    D.ResultWord(62);
    PC := 4625;
    D.Invoke(D.Target(3),1);
    Exit;
  B4625:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 4631;
    D.Invoke(D.Target(3),2);
    Exit;
  B4631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(7);
    D.ResultWord(v2);
    PC := 4636;
    D.Enter(36,D.Frame^);
    Exit;
  B4636:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(6);
    D.ResultWord(7);
    D.ResultWord(v2);
    PC := 4642;
    D.Enter(34,D.Frame^);
    Exit;
  B4642:
    D.ResultWord(142);
    PC := 4647;
    D.Invoke(D.Target(3),1);
    Exit;
  B4647:
    D.ResultWord(199);
    PC := 4652;
    D.Invoke(D.Target(3),1);
    Exit;
  B4652:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4662:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4672;
    D.Enter(42,D.Frame^);
    Exit;
  B4672:
    D.ReturnFrame();
    Exit;
  B4673:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin PC := 4682; Exit end else begin D.Step(4679); goto B4679 end;
  B4679:
    D.Trap('TRAP 72');
    Exit;
  end;
  procedure Routine3_1;
  label B4682, B4695, B4700, B4717, B4726, B4729, B4744, B4747, B4761, B4764, B4769, B4774, B4778, B4801, B4806, B4811, B4816, B4820, B4829, B4838, B4841, B4856, B4861;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4682: goto B4682;
      4695: goto B4695;
      4700: goto B4700;
      4717: goto B4717;
      4726: goto B4726;
      4729: goto B4729;
      4744: goto B4744;
      4747: goto B4747;
      4761: goto B4761;
      4764: goto B4764;
      4769: goto B4769;
      4774: goto B4774;
      4778: goto B4778;
      4801: goto B4801;
      4806: goto B4806;
      4811: goto B4811;
      4816: goto B4816;
      4820: goto B4820;
      4829: goto B4829;
      4838: goto B4838;
      4841: goto B4841;
      4856: goto B4856;
      4861: goto B4861;
    else D.Trap('invalid continuation') end;
  B4682:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 15);
    if v8=0 then begin D.Step(4700); goto B4700 end else begin D.Step(4695); goto B4695 end;
  B4695:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4700;
    D.Enter(9,D.Frame^);
    Exit;
  B4700:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(4),11);
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.ExternalWord(D.Target(4),12);
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Check(Int64(v3)+Int64(v5)*7);
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := Ord(v2 = v8);
    if v9=0 then begin D.Step(4729); goto B4729 end else begin D.Step(4717); goto B4717 end;
  B4717:
    D.Store(0);
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4726;
    D.Enter(43,D.Frame^);
    Exit;
  B4726:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B4729:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(4747); goto B4747 end else begin D.Step(4744); goto B4744 end;
  B4744:
    D.Trap('TRAP 72');
    Exit;
  B4747:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=0 then begin D.Step(4764); goto B4764 end else begin D.Step(4761); goto B4761 end;
  B4761:
    D.Trap('TRAP 72');
    Exit;
  B4764:
    D.ResultWord(139);
    PC := 4769;
    D.Invoke(D.Target(3),1);
    Exit;
  B4769:
    D.ResultWord(118);
    PC := 4774;
    D.Invoke(D.Target(3),1);
    Exit;
  B4774:
    D.ResultWord(4);
    PC := 4778;
    D.Invoke(D.Target(3),1);
    Exit;
  B4778:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.ExternalWord(D.Target(4),11);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(4),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*7);
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Check(D.Frame^+13)] := v9;
    v10 := Ord(v3 <= v9);
    if v10=0 then begin D.Step(4829); goto B4829 end else begin D.Step(4801); goto B4801 end;
  B4801:
    D.ResultWord(54);
    PC := 4806;
    D.Invoke(D.Target(3),1);
    Exit;
  B4806:
    D.ResultWord(139);
    PC := 4811;
    D.Invoke(D.Target(3),1);
    Exit;
  B4811:
    D.ResultWord(116);
    PC := 4816;
    D.Invoke(D.Target(3),1);
    Exit;
  B4816:
    D.ResultWord(4);
    PC := 4820;
    D.Invoke(D.Target(3),1);
    Exit;
  B4820:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4801); goto B4801 end else begin D.Step(4829); goto B4829 end;
  B4829:
    D.Store(1);
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4838;
    D.Enter(43,D.Frame^);
    Exit;
  B4838:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B4841:
    v1 := D.Argument();
    v2 := D.Pool()+60;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Store(v5);
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 4856;
    D.Invoke(D.Target(8),5);
    Exit;
  B4856:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B4861:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B4862, B4876, B4881, B4885, B4886, B4892;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4862: goto B4862;
      4876: goto B4876;
      4881: goto B4881;
      4885: goto B4885;
      4886: goto B4886;
      4892: goto B4892;
    else D.Trap('invalid continuation') end;
  B4862:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Check(D.Frame^+6);
    v7 := D.Check(D.Frame^+7);
    v8 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4876;
    D.Enter(3,D.Frame^);
    Exit;
  B4876:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(4886); goto B4886 end else begin D.Step(4881); goto B4881 end;
  B4881:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4885;
    D.Enter(38,D.Frame^);
    Exit;
  B4885:
    D.ReturnFrame();
    Exit;
  B4886:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4892;
    D.Enter(30,D.Frame^);
    Exit;
  B4892:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B4893, B4912, B4914, B4926, B4941, B4944, B4949, B4954, B4955, B4960, B4965, B4966, B4971, B4976, B4981, B4986, B4987, B4988, B4991, B4992, B5007, B5010, B5015, B5020, B5021, B5026, B5031, B5032, B5037, B5042, B5047, B5052, B5053, B5054, B5057;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4893: goto B4893;
      4912: goto B4912;
      4914: goto B4914;
      4926: goto B4926;
      4941: goto B4941;
      4944: goto B4944;
      4949: goto B4949;
      4954: goto B4954;
      4955: goto B4955;
      4960: goto B4960;
      4965: goto B4965;
      4966: goto B4966;
      4971: goto B4971;
      4976: goto B4976;
      4981: goto B4981;
      4986: goto B4986;
      4987: goto B4987;
      4988: goto B4988;
      4991: goto B4991;
      4992: goto B4992;
      5007: goto B5007;
      5010: goto B5010;
      5015: goto B5015;
      5020: goto B5020;
      5021: goto B5021;
      5026: goto B5026;
      5031: goto B5031;
      5032: goto B5032;
      5037: goto B5037;
      5042: goto B5042;
      5047: goto B5047;
      5052: goto B5052;
      5053: goto B5053;
      5054: goto B5054;
      5057: goto B5057;
    else D.Trap('invalid continuation') end;
  B4893:
    D.Reserve(2);
    v1 := D.Pool()+80;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+84;
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>99) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    D.ResultWord(v6);
    PC := 4912;
    D.Enter(2,D.Frame^);
    Exit;
  B4912:
    D.ResultWord(2);
    PC := 4914;
    D.Enter(1,D.Frame^);
    Exit;
  B4914:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(4992); goto B4992 end else begin D.Step(4926); goto B4926 end;
  B4926:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(4987); goto B4987 end else begin D.Step(4941); goto B4941 end;
  B4941:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4944:
    D.ResultWord(138);
    PC := 4949;
    D.Invoke(D.Target(3),1);
    Exit;
  B4949:
    D.ResultWord(193);
    PC := 4954;
    D.Invoke(D.Target(3),1);
    Exit;
  B4954:
    D.ReturnFrame();
    Exit;
  B4955:
    D.ResultWord(139);
    PC := 4960;
    D.Invoke(D.Target(3),1);
    Exit;
  B4960:
    D.ResultWord(193);
    PC := 4965;
    D.Invoke(D.Target(3),1);
    Exit;
  B4965:
    D.ReturnFrame();
    Exit;
  B4966:
    D.ResultWord(139);
    PC := 4971;
    D.Invoke(D.Target(3),1);
    Exit;
  B4971:
    D.ResultWord(193);
    PC := 4976;
    D.Invoke(D.Target(3),1);
    Exit;
  B4976:
    D.ResultWord(139);
    PC := 4981;
    D.Invoke(D.Target(3),1);
    Exit;
  B4981:
    D.ResultWord(211);
    PC := 4986;
    D.Invoke(D.Target(3),1);
    Exit;
  B4986:
    D.ReturnFrame();
    Exit;
  B4987:
    v1 := D.Argument();
    begin D.Step(4988); goto B4988 end;
  B4988:
    D.Trap('TRAP 69');
    Exit;
  B4991:
    D.ReturnFrame();
    Exit;
  B4992:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(5053); goto B5053 end else begin D.Step(5007); goto B5007 end;
  B5007:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5010:
    D.ResultWord(138);
    PC := 5015;
    D.Invoke(D.Target(3),1);
    Exit;
  B5015:
    D.ResultWord(200);
    PC := 5020;
    D.Invoke(D.Target(3),1);
    Exit;
  B5020:
    D.ReturnFrame();
    Exit;
  B5021:
    D.ResultWord(139);
    PC := 5026;
    D.Invoke(D.Target(3),1);
    Exit;
  B5026:
    D.ResultWord(200);
    PC := 5031;
    D.Invoke(D.Target(3),1);
    Exit;
  B5031:
    D.ReturnFrame();
    Exit;
  B5032:
    D.ResultWord(139);
    PC := 5037;
    D.Invoke(D.Target(3),1);
    Exit;
  B5037:
    D.ResultWord(200);
    PC := 5042;
    D.Invoke(D.Target(3),1);
    Exit;
  B5042:
    D.ResultWord(139);
    PC := 5047;
    D.Invoke(D.Target(3),1);
    Exit;
  B5047:
    D.ResultWord(218);
    PC := 5052;
    D.Invoke(D.Target(3),1);
    Exit;
  B5052:
    D.ReturnFrame();
    Exit;
  B5053:
    v1 := D.Argument();
    begin D.Step(5054); goto B5054 end;
  B5054:
    D.Trap('TRAP 69');
    Exit;
  B5057:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B5058, B5071, B5084, B5097, B5100, B5110, B5115, B5116, B5128, B5133, B5134, B5146, B5151, B5163, B5168, B5169, B5170, B5173, B5174, B5187, B5190, B5200, B5205, B5206, B5218, B5223, B5224, B5236, B5241, B5253, B5258, B5259, B5260, B5263;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5058: goto B5058;
      5071: goto B5071;
      5084: goto B5084;
      5097: goto B5097;
      5100: goto B5100;
      5110: goto B5110;
      5115: goto B5115;
      5116: goto B5116;
      5128: goto B5128;
      5133: goto B5133;
      5134: goto B5134;
      5146: goto B5146;
      5151: goto B5151;
      5163: goto B5163;
      5168: goto B5168;
      5169: goto B5169;
      5170: goto B5170;
      5173: goto B5173;
      5174: goto B5174;
      5187: goto B5187;
      5190: goto B5190;
      5200: goto B5200;
      5205: goto B5205;
      5206: goto B5206;
      5218: goto B5218;
      5223: goto B5223;
      5224: goto B5224;
      5236: goto B5236;
      5241: goto B5241;
      5253: goto B5253;
      5258: goto B5258;
      5259: goto B5259;
      5260: goto B5260;
      5263: goto B5263;
    else D.Trap('invalid continuation') end;
  B5058:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+88;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Pool()+92;
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.ResultWord(2);
    PC := 5071;
    D.Enter(1,D.Frame^);
    Exit;
  B5071:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5174); goto B5174 end else begin D.Step(5084); goto B5084 end;
  B5084:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord((v4>=0) and (v4<=3));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(5169); goto B5169 end else begin D.Step(5097); goto B5097 end;
  B5097:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5100:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    PC := 5110;
    D.Invoke(D.Target(3),1);
    Exit;
  B5110:
    D.ResultWord(193);
    PC := 5115;
    D.Invoke(D.Target(3),1);
    Exit;
  B5115:
    D.ReturnFrame();
    Exit;
  B5116:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 5128;
    D.Invoke(D.Target(3),1);
    Exit;
  B5128:
    D.ResultWord(193);
    PC := 5133;
    D.Invoke(D.Target(3),1);
    Exit;
  B5133:
    D.ReturnFrame();
    Exit;
  B5134:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 5146;
    D.Invoke(D.Target(3),1);
    Exit;
  B5146:
    D.ResultWord(193);
    PC := 5151;
    D.Invoke(D.Target(3),1);
    Exit;
  B5151:
    v1 := D.Pool()+9;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 5163;
    D.Invoke(D.Target(3),1);
    Exit;
  B5163:
    D.ResultWord(211);
    PC := 5168;
    D.Invoke(D.Target(3),1);
    Exit;
  B5168:
    D.ReturnFrame();
    Exit;
  B5169:
    v1 := D.Argument();
    begin D.Step(5170); goto B5170 end;
  B5170:
    D.Trap('TRAP 69');
    Exit;
  B5173:
    D.ReturnFrame();
    Exit;
  B5174:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord((v4>=0) and (v4<=3));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(5259); goto B5259 end else begin D.Step(5187); goto B5187 end;
  B5187:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5190:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    PC := 5200;
    D.Invoke(D.Target(3),1);
    Exit;
  B5200:
    D.ResultWord(200);
    PC := 5205;
    D.Invoke(D.Target(3),1);
    Exit;
  B5205:
    D.ReturnFrame();
    Exit;
  B5206:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 5218;
    D.Invoke(D.Target(3),1);
    Exit;
  B5218:
    D.ResultWord(200);
    PC := 5223;
    D.Invoke(D.Target(3),1);
    Exit;
  B5223:
    D.ReturnFrame();
    Exit;
  B5224:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 5236;
    D.Invoke(D.Target(3),1);
    Exit;
  B5236:
    D.ResultWord(200);
    PC := 5241;
    D.Invoke(D.Target(3),1);
    Exit;
  B5241:
    v1 := D.Pool()+9;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 5253;
    D.Invoke(D.Target(3),1);
    Exit;
  B5253:
    D.ResultWord(218);
    PC := 5258;
    D.Invoke(D.Target(3),1);
    Exit;
  B5258:
    D.ReturnFrame();
    Exit;
  B5259:
    v1 := D.Argument();
    begin D.Step(5260); goto B5260 end;
  B5260:
    D.Trap('TRAP 69');
    Exit;
  B5263:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B5264;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      5264: goto B5264;
    else D.Trap('invalid continuation') end;
  B5264:
    D.Reserve(2);
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    if (v4<0) or (v4>2) then D.Trap('range');
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Global(5)];
    v9 := D.Words[D.Global(4)];
    v10 := LongInt(Int64(v9) - (2));
    if (v10<0) or (v10>99) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v10))];
    if (v11<0) or (v11>2) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v7))] := v11;
    v12 := D.Words[D.Global(5)];
    v13 := D.Words[D.Global(4)];
    v14 := LongInt(Int64(v13) - (2));
    if (v14<0) or (v14>99) then D.Trap('range');
    v15 := D.Words[D.Check(D.Frame^+4)];
    if (v15<0) or (v15>2) then D.Trap('range');
    D.Words[D.Check(Int64(v12)+(v14))] := v15;
    v16 := D.Words[D.Global(6)];
    v17 := D.Words[D.Global(4)];
    v18 := LongInt(Int64(v17) - (1));
    if (v18<0) or (v18>99) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v16)+(v18))];
    D.Words[D.Check(D.Frame^+5)] := v19;
    v20 := D.Words[D.Global(6)];
    v21 := D.Words[D.Global(4)];
    v22 := LongInt(Int64(v21) - (1));
    if (v22<0) or (v22>99) then D.Trap('range');
    v23 := D.Words[D.Global(6)];
    v24 := D.Words[D.Global(4)];
    v25 := LongInt(Int64(v24) - (2));
    if (v25<0) or (v25>99) then D.Trap('range');
    v26 := D.Words[D.Check(Int64(v23)+(v25))];
    D.Words[D.Check(Int64(v20)+(v22))] := v26;
    v27 := D.Words[D.Global(6)];
    v28 := D.Words[D.Global(4)];
    v29 := LongInt(Int64(v28) - (2));
    if (v29<0) or (v29>99) then D.Trap('range');
    v30 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v27)+(v29))] := v30;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B5341, B5357, B5360, B5361, B5367, B5372, B5377, B5401, B5423, B5431, B5443, B5451, B5463, B5483, B5495, B5500, B5502, B5522, B5534, B5539, B5541, B5553, B5561, B5573, B5581, B5601, B5613, B5618, B5621;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      5341: goto B5341;
      5357: goto B5357;
      5360: goto B5360;
      5361: goto B5361;
      5367: goto B5367;
      5372: goto B5372;
      5377: goto B5377;
      5401: goto B5401;
      5423: goto B5423;
      5431: goto B5431;
      5443: goto B5443;
      5451: goto B5451;
      5463: goto B5463;
      5483: goto B5483;
      5495: goto B5495;
      5500: goto B5500;
      5502: goto B5502;
      5522: goto B5522;
      5534: goto B5534;
      5539: goto B5539;
      5541: goto B5541;
      5553: goto B5553;
      5561: goto B5561;
      5573: goto B5573;
      5581: goto B5581;
      5601: goto B5601;
      5613: goto B5613;
      5618: goto B5618;
      5621: goto B5621;
    else D.Trap('invalid continuation') end;
  B5341:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(5361); goto B5361 end else begin D.Step(5357); goto B5357 end;
  B5357:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5360;
    D.Enter(44,D.Frame^);
    Exit;
  B5360:
    D.ReturnFrame();
    Exit;
  B5361:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(5377); goto B5377 end else begin D.Step(5367); goto B5367 end;
  B5367:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5372;
    D.Invoke(D.Target(7),2);
    Exit;
  B5372:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5377;
    D.Invoke(D.Target(5),4);
    Exit;
  B5377:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>6) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>99) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    D.Words[D.Check(Int64(v3)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+1)] := 0;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord(v10 = 2);
    if v11=0 then begin D.Step(5541); goto B5541 end else begin D.Step(5401); goto B5401 end;
  B5401:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (2));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.Words[D.Check(Int64(v1)+4)] := v5;
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Global(4)];
    v8 := LongInt(Int64(v7) - (2));
    if (v8<0) or (v8>99) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    v10 := Ord(v9 = 1);
    if v10=0 then begin D.Step(5431); goto B5431 end else begin D.Step(5423); goto B5423 end;
  B5423:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 2;
    begin D.Step(5618); goto B5618 end;
  B5431:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(5451); goto B5451 end else begin D.Step(5443); goto B5443 end;
  B5443:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 3;
    begin D.Step(5618); goto B5618 end;
  B5451:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5502); goto B5502 end else begin D.Step(5463); goto B5463 end;
  B5463:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 3;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) - (2));
    if (v5<0) or (v5>99) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(v5))] := 2;
    D.ResultWord(89);
    PC := 5483;
    D.Invoke(D.Target(3),1);
    Exit;
  B5483:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(5618); goto B5618 end else begin D.Step(5495); goto B5495 end;
  B5495:
    D.ResultWord(91);
    PC := 5500;
    D.Invoke(D.Target(3),1);
    Exit;
  B5500:
    begin D.Step(5618); goto B5618 end;
  B5502:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) - (2));
    if (v5<0) or (v5>99) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(v5))] := 1;
    D.ResultWord(88);
    PC := 5522;
    D.Invoke(D.Target(3),1);
    Exit;
  B5522:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(5618); goto B5618 end else begin D.Step(5534); goto B5534 end;
  B5534:
    D.ResultWord(90);
    PC := 5539;
    D.Invoke(D.Target(3),1);
    Exit;
  B5539:
    begin D.Step(5618); goto B5618 end;
  B5541:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5561); goto B5561 end else begin D.Step(5553); goto B5553 end;
  B5553:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 2;
    begin D.Step(5618); goto B5618 end;
  B5561:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(5581); goto B5581 end else begin D.Step(5573); goto B5573 end;
  B5573:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 3;
    begin D.Step(5618); goto B5618 end;
  B5581:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>99) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(v5))] := 1;
    D.ResultWord(88);
    PC := 5601;
    D.Invoke(D.Target(3),1);
    Exit;
  B5601:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(5618); goto B5618 end else begin D.Step(5613); goto B5613 end;
  B5613:
    D.ResultWord(90);
    PC := 5618;
    D.Invoke(D.Target(3),1);
    Exit;
  B5618:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5621;
    D.Enter(5,D.Frame^);
    Exit;
  B5621:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B5622, B5638, B5639, B5642, B5643, B5649, B5654, B5659, B5665, B5668, B5670, B5700, B5708, B5714, B5720, B5722, B5725;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      5622: goto B5622;
      5638: goto B5638;
      5639: goto B5639;
      5642: goto B5642;
      5643: goto B5643;
      5649: goto B5649;
      5654: goto B5654;
      5659: goto B5659;
      5665: goto B5665;
      5668: goto B5668;
      5670: goto B5670;
      5700: goto B5700;
      5708: goto B5708;
      5714: goto B5714;
      5720: goto B5720;
      5722: goto B5722;
      5725: goto B5725;
    else D.Trap('invalid continuation') end;
  B5622:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(5643); goto B5643 end else begin D.Step(5638); goto B5638 end;
  B5638:
    PC := 5639;
    D.Enter(10,D.Frame^);
    Exit;
  B5639:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5642;
    D.Enter(44,D.Frame^);
    Exit;
  B5642:
    D.ReturnFrame();
    Exit;
  B5643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(5659); goto B5659 end else begin D.Step(5649); goto B5649 end;
  B5649:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5654;
    D.Invoke(D.Target(7),2);
    Exit;
  B5654:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5659;
    D.Invoke(D.Target(5),4);
    Exit;
  B5659:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(5668); goto B5668 end else begin D.Step(5665); goto B5665 end;
  B5665:
    D.Trap('TRAP 72');
    Exit;
  B5668:
    D.ResultWord(1);
    PC := 5670;
    D.Enter(1,D.Frame^);
    Exit;
  B5670:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>6) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>99) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    D.Words[D.Check(Int64(v3)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+1)] := 1;
    v9 := D.Words[D.Global(5)];
    v10 := D.Words[D.Global(4)];
    v11 := LongInt(Int64(v10) - (1));
    if (v11<0) or (v11>99) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v9)+(v11))];
    v13 := Ord(v12 = 1);
    if v13=0 then begin D.Step(5708); goto B5708 end else begin D.Step(5700); goto B5700 end;
  B5700:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 2;
    begin D.Step(5714); goto B5714 end;
  B5708:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 3;
    begin D.Step(5714); goto B5714 end;
  B5714:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(5722); goto B5722 end else begin D.Step(5720); goto B5720 end;
  B5720:
    PC := 5722;
    D.Enter(45,D.Frame^);
    Exit;
  B5722:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5725;
    D.Enter(5,D.Frame^);
    Exit;
  B5725:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B5726, B5735, B5747, B5750, B5752, B5778, B5786, B5794, B5800, B5803, B5817, B5820;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5726: goto B5726;
      5735: goto B5735;
      5747: goto B5747;
      5750: goto B5750;
      5752: goto B5752;
      5778: goto B5778;
      5786: goto B5786;
      5794: goto B5794;
      5800: goto B5800;
      5803: goto B5803;
      5817: goto B5817;
      5820: goto B5820;
    else D.Trap('invalid continuation') end;
  B5726:
    D.SaveValues();
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5794); goto B5794 end else begin D.Step(5735); goto B5735 end;
  B5735:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(5750); goto B5750 end else begin D.Step(5747); goto B5747 end;
  B5747:
    D.Trap('TRAP 72');
    Exit;
  B5750:
    D.ResultWord(1);
    PC := 5752;
    D.Enter(1,D.Frame^);
    Exit;
  B5752:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>6) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+1)] := 2;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Global(5)];
    v9 := D.Words[D.Global(4)];
    v10 := LongInt(Int64(v9) - (1));
    if (v10<0) or (v10>99) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v10))];
    v12 := Ord(v11 = 1);
    if v12=0 then begin D.Step(5786); goto B5786 end else begin D.Step(5778); goto B5778 end;
  B5778:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+3)] := 2;
    begin D.Step(5817); goto B5817 end;
  B5786:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+3)] := 3;
    begin D.Step(5817); goto B5817 end;
  B5794:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(5803); goto B5803 end else begin D.Step(5800); goto B5800 end;
  B5800:
    D.Trap('TRAP 72');
    Exit;
  B5803:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>6) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+1)] := 3;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    begin D.Step(5817); goto B5817 end;
  B5817:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5820;
    D.Enter(5,D.Frame^);
    Exit;
  B5820:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B5821, B5830, B5831, B5833, B5839, B5840, B5843;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5821: goto B5821;
      5830: goto B5830;
      5831: goto B5831;
      5833: goto B5833;
      5839: goto B5839;
      5840: goto B5840;
      5843: goto B5843;
    else D.Trap('invalid continuation') end;
  B5821:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5831); goto B5831 end else begin D.Step(5830); goto B5830 end;
  B5830:
    D.ReturnFrame();
    Exit;
  B5831:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5833;
    D.Enter(2,D.Frame^);
    Exit;
  B5833:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(5840); goto B5840 end else begin D.Step(5839); goto B5839 end;
  B5839:
    PC := 5840;
    D.Enter(10,D.Frame^);
    Exit;
  B5840:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 5843;
    D.Enter(6,D.Frame^);
    Exit;
  B5843:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B5844, B5848;
  var v1, v2: LongInt;
  begin
    case PC of
      5844: goto B5844;
      5848: goto B5848;
    else D.Trap('invalid continuation') end;
  B5844:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 5848;
    D.Enter(7,D.Frame^);
    Exit;
  B5848:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B5852, B5866, B5872, B5876, B5878, B5894, B5895, B5899, B5902;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5852: goto B5852;
      5866: goto B5866;
      5872: goto B5872;
      5876: goto B5876;
      5878: goto B5878;
      5894: goto B5894;
      5895: goto B5895;
      5899: goto B5899;
      5902: goto B5902;
    else D.Trap('invalid continuation') end;
  B5852:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6 = 3);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(5876); goto B5876 end end else begin D.Step(5866); goto B5866 end;
  B5866:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 8);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5876); goto B5876 end end else begin D.Step(5872); goto B5872 end;
  B5872:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 9);
    D.ResultWord(v3);
    begin D.Step(5876); goto B5876 end;
  B5876:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5895); goto B5895 end else begin D.Step(5878); goto B5878 end;
  B5878:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+1)] := 3;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5894;
    D.Enter(5,D.Frame^);
    Exit;
  B5894:
    D.ReturnFrame();
    Exit;
  B5895:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5899;
    D.Enter(18,D.Frame^);
    Exit;
  B5899:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5902;
    D.Enter(19,D.Frame^);
    Exit;
  B5902:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B5903, B5907;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      5903: goto B5903;
      5907: goto B5907;
    else D.Trap('invalid continuation') end;
  B5903:
    D.Reserve(2);
    D.ResultWord(2);
    PC := 5907;
    D.Enter(1,D.Frame^);
    Exit;
  B5907:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    if (v4<0) or (v4>2) then D.Trap('range');
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Global(5)];
    v9 := D.Words[D.Global(4)];
    v10 := LongInt(Int64(v9) - (2));
    if (v10<0) or (v10>99) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v10))];
    if (v11<0) or (v11>2) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v7))] := v11;
    v12 := D.Words[D.Global(5)];
    v13 := D.Words[D.Global(4)];
    v14 := LongInt(Int64(v13) - (2));
    if (v14<0) or (v14>99) then D.Trap('range');
    v15 := D.Words[D.Check(D.Frame^+4)];
    if (v15<0) or (v15>2) then D.Trap('range');
    D.Words[D.Check(Int64(v12)+(v14))] := v15;
    v16 := D.Words[D.Global(6)];
    v17 := D.Words[D.Global(4)];
    v18 := LongInt(Int64(v17) - (1));
    if (v18<0) or (v18>99) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v16)+(v18))];
    D.Words[D.Check(D.Frame^+5)] := v19;
    v20 := D.Words[D.Global(6)];
    v21 := D.Words[D.Global(4)];
    v22 := LongInt(Int64(v21) - (1));
    if (v22<0) or (v22>99) then D.Trap('range');
    v23 := D.Words[D.Global(6)];
    v24 := D.Words[D.Global(4)];
    v25 := LongInt(Int64(v24) - (2));
    if (v25<0) or (v25>99) then D.Trap('range');
    v26 := D.Words[D.Check(Int64(v23)+(v25))];
    D.Words[D.Check(Int64(v20)+(v22))] := v26;
    v27 := D.Words[D.Global(6)];
    v28 := D.Words[D.Global(4)];
    v29 := LongInt(Int64(v28) - (2));
    if (v29<0) or (v29>99) then D.Trap('range');
    v30 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v27)+(v29))] := v30;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B5982, B5994, B6006, B6021, B6024, B6029, B6034, B6036, B6041, B6046, B6048, B6052, B6057, B6059, B6060, B6063, B6065, B6080, B6083, B6088, B6093, B6095, B6100, B6105, B6107, B6111, B6116, B6118, B6119, B6122, B6130, B6133;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5982: goto B5982;
      5994: goto B5994;
      6006: goto B6006;
      6021: goto B6021;
      6024: goto B6024;
      6029: goto B6029;
      6034: goto B6034;
      6036: goto B6036;
      6041: goto B6041;
      6046: goto B6046;
      6048: goto B6048;
      6052: goto B6052;
      6057: goto B6057;
      6059: goto B6059;
      6060: goto B6060;
      6063: goto B6063;
      6065: goto B6065;
      6080: goto B6080;
      6083: goto B6083;
      6088: goto B6088;
      6093: goto B6093;
      6095: goto B6095;
      6100: goto B6100;
      6105: goto B6105;
      6107: goto B6107;
      6111: goto B6111;
      6116: goto B6116;
      6118: goto B6118;
      6119: goto B6119;
      6122: goto B6122;
      6130: goto B6130;
      6133: goto B6133;
    else D.Trap('invalid continuation') end;
  B5982:
    D.Reserve(2);
    v1 := D.Pool()+96;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+100;
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.ResultWord(1);
    PC := 5994;
    D.Enter(1,D.Frame^);
    Exit;
  B5994:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(6065); goto B6065 end else begin D.Step(6006); goto B6006 end;
  B6006:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(6059); goto B6059 end else begin D.Step(6021); goto B6021 end;
  B6021:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6024:
    D.ResultWord(34);
    PC := 6029;
    D.Invoke(D.Target(3),1);
    Exit;
  B6029:
    D.ResultWord(192);
    PC := 6034;
    D.Invoke(D.Target(3),1);
    Exit;
  B6034:
    begin D.Step(6122); goto B6122 end;
  B6036:
    D.ResultWord(35);
    PC := 6041;
    D.Invoke(D.Target(3),1);
    Exit;
  B6041:
    D.ResultWord(192);
    PC := 6046;
    D.Invoke(D.Target(3),1);
    Exit;
  B6046:
    begin D.Step(6122); goto B6122 end;
  B6048:
    D.ResultWord(11);
    PC := 6052;
    D.Invoke(D.Target(3),1);
    Exit;
  B6052:
    D.ResultWord(194);
    PC := 6057;
    D.Invoke(D.Target(3),1);
    Exit;
  B6057:
    begin D.Step(6122); goto B6122 end;
  B6059:
    v1 := D.Argument();
    begin D.Step(6060); goto B6060 end;
  B6060:
    D.Trap('TRAP 69');
    Exit;
  B6063:
    begin D.Step(6122); goto B6122 end;
  B6065:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(6118); goto B6118 end else begin D.Step(6080); goto B6080 end;
  B6080:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6083:
    D.ResultWord(34);
    PC := 6088;
    D.Invoke(D.Target(3),1);
    Exit;
  B6088:
    D.ResultWord(201);
    PC := 6093;
    D.Invoke(D.Target(3),1);
    Exit;
  B6093:
    begin D.Step(6122); goto B6122 end;
  B6095:
    D.ResultWord(35);
    PC := 6100;
    D.Invoke(D.Target(3),1);
    Exit;
  B6100:
    D.ResultWord(201);
    PC := 6105;
    D.Invoke(D.Target(3),1);
    Exit;
  B6105:
    begin D.Step(6122); goto B6122 end;
  B6107:
    D.ResultWord(11);
    PC := 6111;
    D.Invoke(D.Target(3),1);
    Exit;
  B6111:
    D.ResultWord(203);
    PC := 6116;
    D.Invoke(D.Target(3),1);
    Exit;
  B6116:
    begin D.Step(6122); goto B6122 end;
  B6118:
    v1 := D.Argument();
    begin D.Step(6119); goto B6119 end;
  B6119:
    D.Trap('TRAP 69');
    Exit;
  B6122:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(6133); goto B6133 end else begin D.Step(6130); goto B6130 end;
  B6130:
    D.Trap('TRAP 72');
    Exit;
  B6133:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B6134, B6139, B6151, B6157, B6161, B6166, B6170;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6134: goto B6134;
      6139: goto B6139;
      6151: goto B6151;
      6157: goto B6157;
      6161: goto B6161;
      6166: goto B6166;
      6170: goto B6170;
    else D.Trap('invalid continuation') end;
  B6134:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(1);
    PC := 6139;
    D.Enter(1,D.Frame^);
    Exit;
  B6139:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(6157); goto B6157 end else begin D.Step(6151); goto B6151 end;
  B6151:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(6161); goto B6161 end;
  B6157:
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 3;
    begin D.Step(6161); goto B6161 end;
  B6161:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6166;
    D.Enter(34,D.Frame^);
    Exit;
  B6166:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6170;
    D.Enter(36,D.Frame^);
    Exit;
  B6170:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B6171, B6176, B6188, B6194, B6198, B6203, B6207;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6171: goto B6171;
      6176: goto B6176;
      6188: goto B6188;
      6194: goto B6194;
      6198: goto B6198;
      6203: goto B6203;
      6207: goto B6207;
    else D.Trap('invalid continuation') end;
  B6171:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(1);
    PC := 6176;
    D.Enter(1,D.Frame^);
    Exit;
  B6176:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(6194); goto B6194 end else begin D.Step(6188); goto B6188 end;
  B6188:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(6198); goto B6198 end;
  B6194:
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 3;
    begin D.Step(6198); goto B6198 end;
  B6198:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6203;
    D.Enter(35,D.Frame^);
    Exit;
  B6203:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6207;
    D.Enter(37,D.Frame^);
    Exit;
  B6207:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B6208, B6224, B6228, B6229, B6231, B6243, B6249, B6253, B6278, B6281, B6293, B6299, B6303, B6324, B6325, B6337, B6342, B6347, B6349, B6354, B6359, B6364, B6369, B6378, B6380, B6385, B6391, B6398, B6403, B6411, B6415, B6417, B6421, B6426, B6431, B6439, B6443, B6448, B6449, B6458, B6463, B6469, B6474, B6480, B6485, B6508, B6513, B6522, B6527, B6533, B6540, B6549, B6553, B6554, B6563, B6567, B6568, B6583, B6586, B6600, B6603, B6608, B6613, B6617, B6640, B6645, B6650, B6655, B6659, B6668, B6673, B6682, B6687, B6693, B6700, B6709, B6713, B6714, B6723, B6727, B6728, B6733, B6739, B6749, B6756, B6758, B6765, B6771, B6773, B6778, B6784, B6791, B6797, B6805, B6810, B6814;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      6208: goto B6208;
      6224: goto B6224;
      6228: goto B6228;
      6229: goto B6229;
      6231: goto B6231;
      6243: goto B6243;
      6249: goto B6249;
      6253: goto B6253;
      6278: goto B6278;
      6281: goto B6281;
      6293: goto B6293;
      6299: goto B6299;
      6303: goto B6303;
      6324: goto B6324;
      6325: goto B6325;
      6337: goto B6337;
      6342: goto B6342;
      6347: goto B6347;
      6349: goto B6349;
      6354: goto B6354;
      6359: goto B6359;
      6364: goto B6364;
      6369: goto B6369;
      6378: goto B6378;
      6380: goto B6380;
      6385: goto B6385;
      6391: goto B6391;
      6398: goto B6398;
      6403: goto B6403;
      6411: goto B6411;
      6415: goto B6415;
      6417: goto B6417;
      6421: goto B6421;
      6426: goto B6426;
      6431: goto B6431;
      6439: goto B6439;
      6443: goto B6443;
      6448: goto B6448;
      6449: goto B6449;
      6458: goto B6458;
      6463: goto B6463;
      6469: goto B6469;
      6474: goto B6474;
      6480: goto B6480;
      6485: goto B6485;
      6508: goto B6508;
      6513: goto B6513;
      6522: goto B6522;
      6527: goto B6527;
      6533: goto B6533;
      6540: goto B6540;
      6549: goto B6549;
      6553: goto B6553;
      6554: goto B6554;
      6563: goto B6563;
      6567: goto B6567;
      6568: goto B6568;
      6583: goto B6583;
      6586: goto B6586;
      6600: goto B6600;
      6603: goto B6603;
      6608: goto B6608;
      6613: goto B6613;
      6617: goto B6617;
      6640: goto B6640;
      6645: goto B6645;
      6650: goto B6650;
      6655: goto B6655;
      6659: goto B6659;
      6668: goto B6668;
      6673: goto B6673;
      6682: goto B6682;
      6687: goto B6687;
      6693: goto B6693;
      6700: goto B6700;
      6709: goto B6709;
      6713: goto B6713;
      6714: goto B6714;
      6723: goto B6723;
      6727: goto B6727;
      6728: goto B6728;
      6733: goto B6733;
      6739: goto B6739;
      6749: goto B6749;
      6756: goto B6756;
      6758: goto B6758;
      6765: goto B6765;
      6771: goto B6771;
      6773: goto B6773;
      6778: goto B6778;
      6784: goto B6784;
      6791: goto B6791;
      6797: goto B6797;
      6805: goto B6805;
      6810: goto B6810;
      6814: goto B6814;
    else D.Trap('invalid continuation') end;
  B6208:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+109;
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 2);
    if v6=0 then begin D.Step(6229); goto B6229 end else begin D.Step(6224); goto B6224 end;
  B6224:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 6228;
    D.Enter(46,D.Frame^);
    Exit;
  B6228:
    D.ReturnFrame();
    Exit;
  B6229:
    D.ResultWord(4);
    PC := 6231;
    D.Enter(2,D.Frame^);
    Exit;
  B6231:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(6249); goto B6249 end else begin D.Step(6243); goto B6243 end;
  B6243:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(6253); goto B6253 end;
  B6249:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(6253); goto B6253 end;
  B6253:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+4)] := 4;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v9) - (4));
    v11 := Ord((v10>=0) and (v10<=11));
    D.ResultWord(v10);
    if v11=0 then begin PC := 7100; Exit end else begin D.Step(6278); goto B6278 end;
  B6278:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6281:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,16 and 31);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.ExternalWord(D.Target(2),14);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(6299); goto B6299 end else begin D.Step(6293); goto B6293 end;
  B6293:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (12 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6303); goto B6303 end;
  B6299:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6303); goto B6303 end;
  B6303:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (65535);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := v4 and (65535);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Cardinal(v6) shl (16 and 31));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v7) + (v8));
    D.ResultWord(v9);
    PC := 6324;
    D.Enter(29,D.Frame^);
    Exit;
  B6324:
    D.ReturnFrame();
    Exit;
  B6325:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(6349); goto B6349 end else begin D.Step(6337); goto B6337 end;
  B6337:
    D.ResultWord(184);
    PC := 6342;
    D.Invoke(D.Target(3),1);
    Exit;
  B6342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 6347;
    D.Invoke(D.Target(3),2);
    Exit;
  B6347:
    begin D.Step(6359); goto B6359 end;
  B6349:
    D.ResultWord(185);
    PC := 6354;
    D.Invoke(D.Target(3),1);
    Exit;
  B6354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 6359;
    D.Invoke(D.Target(3),2);
    Exit;
  B6359:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6380); goto B6380 end else begin D.Step(6364); goto B6364 end;
  B6364:
    D.ResultWord(140);
    PC := 6369;
    D.Invoke(D.Target(3),1);
    Exit;
  B6369:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 6378;
    D.Invoke(D.Target(3),1);
    Exit;
  B6378:
    begin D.Step(6443); goto B6443 end;
  B6380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 6385;
    D.Invoke(D.Target(4),7);
    Exit;
  B6385:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(6417); goto B6417 end else begin D.Step(6391); goto B6391 end;
  B6391:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 65534);
    if v2=0 then begin D.Step(6417); goto B6417 end else begin D.Step(6398); goto B6398 end;
  B6398:
    D.ResultWord(139);
    PC := 6403;
    D.Invoke(D.Target(3),1);
    Exit;
  B6403:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 6411;
    D.Invoke(D.Target(3),1);
    Exit;
  B6411:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6415;
    D.Invoke(D.Target(3),2);
    Exit;
  B6415:
    begin D.Step(6443); goto B6443 end;
  B6417:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 6421;
    D.Enter(40,D.Frame^);
    Exit;
  B6421:
    D.ResultWord(38);
    PC := 6426;
    D.Invoke(D.Target(3),1);
    Exit;
  B6426:
    D.ResultWord(139);
    PC := 6431;
    D.Invoke(D.Target(3),1);
    Exit;
  B6431:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 6439;
    D.Invoke(D.Target(3),1);
    Exit;
  B6439:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6443;
    D.Invoke(D.Target(3),2);
    Exit;
  B6443:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6448;
    D.Enter(36,D.Frame^);
    Exit;
  B6448:
    D.ReturnFrame();
    Exit;
  B6449:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 12);
    if v5=0 then begin D.Step(6463); goto B6463 end else begin D.Step(6458); goto B6458 end;
  B6458:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6463;
    D.Enter(9,D.Frame^);
    Exit;
  B6463:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(6474); goto B6474 end else begin D.Step(6469); goto B6469 end;
  B6469:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6474;
    D.Enter(9,D.Frame^);
    Exit;
  B6474:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 14);
    if v3=0 then begin D.Step(6485); goto B6485 end else begin D.Step(6480); goto B6480 end;
  B6480:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6485;
    D.Enter(9,D.Frame^);
    Exit;
  B6485:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (65535);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.ExternalWord(D.Target(4),11);
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.ExternalWord(D.Target(4),12);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Check(Int64(v5)+Int64(v7)*7);
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := Ord(v4 = v10);
    if v11=0 then begin D.Step(6568); goto B6568 end else begin D.Step(6508); goto B6508 end;
  B6508:
    D.ResultWord(140);
    PC := 6513;
    D.Invoke(D.Target(3),1);
    Exit;
  B6513:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 6522;
    D.Invoke(D.Target(3),1);
    Exit;
  B6522:
    D.ResultWord(141);
    PC := 6527;
    D.Invoke(D.Target(3),1);
    Exit;
  B6527:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 128);
    if v2=0 then begin D.Step(6554); goto B6554 end else begin D.Step(6533); goto B6533 end;
  B6533:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 65408);
    if v2=0 then begin D.Step(6554); goto B6554 end else begin D.Step(6540); goto B6540 end;
  B6540:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(134) + (v2));
    D.ResultWord(v3);
    PC := 6549;
    D.Invoke(D.Target(3),1);
    Exit;
  B6549:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6553;
    D.Invoke(D.Target(3),2);
    Exit;
  B6553:
    D.ReturnFrame();
    Exit;
  B6554:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(70) + (v2));
    D.ResultWord(v3);
    PC := 6563;
    D.Invoke(D.Target(3),1);
    Exit;
  B6563:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6567;
    D.Invoke(D.Target(3),1);
    Exit;
  B6567:
    D.ReturnFrame();
    Exit;
  B6568:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(6586); goto B6586 end else begin D.Step(6583); goto B6583 end;
  B6583:
    D.Trap('TRAP 72');
    Exit;
  B6586:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=0 then begin D.Step(6603); goto B6603 end else begin D.Step(6600); goto B6600 end;
  B6600:
    D.Trap('TRAP 72');
    Exit;
  B6603:
    D.ResultWord(139);
    PC := 6608;
    D.Invoke(D.Target(3),1);
    Exit;
  B6608:
    D.ResultWord(118);
    PC := 6613;
    D.Invoke(D.Target(3),1);
    Exit;
  B6613:
    D.ResultWord(4);
    PC := 6617;
    D.Invoke(D.Target(3),1);
    Exit;
  B6617:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.ExternalWord(D.Target(4),11);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(4),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*7);
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Check(D.Frame^+12)] := v9;
    v10 := Ord(v3 <= v9);
    if v10=0 then begin D.Step(6668); goto B6668 end else begin D.Step(6640); goto B6640 end;
  B6640:
    D.ResultWord(54);
    PC := 6645;
    D.Invoke(D.Target(3),1);
    Exit;
  B6645:
    D.ResultWord(139);
    PC := 6650;
    D.Invoke(D.Target(3),1);
    Exit;
  B6650:
    D.ResultWord(116);
    PC := 6655;
    D.Invoke(D.Target(3),1);
    Exit;
  B6655:
    D.ResultWord(4);
    PC := 6659;
    D.Invoke(D.Target(3),1);
    Exit;
  B6659:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6640); goto B6640 end else begin D.Step(6668); goto B6668 end;
  B6668:
    D.ResultWord(140);
    PC := 6673;
    D.Invoke(D.Target(3),1);
    Exit;
  B6673:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 6682;
    D.Invoke(D.Target(3),1);
    Exit;
  B6682:
    D.ResultWord(141);
    PC := 6687;
    D.Invoke(D.Target(3),1);
    Exit;
  B6687:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 128);
    if v2=0 then begin D.Step(6714); goto B6714 end else begin D.Step(6693); goto B6693 end;
  B6693:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 65408);
    if v2=0 then begin D.Step(6714); goto B6714 end else begin D.Step(6700); goto B6700 end;
  B6700:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(132) + (v2));
    D.ResultWord(v3);
    PC := 6709;
    D.Invoke(D.Target(3),1);
    Exit;
  B6709:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6713;
    D.Invoke(D.Target(3),2);
    Exit;
  B6713:
    D.ReturnFrame();
    Exit;
  B6714:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(68) + (v2));
    D.ResultWord(v3);
    PC := 6723;
    D.Invoke(D.Target(3),1);
    Exit;
  B6723:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6727;
    D.Invoke(D.Target(3),1);
    Exit;
  B6727:
    D.ReturnFrame();
    Exit;
  B6728:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6773); goto B6773 end else begin D.Step(6733); goto B6733 end;
  B6733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(6758); goto B6758 end else begin D.Step(6739); goto B6739 end;
  B6739:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 65536);
    if v3=0 then begin D.Step(6758); goto B6758 end else begin D.Step(6749); goto B6749 end;
  B6749:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 6756;
    D.Enter(30,D.Frame^);
    Exit;
  B6756:
    begin PC := 6928; Exit end;
  B6758:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    PC := 6765;
    D.Enter(40,D.Frame^);
    Exit;
  B6765:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 6771;
    D.Enter(30,D.Frame^);
    Exit;
  B6771:
    begin PC := 6928; Exit end;
  B6773:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 6778;
    D.Invoke(D.Target(4),7);
    Exit;
  B6778:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin PC := 6856; Exit end else begin D.Step(6784); goto B6784 end;
  B6784:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 65534);
    if v2=0 then begin PC := 6856; Exit end else begin D.Step(6791); goto B6791 end;
  B6791:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin PC := 6827; Exit end else begin D.Step(6797); goto B6797 end;
  B6797:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <= 65532);
    if v3=0 then begin PC := 6827; Exit end else begin D.Step(6805); goto B6805 end;
  B6805:
    D.ResultWord(142);
    PC := 6810;
    D.Invoke(D.Target(3),1);
    Exit;
  B6810:
    D.ResultWord(6);
    PC := 6814;
    D.Invoke(D.Target(3),1);
    Exit;
  B6814:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6818;
    D.Invoke(D.Target(3),2);
    Exit;
  end;
  procedure Routine21_1;
  label B6818, B6825, B6827, B6832, B6837, B6841, B6848, B6854, B6856, B6860, B6865, B6871, B6879, B6884, B6888, B6892, B6899, B6901, B6906, B6911, B6915, B6922, B6928, B6932, B6933, B6939, B6942, B6951, B6956, B6973, B6983, B6985, B7000, B7003, B7017, B7020, B7025, B7030, B7034, B7057, B7062, B7067, B7072, B7076, B7085, B7095, B7099, B7100, B7115, B7122;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6818: goto B6818;
      6825: goto B6825;
      6827: goto B6827;
      6832: goto B6832;
      6837: goto B6837;
      6841: goto B6841;
      6848: goto B6848;
      6854: goto B6854;
      6856: goto B6856;
      6860: goto B6860;
      6865: goto B6865;
      6871: goto B6871;
      6879: goto B6879;
      6884: goto B6884;
      6888: goto B6888;
      6892: goto B6892;
      6899: goto B6899;
      6901: goto B6901;
      6906: goto B6906;
      6911: goto B6911;
      6915: goto B6915;
      6922: goto B6922;
      6928: goto B6928;
      6932: goto B6932;
      6933: goto B6933;
      6939: goto B6939;
      6942: goto B6942;
      6951: goto B6951;
      6956: goto B6956;
      6973: goto B6973;
      6983: goto B6983;
      6985: goto B6985;
      7000: goto B7000;
      7003: goto B7003;
      7017: goto B7017;
      7020: goto B7020;
      7025: goto B7025;
      7030: goto B7030;
      7034: goto B7034;
      7057: goto B7057;
      7062: goto B7062;
      7067: goto B7067;
      7072: goto B7072;
      7076: goto B7076;
      7085: goto B7085;
      7095: goto B7095;
      7099: goto B7099;
      7100: goto B7100;
      7115: goto B7115;
      7122: goto B7122;
    else D.Trap('invalid continuation') end;
  B6818:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 6825;
    D.Enter(30,D.Frame^);
    Exit;
  B6825:
    begin D.Step(6928); goto B6928 end;
  B6827:
    D.ResultWord(139);
    PC := 6832;
    D.Invoke(D.Target(3),1);
    Exit;
  B6832:
    D.ResultWord(54);
    PC := 6837;
    D.Invoke(D.Target(3),1);
    Exit;
  B6837:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6841;
    D.Invoke(D.Target(3),2);
    Exit;
  B6841:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    PC := 6848;
    D.Enter(39,D.Frame^);
    Exit;
  B6848:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 6854;
    D.Enter(30,D.Frame^);
    Exit;
  B6854:
    begin D.Step(6928); goto B6928 end;
  B6856:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 6860;
    D.Enter(40,D.Frame^);
    Exit;
  B6860:
    D.ResultWord(38);
    PC := 6865;
    D.Invoke(D.Target(3),1);
    Exit;
  B6865:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(6901); goto B6901 end else begin D.Step(6871); goto B6871 end;
  B6871:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <= 65532);
    if v3=0 then begin D.Step(6901); goto B6901 end else begin D.Step(6879); goto B6879 end;
  B6879:
    D.ResultWord(142);
    PC := 6884;
    D.Invoke(D.Target(3),1);
    Exit;
  B6884:
    D.ResultWord(6);
    PC := 6888;
    D.Invoke(D.Target(3),1);
    Exit;
  B6888:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6892;
    D.Invoke(D.Target(3),2);
    Exit;
  B6892:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 6899;
    D.Enter(30,D.Frame^);
    Exit;
  B6899:
    begin D.Step(6928); goto B6928 end;
  B6901:
    D.ResultWord(139);
    PC := 6906;
    D.Invoke(D.Target(3),1);
    Exit;
  B6906:
    D.ResultWord(54);
    PC := 6911;
    D.Invoke(D.Target(3),1);
    Exit;
  B6911:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6915;
    D.Invoke(D.Target(3),2);
    Exit;
  B6915:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    PC := 6922;
    D.Enter(39,D.Frame^);
    Exit;
  B6922:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 6928;
    D.Enter(30,D.Frame^);
    Exit;
  B6928:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 6932;
    D.Enter(46,D.Frame^);
    Exit;
  B6932:
    D.ReturnFrame();
    Exit;
  B6933:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(6942); goto B6942 end else begin D.Step(6939); goto B6939 end;
  B6939:
    D.Trap('TRAP 72');
    Exit;
  B6942:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 15);
    if v5=0 then begin D.Step(6956); goto B6956 end else begin D.Step(6951); goto B6951 end;
  B6951:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6956;
    D.Enter(9,D.Frame^);
    Exit;
  B6956:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(4),11);
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.ExternalWord(D.Target(4),12);
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Check(Int64(v3)+Int64(v5)*7);
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := Ord(v2 = v8);
    if v9=0 then begin D.Step(6985); goto B6985 end else begin D.Step(6973); goto B6973 end;
  B6973:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := v2 and (65535);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2);
    D.ResultWord(v3);
    PC := 6983;
    D.Enter(30,D.Frame^);
    Exit;
  B6983:
    begin D.Step(7095); goto B7095 end;
  B6985:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(7003); goto B7003 end else begin D.Step(7000); goto B7000 end;
  B7000:
    D.Trap('TRAP 72');
    Exit;
  B7003:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=0 then begin D.Step(7020); goto B7020 end else begin D.Step(7017); goto B7017 end;
  B7017:
    D.Trap('TRAP 72');
    Exit;
  B7020:
    D.ResultWord(139);
    PC := 7025;
    D.Invoke(D.Target(3),1);
    Exit;
  B7025:
    D.ResultWord(118);
    PC := 7030;
    D.Invoke(D.Target(3),1);
    Exit;
  B7030:
    D.ResultWord(4);
    PC := 7034;
    D.Invoke(D.Target(3),1);
    Exit;
  B7034:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.ExternalWord(D.Target(4),11);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(4),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*7);
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Check(D.Frame^+12)] := v9;
    v10 := Ord(v3 <= v9);
    if v10=0 then begin D.Step(7085); goto B7085 end else begin D.Step(7057); goto B7057 end;
  B7057:
    D.ResultWord(54);
    PC := 7062;
    D.Invoke(D.Target(3),1);
    Exit;
  B7062:
    D.ResultWord(139);
    PC := 7067;
    D.Invoke(D.Target(3),1);
    Exit;
  B7067:
    D.ResultWord(116);
    PC := 7072;
    D.Invoke(D.Target(3),1);
    Exit;
  B7072:
    D.ResultWord(4);
    PC := 7076;
    D.Invoke(D.Target(3),1);
    Exit;
  B7076:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7057); goto B7057 end else begin D.Step(7085); goto B7085 end;
  B7085:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := v2 and (65535);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2);
    D.ResultWord(v3);
    PC := 7095;
    D.Enter(30,D.Frame^);
    Exit;
  B7095:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 7099;
    D.Enter(46,D.Frame^);
    Exit;
  B7099:
    D.ReturnFrame();
    Exit;
  B7100:
    v1 := D.Argument();
    v2 := D.Pool()+104;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Store(v5);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 7115;
    D.Invoke(D.Target(8),5);
    Exit;
  B7115:
    D.Release(1);
    D.ResultWord(80);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B7122:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B7123, B7131, B7143, B7149, B7153, B7168, B7171, B7176, B7185, B7186, B7191, B7200, B7201, B7206, B7215, B7220, B7229, B7234, B7243, B7247, B7248, B7249, B7252;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7123: goto B7123;
      7131: goto B7131;
      7143: goto B7143;
      7149: goto B7149;
      7153: goto B7153;
      7168: goto B7168;
      7171: goto B7171;
      7176: goto B7176;
      7185: goto B7185;
      7186: goto B7186;
      7191: goto B7191;
      7200: goto B7200;
      7201: goto B7201;
      7206: goto B7206;
      7215: goto B7215;
      7220: goto B7220;
      7229: goto B7229;
      7234: goto B7234;
      7243: goto B7243;
      7247: goto B7247;
      7248: goto B7248;
      7249: goto B7249;
      7252: goto B7252;
    else D.Trap('invalid continuation') end;
  B7123:
    D.Reserve(3);
    v1 := D.Pool()+121;
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(1);
    PC := 7131;
    D.Enter(1,D.Frame^);
    Exit;
  B7131:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(7149); goto B7149 end else begin D.Step(7143); goto B7143 end;
  B7143:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 2;
    begin D.Step(7153); goto B7153 end;
  B7149:
    D.Words[D.Check(D.Frame^+4)] := 1;
    D.Words[D.Check(D.Frame^+5)] := 3;
    begin D.Step(7153); goto B7153 end;
  B7153:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(7248); goto B7248 end else begin D.Step(7168); goto B7168 end;
  B7168:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7171:
    D.ResultWord(246);
    PC := 7176;
    D.Invoke(D.Target(3),1);
    Exit;
  B7176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 7185;
    D.Invoke(D.Target(3),1);
    Exit;
  B7185:
    D.ReturnFrame();
    Exit;
  B7186:
    D.ResultWord(247);
    PC := 7191;
    D.Invoke(D.Target(3),1);
    Exit;
  B7191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 7200;
    D.Invoke(D.Target(3),1);
    Exit;
  B7200:
    D.ReturnFrame();
    Exit;
  B7201:
    D.ResultWord(247);
    PC := 7206;
    D.Invoke(D.Target(3),1);
    Exit;
  B7206:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 7215;
    D.Invoke(D.Target(3),1);
    Exit;
  B7215:
    D.ResultWord(247);
    PC := 7220;
    D.Invoke(D.Target(3),1);
    Exit;
  B7220:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 7229;
    D.Invoke(D.Target(3),1);
    Exit;
  B7229:
    D.ResultWord(131);
    PC := 7234;
    D.Invoke(D.Target(3),1);
    Exit;
  B7234:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 7243;
    D.Invoke(D.Target(3),1);
    Exit;
  B7243:
    D.ResultWord(0);
    PC := 7247;
    D.Invoke(D.Target(3),1);
    Exit;
  B7247:
    D.ReturnFrame();
    Exit;
  B7248:
    v1 := D.Argument();
    begin D.Step(7249); goto B7249 end;
  B7249:
    D.Trap('TRAP 69');
    Exit;
  B7252:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B7253, B7262, B7274, B7280, B7284, B7299, B7302, B7313, B7318, B7327, B7336, B7337, B7348, B7353, B7362, B7371, B7372, B7378, B7383, B7394, B7398, B7403, B7405, B7410, B7414, B7419, B7430, B7435, B7444, B7449, B7458, B7467, B7468, B7469, B7472;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7253: goto B7253;
      7262: goto B7262;
      7274: goto B7274;
      7280: goto B7280;
      7284: goto B7284;
      7299: goto B7299;
      7302: goto B7302;
      7313: goto B7313;
      7318: goto B7318;
      7327: goto B7327;
      7336: goto B7336;
      7337: goto B7337;
      7348: goto B7348;
      7353: goto B7353;
      7362: goto B7362;
      7371: goto B7371;
      7372: goto B7372;
      7378: goto B7378;
      7383: goto B7383;
      7394: goto B7394;
      7398: goto B7398;
      7403: goto B7403;
      7405: goto B7405;
      7410: goto B7410;
      7414: goto B7414;
      7419: goto B7419;
      7430: goto B7430;
      7435: goto B7435;
      7444: goto B7444;
      7449: goto B7449;
      7458: goto B7458;
      7467: goto B7467;
      7468: goto B7468;
      7469: goto B7469;
      7472: goto B7472;
    else D.Trap('invalid continuation') end;
  B7253:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+125;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.ResultWord(1);
    PC := 7262;
    D.Enter(1,D.Frame^);
    Exit;
  B7262:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(7280); goto B7280 end else begin D.Step(7274); goto B7274 end;
  B7274:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(7284); goto B7284 end;
  B7280:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(7284); goto B7284 end;
  B7284:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(7468); goto B7468 end else begin D.Step(7299); goto B7299 end;
  B7299:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7302:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7472); goto B7472 end else begin D.Step(7313); goto B7313 end;
  B7313:
    D.ResultWord(208);
    PC := 7318;
    D.Invoke(D.Target(3),1);
    Exit;
  B7318:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 7327;
    D.Invoke(D.Target(3),1);
    Exit;
  B7327:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7313); goto B7313 end else begin D.Step(7336); goto B7336 end;
  B7336:
    D.ReturnFrame();
    Exit;
  B7337:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7472); goto B7472 end else begin D.Step(7348); goto B7348 end;
  B7348:
    D.ResultWord(209);
    PC := 7353;
    D.Invoke(D.Target(3),1);
    Exit;
  B7353:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 7362;
    D.Invoke(D.Target(3),1);
    Exit;
  B7362:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7348); goto B7348 end else begin D.Step(7371); goto B7371 end;
  B7371:
    D.ReturnFrame();
    Exit;
  B7372:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 16);
    if v2=0 then begin D.Step(7419); goto B7419 end else begin D.Step(7378); goto B7378 end;
  B7378:
    D.ResultWord(139);
    PC := 7383;
    D.Invoke(D.Target(3),1);
    Exit;
  B7383:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 7394;
    D.Invoke(D.Target(3),1);
    Exit;
  B7394:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7405); goto B7405 end else begin D.Step(7398); goto B7398 end;
  B7398:
    D.ResultWord(184);
    PC := 7403;
    D.Invoke(D.Target(3),1);
    Exit;
  B7403:
    begin D.Step(7410); goto B7410 end;
  B7405:
    D.ResultWord(185);
    PC := 7410;
    D.Invoke(D.Target(3),1);
    Exit;
  B7410:
    D.ResultWord(0);
    PC := 7414;
    D.Invoke(D.Target(3),2);
    Exit;
  B7414:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (16));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(7419); goto B7419 end;
  B7419:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7472); goto B7472 end else begin D.Step(7430); goto B7430 end;
  B7430:
    D.ResultWord(209);
    PC := 7435;
    D.Invoke(D.Target(3),1);
    Exit;
  B7435:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 7444;
    D.Invoke(D.Target(3),1);
    Exit;
  B7444:
    D.ResultWord(209);
    PC := 7449;
    D.Invoke(D.Target(3),1);
    Exit;
  B7449:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 7458;
    D.Invoke(D.Target(3),1);
    Exit;
  B7458:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7430); goto B7430 end else begin D.Step(7467); goto B7467 end;
  B7467:
    D.ReturnFrame();
    Exit;
  B7468:
    v1 := D.Argument();
    begin D.Step(7469); goto B7469 end;
  B7469:
    D.Trap('TRAP 69');
    Exit;
  B7472:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B7473, B7482, B7494, B7500, B7504, B7519, B7522, B7533, B7538, B7547, B7556, B7557, B7568, B7573, B7582, B7591, B7592, B7598, B7602, B7607, B7618, B7623, B7628, B7639, B7644, B7653, B7658, B7667, B7676, B7677, B7678, B7681;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7473: goto B7473;
      7482: goto B7482;
      7494: goto B7494;
      7500: goto B7500;
      7504: goto B7504;
      7519: goto B7519;
      7522: goto B7522;
      7533: goto B7533;
      7538: goto B7538;
      7547: goto B7547;
      7556: goto B7556;
      7557: goto B7557;
      7568: goto B7568;
      7573: goto B7573;
      7582: goto B7582;
      7591: goto B7591;
      7592: goto B7592;
      7598: goto B7598;
      7602: goto B7602;
      7607: goto B7607;
      7618: goto B7618;
      7623: goto B7623;
      7628: goto B7628;
      7639: goto B7639;
      7644: goto B7644;
      7653: goto B7653;
      7658: goto B7658;
      7667: goto B7667;
      7676: goto B7676;
      7677: goto B7677;
      7678: goto B7678;
      7681: goto B7681;
    else D.Trap('invalid continuation') end;
  B7473:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+129;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.ResultWord(1);
    PC := 7482;
    D.Enter(1,D.Frame^);
    Exit;
  B7482:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(7500); goto B7500 end else begin D.Step(7494); goto B7494 end;
  B7494:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(7504); goto B7504 end;
  B7500:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(7504); goto B7504 end;
  B7504:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(7677); goto B7677 end else begin D.Step(7519); goto B7519 end;
  B7519:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7522:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7681); goto B7681 end else begin D.Step(7533); goto B7533 end;
  B7533:
    D.ResultWord(208);
    PC := 7538;
    D.Invoke(D.Target(3),1);
    Exit;
  B7538:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+56);
    D.ResultWord(v3);
    PC := 7547;
    D.Invoke(D.Target(3),1);
    Exit;
  B7547:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7533); goto B7533 end else begin D.Step(7556); goto B7556 end;
  B7556:
    D.ReturnFrame();
    Exit;
  B7557:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7681); goto B7681 end else begin D.Step(7568); goto B7568 end;
  B7568:
    D.ResultWord(209);
    PC := 7573;
    D.Invoke(D.Target(3),1);
    Exit;
  B7573:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+56);
    D.ResultWord(v3);
    PC := 7582;
    D.Invoke(D.Target(3),1);
    Exit;
  B7582:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7568); goto B7568 end else begin D.Step(7591); goto B7591 end;
  B7591:
    D.ReturnFrame();
    Exit;
  B7592:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 16);
    if v2=0 then begin D.Step(7628); goto B7628 end else begin D.Step(7598); goto B7598 end;
  B7598:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7628); goto B7628 end else begin D.Step(7602); goto B7602 end;
  B7602:
    D.ResultWord(139);
    PC := 7607;
    D.Invoke(D.Target(3),1);
    Exit;
  B7607:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 7618;
    D.Invoke(D.Target(3),1);
    Exit;
  B7618:
    D.ResultWord(153);
    PC := 7623;
    D.Invoke(D.Target(3),1);
    Exit;
  B7623:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (16));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(7628); goto B7628 end;
  B7628:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7681); goto B7681 end else begin D.Step(7639); goto B7639 end;
  B7639:
    D.ResultWord(209);
    PC := 7644;
    D.Invoke(D.Target(3),1);
    Exit;
  B7644:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+56);
    D.ResultWord(v3);
    PC := 7653;
    D.Invoke(D.Target(3),1);
    Exit;
  B7653:
    D.ResultWord(209);
    PC := 7658;
    D.Invoke(D.Target(3),1);
    Exit;
  B7658:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 7667;
    D.Invoke(D.Target(3),1);
    Exit;
  B7667:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7639); goto B7639 end else begin D.Step(7676); goto B7676 end;
  B7676:
    D.ReturnFrame();
    Exit;
  B7677:
    v1 := D.Argument();
    begin D.Step(7678); goto B7678 end;
  B7678:
    D.Trap('TRAP 69');
    Exit;
  B7681:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B7682, B7691, B7693, B7697, B7706, B7710;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7682: goto B7682;
      7691: goto B7691;
      7693: goto B7693;
      7697: goto B7697;
      7706: goto B7706;
      7710: goto B7710;
    else D.Trap('invalid continuation') end;
  B7682:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(7693); goto B7693 end else begin D.Step(7691); goto B7691 end;
  B7691:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7693:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 30;
    begin D.Step(7697); goto B7697 end;
  B7697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 >= v5);
    if v6=0 then begin D.Step(7710); goto B7710 end else begin D.Step(7706); goto B7706 end;
  B7706:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B7710:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(7697); goto B7697 end;
  end;
  procedure Routine26;
  label B7714, B7728, B7739, B7741, B7749, B7755, B7757, B7760, B7761, B7768, B7770, B7773, B7775, B7776, B7787, B7789, B7793, B7804, B7805, B7820, B7823, B7831, B7833, B7841, B7843, B7851, B7853, B7854, B7857;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7714: goto B7714;
      7728: goto B7728;
      7739: goto B7739;
      7741: goto B7741;
      7749: goto B7749;
      7755: goto B7755;
      7757: goto B7757;
      7760: goto B7760;
      7761: goto B7761;
      7768: goto B7768;
      7770: goto B7770;
      7773: goto B7773;
      7775: goto B7775;
      7776: goto B7776;
      7787: goto B7787;
      7789: goto B7789;
      7793: goto B7793;
      7804: goto B7804;
      7805: goto B7805;
      7820: goto B7820;
      7823: goto B7823;
      7831: goto B7831;
      7833: goto B7833;
      7841: goto B7841;
      7843: goto B7843;
      7851: goto B7851;
      7853: goto B7853;
      7854: goto B7854;
      7857: goto B7857;
    else D.Trap('invalid continuation') end;
  B7714:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+141;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 2);
    if v6=0 then begin D.Step(7741); goto B7741 end else begin D.Step(7728); goto B7728 end;
  B7728:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (2));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 7739;
    D.Enter(18,D.Frame^);
    Exit;
  B7739:
    begin D.Step(7804); goto B7804 end;
  B7741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(7789); goto B7789 end else begin D.Step(7749); goto B7749 end;
  B7749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7755;
    D.Enter(51,D.Frame^);
    Exit;
  B7755:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7761); goto B7761 end else begin D.Step(7757); goto B7757 end;
  B7757:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7760;
    D.Enter(50,D.Frame^);
    Exit;
  B7760:
    D.ReturnFrame();
    Exit;
  B7761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := -(v2);
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7768;
    D.Enter(51,D.Frame^);
    Exit;
  B7768:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7776); goto B7776 end else begin D.Step(7770); goto B7770 end;
  B7770:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7773;
    D.Enter(50,D.Frame^);
    Exit;
  B7773:
    PC := 7775;
    D.Enter(48,D.Frame^);
    Exit;
  B7775:
    D.ReturnFrame();
    Exit;
  B7776:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 7787;
    D.Enter(18,D.Frame^);
    Exit;
  B7787:
    begin D.Step(7804); goto B7804 end;
  B7789:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(7804); goto B7804 end else begin D.Step(7793); goto B7793 end;
  B7793:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 7804;
    D.Enter(18,D.Frame^);
    Exit;
  B7804:
    PC := 7805;
    D.Enter(13,D.Frame^);
    Exit;
  B7805:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(7853); goto B7853 end else begin D.Step(7820); goto B7820 end;
  B7820:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7823:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+133;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 7831;
    D.Invoke(D.Target(6),6);
    Exit;
  B7831:
    begin D.Step(7857); goto B7857 end;
  B7833:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+136;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 7841;
    D.Invoke(D.Target(6),6);
    Exit;
  B7841:
    begin D.Step(7857); goto B7857 end;
  B7843:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+139;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 7851;
    D.Invoke(D.Target(6),6);
    Exit;
  B7851:
    begin D.Step(7857); goto B7857 end;
  B7853:
    v1 := D.Argument();
    begin D.Step(7854); goto B7854 end;
  B7854:
    D.Trap('TRAP 69');
    Exit;
  B7857:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B7870, B7880, B7891, B7893, B7901, B7906, B7918, B7919, B7925, B7927, B7930, B7931, B7938, B7940, B7943, B7945, B7946, B7957, B7959, B7963, B7974, B7986, B7987, B7995, B8018, B8020, B8032, B8037, B8042, B8056, B8061, B8066, B8078, B8083, B8086;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7870: goto B7870;
      7880: goto B7880;
      7891: goto B7891;
      7893: goto B7893;
      7901: goto B7901;
      7906: goto B7906;
      7918: goto B7918;
      7919: goto B7919;
      7925: goto B7925;
      7927: goto B7927;
      7930: goto B7930;
      7931: goto B7931;
      7938: goto B7938;
      7940: goto B7940;
      7943: goto B7943;
      7945: goto B7945;
      7946: goto B7946;
      7957: goto B7957;
      7959: goto B7959;
      7963: goto B7963;
      7974: goto B7974;
      7986: goto B7986;
      7987: goto B7987;
      7995: goto B7995;
      8018: goto B8018;
      8020: goto B8020;
      8032: goto B8032;
      8037: goto B8037;
      8042: goto B8042;
      8056: goto B8056;
      8061: goto B8061;
      8066: goto B8066;
      8078: goto B8078;
      8083: goto B8083;
      8086: goto B8086;
    else D.Trap('invalid continuation') end;
  B7870:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(7893); goto B7893 end else begin D.Step(7880); goto B7880 end;
  B7880:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (2));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 7891;
    D.Enter(18,D.Frame^);
    Exit;
  B7891:
    begin D.Step(7974); goto B7974 end;
  B7893:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(7959); goto B7959 end else begin D.Step(7901); goto B7901 end;
  B7901:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7919); goto B7919 end else begin D.Step(7906); goto B7906 end;
  B7906:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(4)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 7918;
    D.Enter(18,D.Frame^);
    Exit;
  B7918:
    D.ReturnFrame();
    Exit;
  B7919:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7925;
    D.Enter(51,D.Frame^);
    Exit;
  B7925:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7931); goto B7931 end else begin D.Step(7927); goto B7927 end;
  B7927:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7930;
    D.Enter(49,D.Frame^);
    Exit;
  B7930:
    D.ReturnFrame();
    Exit;
  B7931:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := -(v2);
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7938;
    D.Enter(51,D.Frame^);
    Exit;
  B7938:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7946); goto B7946 end else begin D.Step(7940); goto B7940 end;
  B7940:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7943;
    D.Enter(49,D.Frame^);
    Exit;
  B7943:
    PC := 7945;
    D.Enter(48,D.Frame^);
    Exit;
  B7945:
    D.ReturnFrame();
    Exit;
  B7946:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 7957;
    D.Enter(18,D.Frame^);
    Exit;
  B7957:
    begin D.Step(7974); goto B7974 end;
  B7959:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(7974); goto B7974 end else begin D.Step(7963); goto B7963 end;
  B7963:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 7974;
    D.Enter(18,D.Frame^);
    Exit;
  B7974:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(8018); goto B8018 end else begin D.Step(7986); goto B7986 end;
  B7986:
    PC := 7987;
    D.Enter(13,D.Frame^);
    Exit;
  B7987:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+145;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 7995;
    D.Invoke(D.Target(6),6);
    Exit;
  B7995:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>99) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v7))] := 4;
    begin D.Step(8078); goto B8078 end;
  B8018:
    D.ResultWord(2);
    PC := 8020;
    D.Enter(1,D.Frame^);
    Exit;
  B8020:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(8056); goto B8056 end else begin D.Step(8032); goto B8032 end;
  B8032:
    D.ResultWord(247);
    PC := 8037;
    D.Invoke(D.Target(3),1);
    Exit;
  B8037:
    D.ResultWord(233);
    PC := 8042;
    D.Invoke(D.Target(3),1);
    Exit;
  B8042:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    begin D.Step(8078); goto B8078 end;
  B8056:
    D.ResultWord(246);
    PC := 8061;
    D.Invoke(D.Target(3),1);
    Exit;
  B8061:
    D.ResultWord(233);
    PC := 8066;
    D.Invoke(D.Target(3),1);
    Exit;
  B8066:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    begin D.Step(8078); goto B8078 end;
  B8078:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(8086); goto B8086 end else begin D.Step(8083); goto B8083 end;
  B8083:
    D.Trap('TRAP 72');
    Exit;
  B8086:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B8087, B8101, B8104, B8106, B8110, B8111, B8112, B8116, B8118, B8139, B8142, B8161, B8164, B8176, B8189, B8194, B8198, B8200, B8213, B8218, B8222, B8226, B8237, B8240, B8245, B8252, B8257, B8266, B8272, B8276, B8278, B8282, B8284, B8296, B8301, B8306, B8312, B8316, B8318, B8322, B8327, B8336, B8348, B8353, B8357, B8368, B8376, B8379;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8087: goto B8087;
      8101: goto B8101;
      8104: goto B8104;
      8106: goto B8106;
      8110: goto B8110;
      8111: goto B8111;
      8112: goto B8112;
      8116: goto B8116;
      8118: goto B8118;
      8139: goto B8139;
      8142: goto B8142;
      8161: goto B8161;
      8164: goto B8164;
      8176: goto B8176;
      8189: goto B8189;
      8194: goto B8194;
      8198: goto B8198;
      8200: goto B8200;
      8213: goto B8213;
      8218: goto B8218;
      8222: goto B8222;
      8226: goto B8226;
      8237: goto B8237;
      8240: goto B8240;
      8245: goto B8245;
      8252: goto B8252;
      8257: goto B8257;
      8266: goto B8266;
      8272: goto B8272;
      8276: goto B8276;
      8278: goto B8278;
      8282: goto B8282;
      8284: goto B8284;
      8296: goto B8296;
      8301: goto B8301;
      8306: goto B8306;
      8312: goto B8312;
      8316: goto B8316;
      8318: goto B8318;
      8322: goto B8322;
      8327: goto B8327;
      8336: goto B8336;
      8348: goto B8348;
      8353: goto B8353;
      8357: goto B8357;
      8368: goto B8368;
      8376: goto B8376;
      8379: goto B8379;
    else D.Trap('invalid continuation') end;
  B8087:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+147;
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((v4>=0) and (v4<=9));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(8111); goto B8111 end else begin D.Step(8101); goto B8101 end;
  B8101:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8104:
    begin D.Step(8116); goto B8116 end;
  B8106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 8110;
    D.Enter(46,D.Frame^);
    Exit;
  B8110:
    D.ReturnFrame();
    Exit;
  B8111:
    v1 := D.Argument();
    begin D.Step(8112); goto B8112 end;
  B8112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 8116;
    D.Enter(18,D.Frame^);
    Exit;
  B8116:
    D.ResultWord(2);
    PC := 8118;
    D.Enter(1,D.Frame^);
    Exit;
  B8118:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) - (2));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := Ord(v8 <> 4);
    if v9=0 then begin D.Step(8142); goto B8142 end else begin D.Step(8139); goto B8139 end;
  B8139:
    D.Trap('TRAP 72');
    Exit;
  B8142:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) - (2));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := Ord(v4 = v8);
    if v9=0 then begin D.Step(8164); goto B8164 end else begin D.Step(8161); goto B8161 end;
  B8161:
    D.Trap('TRAP 72');
    Exit;
  B8164:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(8200); goto B8200 end else begin D.Step(8176); goto B8176 end;
  B8176:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 2;
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+8)] := 3;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8222); goto B8222 end else begin D.Step(8189); goto B8189 end;
  B8189:
    D.ResultWord(181);
    PC := 8194;
    D.Invoke(D.Target(3),1);
    Exit;
  B8194:
    D.ResultWord(0);
    PC := 8198;
    D.Invoke(D.Target(3),1);
    Exit;
  B8198:
    begin D.Step(8222); goto B8222 end;
  B8200:
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8222); goto B8222 end else begin D.Step(8213); goto B8213 end;
  B8213:
    D.ResultWord(180);
    PC := 8218;
    D.Invoke(D.Target(3),1);
    Exit;
  B8218:
    D.ResultWord(0);
    PC := 8222;
    D.Invoke(D.Target(3),1);
    Exit;
  B8222:
    D.ResultWord(3);
    PC := 8226;
    D.Invoke(D.Target(3),1);
    Exit;
  B8226:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 8237;
    D.Invoke(D.Target(3),1);
    Exit;
  B8237:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 8240;
    D.Enter(32,D.Frame^);
    Exit;
  B8240:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 2);
    if v2=0 then begin D.Step(8368); goto B8368 end else begin D.Step(8245); goto B8245 end;
  B8245:
    v1 := D.ExternalWord(D.Target(2),13);
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(8284); goto B8284 end else begin D.Step(8252); goto B8252 end;
  B8252:
    D.ResultWord(193);
    PC := 8257;
    D.Invoke(D.Target(3),1);
    Exit;
  B8257:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 8266;
    D.Invoke(D.Target(3),1);
    Exit;
  B8266:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8278); goto B8278 end else begin D.Step(8272); goto B8272 end;
  B8272:
    D.ResultWord(12);
    PC := 8276;
    D.Invoke(D.Target(3),1);
    Exit;
  B8276:
    begin D.Step(8353); goto B8353 end;
  B8278:
    D.ResultWord(3);
    PC := 8282;
    D.Invoke(D.Target(3),1);
    Exit;
  B8282:
    begin D.Step(8353); goto B8353 end;
  B8284:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(8301); goto B8301 end else begin D.Step(8296); goto B8296 end;
  B8296:
    D.ResultWord(81);
    PC := 8301;
    D.Invoke(D.Target(3),1);
    Exit;
  B8301:
    D.ResultWord(177);
    PC := 8306;
    D.Invoke(D.Target(3),1);
    Exit;
  B8306:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8318); goto B8318 end else begin D.Step(8312); goto B8312 end;
  B8312:
    D.ResultWord(12);
    PC := 8316;
    D.Invoke(D.Target(3),1);
    Exit;
  B8316:
    begin D.Step(8322); goto B8322 end;
  B8318:
    D.ResultWord(3);
    PC := 8322;
    D.Invoke(D.Target(3),1);
    Exit;
  B8322:
    D.ResultWord(211);
    PC := 8327;
    D.Invoke(D.Target(3),1);
    Exit;
  B8327:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 8336;
    D.Invoke(D.Target(3),1);
    Exit;
  B8336:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(8353); goto B8353 end else begin D.Step(8348); goto B8348 end;
  B8348:
    D.ResultWord(89);
    PC := 8353;
    D.Invoke(D.Target(3),1);
    Exit;
  B8353:
    D.ResultWord(3);
    PC := 8357;
    D.Invoke(D.Target(3),1);
    Exit;
  B8357:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 8368;
    D.Invoke(D.Target(3),1);
    Exit;
  B8368:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(8379); goto B8379 end else begin D.Step(8376); goto B8376 end;
  B8376:
    D.Trap('TRAP 72');
    Exit;
  B8379:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B8380, B8394, B8397, B8399, B8403, B8404, B8405, B8409, B8411, B8432, B8435, B8454, B8457, B8469, B8482, B8487, B8491, B8493, B8506, B8511, B8515, B8520, B8531, B8534, B8539, B8546, B8551, B8560, B8566, B8570, B8572, B8576, B8578, B8590, B8595, B8600, B8606, B8610, B8612, B8616, B8621, B8630, B8642, B8647, B8652, B8663, B8671, B8674;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8380: goto B8380;
      8394: goto B8394;
      8397: goto B8397;
      8399: goto B8399;
      8403: goto B8403;
      8404: goto B8404;
      8405: goto B8405;
      8409: goto B8409;
      8411: goto B8411;
      8432: goto B8432;
      8435: goto B8435;
      8454: goto B8454;
      8457: goto B8457;
      8469: goto B8469;
      8482: goto B8482;
      8487: goto B8487;
      8491: goto B8491;
      8493: goto B8493;
      8506: goto B8506;
      8511: goto B8511;
      8515: goto B8515;
      8520: goto B8520;
      8531: goto B8531;
      8534: goto B8534;
      8539: goto B8539;
      8546: goto B8546;
      8551: goto B8551;
      8560: goto B8560;
      8566: goto B8566;
      8570: goto B8570;
      8572: goto B8572;
      8576: goto B8576;
      8578: goto B8578;
      8590: goto B8590;
      8595: goto B8595;
      8600: goto B8600;
      8606: goto B8606;
      8610: goto B8610;
      8612: goto B8612;
      8616: goto B8616;
      8621: goto B8621;
      8630: goto B8630;
      8642: goto B8642;
      8647: goto B8647;
      8652: goto B8652;
      8663: goto B8663;
      8671: goto B8671;
      8674: goto B8674;
    else D.Trap('invalid continuation') end;
  B8380:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+157;
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((v4>=0) and (v4<=9));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(8404); goto B8404 end else begin D.Step(8394); goto B8394 end;
  B8394:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8397:
    begin D.Step(8409); goto B8409 end;
  B8399:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 8403;
    D.Enter(47,D.Frame^);
    Exit;
  B8403:
    D.ReturnFrame();
    Exit;
  B8404:
    v1 := D.Argument();
    begin D.Step(8405); goto B8405 end;
  B8405:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 8409;
    D.Enter(18,D.Frame^);
    Exit;
  B8409:
    D.ResultWord(2);
    PC := 8411;
    D.Enter(1,D.Frame^);
    Exit;
  B8411:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) - (2));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := Ord(v8 <> 4);
    if v9=0 then begin D.Step(8435); goto B8435 end else begin D.Step(8432); goto B8432 end;
  B8432:
    D.Trap('TRAP 72');
    Exit;
  B8435:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) - (2));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := Ord(v4 = v8);
    if v9=0 then begin D.Step(8457); goto B8457 end else begin D.Step(8454); goto B8454 end;
  B8454:
    D.Trap('TRAP 72');
    Exit;
  B8457:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(8493); goto B8493 end else begin D.Step(8469); goto B8469 end;
  B8469:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 2;
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+8)] := 3;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8515); goto B8515 end else begin D.Step(8482); goto B8482 end;
  B8482:
    D.ResultWord(181);
    PC := 8487;
    D.Invoke(D.Target(3),1);
    Exit;
  B8487:
    D.ResultWord(0);
    PC := 8491;
    D.Invoke(D.Target(3),1);
    Exit;
  B8491:
    begin D.Step(8515); goto B8515 end;
  B8493:
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8515); goto B8515 end else begin D.Step(8506); goto B8506 end;
  B8506:
    D.ResultWord(180);
    PC := 8511;
    D.Invoke(D.Target(3),1);
    Exit;
  B8511:
    D.ResultWord(0);
    PC := 8515;
    D.Invoke(D.Target(3),1);
    Exit;
  B8515:
    D.ResultWord(43);
    PC := 8520;
    D.Invoke(D.Target(3),1);
    Exit;
  B8520:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 8531;
    D.Invoke(D.Target(3),1);
    Exit;
  B8531:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 8534;
    D.Enter(33,D.Frame^);
    Exit;
  B8534:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 2);
    if v2=0 then begin D.Step(8663); goto B8663 end else begin D.Step(8539); goto B8539 end;
  B8539:
    v1 := D.ExternalWord(D.Target(2),13);
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(8578); goto B8578 end else begin D.Step(8546); goto B8546 end;
  B8546:
    D.ResultWord(193);
    PC := 8551;
    D.Invoke(D.Target(3),1);
    Exit;
  B8551:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 8560;
    D.Invoke(D.Target(3),1);
    Exit;
  B8560:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8572); goto B8572 end else begin D.Step(8566); goto B8566 end;
  B8566:
    D.ResultWord(12);
    PC := 8570;
    D.Invoke(D.Target(3),1);
    Exit;
  B8570:
    begin D.Step(8647); goto B8647 end;
  B8572:
    D.ResultWord(3);
    PC := 8576;
    D.Invoke(D.Target(3),1);
    Exit;
  B8576:
    begin D.Step(8647); goto B8647 end;
  B8578:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(8595); goto B8595 end else begin D.Step(8590); goto B8590 end;
  B8590:
    D.ResultWord(81);
    PC := 8595;
    D.Invoke(D.Target(3),1);
    Exit;
  B8595:
    D.ResultWord(177);
    PC := 8600;
    D.Invoke(D.Target(3),1);
    Exit;
  B8600:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8612); goto B8612 end else begin D.Step(8606); goto B8606 end;
  B8606:
    D.ResultWord(12);
    PC := 8610;
    D.Invoke(D.Target(3),1);
    Exit;
  B8610:
    begin D.Step(8616); goto B8616 end;
  B8612:
    D.ResultWord(3);
    PC := 8616;
    D.Invoke(D.Target(3),1);
    Exit;
  B8616:
    D.ResultWord(211);
    PC := 8621;
    D.Invoke(D.Target(3),1);
    Exit;
  B8621:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 8630;
    D.Invoke(D.Target(3),1);
    Exit;
  B8630:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(8647); goto B8647 end else begin D.Step(8642); goto B8642 end;
  B8642:
    D.ResultWord(89);
    PC := 8647;
    D.Invoke(D.Target(3),1);
    Exit;
  B8647:
    D.ResultWord(43);
    PC := 8652;
    D.Invoke(D.Target(3),1);
    Exit;
  B8652:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 8663;
    D.Invoke(D.Target(3),1);
    Exit;
  B8663:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(8674); goto B8674 end else begin D.Step(8671); goto B8671 end;
  B8671:
    D.Trap('TRAP 72');
    Exit;
  B8674:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B8675, B8677, B8685, B8688;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      8675: goto B8675;
      8677: goto B8677;
      8685: goto B8685;
      8688: goto B8688;
    else D.Trap('invalid continuation') end;
  B8675:
    D.ResultWord(1);
    PC := 8677;
    D.Enter(1,D.Frame^);
    Exit;
  B8677:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(8688); goto B8688 end else begin D.Step(8685); goto B8685 end;
  B8685:
    D.Trap('TRAP 72');
    Exit;
  B8688:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B8689, B8694, B8706, B8725, B8728, B8740, B8745, B8750, B8761, B8766, B8778, B8797, B8800, B8812, B8817, B8822, B8831, B8836, B8848, B8860, B8865, B8870, B8880, B8885, B8897, B8909, B8914, B8919, B8928;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8689: goto B8689;
      8694: goto B8694;
      8706: goto B8706;
      8725: goto B8725;
      8728: goto B8728;
      8740: goto B8740;
      8745: goto B8745;
      8750: goto B8750;
      8761: goto B8761;
      8766: goto B8766;
      8778: goto B8778;
      8797: goto B8797;
      8800: goto B8800;
      8812: goto B8812;
      8817: goto B8817;
      8822: goto B8822;
      8831: goto B8831;
      8836: goto B8836;
      8848: goto B8848;
      8860: goto B8860;
      8865: goto B8865;
      8870: goto B8870;
      8880: goto B8880;
      8885: goto B8885;
      8897: goto B8897;
      8909: goto B8909;
      8914: goto B8914;
      8919: goto B8919;
      8928: goto B8928;
    else D.Trap('invalid continuation') end;
  B8689:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(8761); goto B8761 end else begin D.Step(8694); goto B8694 end;
  B8694:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(8761); goto B8761 end else begin D.Step(8706); goto B8706 end;
  B8706:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := Ord(v4 = v8);
    if v9=0 then begin D.Step(8728); goto B8728 end else begin D.Step(8725); goto B8725 end;
  B8725:
    D.Trap('TRAP 72');
    Exit;
  B8728:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(8745); goto B8745 end else begin D.Step(8740); goto B8740 end;
  B8740:
    D.ResultWord(82);
    PC := 8745;
    D.Invoke(D.Target(3),1);
    Exit;
  B8745:
    D.ResultWord(80);
    PC := 8750;
    D.Invoke(D.Target(3),1);
    Exit;
  B8750:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 0;
    begin D.Step(8831); goto B8831 end;
  B8761:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(8831); goto B8831 end else begin D.Step(8766); goto B8766 end;
  B8766:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(8831); goto B8831 end else begin D.Step(8778); goto B8778 end;
  B8778:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := Ord(v4 = v8);
    if v9=0 then begin D.Step(8800); goto B8800 end else begin D.Step(8797); goto B8797 end;
  B8797:
    D.Trap('TRAP 72');
    Exit;
  B8800:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(8817); goto B8817 end else begin D.Step(8812); goto B8812 end;
  B8812:
    D.ResultWord(83);
    PC := 8817;
    D.Invoke(D.Target(3),1);
    Exit;
  B8817:
    D.ResultWord(81);
    PC := 8822;
    D.Invoke(D.Target(3),1);
    Exit;
  B8822:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 0;
    begin D.Step(8831); goto B8831 end;
  B8831:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(8880); goto B8880 end else begin D.Step(8836); goto B8836 end;
  B8836:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(8880); goto B8880 end else begin D.Step(8848); goto B8848 end;
  B8848:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(8865); goto B8865 end else begin D.Step(8860); goto B8860 end;
  B8860:
    D.ResultWord(82);
    PC := 8865;
    D.Invoke(D.Target(3),1);
    Exit;
  B8865:
    D.ResultWord(80);
    PC := 8870;
    D.Invoke(D.Target(3),1);
    Exit;
  B8870:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 0;
    D.ReturnFrame();
    Exit;
  B8880:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(8928); goto B8928 end else begin D.Step(8885); goto B8885 end;
  B8885:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(8928); goto B8928 end else begin D.Step(8897); goto B8897 end;
  B8897:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(8914); goto B8914 end else begin D.Step(8909); goto B8909 end;
  B8909:
    D.ResultWord(83);
    PC := 8914;
    D.Invoke(D.Target(3),1);
    Exit;
  B8914:
    D.ResultWord(81);
    PC := 8919;
    D.Invoke(D.Target(3),1);
    Exit;
  B8919:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 0;
    begin D.Step(8928); goto B8928 end;
  B8928:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B8929, B8945, B8949, B8952, B8959, B8965, B8971, B8975, B8977, B8981, B8984, B8988, B9000, B9001, B9006, B9015, B9018, B9021, B9029, B9032, B9042, B9052, B9057, B9062, B9063, B9073, B9083, B9088, B9093;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      8929: goto B8929;
      8945: goto B8945;
      8949: goto B8949;
      8952: goto B8952;
      8959: goto B8959;
      8965: goto B8965;
      8971: goto B8971;
      8975: goto B8975;
      8977: goto B8977;
      8981: goto B8981;
      8984: goto B8984;
      8988: goto B8988;
      9000: goto B9000;
      9001: goto B9001;
      9006: goto B9006;
      9015: goto B9015;
      9018: goto B9018;
      9021: goto B9021;
      9029: goto B9029;
      9032: goto B9032;
      9042: goto B9042;
      9052: goto B9052;
      9057: goto B9057;
      9062: goto B9062;
      9063: goto B9063;
      9073: goto B9073;
      9083: goto B9083;
      9088: goto B9088;
      9093: goto B9093;
    else D.Trap('invalid continuation') end;
  B8929:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v7 = 1);
    if v8=0 then begin D.Step(8952); goto B8952 end else begin D.Step(8945); goto B8945 end;
  B8945:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8949;
    D.Enter(18,D.Frame^);
    Exit;
  B8949:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(8952); goto B8952 end;
  B8952:
    v1 := D.ExternalWord(D.Target(2),13);
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(8984); goto B8984 end else begin D.Step(8959); goto B8959 end;
  B8959:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8975); goto B8975 end end else begin D.Step(8965); goto B8965 end;
  B8965:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 8);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8975); goto B8975 end end else begin D.Step(8971); goto B8971 end;
  B8971:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 9);
    D.ResultWord(v3);
    begin D.Step(8975); goto B8975 end;
  B8975:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8984); goto B8984 end else begin D.Step(8977); goto B8977 end;
  B8977:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8981;
    D.Enter(18,D.Frame^);
    Exit;
  B8981:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(8984); goto B8984 end;
  B8984:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(9001); goto B9001 end else begin D.Step(8988); goto B8988 end;
  B8988:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := 4;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 9000;
    D.Enter(5,D.Frame^);
    Exit;
  B9000:
    D.ReturnFrame();
    Exit;
  B9001:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 = 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(9015); goto B9015 end end else begin D.Step(9006); goto B9006 end;
  B9006:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(9015); goto B9015 end;
  B9015:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9021); goto B9021 end else begin D.Step(9018); goto B9018 end;
  B9018:
    D.Trap('TRAP 72');
    Exit;
  B9021:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(9032); goto B9032 end else begin D.Step(9029); goto B9029 end;
  B9029:
    D.Trap('TRAP 72');
    Exit;
  B9032:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(9063); goto B9063 end else begin D.Step(9042); goto B9042 end;
  B9042:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(9057); goto B9057 end else begin D.Step(9052); goto B9052 end;
  B9052:
    D.ResultWord(82);
    PC := 9057;
    D.Invoke(D.Target(3),1);
    Exit;
  B9057:
    D.ResultWord(80);
    PC := 9062;
    D.Invoke(D.Target(3),1);
    Exit;
  B9062:
    D.ReturnFrame();
    Exit;
  B9063:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(9093); goto B9093 end else begin D.Step(9073); goto B9073 end;
  B9073:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(9088); goto B9088 end else begin D.Step(9083); goto B9083 end;
  B9083:
    D.ResultWord(83);
    PC := 9088;
    D.Invoke(D.Target(3),1);
    Exit;
  B9088:
    D.ResultWord(81);
    PC := 9093;
    D.Invoke(D.Target(3),1);
    Exit;
  B9093:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B9094, B9097;
  var v1, v2: LongInt;
  begin
    case PC of
      9094: goto B9094;
      9097: goto B9097;
    else D.Trap('invalid continuation') end;
  B9094:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 9097;
    D.Enter(2,D.Frame^);
    Exit;
  B9097:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B9098, B9103, B9106, B9108, B9116, B9119, B9129, B9139, B9144, B9149, B9154;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9098: goto B9098;
      9103: goto B9103;
      9106: goto B9106;
      9108: goto B9108;
      9116: goto B9116;
      9119: goto B9119;
      9129: goto B9129;
      9139: goto B9139;
      9144: goto B9144;
      9149: goto B9149;
      9154: goto B9154;
    else D.Trap('invalid continuation') end;
  B9098:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(9106); goto B9106 end else begin D.Step(9103); goto B9103 end;
  B9103:
    D.Trap('TRAP 72');
    Exit;
  B9106:
    D.ResultWord(1);
    PC := 9108;
    D.Enter(1,D.Frame^);
    Exit;
  B9108:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(9119); goto B9119 end else begin D.Step(9116); goto B9116 end;
  B9116:
    D.Trap('TRAP 72');
    Exit;
  B9119:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(9154); goto B9154 end else begin D.Step(9129); goto B9129 end;
  B9129:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(9149); goto B9149 end else begin D.Step(9139); goto B9139 end;
  B9139:
    D.ResultWord(135);
    PC := 9144;
    D.Invoke(D.Target(3),1);
    Exit;
  B9144:
    D.ResultWord(218);
    PC := 9149;
    D.Invoke(D.Target(3),1);
    Exit;
  B9149:
    D.ResultWord(145);
    PC := 9154;
    D.Invoke(D.Target(3),1);
    Exit;
  B9154:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B9155;
  var v1: LongInt;
  begin
    case PC of
      9155: goto B9155;
    else D.Trap('invalid continuation') end;
  B9155:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 0;
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Global(3)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    208..323: Routine27;
    324..581: Routine2;
    586..737: Routine1;
    738..744: Routine28;
    745..897: Routine29;
    898..1144: Routine17;
    1145..1291: Routine4;
    1292..1398: Routine31;
    1399..1923: Routine30;
    1928..2427: Routine30_1;
    2433..2450: Routine30_2;
    2451..2511: Routine32;
    2512..2576: Routine33;
    2577..2643: Routine34;
    2644..2714: Routine35;
    2715..2795: Routine36;
    2796..2880: Routine37;
    2881..3427: Routine38;
    3433..3512: Routine38_1;
    3513..3529: Routine39;
    3538..3552: Routine40;
    3553..3649: Routine41;
    3650..3801: Routine42;
    3811..3959: Routine43;
    3966..4093: Routine9;
    4097..4679: Routine3;
    4682..4861: Routine3_1;
    4862..4892: Routine5;
    4893..5057: Routine12;
    5058..5263: Routine44;
    5264..5264: Routine45;
    5341..5621: Routine6;
    5622..5725: Routine7;
    5726..5820: Routine8;
    5821..5843: Routine18;
    5844..5848: Routine19;
    5852..5902: Routine20;
    5903..5907: Routine10;
    5982..6133: Routine15;
    6134..6170: Routine46;
    6171..6207: Routine47;
    6208..6814: Routine21;
    6818..7122: Routine21_1;
    7123..7252: Routine48;
    7253..7472: Routine49;
    7473..7681: Routine50;
    7682..7710: Routine51;
    7714..7857: Routine26;
    7870..8086: Routine25;
    8087..8379: Routine22;
    8380..8674: Routine23;
    8675..8688: Routine11;
    8689..8928: Routine13;
    8929..9093: Routine24;
    9094..9097: Routine16;
    9098..9154: Routine14;
    9155..9155: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
