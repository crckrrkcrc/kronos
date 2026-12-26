unit ExAot688_wdc6;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from utk6/wdc6.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init688(var Image: TCodeModule);
procedure Run688(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init688(var Image: TCodeModule);
  const DataBytes: array[0..635] of Byte = (
    119,100,99,54,0,0,0,0,32,238,193,214,205,201,212,197,32,204,192,194,213,192,32,203,204,193,215,201,219,213,32,196,
    204,209,32,208,210,207,196,207,204,214,197,206,201,209,46,46,46,92,114,0,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,92,110,0,
    238,193,214,205,201,212,197,32,203,204,193,215,201,219,213,32,34,83,34,32,196,204,209,32,208,207,219,193,199,207,215,207,
    202,32,208,210,207,215,197,210,203,201,32,201,204,201,32,208,210,207,194,197,204,32,196,204,209,32,208,210,207,196,207,204,
    214,197,206,201,209,46,46,46,92,114,0,0,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,92,110,0,0,240,210,207,201,218,215,207,196,
    201,212,211,209,32,218,193,208,201,211,216,32,215,32,193,196,210,197,211,206,217,202,32,210,197,199,201,211,212,210,32,193,
    196,210,197,211,193,32,37,36,56,104,46,92,110,0,0,0,240,210,207,201,218,215,207,196,201,212,211,209,32,218,193,208,
    201,211,216,32,211,204,207,215,193,32,37,36,56,104,32,208,207,32,193,196,210,197,211,213,32,37,36,56,104,46,92,110,
    0,0,0,0,240,210,207,201,218,215,207,196,201,212,211,209,32,222,212,197,206,201,197,32,211,204,207,215,193,32,208,207,
    32,193,196,210,197,211,213,32,37,36,56,104,46,92,110,0,240,210,207,222,201,212,193,206,207,32,37,36,56,104,46,92,
    110,0,0,0,239,219,201,194,203,193,32,208,210,207,200,207,214,196,197,206,201,209,32,196,193,206,206,217,200,58,92,110,
    32,32,32,193,196,210,197,211,32,37,36,53,104,44,32,218,193,208,201,211,193,206,207,32,37,36,56,104,44,32,208,210,
    207,222,201,212,193,206,207,32,37,36,56,104,44,32,210,193,218,206,201,195,193,32,37,36,56,104,46,92,110,0,0,0,
    239,219,201,194,203,193,32,208,210,207,200,207,214,196,197,206,201,209,32,193,196,210,197,211,193,44,32,194,201,212,32,37,
    100,46,92,110,0,0,0,0,239,219,201,194,203,193,32,208,210,207,200,207,214,196,197,206,201,209,32,193,196,210,197,211,
    193,44,32,194,201,212,32,37,100,46,92,110,0,0,0,0,104,6,0,0,44,0,0,0,80,0,0,0,144,0,0,0,
    25,2,0,0,34,3,0,0,6,4,0,0,214,4,0,0,185,5,0,0,243,5,0,0,253,5,0,0);

  begin with Image do begin
    Name := 'wdc6'; Path := Name+'.pas';
    Pool := 148; Procs := 11; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 10; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 682;
    Imports[2].Target := 847;
  end end;

procedure Run688(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B44, B52, B64, B67, B79;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      44: goto B44;
      52: goto B52;
      64: goto B64;
      67: goto B67;
      79: goto B79;
    else D.Trap('invalid continuation') end;
  B44:
    D.Reserve(1);
    D.ResultWord(71);
    D.ResultWord(1);
    PC := 52;
    D.Invoke(D.Target(2),8);
    Exit;
  B52:
    v1 := D.Argument();
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(43);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 64;
    D.Invoke(D.Target(1),1);
    Exit;
  B64:
    PC := 67;
    D.Invoke(D.Target(1),11);
    Exit;
  B67:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+13;
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(43);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 79;
    D.Invoke(D.Target(1),1);
    Exit;
  B79:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B80, B88, B100, B103, B110, B114, B120, B124, B130, B132, B143;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      80: goto B80;
      88: goto B88;
      100: goto B100;
      103: goto B103;
      110: goto B110;
      114: goto B114;
      120: goto B120;
      124: goto B124;
      130: goto B130;
      132: goto B132;
      143: goto B143;
    else D.Trap('invalid continuation') end;
  B80:
    D.Reserve(1);
    D.ResultWord(19);
    D.ResultWord(0);
    PC := 88;
    D.Invoke(D.Target(2),8);
    Exit;
  B88:
    v1 := D.Argument();
    v2 := D.Pool()+24;
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(74);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 100;
    D.Invoke(D.Target(1),1);
    Exit;
  B100:
    PC := 103;
    D.Invoke(D.Target(1),11);
    Exit;
  B103:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 115);
    if v2=0 then begin D.Step(114); goto B114 end else begin D.Step(110); goto B110 end;
  B110:
    D.Words[D.Global(3)] := 1;
    begin D.Step(132); goto B132 end;
  B114:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 83);
    if v2=0 then begin D.Step(124); goto B124 end else begin D.Step(120); goto B120 end;
  B120:
    D.Words[D.Global(3)] := 1;
    begin D.Step(132); goto B132 end;
  B124:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(100); goto B100 end else begin D.Step(130); goto B130 end;
  B130:
    D.Words[D.Global(3)] := 0;
    begin D.Step(132); goto B132 end;
  B132:
    v1 := D.Pool()+43;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(74);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 143;
    D.Invoke(D.Target(1),1);
    Exit;
  B143:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B144, B153, B155, B159, B165, B167, B171, B176, B178, B182, B188, B190, B194, B199, B201, B205, B211, B213, B217, B222, B224, B228, B234, B236, B240, B245, B247, B251, B257, B259, B263, B268, B270, B274, B280, B282, B286, B291, B293, B297, B303, B305, B309, B314, B316, B320, B326, B328, B332, B337, B339, B344, B350, B352, B357, B362, B364, B369, B375, B377, B382, B387, B389, B394, B400, B402, B407, B412, B414, B419, B425, B427, B432, B437, B439, B444, B450, B452, B457, B463, B465, B470, B476, B478, B483, B489, B491, B496, B502, B504, B509, B515, B517, B522, B528, B530;
  var v1, v2: LongInt;
  begin
    case PC of
      144: goto B144;
      153: goto B153;
      155: goto B155;
      159: goto B159;
      165: goto B165;
      167: goto B167;
      171: goto B171;
      176: goto B176;
      178: goto B178;
      182: goto B182;
      188: goto B188;
      190: goto B190;
      194: goto B194;
      199: goto B199;
      201: goto B201;
      205: goto B205;
      211: goto B211;
      213: goto B213;
      217: goto B217;
      222: goto B222;
      224: goto B224;
      228: goto B228;
      234: goto B234;
      236: goto B236;
      240: goto B240;
      245: goto B245;
      247: goto B247;
      251: goto B251;
      257: goto B257;
      259: goto B259;
      263: goto B263;
      268: goto B268;
      270: goto B270;
      274: goto B274;
      280: goto B280;
      282: goto B282;
      286: goto B286;
      291: goto B291;
      293: goto B293;
      297: goto B297;
      303: goto B303;
      305: goto B305;
      309: goto B309;
      314: goto B314;
      316: goto B316;
      320: goto B320;
      326: goto B326;
      328: goto B328;
      332: goto B332;
      337: goto B337;
      339: goto B339;
      344: goto B344;
      350: goto B350;
      352: goto B352;
      357: goto B357;
      362: goto B362;
      364: goto B364;
      369: goto B369;
      375: goto B375;
      377: goto B377;
      382: goto B382;
      387: goto B387;
      389: goto B389;
      394: goto B394;
      400: goto B400;
      402: goto B402;
      407: goto B407;
      412: goto B412;
      414: goto B414;
      419: goto B419;
      425: goto B425;
      427: goto B427;
      432: goto B432;
      437: goto B437;
      439: goto B439;
      444: goto B444;
      450: goto B450;
      452: goto B452;
      457: goto B457;
      463: goto B463;
      465: goto B465;
      470: goto B470;
      476: goto B476;
      478: goto B478;
      483: goto B483;
      489: goto B489;
      491: goto B491;
      496: goto B496;
      502: goto B502;
      504: goto B504;
      509: goto B509;
      515: goto B515;
      517: goto B517;
      522: goto B522;
      528: goto B528;
      530: goto B530;
    else D.Trap('invalid continuation') end;
  B144:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.ResultWord(3);
    D.ResultWord(1);
    PC := 153;
    D.Invoke(D.Target(2),8);
    Exit;
  B153:
    v1 := D.Argument();
    if v1=0 then begin D.Step(159); goto B159 end else begin D.Step(155); goto B155 end;
  B155:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 0);
    begin D.Step(159); goto B159 end;
  B159:
    D.ResultWord(55);
    D.ResultWord(1);
    PC := 165;
    D.Invoke(D.Target(2),8);
    Exit;
  B165:
    v1 := D.Argument();
    if v1=0 then begin D.Step(171); goto B171 end else begin D.Step(167); goto B167 end;
  B167:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 1);
    begin D.Step(171); goto B171 end;
  B171:
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 176;
    D.Invoke(D.Target(2),8);
    Exit;
  B176:
    v1 := D.Argument();
    if v1=0 then begin D.Step(182); goto B182 end else begin D.Step(178); goto B178 end;
  B178:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 2);
    begin D.Step(182); goto B182 end;
  B182:
    D.ResultWord(56);
    D.ResultWord(1);
    PC := 188;
    D.Invoke(D.Target(2),8);
    Exit;
  B188:
    v1 := D.Argument();
    if v1=0 then begin D.Step(194); goto B194 end else begin D.Step(190); goto B190 end;
  B190:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 3);
    begin D.Step(194); goto B194 end;
  B194:
    D.ResultWord(5);
    D.ResultWord(1);
    PC := 199;
    D.Invoke(D.Target(2),8);
    Exit;
  B199:
    v1 := D.Argument();
    if v1=0 then begin D.Step(205); goto B205 end else begin D.Step(201); goto B201 end;
  B201:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 4);
    begin D.Step(205); goto B205 end;
  B205:
    D.ResultWord(57);
    D.ResultWord(1);
    PC := 211;
    D.Invoke(D.Target(2),8);
    Exit;
  B211:
    v1 := D.Argument();
    if v1=0 then begin D.Step(217); goto B217 end else begin D.Step(213); goto B213 end;
  B213:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 5);
    begin D.Step(217); goto B217 end;
  B217:
    D.ResultWord(6);
    D.ResultWord(1);
    PC := 222;
    D.Invoke(D.Target(2),8);
    Exit;
  B222:
    v1 := D.Argument();
    if v1=0 then begin D.Step(228); goto B228 end else begin D.Step(224); goto B224 end;
  B224:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 6);
    begin D.Step(228); goto B228 end;
  B228:
    D.ResultWord(58);
    D.ResultWord(1);
    PC := 234;
    D.Invoke(D.Target(2),8);
    Exit;
  B234:
    v1 := D.Argument();
    if v1=0 then begin D.Step(240); goto B240 end else begin D.Step(236); goto B236 end;
  B236:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 7);
    begin D.Step(240); goto B240 end;
  B240:
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 245;
    D.Invoke(D.Target(2),8);
    Exit;
  B245:
    v1 := D.Argument();
    if v1=0 then begin D.Step(251); goto B251 end else begin D.Step(247); goto B247 end;
  B247:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 8);
    begin D.Step(251); goto B251 end;
  B251:
    D.ResultWord(59);
    D.ResultWord(1);
    PC := 257;
    D.Invoke(D.Target(2),8);
    Exit;
  B257:
    v1 := D.Argument();
    if v1=0 then begin D.Step(263); goto B263 end else begin D.Step(259); goto B259 end;
  B259:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 9);
    begin D.Step(263); goto B263 end;
  B263:
    D.ResultWord(8);
    D.ResultWord(1);
    PC := 268;
    D.Invoke(D.Target(2),8);
    Exit;
  B268:
    v1 := D.Argument();
    if v1=0 then begin D.Step(274); goto B274 end else begin D.Step(270); goto B270 end;
  B270:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 10);
    begin D.Step(274); goto B274 end;
  B274:
    D.ResultWord(60);
    D.ResultWord(1);
    PC := 280;
    D.Invoke(D.Target(2),8);
    Exit;
  B280:
    v1 := D.Argument();
    if v1=0 then begin D.Step(286); goto B286 end else begin D.Step(282); goto B282 end;
  B282:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 11);
    begin D.Step(286); goto B286 end;
  B286:
    D.ResultWord(9);
    D.ResultWord(1);
    PC := 291;
    D.Invoke(D.Target(2),8);
    Exit;
  B291:
    v1 := D.Argument();
    if v1=0 then begin D.Step(297); goto B297 end else begin D.Step(293); goto B293 end;
  B293:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 12);
    begin D.Step(297); goto B297 end;
  B297:
    D.ResultWord(61);
    D.ResultWord(1);
    PC := 303;
    D.Invoke(D.Target(2),8);
    Exit;
  B303:
    v1 := D.Argument();
    if v1=0 then begin D.Step(309); goto B309 end else begin D.Step(305); goto B305 end;
  B305:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 13);
    begin D.Step(309); goto B309 end;
  B309:
    D.ResultWord(10);
    D.ResultWord(1);
    PC := 314;
    D.Invoke(D.Target(2),8);
    Exit;
  B314:
    v1 := D.Argument();
    if v1=0 then begin D.Step(320); goto B320 end else begin D.Step(316); goto B316 end;
  B316:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 14);
    begin D.Step(320); goto B320 end;
  B320:
    D.ResultWord(62);
    D.ResultWord(1);
    PC := 326;
    D.Invoke(D.Target(2),8);
    Exit;
  B326:
    v1 := D.Argument();
    if v1=0 then begin D.Step(332); goto B332 end else begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 15);
    begin D.Step(332); goto B332 end;
  B332:
    D.ResultWord(11);
    D.ResultWord(1);
    PC := 337;
    D.Invoke(D.Target(2),8);
    Exit;
  B337:
    v1 := D.Argument();
    if v1=0 then begin D.Step(344); goto B344 end else begin D.Step(339); goto B339 end;
  B339:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 16);
    begin D.Step(344); goto B344 end;
  B344:
    D.ResultWord(63);
    D.ResultWord(1);
    PC := 350;
    D.Invoke(D.Target(2),8);
    Exit;
  B350:
    v1 := D.Argument();
    if v1=0 then begin D.Step(357); goto B357 end else begin D.Step(352); goto B352 end;
  B352:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 17);
    begin D.Step(357); goto B357 end;
  B357:
    D.ResultWord(12);
    D.ResultWord(1);
    PC := 362;
    D.Invoke(D.Target(2),8);
    Exit;
  B362:
    v1 := D.Argument();
    if v1=0 then begin D.Step(369); goto B369 end else begin D.Step(364); goto B364 end;
  B364:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 18);
    begin D.Step(369); goto B369 end;
  B369:
    D.ResultWord(64);
    D.ResultWord(1);
    PC := 375;
    D.Invoke(D.Target(2),8);
    Exit;
  B375:
    v1 := D.Argument();
    if v1=0 then begin D.Step(382); goto B382 end else begin D.Step(377); goto B377 end;
  B377:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 19);
    begin D.Step(382); goto B382 end;
  B382:
    D.ResultWord(13);
    D.ResultWord(1);
    PC := 387;
    D.Invoke(D.Target(2),8);
    Exit;
  B387:
    v1 := D.Argument();
    if v1=0 then begin D.Step(394); goto B394 end else begin D.Step(389); goto B389 end;
  B389:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 20);
    begin D.Step(394); goto B394 end;
  B394:
    D.ResultWord(65);
    D.ResultWord(1);
    PC := 400;
    D.Invoke(D.Target(2),8);
    Exit;
  B400:
    v1 := D.Argument();
    if v1=0 then begin D.Step(407); goto B407 end else begin D.Step(402); goto B402 end;
  B402:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 21);
    begin D.Step(407); goto B407 end;
  B407:
    D.ResultWord(14);
    D.ResultWord(1);
    PC := 412;
    D.Invoke(D.Target(2),8);
    Exit;
  B412:
    v1 := D.Argument();
    if v1=0 then begin D.Step(419); goto B419 end else begin D.Step(414); goto B414 end;
  B414:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 22);
    begin D.Step(419); goto B419 end;
  B419:
    D.ResultWord(66);
    D.ResultWord(1);
    PC := 425;
    D.Invoke(D.Target(2),8);
    Exit;
  B425:
    v1 := D.Argument();
    if v1=0 then begin D.Step(432); goto B432 end else begin D.Step(427); goto B427 end;
  B427:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 23);
    begin D.Step(432); goto B432 end;
  B432:
    D.ResultWord(15);
    D.ResultWord(1);
    PC := 437;
    D.Invoke(D.Target(2),8);
    Exit;
  B437:
    v1 := D.Argument();
    if v1=0 then begin D.Step(444); goto B444 end else begin D.Step(439); goto B439 end;
  B439:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 24);
    begin D.Step(444); goto B444 end;
  B444:
    D.ResultWord(67);
    D.ResultWord(1);
    PC := 450;
    D.Invoke(D.Target(2),8);
    Exit;
  B450:
    v1 := D.Argument();
    if v1=0 then begin D.Step(457); goto B457 end else begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 25);
    begin D.Step(457); goto B457 end;
  B457:
    D.ResultWord(16);
    D.ResultWord(1);
    PC := 463;
    D.Invoke(D.Target(2),8);
    Exit;
  B463:
    v1 := D.Argument();
    if v1=0 then begin D.Step(470); goto B470 end else begin D.Step(465); goto B465 end;
  B465:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 26);
    begin D.Step(470); goto B470 end;
  B470:
    D.ResultWord(68);
    D.ResultWord(1);
    PC := 476;
    D.Invoke(D.Target(2),8);
    Exit;
  B476:
    v1 := D.Argument();
    if v1=0 then begin D.Step(483); goto B483 end else begin D.Step(478); goto B478 end;
  B478:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 27);
    begin D.Step(483); goto B483 end;
  B483:
    D.ResultWord(17);
    D.ResultWord(1);
    PC := 489;
    D.Invoke(D.Target(2),8);
    Exit;
  B489:
    v1 := D.Argument();
    if v1=0 then begin D.Step(496); goto B496 end else begin D.Step(491); goto B491 end;
  B491:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 28);
    begin D.Step(496); goto B496 end;
  B496:
    D.ResultWord(69);
    D.ResultWord(1);
    PC := 502;
    D.Invoke(D.Target(2),8);
    Exit;
  B502:
    v1 := D.Argument();
    if v1=0 then begin D.Step(509); goto B509 end else begin D.Step(504); goto B504 end;
  B504:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 29);
    begin D.Step(509); goto B509 end;
  B509:
    D.ResultWord(18);
    D.ResultWord(1);
    PC := 515;
    D.Invoke(D.Target(2),8);
    Exit;
  B515:
    v1 := D.Argument();
    if v1=0 then begin D.Step(522); goto B522 end else begin D.Step(517); goto B517 end;
  B517:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 30);
    begin D.Step(522); goto B522 end;
  B522:
    D.ResultWord(70);
    D.ResultWord(1);
    PC := 528;
    D.Invoke(D.Target(2),8);
    Exit;
  B528:
    v1 := D.Argument();
    if v1=0 then begin PC := 535; Exit end else begin D.Step(530); goto B530 end;
  B530:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 31);
    begin PC := 535; Exit end;
  end;
  procedure Routine3_1;
  label B535;
  var v1: LongInt;
  begin
    case PC of
      535: goto B535;
    else D.Trap('invalid continuation') end;
  B535:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B537, B549, B557, B564, B572, B579, B587, B594, B602, B609, B617, B624, B632, B639, B647, B654, B662, B670, B679, B687, B696, B704, B713, B721, B730, B738, B747, B756, B765, B774, B783, B792, B801;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      537: goto B537;
      549: goto B549;
      557: goto B557;
      564: goto B564;
      572: goto B572;
      579: goto B579;
      587: goto B587;
      594: goto B594;
      602: goto B602;
      609: goto B609;
      617: goto B617;
      624: goto B624;
      632: goto B632;
      639: goto B639;
      647: goto B647;
      654: goto B654;
      662: goto B662;
      670: goto B670;
      679: goto B679;
      687: goto B687;
      696: goto B696;
      704: goto B704;
      713: goto B713;
      721: goto B721;
      730: goto B730;
      738: goto B738;
      747: goto B747;
      756: goto B756;
      765: goto B765;
      774: goto B774;
      783: goto B783;
      792: goto B792;
      801: goto B801;
    else D.Trap('invalid continuation') end;
  B537:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord((Cardinal(0)<32) and Odd(Cardinal(v3) shr (0 and 31)));
    D.ResultWord(3);
    D.ResultWord(v4);
    PC := 549;
    D.Invoke(D.Target(2),6);
    Exit;
  B549:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    D.ResultWord(55);
    D.ResultWord(v2);
    PC := 557;
    D.Invoke(D.Target(2),6);
    Exit;
  B557:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(2)<32) and Odd(Cardinal(v1) shr (2 and 31)));
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 564;
    D.Invoke(D.Target(2),6);
    Exit;
  B564:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(3)<32) and Odd(Cardinal(v1) shr (3 and 31)));
    D.ResultWord(56);
    D.ResultWord(v2);
    PC := 572;
    D.Invoke(D.Target(2),6);
    Exit;
  B572:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(4)<32) and Odd(Cardinal(v1) shr (4 and 31)));
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 579;
    D.Invoke(D.Target(2),6);
    Exit;
  B579:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(5)<32) and Odd(Cardinal(v1) shr (5 and 31)));
    D.ResultWord(57);
    D.ResultWord(v2);
    PC := 587;
    D.Invoke(D.Target(2),6);
    Exit;
  B587:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(6)<32) and Odd(Cardinal(v1) shr (6 and 31)));
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 594;
    D.Invoke(D.Target(2),6);
    Exit;
  B594:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    D.ResultWord(58);
    D.ResultWord(v2);
    PC := 602;
    D.Invoke(D.Target(2),6);
    Exit;
  B602:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(8)<32) and Odd(Cardinal(v1) shr (8 and 31)));
    D.ResultWord(7);
    D.ResultWord(v2);
    PC := 609;
    D.Invoke(D.Target(2),6);
    Exit;
  B609:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(9)<32) and Odd(Cardinal(v1) shr (9 and 31)));
    D.ResultWord(59);
    D.ResultWord(v2);
    PC := 617;
    D.Invoke(D.Target(2),6);
    Exit;
  B617:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(10)<32) and Odd(Cardinal(v1) shr (10 and 31)));
    D.ResultWord(8);
    D.ResultWord(v2);
    PC := 624;
    D.Invoke(D.Target(2),6);
    Exit;
  B624:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(11)<32) and Odd(Cardinal(v1) shr (11 and 31)));
    D.ResultWord(60);
    D.ResultWord(v2);
    PC := 632;
    D.Invoke(D.Target(2),6);
    Exit;
  B632:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(12)<32) and Odd(Cardinal(v1) shr (12 and 31)));
    D.ResultWord(9);
    D.ResultWord(v2);
    PC := 639;
    D.Invoke(D.Target(2),6);
    Exit;
  B639:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(13)<32) and Odd(Cardinal(v1) shr (13 and 31)));
    D.ResultWord(61);
    D.ResultWord(v2);
    PC := 647;
    D.Invoke(D.Target(2),6);
    Exit;
  B647:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(14)<32) and Odd(Cardinal(v1) shr (14 and 31)));
    D.ResultWord(10);
    D.ResultWord(v2);
    PC := 654;
    D.Invoke(D.Target(2),6);
    Exit;
  B654:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(15)<32) and Odd(Cardinal(v1) shr (15 and 31)));
    D.ResultWord(62);
    D.ResultWord(v2);
    PC := 662;
    D.Invoke(D.Target(2),6);
    Exit;
  B662:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(16)<32) and Odd(Cardinal(v1) shr (16 and 31)));
    D.ResultWord(11);
    D.ResultWord(v2);
    PC := 670;
    D.Invoke(D.Target(2),6);
    Exit;
  B670:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(17)<32) and Odd(Cardinal(v1) shr (17 and 31)));
    D.ResultWord(63);
    D.ResultWord(v2);
    PC := 679;
    D.Invoke(D.Target(2),6);
    Exit;
  B679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(18)<32) and Odd(Cardinal(v1) shr (18 and 31)));
    D.ResultWord(12);
    D.ResultWord(v2);
    PC := 687;
    D.Invoke(D.Target(2),6);
    Exit;
  B687:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(19)<32) and Odd(Cardinal(v1) shr (19 and 31)));
    D.ResultWord(64);
    D.ResultWord(v2);
    PC := 696;
    D.Invoke(D.Target(2),6);
    Exit;
  B696:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(20)<32) and Odd(Cardinal(v1) shr (20 and 31)));
    D.ResultWord(13);
    D.ResultWord(v2);
    PC := 704;
    D.Invoke(D.Target(2),6);
    Exit;
  B704:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(21)<32) and Odd(Cardinal(v1) shr (21 and 31)));
    D.ResultWord(65);
    D.ResultWord(v2);
    PC := 713;
    D.Invoke(D.Target(2),6);
    Exit;
  B713:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(22)<32) and Odd(Cardinal(v1) shr (22 and 31)));
    D.ResultWord(14);
    D.ResultWord(v2);
    PC := 721;
    D.Invoke(D.Target(2),6);
    Exit;
  B721:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(23)<32) and Odd(Cardinal(v1) shr (23 and 31)));
    D.ResultWord(66);
    D.ResultWord(v2);
    PC := 730;
    D.Invoke(D.Target(2),6);
    Exit;
  B730:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(24)<32) and Odd(Cardinal(v1) shr (24 and 31)));
    D.ResultWord(15);
    D.ResultWord(v2);
    PC := 738;
    D.Invoke(D.Target(2),6);
    Exit;
  B738:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(25)<32) and Odd(Cardinal(v1) shr (25 and 31)));
    D.ResultWord(67);
    D.ResultWord(v2);
    PC := 747;
    D.Invoke(D.Target(2),6);
    Exit;
  B747:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(26)<32) and Odd(Cardinal(v1) shr (26 and 31)));
    D.ResultWord(16);
    D.ResultWord(v2);
    PC := 756;
    D.Invoke(D.Target(2),6);
    Exit;
  B756:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(27)<32) and Odd(Cardinal(v1) shr (27 and 31)));
    D.ResultWord(68);
    D.ResultWord(v2);
    PC := 765;
    D.Invoke(D.Target(2),6);
    Exit;
  B765:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(28)<32) and Odd(Cardinal(v1) shr (28 and 31)));
    D.ResultWord(17);
    D.ResultWord(v2);
    PC := 774;
    D.Invoke(D.Target(2),6);
    Exit;
  B774:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(29)<32) and Odd(Cardinal(v1) shr (29 and 31)));
    D.ResultWord(69);
    D.ResultWord(v2);
    PC := 783;
    D.Invoke(D.Target(2),6);
    Exit;
  B783:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(30)<32) and Odd(Cardinal(v1) shr (30 and 31)));
    D.ResultWord(18);
    D.ResultWord(v2);
    PC := 792;
    D.Invoke(D.Target(2),6);
    Exit;
  B792:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(31)<32) and Odd(Cardinal(v1) shr (31 and 31)));
    D.ResultWord(70);
    D.ResultWord(v2);
    PC := 801;
    D.Invoke(D.Target(2),6);
    Exit;
  B801:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B802, B809, B815, B821, B827, B833, B839, B844, B983, B992, B998, B1001, B1014, B1017, B1023, B1029;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      802: goto B802;
      809: goto B809;
      815: goto B815;
      821: goto B821;
      827: goto B827;
      833: goto B833;
      839: goto B839;
      844: goto B844;
      983: goto B983;
      992: goto B992;
      998: goto B998;
      1001: goto B1001;
      1014: goto B1014;
      1017: goto B1017;
      1023: goto B1023;
      1029: goto B1029;
    else D.Trap('invalid continuation') end;
  B802:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(22);
    D.ResultWord(1);
    PC := 809;
    D.Invoke(D.Target(2),6);
    Exit;
  B809:
    D.ResultWord(74);
    D.ResultWord(0);
    PC := 815;
    D.Invoke(D.Target(2),6);
    Exit;
  B815:
    D.ResultWord(20);
    D.ResultWord(1);
    PC := 821;
    D.Invoke(D.Target(2),6);
    Exit;
  B821:
    D.ResultWord(72);
    D.ResultWord(1);
    PC := 827;
    D.Invoke(D.Target(2),6);
    Exit;
  B827:
    D.ResultWord(21);
    D.ResultWord(1);
    PC := 833;
    D.Invoke(D.Target(2),6);
    Exit;
  B833:
    D.ResultWord(73);
    D.ResultWord(1);
    PC := 839;
    D.Invoke(D.Target(2),6);
    Exit;
  B839:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    v3 := v1 xor (v2);
    D.ResultWord(v3);
    PC := 844;
    D.Enter(4,D.Frame^);
    Exit;
  B844:
    v1 := D.Reserve(32);
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.Words[D.Check(Int64(v1)+1)] := 55;
    D.Words[D.Check(Int64(v1)+2)] := 4;
    D.Words[D.Check(Int64(v1)+3)] := 56;
    D.Words[D.Check(Int64(v1)+4)] := 5;
    D.Words[D.Check(Int64(v1)+5)] := 57;
    D.Words[D.Check(Int64(v1)+6)] := 6;
    D.Words[D.Check(Int64(v1)+7)] := 58;
    D.Words[D.Check(Int64(v1)+8)] := 7;
    D.Words[D.Check(Int64(v1)+9)] := 59;
    D.Words[D.Check(Int64(v1)+10)] := 8;
    D.Words[D.Check(Int64(v1)+11)] := 60;
    D.Words[D.Check(Int64(v1)+12)] := 9;
    D.Words[D.Check(Int64(v1)+13)] := 61;
    D.Words[D.Check(Int64(v1)+14)] := 10;
    D.Words[D.Check(Int64(v1)+15)] := 62;
    D.Words[D.Check(Int64(v1)+16)] := 11;
    D.Words[D.Check(Int64(v1)+17)] := 63;
    D.Words[D.Check(Int64(v1)+18)] := 12;
    D.Words[D.Check(Int64(v1)+19)] := 64;
    D.Words[D.Check(Int64(v1)+20)] := 13;
    D.Words[D.Check(Int64(v1)+21)] := 65;
    D.Words[D.Check(Int64(v1)+22)] := 14;
    D.Words[D.Check(Int64(v1)+23)] := 66;
    D.Words[D.Check(Int64(v1)+24)] := 15;
    D.Words[D.Check(Int64(v1)+25)] := 67;
    D.Words[D.Check(Int64(v1)+26)] := 16;
    D.Words[D.Check(Int64(v1)+27)] := 68;
    D.Words[D.Check(Int64(v1)+28)] := 17;
    D.Words[D.Check(Int64(v1)+29)] := 69;
    D.Words[D.Check(Int64(v1)+30)] := 18;
    D.Words[D.Check(Int64(v1)+31)] := 70;
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 983;
    D.Invoke(D.Target(2),4);
    Exit;
  B983:
    D.Release(32);
    D.ResultWord(19);
    D.ResultWord(0);
    PC := 992;
    D.Invoke(D.Target(2),7);
    Exit;
  B992:
    D.ResultWord(71);
    D.ResultWord(0);
    PC := 998;
    D.Invoke(D.Target(2),7);
    Exit;
  B998:
    v1 := D.Words[D.Global(3)];
    if v1=0 then begin D.Step(1017); goto B1017 end else begin D.Step(1001); goto B1001 end;
  B1001:
    v1 := D.Pool()+62;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(53);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1014;
    D.Invoke(D.Target(1),1);
    Exit;
  B1014:
    D.Release(1);
    PC := 1017;
    D.Enter(2,D.Frame^);
    Exit;
  B1017:
    D.ResultWord(19);
    D.ResultWord(1);
    PC := 1023;
    D.Invoke(D.Target(2),7);
    Exit;
  B1023:
    D.ResultWord(71);
    D.ResultWord(1);
    PC := 1029;
    D.Invoke(D.Target(2),7);
    Exit;
  B1029:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1030, B1036, B1042, B1044, B1050, B1056, B1059, B1074, B1077, B1083, B1089, B1228, B1237;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1030: goto B1030;
      1036: goto B1036;
      1042: goto B1042;
      1044: goto B1044;
      1050: goto B1050;
      1056: goto B1056;
      1059: goto B1059;
      1074: goto B1074;
      1077: goto B1077;
      1083: goto B1083;
      1089: goto B1089;
      1228: goto B1228;
      1237: goto B1237;
    else D.Trap('invalid continuation') end;
  B1030:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 1036;
    D.Enter(5,D.Frame^);
    Exit;
  B1036:
    D.ResultWord(20);
    D.ResultWord(0);
    PC := 1042;
    D.Invoke(D.Target(2),6);
    Exit;
  B1042:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1044;
    D.Enter(4,D.Frame^);
    Exit;
  B1044:
    D.ResultWord(19);
    D.ResultWord(0);
    PC := 1050;
    D.Invoke(D.Target(2),7);
    Exit;
  B1050:
    D.ResultWord(71);
    D.ResultWord(0);
    PC := 1056;
    D.Invoke(D.Target(2),7);
    Exit;
  B1056:
    v1 := D.Words[D.Global(3)];
    if v1=0 then begin D.Step(1077); goto B1077 end else begin D.Step(1059); goto B1059 end;
  B1059:
    v1 := D.Pool()+76;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(48);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1074;
    D.Invoke(D.Target(1),1);
    Exit;
  B1074:
    D.Release(2);
    PC := 1077;
    D.Enter(2,D.Frame^);
    Exit;
  B1077:
    D.ResultWord(19);
    D.ResultWord(1);
    PC := 1083;
    D.Invoke(D.Target(2),7);
    Exit;
  B1083:
    D.ResultWord(71);
    D.ResultWord(1);
    PC := 1089;
    D.Invoke(D.Target(2),7);
    Exit;
  B1089:
    v1 := D.Reserve(32);
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.Words[D.Check(Int64(v1)+1)] := 55;
    D.Words[D.Check(Int64(v1)+2)] := 4;
    D.Words[D.Check(Int64(v1)+3)] := 56;
    D.Words[D.Check(Int64(v1)+4)] := 5;
    D.Words[D.Check(Int64(v1)+5)] := 57;
    D.Words[D.Check(Int64(v1)+6)] := 6;
    D.Words[D.Check(Int64(v1)+7)] := 58;
    D.Words[D.Check(Int64(v1)+8)] := 7;
    D.Words[D.Check(Int64(v1)+9)] := 59;
    D.Words[D.Check(Int64(v1)+10)] := 8;
    D.Words[D.Check(Int64(v1)+11)] := 60;
    D.Words[D.Check(Int64(v1)+12)] := 9;
    D.Words[D.Check(Int64(v1)+13)] := 61;
    D.Words[D.Check(Int64(v1)+14)] := 10;
    D.Words[D.Check(Int64(v1)+15)] := 62;
    D.Words[D.Check(Int64(v1)+16)] := 11;
    D.Words[D.Check(Int64(v1)+17)] := 63;
    D.Words[D.Check(Int64(v1)+18)] := 12;
    D.Words[D.Check(Int64(v1)+19)] := 64;
    D.Words[D.Check(Int64(v1)+20)] := 13;
    D.Words[D.Check(Int64(v1)+21)] := 65;
    D.Words[D.Check(Int64(v1)+22)] := 14;
    D.Words[D.Check(Int64(v1)+23)] := 66;
    D.Words[D.Check(Int64(v1)+24)] := 15;
    D.Words[D.Check(Int64(v1)+25)] := 67;
    D.Words[D.Check(Int64(v1)+26)] := 16;
    D.Words[D.Check(Int64(v1)+27)] := 68;
    D.Words[D.Check(Int64(v1)+28)] := 17;
    D.Words[D.Check(Int64(v1)+29)] := 69;
    D.Words[D.Check(Int64(v1)+30)] := 18;
    D.Words[D.Check(Int64(v1)+31)] := 70;
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1228;
    D.Invoke(D.Target(2),5);
    Exit;
  B1228:
    D.Release(32);
    D.ResultWord(74);
    D.ResultWord(1);
    PC := 1237;
    D.Invoke(D.Target(2),6);
    Exit;
  B1237:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1238, B1243, B1382, B1391, B1397, B1403, B1409, B1415, B1416, B1420, B1433, B1448, B1451, B1457, B1463;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1238: goto B1238;
      1243: goto B1243;
      1382: goto B1382;
      1391: goto B1391;
      1397: goto B1397;
      1403: goto B1403;
      1409: goto B1409;
      1415: goto B1415;
      1416: goto B1416;
      1420: goto B1420;
      1433: goto B1433;
      1448: goto B1448;
      1451: goto B1451;
      1457: goto B1457;
      1463: goto B1463;
    else D.Trap('invalid continuation') end;
  B1238:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1243;
    D.Enter(5,D.Frame^);
    Exit;
  B1243:
    v1 := D.Reserve(32);
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.Words[D.Check(Int64(v1)+1)] := 55;
    D.Words[D.Check(Int64(v1)+2)] := 4;
    D.Words[D.Check(Int64(v1)+3)] := 56;
    D.Words[D.Check(Int64(v1)+4)] := 5;
    D.Words[D.Check(Int64(v1)+5)] := 57;
    D.Words[D.Check(Int64(v1)+6)] := 6;
    D.Words[D.Check(Int64(v1)+7)] := 58;
    D.Words[D.Check(Int64(v1)+8)] := 7;
    D.Words[D.Check(Int64(v1)+9)] := 59;
    D.Words[D.Check(Int64(v1)+10)] := 8;
    D.Words[D.Check(Int64(v1)+11)] := 60;
    D.Words[D.Check(Int64(v1)+12)] := 9;
    D.Words[D.Check(Int64(v1)+13)] := 61;
    D.Words[D.Check(Int64(v1)+14)] := 10;
    D.Words[D.Check(Int64(v1)+15)] := 62;
    D.Words[D.Check(Int64(v1)+16)] := 11;
    D.Words[D.Check(Int64(v1)+17)] := 63;
    D.Words[D.Check(Int64(v1)+18)] := 12;
    D.Words[D.Check(Int64(v1)+19)] := 64;
    D.Words[D.Check(Int64(v1)+20)] := 13;
    D.Words[D.Check(Int64(v1)+21)] := 65;
    D.Words[D.Check(Int64(v1)+22)] := 14;
    D.Words[D.Check(Int64(v1)+23)] := 66;
    D.Words[D.Check(Int64(v1)+24)] := 15;
    D.Words[D.Check(Int64(v1)+25)] := 67;
    D.Words[D.Check(Int64(v1)+26)] := 16;
    D.Words[D.Check(Int64(v1)+27)] := 68;
    D.Words[D.Check(Int64(v1)+28)] := 17;
    D.Words[D.Check(Int64(v1)+29)] := 69;
    D.Words[D.Check(Int64(v1)+30)] := 18;
    D.Words[D.Check(Int64(v1)+31)] := 70;
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1382;
    D.Invoke(D.Target(2),5);
    Exit;
  B1382:
    D.Release(32);
    D.ResultWord(20);
    D.ResultWord(0);
    PC := 1391;
    D.Invoke(D.Target(2),6);
    Exit;
  B1391:
    D.ResultWord(22);
    D.ResultWord(0);
    PC := 1397;
    D.Invoke(D.Target(2),6);
    Exit;
  B1397:
    D.ResultWord(74);
    D.ResultWord(1);
    PC := 1403;
    D.Invoke(D.Target(2),6);
    Exit;
  B1403:
    D.ResultWord(19);
    D.ResultWord(0);
    PC := 1409;
    D.Invoke(D.Target(2),7);
    Exit;
  B1409:
    D.ResultWord(71);
    D.ResultWord(0);
    PC := 1415;
    D.Invoke(D.Target(2),7);
    Exit;
  B1415:
    PC := 1416;
    D.Enter(3,D.Frame^);
    Exit;
  B1416:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(3)];
    if v2=0 then begin D.Step(1451); goto B1451 end else begin D.Step(1420); goto B1420 end;
  B1420:
    v1 := D.Pool()+89;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(43);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1433;
    D.Invoke(D.Target(1),1);
    Exit;
  B1433:
    D.Release(1);
    v1 := D.Pool()+100;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1448;
    D.Invoke(D.Target(1),1);
    Exit;
  B1448:
    D.Release(1);
    PC := 1451;
    D.Enter(2,D.Frame^);
    Exit;
  B1451:
    D.ResultWord(19);
    D.ResultWord(1);
    PC := 1457;
    D.Invoke(D.Target(2),7);
    Exit;
  B1457:
    D.ResultWord(71);
    D.ResultWord(1);
    PC := 1463;
    D.Invoke(D.Target(2),7);
    Exit;
  B1463:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1465, B1472, B1481, B1483, B1489, B1510, B1513, B1522;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1465: goto B1465;
      1472: goto B1472;
      1481: goto B1481;
      1483: goto B1483;
      1489: goto B1489;
      1510: goto B1510;
      1513: goto B1513;
      1522: goto B1522;
    else D.Trap('invalid continuation') end;
  B1465:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 31;
    begin D.Step(1472); goto B1472 end;
  B1472:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if Cardinal(v1)>31 then D.Trap('set element');
    v2 := LongInt(Cardinal(1) shl v1);
    v3 := -(1);
    v4 := v2 xor (v3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1481;
    D.Enter(6,D.Frame^);
    Exit;
  B1481:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 1483;
    D.Enter(7,D.Frame^);
    Exit;
  B1483:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1513); goto B1513 end else begin D.Step(1489); goto B1489 end;
  B1489:
    v1 := D.Pool()+105;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := v6 xor (v7);
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(89);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1510;
    D.Invoke(D.Target(1),1);
    Exit;
  B1510:
    D.Release(4);
    PC := 1513;
    D.Enter(1,D.Frame^);
    Exit;
  B1513:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1472); goto B1472 end else begin D.Step(1522); goto B1522 end;
  B1522:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1523, B1527, B1530, B1532;
  var v1, v2: LongInt;
  begin
    case PC of
      1523: goto B1523;
      1527: goto B1527;
      1530: goto B1530;
      1532: goto B1532;
    else D.Trap('invalid continuation') end;
  B1523:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1527;
    D.Enter(6,D.Frame^);
    Exit;
  B1527:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1530;
    D.Enter(6,D.Frame^);
    Exit;
  B1530:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1532;
    D.Enter(7,D.Frame^);
    Exit;
  B1532:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1533, B1540, B1553, B1563, B1576, B1579, B1604, B1614, B1627, B1630, B1639;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1533: goto B1533;
      1540: goto B1540;
      1553: goto B1553;
      1563: goto B1563;
      1576: goto B1576;
      1579: goto B1579;
      1604: goto B1604;
      1614: goto B1614;
      1627: goto B1627;
      1630: goto B1630;
      1639: goto B1639;
    else D.Trap('invalid continuation') end;
  B1533:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 30;
    begin D.Step(1540); goto B1540 end;
  B1540:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    v4 := v1 xor (v3);
    v5 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(-286331154);
    D.ResultWord(v5);
    PC := 1553;
    D.Enter(9,D.Frame^);
    Exit;
  B1553:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 <> -286331154);
    if v2=0 then begin D.Step(1579); goto B1579 end else begin D.Step(1563); goto B1563 end;
  B1563:
    v1 := D.Pool()+128;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1576;
    D.Invoke(D.Target(1),1);
    Exit;
  B1576:
    D.Release(1);
    PC := 1579;
    D.Enter(1,D.Frame^);
    Exit;
  B1579:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (131071));
    v3 := D.Words[D.Global(2)];
    v4 := v3 or (131071);
    v5 := D.Words[D.Check(D.Frame^+4)];
    if Cardinal(v5)>31 then D.Trap('set element');
    v6 := LongInt(Cardinal(1) shl v5);
    v7 := v4 xor (v6);
    v8 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(-286331154);
    D.ResultWord(v8);
    PC := 1604;
    D.Enter(9,D.Frame^);
    Exit;
  B1604:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 <> -286331154);
    if v2=0 then begin D.Step(1630); goto B1630 end else begin D.Step(1614); goto B1614 end;
  B1614:
    v1 := D.Pool()+138;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1627;
    D.Invoke(D.Target(1),1);
    Exit;
  B1627:
    D.Release(1);
    PC := 1630;
    D.Enter(1,D.Frame^);
    Exit;
  B1630:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1540); goto B1540 end else begin D.Step(1639); goto B1639 end;
  B1639:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1640, B1651, B1660, B1671, B1676, B1681, B1690, B1696, B1702, B1708, B1714, B1720, B1726, B1772, B1775, B1776;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1640: goto B1640;
      1651: goto B1651;
      1660: goto B1660;
      1671: goto B1671;
      1676: goto B1676;
      1681: goto B1681;
      1690: goto B1690;
      1696: goto B1696;
      1702: goto B1702;
      1708: goto B1708;
      1714: goto B1714;
      1720: goto B1720;
      1726: goto B1726;
      1772: goto B1772;
      1775: goto B1775;
      1776: goto B1776;
    else D.Trap('invalid continuation') end;
  B1640:
    D.Words[D.Global(2)] := 9437184;
    D.Words[D.Global(4)] := 1;
    D.Words[D.Global(5)] := 192;
    begin D.Step(1651); goto B1651 end;
  B1651:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1660;
    D.Invoke(D.Target(2),5);
    Exit;
  B1660:
    D.Release(1);
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(4)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1651); goto B1651 end else begin D.Step(1671); goto B1671 end;
  B1671:
    D.Words[D.Global(4)] := 1;
    D.Words[D.Global(5)] := 192;
    begin D.Step(1676); goto B1676 end;
  B1676:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1681;
    D.Invoke(D.Target(2),6);
    Exit;
  B1681:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(4)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1676); goto B1676 end else begin D.Step(1690); goto B1690 end;
  B1690:
    D.ResultWord(75);
    D.ResultWord(1);
    PC := 1696;
    D.Invoke(D.Target(2),6);
    Exit;
  B1696:
    D.ResultWord(78);
    D.ResultWord(1);
    PC := 1702;
    D.Invoke(D.Target(2),6);
    Exit;
  B1702:
    D.ResultWord(19);
    D.ResultWord(1);
    PC := 1708;
    D.Invoke(D.Target(2),6);
    Exit;
  B1708:
    D.ResultWord(71);
    D.ResultWord(1);
    PC := 1714;
    D.Invoke(D.Target(2),6);
    Exit;
  B1714:
    D.ResultWord(19);
    D.ResultWord(0);
    PC := 1720;
    D.Invoke(D.Target(2),8);
    Exit;
  B1720:
    v1 := D.Argument();
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 1726;
    D.Invoke(D.Target(2),3);
    Exit;
  B1726:
    v1 := D.Reserve(10);
    D.Words[D.Check(Int64(v1)+0)] := 19;
    D.Words[D.Check(Int64(v1)+1)] := 71;
    D.Words[D.Check(Int64(v1)+2)] := 20;
    D.Words[D.Check(Int64(v1)+3)] := 72;
    D.Words[D.Check(Int64(v1)+4)] := 21;
    D.Words[D.Check(Int64(v1)+5)] := 73;
    D.Words[D.Check(Int64(v1)+6)] := 22;
    D.Words[D.Check(Int64(v1)+7)] := 74;
    D.Words[D.Check(Int64(v1)+8)] := 75;
    D.Words[D.Check(Int64(v1)+9)] := 78;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 1772;
    D.Invoke(D.Target(2),4);
    Exit;
  B1772:
    D.Release(10);
    PC := 1775;
    D.Enter(8,D.Frame^);
    Exit;
  B1775:
    PC := 1776;
    D.Enter(10,D.Frame^);
    Exit;
  B1776:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    44..79: Routine1;
    80..143: Routine2;
    144..530: Routine3;
    535..535: Routine3_1;
    537..801: Routine4;
    802..1029: Routine5;
    1030..1237: Routine6;
    1238..1463: Routine7;
    1465..1522: Routine8;
    1523..1532: Routine9;
    1533..1639: Routine10;
    1640..1776: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
