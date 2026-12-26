unit ExAot685_ram6;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from utk6/ram6.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init685(var Image: TCodeModule);
procedure Run685(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init685(var Image: TCodeModule);
  const DataBytes: array[0..611] of Byte = (
    114,97,109,54,0,0,0,0,32,238,193,214,205,201,212,197,32,204,192,194,213,192,32,203,204,193,215,201,219,213,32,196,
    204,209,32,208,210,207,196,207,204,214,197,206,201,209,46,46,46,92,114,0,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,92,110,0,
    239,219,201,194,203,193,32,208,210,207,200,207,214,196,197,206,201,209,32,196,193,206,206,217,200,58,92,110,32,32,32,193,
    196,210,197,211,32,37,36,53,104,44,32,218,193,208,201,211,193,206,207,32,37,36,56,104,44,32,208,210,207,222,201,212,
    193,206,207,32,37,36,56,104,44,32,210,193,218,206,201,195,193,32,37,36,56,104,46,92,110,0,0,0,239,219,201,194,
    203,193,32,208,210,207,200,207,214,196,197,206,201,209,32,193,196,210,197,211,193,44,32,194,201,212,32,37,100,46,92,110,
    0,0,0,0,239,219,201,194,203,193,32,208,210,207,200,207,214,196,197,206,201,209,32,193,196,210,197,211,193,44,32,194,
    201,212,32,37,100,46,92,110,0,0,0,0,240,193,205,209,212,216,32,206,197,32,210,197,193,199,201,210,213,197,212,32,
    206,197,32,206,193,32,207,196,201,206,32,201,218,32,215,207,218,205,207,214,206,217,200,32,193,196,210,197,211,207,215,46,
    92,110,0,0,240,210,207,215,197,210,216,212,197,32,193,196,210,197,211,206,217,202,32,196,197,219,201,198,210,193,212,207,
    210,32,40,68,50,44,32,68,56,44,32,68,49,53,44,32,46,46,46,41,46,92,110,0,247,32,193,196,210,197,211,206,
    217,202,32,210,197,199,201,211,212,210,32,218,193,206,197,211,197,206,32,193,196,210,197,211,32,48,48,48,48,46,92,110,
    0,0,0,0,225,196,210,197,211,193,32,208,193,205,209,212,201,32,37,36,53,104,46,46,37,36,53,104,46,92,110,0,
    240,193,205,209,212,216,32,210,197,193,199,201,210,213,197,212,32,206,193,32,196,215,193,32,196,201,193,208,193,218,207,206,
    193,32,193,196,210,197,211,207,215,58,32,37,36,53,104,46,46,37,36,53,104,32,201,32,37,36,53,104,46,46,37,36,
    53,104,46,92,110,0,0,0,240,210,207,215,197,210,216,212,197,32,193,196,210,197,211,206,217,202,32,196,197,219,201,198,
    210,193,212,207,210,32,40,68,50,44,32,68,56,44,32,68,49,53,44,32,46,46,46,41,46,92,110,0,178,6,0,0,
    40,0,0,0,76,0,0,0,213,1,0,0,222,2,0,0,163,3,0,0,117,4,0,0,91,5,0,0,147,5,0,0,
    254,5,0,0);

  begin with Image do begin
    Name := 'ram6'; Path := Name+'.pas';
    Pool := 143; Procs := 10; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 9; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 682;
    Imports[2].Target := 847;
  end end;

procedure Run685(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B40, B48, B60, B63, B75;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      40: goto B40;
      48: goto B48;
      60: goto B60;
      63: goto B63;
      75: goto B75;
    else D.Trap('invalid continuation') end;
  B40:
    D.Reserve(1);
    D.ResultWord(71);
    D.ResultWord(1);
    PC := 48;
    D.Invoke(D.Target(2),8);
    Exit;
  B48:
    v1 := D.Argument();
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(43);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 60;
    D.Invoke(D.Target(1),1);
    Exit;
  B60:
    PC := 63;
    D.Invoke(D.Target(1),11);
    Exit;
  B63:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+13;
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(43);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 75;
    D.Invoke(D.Target(1),1);
    Exit;
  B75:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B76, B85, B87, B91, B97, B99, B103, B108, B110, B114, B120, B122, B126, B131, B133, B137, B143, B145, B149, B154, B156, B160, B166, B168, B172, B177, B179, B183, B189, B191, B195, B200, B202, B206, B212, B214, B218, B223, B225, B229, B235, B237, B241, B246, B248, B252, B258, B260, B264, B269, B271, B276, B282, B284, B289, B294, B296, B301, B307, B309, B314, B319, B321, B326, B332, B334, B339, B344, B346, B351, B357, B359, B364, B369, B371, B376, B382, B384, B389, B395, B397, B402, B408, B410, B415, B421, B423, B428, B434, B436, B441, B447, B449, B454, B460, B462;
  var v1, v2: LongInt;
  begin
    case PC of
      76: goto B76;
      85: goto B85;
      87: goto B87;
      91: goto B91;
      97: goto B97;
      99: goto B99;
      103: goto B103;
      108: goto B108;
      110: goto B110;
      114: goto B114;
      120: goto B120;
      122: goto B122;
      126: goto B126;
      131: goto B131;
      133: goto B133;
      137: goto B137;
      143: goto B143;
      145: goto B145;
      149: goto B149;
      154: goto B154;
      156: goto B156;
      160: goto B160;
      166: goto B166;
      168: goto B168;
      172: goto B172;
      177: goto B177;
      179: goto B179;
      183: goto B183;
      189: goto B189;
      191: goto B191;
      195: goto B195;
      200: goto B200;
      202: goto B202;
      206: goto B206;
      212: goto B212;
      214: goto B214;
      218: goto B218;
      223: goto B223;
      225: goto B225;
      229: goto B229;
      235: goto B235;
      237: goto B237;
      241: goto B241;
      246: goto B246;
      248: goto B248;
      252: goto B252;
      258: goto B258;
      260: goto B260;
      264: goto B264;
      269: goto B269;
      271: goto B271;
      276: goto B276;
      282: goto B282;
      284: goto B284;
      289: goto B289;
      294: goto B294;
      296: goto B296;
      301: goto B301;
      307: goto B307;
      309: goto B309;
      314: goto B314;
      319: goto B319;
      321: goto B321;
      326: goto B326;
      332: goto B332;
      334: goto B334;
      339: goto B339;
      344: goto B344;
      346: goto B346;
      351: goto B351;
      357: goto B357;
      359: goto B359;
      364: goto B364;
      369: goto B369;
      371: goto B371;
      376: goto B376;
      382: goto B382;
      384: goto B384;
      389: goto B389;
      395: goto B395;
      397: goto B397;
      402: goto B402;
      408: goto B408;
      410: goto B410;
      415: goto B415;
      421: goto B421;
      423: goto B423;
      428: goto B428;
      434: goto B434;
      436: goto B436;
      441: goto B441;
      447: goto B447;
      449: goto B449;
      454: goto B454;
      460: goto B460;
      462: goto B462;
    else D.Trap('invalid continuation') end;
  B76:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.ResultWord(3);
    D.ResultWord(1);
    PC := 85;
    D.Invoke(D.Target(2),8);
    Exit;
  B85:
    v1 := D.Argument();
    if v1=0 then begin D.Step(91); goto B91 end else begin D.Step(87); goto B87 end;
  B87:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 0);
    begin D.Step(91); goto B91 end;
  B91:
    D.ResultWord(55);
    D.ResultWord(1);
    PC := 97;
    D.Invoke(D.Target(2),8);
    Exit;
  B97:
    v1 := D.Argument();
    if v1=0 then begin D.Step(103); goto B103 end else begin D.Step(99); goto B99 end;
  B99:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 1);
    begin D.Step(103); goto B103 end;
  B103:
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 108;
    D.Invoke(D.Target(2),8);
    Exit;
  B108:
    v1 := D.Argument();
    if v1=0 then begin D.Step(114); goto B114 end else begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 2);
    begin D.Step(114); goto B114 end;
  B114:
    D.ResultWord(56);
    D.ResultWord(1);
    PC := 120;
    D.Invoke(D.Target(2),8);
    Exit;
  B120:
    v1 := D.Argument();
    if v1=0 then begin D.Step(126); goto B126 end else begin D.Step(122); goto B122 end;
  B122:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 3);
    begin D.Step(126); goto B126 end;
  B126:
    D.ResultWord(5);
    D.ResultWord(1);
    PC := 131;
    D.Invoke(D.Target(2),8);
    Exit;
  B131:
    v1 := D.Argument();
    if v1=0 then begin D.Step(137); goto B137 end else begin D.Step(133); goto B133 end;
  B133:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 4);
    begin D.Step(137); goto B137 end;
  B137:
    D.ResultWord(57);
    D.ResultWord(1);
    PC := 143;
    D.Invoke(D.Target(2),8);
    Exit;
  B143:
    v1 := D.Argument();
    if v1=0 then begin D.Step(149); goto B149 end else begin D.Step(145); goto B145 end;
  B145:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 5);
    begin D.Step(149); goto B149 end;
  B149:
    D.ResultWord(6);
    D.ResultWord(1);
    PC := 154;
    D.Invoke(D.Target(2),8);
    Exit;
  B154:
    v1 := D.Argument();
    if v1=0 then begin D.Step(160); goto B160 end else begin D.Step(156); goto B156 end;
  B156:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 6);
    begin D.Step(160); goto B160 end;
  B160:
    D.ResultWord(58);
    D.ResultWord(1);
    PC := 166;
    D.Invoke(D.Target(2),8);
    Exit;
  B166:
    v1 := D.Argument();
    if v1=0 then begin D.Step(172); goto B172 end else begin D.Step(168); goto B168 end;
  B168:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 7);
    begin D.Step(172); goto B172 end;
  B172:
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 177;
    D.Invoke(D.Target(2),8);
    Exit;
  B177:
    v1 := D.Argument();
    if v1=0 then begin D.Step(183); goto B183 end else begin D.Step(179); goto B179 end;
  B179:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 8);
    begin D.Step(183); goto B183 end;
  B183:
    D.ResultWord(59);
    D.ResultWord(1);
    PC := 189;
    D.Invoke(D.Target(2),8);
    Exit;
  B189:
    v1 := D.Argument();
    if v1=0 then begin D.Step(195); goto B195 end else begin D.Step(191); goto B191 end;
  B191:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 9);
    begin D.Step(195); goto B195 end;
  B195:
    D.ResultWord(8);
    D.ResultWord(1);
    PC := 200;
    D.Invoke(D.Target(2),8);
    Exit;
  B200:
    v1 := D.Argument();
    if v1=0 then begin D.Step(206); goto B206 end else begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 10);
    begin D.Step(206); goto B206 end;
  B206:
    D.ResultWord(60);
    D.ResultWord(1);
    PC := 212;
    D.Invoke(D.Target(2),8);
    Exit;
  B212:
    v1 := D.Argument();
    if v1=0 then begin D.Step(218); goto B218 end else begin D.Step(214); goto B214 end;
  B214:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 11);
    begin D.Step(218); goto B218 end;
  B218:
    D.ResultWord(9);
    D.ResultWord(1);
    PC := 223;
    D.Invoke(D.Target(2),8);
    Exit;
  B223:
    v1 := D.Argument();
    if v1=0 then begin D.Step(229); goto B229 end else begin D.Step(225); goto B225 end;
  B225:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 12);
    begin D.Step(229); goto B229 end;
  B229:
    D.ResultWord(61);
    D.ResultWord(1);
    PC := 235;
    D.Invoke(D.Target(2),8);
    Exit;
  B235:
    v1 := D.Argument();
    if v1=0 then begin D.Step(241); goto B241 end else begin D.Step(237); goto B237 end;
  B237:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 13);
    begin D.Step(241); goto B241 end;
  B241:
    D.ResultWord(10);
    D.ResultWord(1);
    PC := 246;
    D.Invoke(D.Target(2),8);
    Exit;
  B246:
    v1 := D.Argument();
    if v1=0 then begin D.Step(252); goto B252 end else begin D.Step(248); goto B248 end;
  B248:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 14);
    begin D.Step(252); goto B252 end;
  B252:
    D.ResultWord(62);
    D.ResultWord(1);
    PC := 258;
    D.Invoke(D.Target(2),8);
    Exit;
  B258:
    v1 := D.Argument();
    if v1=0 then begin D.Step(264); goto B264 end else begin D.Step(260); goto B260 end;
  B260:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 15);
    begin D.Step(264); goto B264 end;
  B264:
    D.ResultWord(11);
    D.ResultWord(1);
    PC := 269;
    D.Invoke(D.Target(2),8);
    Exit;
  B269:
    v1 := D.Argument();
    if v1=0 then begin D.Step(276); goto B276 end else begin D.Step(271); goto B271 end;
  B271:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 16);
    begin D.Step(276); goto B276 end;
  B276:
    D.ResultWord(63);
    D.ResultWord(1);
    PC := 282;
    D.Invoke(D.Target(2),8);
    Exit;
  B282:
    v1 := D.Argument();
    if v1=0 then begin D.Step(289); goto B289 end else begin D.Step(284); goto B284 end;
  B284:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 17);
    begin D.Step(289); goto B289 end;
  B289:
    D.ResultWord(12);
    D.ResultWord(1);
    PC := 294;
    D.Invoke(D.Target(2),8);
    Exit;
  B294:
    v1 := D.Argument();
    if v1=0 then begin D.Step(301); goto B301 end else begin D.Step(296); goto B296 end;
  B296:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 18);
    begin D.Step(301); goto B301 end;
  B301:
    D.ResultWord(64);
    D.ResultWord(1);
    PC := 307;
    D.Invoke(D.Target(2),8);
    Exit;
  B307:
    v1 := D.Argument();
    if v1=0 then begin D.Step(314); goto B314 end else begin D.Step(309); goto B309 end;
  B309:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 19);
    begin D.Step(314); goto B314 end;
  B314:
    D.ResultWord(13);
    D.ResultWord(1);
    PC := 319;
    D.Invoke(D.Target(2),8);
    Exit;
  B319:
    v1 := D.Argument();
    if v1=0 then begin D.Step(326); goto B326 end else begin D.Step(321); goto B321 end;
  B321:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 20);
    begin D.Step(326); goto B326 end;
  B326:
    D.ResultWord(65);
    D.ResultWord(1);
    PC := 332;
    D.Invoke(D.Target(2),8);
    Exit;
  B332:
    v1 := D.Argument();
    if v1=0 then begin D.Step(339); goto B339 end else begin D.Step(334); goto B334 end;
  B334:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 21);
    begin D.Step(339); goto B339 end;
  B339:
    D.ResultWord(14);
    D.ResultWord(1);
    PC := 344;
    D.Invoke(D.Target(2),8);
    Exit;
  B344:
    v1 := D.Argument();
    if v1=0 then begin D.Step(351); goto B351 end else begin D.Step(346); goto B346 end;
  B346:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 22);
    begin D.Step(351); goto B351 end;
  B351:
    D.ResultWord(66);
    D.ResultWord(1);
    PC := 357;
    D.Invoke(D.Target(2),8);
    Exit;
  B357:
    v1 := D.Argument();
    if v1=0 then begin D.Step(364); goto B364 end else begin D.Step(359); goto B359 end;
  B359:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 23);
    begin D.Step(364); goto B364 end;
  B364:
    D.ResultWord(15);
    D.ResultWord(1);
    PC := 369;
    D.Invoke(D.Target(2),8);
    Exit;
  B369:
    v1 := D.Argument();
    if v1=0 then begin D.Step(376); goto B376 end else begin D.Step(371); goto B371 end;
  B371:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 24);
    begin D.Step(376); goto B376 end;
  B376:
    D.ResultWord(67);
    D.ResultWord(1);
    PC := 382;
    D.Invoke(D.Target(2),8);
    Exit;
  B382:
    v1 := D.Argument();
    if v1=0 then begin D.Step(389); goto B389 end else begin D.Step(384); goto B384 end;
  B384:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 25);
    begin D.Step(389); goto B389 end;
  B389:
    D.ResultWord(16);
    D.ResultWord(1);
    PC := 395;
    D.Invoke(D.Target(2),8);
    Exit;
  B395:
    v1 := D.Argument();
    if v1=0 then begin D.Step(402); goto B402 end else begin D.Step(397); goto B397 end;
  B397:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 26);
    begin D.Step(402); goto B402 end;
  B402:
    D.ResultWord(68);
    D.ResultWord(1);
    PC := 408;
    D.Invoke(D.Target(2),8);
    Exit;
  B408:
    v1 := D.Argument();
    if v1=0 then begin D.Step(415); goto B415 end else begin D.Step(410); goto B410 end;
  B410:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 27);
    begin D.Step(415); goto B415 end;
  B415:
    D.ResultWord(17);
    D.ResultWord(1);
    PC := 421;
    D.Invoke(D.Target(2),8);
    Exit;
  B421:
    v1 := D.Argument();
    if v1=0 then begin D.Step(428); goto B428 end else begin D.Step(423); goto B423 end;
  B423:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 28);
    begin D.Step(428); goto B428 end;
  B428:
    D.ResultWord(69);
    D.ResultWord(1);
    PC := 434;
    D.Invoke(D.Target(2),8);
    Exit;
  B434:
    v1 := D.Argument();
    if v1=0 then begin D.Step(441); goto B441 end else begin D.Step(436); goto B436 end;
  B436:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 29);
    begin D.Step(441); goto B441 end;
  B441:
    D.ResultWord(18);
    D.ResultWord(1);
    PC := 447;
    D.Invoke(D.Target(2),8);
    Exit;
  B447:
    v1 := D.Argument();
    if v1=0 then begin D.Step(454); goto B454 end else begin D.Step(449); goto B449 end;
  B449:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 30);
    begin D.Step(454); goto B454 end;
  B454:
    D.ResultWord(70);
    D.ResultWord(1);
    PC := 460;
    D.Invoke(D.Target(2),8);
    Exit;
  B460:
    v1 := D.Argument();
    if v1=0 then begin PC := 467; Exit end else begin D.Step(462); goto B462 end;
  B462:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 31);
    begin PC := 467; Exit end;
  end;
  procedure Routine2_1;
  label B467;
  var v1: LongInt;
  begin
    case PC of
      467: goto B467;
    else D.Trap('invalid continuation') end;
  B467:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B469, B481, B489, B496, B504, B511, B519, B526, B534, B541, B549, B556, B564, B571, B579, B586, B594, B602, B611, B619, B628, B636, B645, B653, B662, B670, B679, B688, B697, B706, B715, B724, B733;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      469: goto B469;
      481: goto B481;
      489: goto B489;
      496: goto B496;
      504: goto B504;
      511: goto B511;
      519: goto B519;
      526: goto B526;
      534: goto B534;
      541: goto B541;
      549: goto B549;
      556: goto B556;
      564: goto B564;
      571: goto B571;
      579: goto B579;
      586: goto B586;
      594: goto B594;
      602: goto B602;
      611: goto B611;
      619: goto B619;
      628: goto B628;
      636: goto B636;
      645: goto B645;
      653: goto B653;
      662: goto B662;
      670: goto B670;
      679: goto B679;
      688: goto B688;
      697: goto B697;
      706: goto B706;
      715: goto B715;
      724: goto B724;
      733: goto B733;
    else D.Trap('invalid continuation') end;
  B469:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord((Cardinal(0)<32) and Odd(Cardinal(v3) shr (0 and 31)));
    D.ResultWord(3);
    D.ResultWord(v4);
    PC := 481;
    D.Invoke(D.Target(2),6);
    Exit;
  B481:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    D.ResultWord(55);
    D.ResultWord(v2);
    PC := 489;
    D.Invoke(D.Target(2),6);
    Exit;
  B489:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(2)<32) and Odd(Cardinal(v1) shr (2 and 31)));
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 496;
    D.Invoke(D.Target(2),6);
    Exit;
  B496:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(3)<32) and Odd(Cardinal(v1) shr (3 and 31)));
    D.ResultWord(56);
    D.ResultWord(v2);
    PC := 504;
    D.Invoke(D.Target(2),6);
    Exit;
  B504:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(4)<32) and Odd(Cardinal(v1) shr (4 and 31)));
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 511;
    D.Invoke(D.Target(2),6);
    Exit;
  B511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(5)<32) and Odd(Cardinal(v1) shr (5 and 31)));
    D.ResultWord(57);
    D.ResultWord(v2);
    PC := 519;
    D.Invoke(D.Target(2),6);
    Exit;
  B519:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(6)<32) and Odd(Cardinal(v1) shr (6 and 31)));
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 526;
    D.Invoke(D.Target(2),6);
    Exit;
  B526:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    D.ResultWord(58);
    D.ResultWord(v2);
    PC := 534;
    D.Invoke(D.Target(2),6);
    Exit;
  B534:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(8)<32) and Odd(Cardinal(v1) shr (8 and 31)));
    D.ResultWord(7);
    D.ResultWord(v2);
    PC := 541;
    D.Invoke(D.Target(2),6);
    Exit;
  B541:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(9)<32) and Odd(Cardinal(v1) shr (9 and 31)));
    D.ResultWord(59);
    D.ResultWord(v2);
    PC := 549;
    D.Invoke(D.Target(2),6);
    Exit;
  B549:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(10)<32) and Odd(Cardinal(v1) shr (10 and 31)));
    D.ResultWord(8);
    D.ResultWord(v2);
    PC := 556;
    D.Invoke(D.Target(2),6);
    Exit;
  B556:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(11)<32) and Odd(Cardinal(v1) shr (11 and 31)));
    D.ResultWord(60);
    D.ResultWord(v2);
    PC := 564;
    D.Invoke(D.Target(2),6);
    Exit;
  B564:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(12)<32) and Odd(Cardinal(v1) shr (12 and 31)));
    D.ResultWord(9);
    D.ResultWord(v2);
    PC := 571;
    D.Invoke(D.Target(2),6);
    Exit;
  B571:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(13)<32) and Odd(Cardinal(v1) shr (13 and 31)));
    D.ResultWord(61);
    D.ResultWord(v2);
    PC := 579;
    D.Invoke(D.Target(2),6);
    Exit;
  B579:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(14)<32) and Odd(Cardinal(v1) shr (14 and 31)));
    D.ResultWord(10);
    D.ResultWord(v2);
    PC := 586;
    D.Invoke(D.Target(2),6);
    Exit;
  B586:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(15)<32) and Odd(Cardinal(v1) shr (15 and 31)));
    D.ResultWord(62);
    D.ResultWord(v2);
    PC := 594;
    D.Invoke(D.Target(2),6);
    Exit;
  B594:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(16)<32) and Odd(Cardinal(v1) shr (16 and 31)));
    D.ResultWord(11);
    D.ResultWord(v2);
    PC := 602;
    D.Invoke(D.Target(2),6);
    Exit;
  B602:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(17)<32) and Odd(Cardinal(v1) shr (17 and 31)));
    D.ResultWord(63);
    D.ResultWord(v2);
    PC := 611;
    D.Invoke(D.Target(2),6);
    Exit;
  B611:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(18)<32) and Odd(Cardinal(v1) shr (18 and 31)));
    D.ResultWord(12);
    D.ResultWord(v2);
    PC := 619;
    D.Invoke(D.Target(2),6);
    Exit;
  B619:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(19)<32) and Odd(Cardinal(v1) shr (19 and 31)));
    D.ResultWord(64);
    D.ResultWord(v2);
    PC := 628;
    D.Invoke(D.Target(2),6);
    Exit;
  B628:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(20)<32) and Odd(Cardinal(v1) shr (20 and 31)));
    D.ResultWord(13);
    D.ResultWord(v2);
    PC := 636;
    D.Invoke(D.Target(2),6);
    Exit;
  B636:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(21)<32) and Odd(Cardinal(v1) shr (21 and 31)));
    D.ResultWord(65);
    D.ResultWord(v2);
    PC := 645;
    D.Invoke(D.Target(2),6);
    Exit;
  B645:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(22)<32) and Odd(Cardinal(v1) shr (22 and 31)));
    D.ResultWord(14);
    D.ResultWord(v2);
    PC := 653;
    D.Invoke(D.Target(2),6);
    Exit;
  B653:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(23)<32) and Odd(Cardinal(v1) shr (23 and 31)));
    D.ResultWord(66);
    D.ResultWord(v2);
    PC := 662;
    D.Invoke(D.Target(2),6);
    Exit;
  B662:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(24)<32) and Odd(Cardinal(v1) shr (24 and 31)));
    D.ResultWord(15);
    D.ResultWord(v2);
    PC := 670;
    D.Invoke(D.Target(2),6);
    Exit;
  B670:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(25)<32) and Odd(Cardinal(v1) shr (25 and 31)));
    D.ResultWord(67);
    D.ResultWord(v2);
    PC := 679;
    D.Invoke(D.Target(2),6);
    Exit;
  B679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(26)<32) and Odd(Cardinal(v1) shr (26 and 31)));
    D.ResultWord(16);
    D.ResultWord(v2);
    PC := 688;
    D.Invoke(D.Target(2),6);
    Exit;
  B688:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(27)<32) and Odd(Cardinal(v1) shr (27 and 31)));
    D.ResultWord(68);
    D.ResultWord(v2);
    PC := 697;
    D.Invoke(D.Target(2),6);
    Exit;
  B697:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(28)<32) and Odd(Cardinal(v1) shr (28 and 31)));
    D.ResultWord(17);
    D.ResultWord(v2);
    PC := 706;
    D.Invoke(D.Target(2),6);
    Exit;
  B706:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(29)<32) and Odd(Cardinal(v1) shr (29 and 31)));
    D.ResultWord(69);
    D.ResultWord(v2);
    PC := 715;
    D.Invoke(D.Target(2),6);
    Exit;
  B715:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(30)<32) and Odd(Cardinal(v1) shr (30 and 31)));
    D.ResultWord(18);
    D.ResultWord(v2);
    PC := 724;
    D.Invoke(D.Target(2),6);
    Exit;
  B724:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(31)<32) and Odd(Cardinal(v1) shr (31 and 31)));
    D.ResultWord(70);
    D.ResultWord(v2);
    PC := 733;
    D.Invoke(D.Target(2),6);
    Exit;
  B733:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B734, B741, B747, B753, B759, B765, B771, B776, B915, B924, B930;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      734: goto B734;
      741: goto B741;
      747: goto B747;
      753: goto B753;
      759: goto B759;
      765: goto B765;
      771: goto B771;
      776: goto B776;
      915: goto B915;
      924: goto B924;
      930: goto B930;
    else D.Trap('invalid continuation') end;
  B734:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(22);
    D.ResultWord(1);
    PC := 741;
    D.Invoke(D.Target(2),6);
    Exit;
  B741:
    D.ResultWord(74);
    D.ResultWord(0);
    PC := 747;
    D.Invoke(D.Target(2),6);
    Exit;
  B747:
    D.ResultWord(20);
    D.ResultWord(1);
    PC := 753;
    D.Invoke(D.Target(2),6);
    Exit;
  B753:
    D.ResultWord(72);
    D.ResultWord(1);
    PC := 759;
    D.Invoke(D.Target(2),6);
    Exit;
  B759:
    D.ResultWord(21);
    D.ResultWord(1);
    PC := 765;
    D.Invoke(D.Target(2),6);
    Exit;
  B765:
    D.ResultWord(73);
    D.ResultWord(1);
    PC := 771;
    D.Invoke(D.Target(2),6);
    Exit;
  B771:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    v3 := v1 xor (v2);
    D.ResultWord(v3);
    PC := 776;
    D.Enter(3,D.Frame^);
    Exit;
  B776:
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
    PC := 915;
    D.Invoke(D.Target(2),4);
    Exit;
  B915:
    D.Release(32);
    D.ResultWord(19);
    D.ResultWord(0);
    PC := 924;
    D.Invoke(D.Target(2),7);
    Exit;
  B924:
    D.ResultWord(19);
    D.ResultWord(1);
    PC := 930;
    D.Invoke(D.Target(2),7);
    Exit;
  B930:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B931, B939, B945, B947, B953, B959, B961, B1100, B1109, B1115, B1121, B1127, B1128, B1135, B1136;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      931: goto B931;
      939: goto B939;
      945: goto B945;
      947: goto B947;
      953: goto B953;
      959: goto B959;
      961: goto B961;
      1100: goto B1100;
      1109: goto B1109;
      1115: goto B1115;
      1121: goto B1121;
      1127: goto B1127;
      1128: goto B1128;
      1135: goto B1135;
      1136: goto B1136;
    else D.Trap('invalid continuation') end;
  B931:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Mask^;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 939;
    D.Enter(4,D.Frame^);
    Exit;
  B939:
    D.ResultWord(20);
    D.ResultWord(0);
    PC := 945;
    D.Invoke(D.Target(2),6);
    Exit;
  B945:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 947;
    D.Enter(3,D.Frame^);
    Exit;
  B947:
    D.ResultWord(19);
    D.ResultWord(0);
    PC := 953;
    D.Invoke(D.Target(2),7);
    Exit;
  B953:
    D.ResultWord(19);
    D.ResultWord(1);
    PC := 959;
    D.Invoke(D.Target(2),7);
    Exit;
  B959:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 961;
    D.Enter(4,D.Frame^);
    Exit;
  B961:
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
    PC := 1100;
    D.Invoke(D.Target(2),5);
    Exit;
  B1100:
    D.Release(32);
    D.ResultWord(20);
    D.ResultWord(0);
    PC := 1109;
    D.Invoke(D.Target(2),6);
    Exit;
  B1109:
    D.ResultWord(22);
    D.ResultWord(0);
    PC := 1115;
    D.Invoke(D.Target(2),6);
    Exit;
  B1115:
    D.ResultWord(74);
    D.ResultWord(1);
    PC := 1121;
    D.Invoke(D.Target(2),6);
    Exit;
  B1121:
    D.ResultWord(19);
    D.ResultWord(0);
    PC := 1127;
    D.Invoke(D.Target(2),7);
    Exit;
  B1127:
    PC := 1128;
    D.Enter(2,D.Frame^);
    Exit;
  B1128:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(19);
    D.ResultWord(1);
    PC := 1135;
    D.Invoke(D.Target(2),7);
    Exit;
  B1135:
    PC := 1136;
    D.Enter(2,D.Frame^);
    Exit;
  B1136:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Mask^ := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1141, B1144, B1150, B1152, B1158, B1164, B1166, B1172, B1174, B1180, B1186, B1188, B1327, B1336, B1342, B1348, B1354, B1355, B1362, B1368;
  var v1, v2: LongInt;
  begin
    case PC of
      1141: goto B1141;
      1144: goto B1144;
      1150: goto B1150;
      1152: goto B1152;
      1158: goto B1158;
      1164: goto B1164;
      1166: goto B1166;
      1172: goto B1172;
      1174: goto B1174;
      1180: goto B1180;
      1186: goto B1186;
      1188: goto B1188;
      1327: goto B1327;
      1336: goto B1336;
      1342: goto B1342;
      1348: goto B1348;
      1354: goto B1354;
      1355: goto B1355;
      1362: goto B1362;
      1368: goto B1368;
    else D.Trap('invalid continuation') end;
  B1141:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1144;
    D.Enter(4,D.Frame^);
    Exit;
  B1144:
    D.ResultWord(20);
    D.ResultWord(0);
    PC := 1150;
    D.Invoke(D.Target(2),6);
    Exit;
  B1150:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1152;
    D.Enter(3,D.Frame^);
    Exit;
  B1152:
    D.ResultWord(19);
    D.ResultWord(0);
    PC := 1158;
    D.Invoke(D.Target(2),7);
    Exit;
  B1158:
    D.ResultWord(19);
    D.ResultWord(1);
    PC := 1164;
    D.Invoke(D.Target(2),7);
    Exit;
  B1164:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1166;
    D.Enter(4,D.Frame^);
    Exit;
  B1166:
    D.ResultWord(20);
    D.ResultWord(0);
    PC := 1172;
    D.Invoke(D.Target(2),6);
    Exit;
  B1172:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1174;
    D.Enter(3,D.Frame^);
    Exit;
  B1174:
    D.ResultWord(19);
    D.ResultWord(0);
    PC := 1180;
    D.Invoke(D.Target(2),7);
    Exit;
  B1180:
    D.ResultWord(19);
    D.ResultWord(1);
    PC := 1186;
    D.Invoke(D.Target(2),7);
    Exit;
  B1186:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1188;
    D.Enter(4,D.Frame^);
    Exit;
  B1188:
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
    PC := 1327;
    D.Invoke(D.Target(2),5);
    Exit;
  B1327:
    D.Release(32);
    D.ResultWord(20);
    D.ResultWord(0);
    PC := 1336;
    D.Invoke(D.Target(2),6);
    Exit;
  B1336:
    D.ResultWord(22);
    D.ResultWord(0);
    PC := 1342;
    D.Invoke(D.Target(2),6);
    Exit;
  B1342:
    D.ResultWord(74);
    D.ResultWord(1);
    PC := 1348;
    D.Invoke(D.Target(2),6);
    Exit;
  B1348:
    D.ResultWord(19);
    D.ResultWord(0);
    PC := 1354;
    D.Invoke(D.Target(2),7);
    Exit;
  B1354:
    PC := 1355;
    D.Enter(2,D.Frame^);
    Exit;
  B1355:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.ResultWord(19);
    D.ResultWord(1);
    PC := 1362;
    D.Invoke(D.Target(2),7);
    Exit;
  B1362:
    D.ResultWord(19);
    D.ResultWord(0);
    PC := 1368;
    D.Invoke(D.Target(2),8);
    Exit;
  B1368:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1371, B1378, B1387, B1393, B1414, B1417, B1426;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1371: goto B1371;
      1378: goto B1378;
      1387: goto B1387;
      1393: goto B1393;
      1414: goto B1414;
      1417: goto B1417;
      1426: goto B1426;
    else D.Trap('invalid continuation') end;
  B1371:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 31;
    begin D.Step(1378); goto B1378 end;
  B1378:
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
    PC := 1387;
    D.Enter(5,D.Frame^);
    Exit;
  B1387:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1417); goto B1417 end else begin D.Step(1393); goto B1393 end;
  B1393:
    v1 := D.Pool()+24;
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
    PC := 1414;
    D.Invoke(D.Target(1),1);
    Exit;
  B1414:
    D.Release(4);
    PC := 1417;
    D.Enter(1,D.Frame^);
    Exit;
  B1417:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1378); goto B1378 end else begin D.Step(1426); goto B1426 end;
  B1426:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1427, B1434, B1447, B1457, B1470, B1473, B1498, B1508, B1521, B1524, B1533;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1427: goto B1427;
      1434: goto B1434;
      1447: goto B1447;
      1457: goto B1457;
      1470: goto B1470;
      1473: goto B1473;
      1498: goto B1498;
      1508: goto B1508;
      1521: goto B1521;
      1524: goto B1524;
      1533: goto B1533;
    else D.Trap('invalid continuation') end;
  B1427:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 30;
    begin D.Step(1434); goto B1434 end;
  B1434:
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
    PC := 1447;
    D.Enter(6,D.Frame^);
    Exit;
  B1447:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 <> -286331154);
    if v2=0 then begin D.Step(1473); goto B1473 end else begin D.Step(1457); goto B1457 end;
  B1457:
    v1 := D.Pool()+47;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1470;
    D.Invoke(D.Target(1),1);
    Exit;
  B1470:
    D.Release(1);
    PC := 1473;
    D.Enter(1,D.Frame^);
    Exit;
  B1473:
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
    PC := 1498;
    D.Enter(6,D.Frame^);
    Exit;
  B1498:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 <> -286331154);
    if v2=0 then begin D.Step(1524); goto B1524 end else begin D.Step(1508); goto B1508 end;
  B1508:
    v1 := D.Pool()+57;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1521;
    D.Invoke(D.Target(1),1);
    Exit;
  B1521:
    D.Release(1);
    PC := 1524;
    D.Enter(1,D.Frame^);
    Exit;
  B1524:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1434); goto B1434 end else begin D.Step(1533); goto B1533 end;
  B1533:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1534, B1541, B1550, B1556, B1567, B1578, B1589, B1593, B1595, B1602, B1623, B1626, B1633, B1640, B1646, B1677, B1690, B1691, B1702, B1704;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1534: goto B1534;
      1541: goto B1541;
      1550: goto B1550;
      1556: goto B1556;
      1567: goto B1567;
      1578: goto B1578;
      1589: goto B1589;
      1593: goto B1593;
      1595: goto B1595;
      1602: goto B1602;
      1623: goto B1623;
      1626: goto B1626;
      1633: goto B1633;
      1640: goto B1640;
      1646: goto B1646;
      1677: goto B1677;
      1690: goto B1690;
      1691: goto B1691;
      1702: goto B1702;
      1704: goto B1704;
    else D.Trap('invalid continuation') end;
  B1534:
    D.Reserve(2);
    v1 := -(1);
    D.Words[D.Global(2)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(1541); goto B1541 end;
  B1541:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 1048576);
    if v2=0 then begin D.Step(1626); goto B1626 end else begin D.Step(1550); goto B1550 end;
  B1550:
    v1 := D.Words[D.Global(2)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1602); goto B1602 end else begin D.Step(1556); goto B1556 end;
  B1556:
    v1 := D.Pool()+67;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(54);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1567;
    D.Invoke(D.Target(1),1);
    Exit;
  B1567:
    v1 := D.Pool()+81;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(51);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1578;
    D.Invoke(D.Target(1),1);
    Exit;
  B1578:
    v1 := D.Pool()+94;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(40);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1589;
    D.Invoke(D.Target(1),1);
    Exit;
  B1589:
    v1 := -(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 1593;
    D.Enter(5,D.Frame^);
    Exit;
  B1593:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1595;
    D.Enter(1,D.Frame^);
    Exit;
  B1595:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := -(1);
    D.Words[D.Global(2)] := v1;
    begin D.Step(1626); goto B1626 end;
  B1602:
    v1 := D.Pool()+105;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    v4 := D.Words[D.Global(2)];
    v5 := LongInt(Int64(v4) + (131071));
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1623;
    D.Invoke(D.Target(1),1);
    Exit;
  B1623:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B1626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(-286331154);
    PC := 1633;
    D.Enter(5,D.Frame^);
    Exit;
  B1633:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := -(1);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1704); goto B1704 end else begin D.Step(1640); goto B1640 end;
  B1640:
    v1 := D.Words[D.Global(2)];
    v2 := -(1);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1702); goto B1702 end else begin D.Step(1646); goto B1646 end;
  B1646:
    v1 := D.Pool()+112;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    v4 := D.Words[D.Global(2)];
    v5 := LongInt(Int64(v4) + (131071));
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (131071));
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(69);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1677;
    D.Invoke(D.Target(1),1);
    Exit;
  B1677:
    D.Release(4);
    v1 := D.Pool()+130;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(51);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1690;
    D.Invoke(D.Target(1),1);
    Exit;
  B1690:
    PC := 1691;
    D.Enter(1,D.Frame^);
    Exit;
  B1691:
    D.Words[D.Check(D.Frame^+4)] := -131072;
    v1 := -(1);
    D.Words[D.Global(2)] := v1;
    begin D.Step(1704); goto B1704 end;
  B1702:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(2)] := v1;
    begin D.Step(1704); goto B1704 end;
  B1704:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],131072);
    begin D.Step(1541); goto B1541 end;
  end;
  procedure Routine0;
  label B1714, B1719, B1728, B1739, B1744, B1749, B1758, B1764, B1770, B1776, B1782, B1788, B1794, B1840, B1843, B1848, B1853, B1854, B1855, B1864;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1714: goto B1714;
      1719: goto B1719;
      1728: goto B1728;
      1739: goto B1739;
      1744: goto B1744;
      1749: goto B1749;
      1758: goto B1758;
      1764: goto B1764;
      1770: goto B1770;
      1776: goto B1776;
      1782: goto B1782;
      1788: goto B1788;
      1794: goto B1794;
      1840: goto B1840;
      1843: goto B1843;
      1848: goto B1848;
      1853: goto B1853;
      1854: goto B1854;
      1855: goto B1855;
      1864: goto B1864;
    else D.Trap('invalid continuation') end;
  B1714:
    D.Words[D.Global(3)] := 1;
    D.Words[D.Global(4)] := 192;
    begin D.Step(1719); goto B1719 end;
  B1719:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1728;
    D.Invoke(D.Target(2),5);
    Exit;
  B1728:
    D.Release(1);
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1719); goto B1719 end else begin D.Step(1739); goto B1739 end;
  B1739:
    D.Words[D.Global(3)] := 1;
    D.Words[D.Global(4)] := 192;
    begin D.Step(1744); goto B1744 end;
  B1744:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1749;
    D.Invoke(D.Target(2),6);
    Exit;
  B1749:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1744); goto B1744 end else begin D.Step(1758); goto B1758 end;
  B1758:
    D.ResultWord(75);
    D.ResultWord(1);
    PC := 1764;
    D.Invoke(D.Target(2),6);
    Exit;
  B1764:
    D.ResultWord(78);
    D.ResultWord(1);
    PC := 1770;
    D.Invoke(D.Target(2),6);
    Exit;
  B1770:
    D.ResultWord(19);
    D.ResultWord(1);
    PC := 1776;
    D.Invoke(D.Target(2),6);
    Exit;
  B1776:
    D.ResultWord(71);
    D.ResultWord(1);
    PC := 1782;
    D.Invoke(D.Target(2),6);
    Exit;
  B1782:
    D.ResultWord(19);
    D.ResultWord(0);
    PC := 1788;
    D.Invoke(D.Target(2),8);
    Exit;
  B1788:
    v1 := D.Argument();
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 1794;
    D.Invoke(D.Target(2),3);
    Exit;
  B1794:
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
    PC := 1840;
    D.Invoke(D.Target(2),4);
    Exit;
  B1840:
    D.Release(10);
    PC := 1843;
    D.Enter(9,D.Frame^);
    Exit;
  B1843:
    v1 := -(2);
    D.Words[D.Global(3)] := v1;
    D.Words[D.Global(4)] := 2;
    begin D.Step(1848); goto B1848 end;
  B1848:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 1853;
    D.Invoke(D.Target(2),3);
    Exit;
  B1853:
    PC := 1854;
    D.Enter(7,D.Frame^);
    Exit;
  B1854:
    PC := 1855;
    D.Enter(8,D.Frame^);
    Exit;
  B1855:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (2));
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1848); goto B1848 end else begin D.Step(1864); goto B1864 end;
  B1864:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    40..75: Routine1;
    76..462: Routine2;
    467..467: Routine2_1;
    469..733: Routine3;
    734..930: Routine4;
    931..1136: Routine5;
    1141..1368: Routine6;
    1371..1426: Routine7;
    1427..1533: Routine8;
    1534..1704: Routine9;
    1714..1864: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
