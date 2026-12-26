unit ExAot787_WMBlMenu;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from wordmaker/WMBlMenu.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init787(var Image: TCodeModule);
procedure Run787(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init787(var Image: TCodeModule);
  const DataBytes: array[0..339] of Byte = (
    87,77,66,108,77,101,110,117,0,0,0,0,110,4,0,0,113,4,0,0,116,4,0,0,153,4,0,0,153,4,0,0,
    153,4,0,0,118,4,0,0,153,4,0,0,120,4,0,0,122,4,0,0,125,4,0,0,153,4,0,0,153,4,0,0,
    153,4,0,0,153,4,0,0,128,4,0,0,130,4,0,0,133,4,0,0,153,4,0,0,153,4,0,0,135,4,0,0,
    138,4,0,0,141,4,0,0,143,4,0,0,153,4,0,0,153,4,0,0,153,4,0,0,153,4,0,0,153,4,0,0,
    153,4,0,0,156,4,0,0,153,4,0,0,153,4,0,0,153,4,0,0,153,4,0,0,153,4,0,0,153,4,0,0,
    153,4,0,0,153,4,0,0,153,4,0,0,153,4,0,0,153,4,0,0,153,4,0,0,153,4,0,0,153,4,0,0,
    153,4,0,0,146,4,0,0,146,4,0,0,146,4,0,0,146,4,0,0,146,4,0,0,146,4,0,0,146,4,0,0,
    146,4,0,0,146,4,0,0,146,4,0,0,157,4,0,0,78,4,0,0,104,0,0,0,134,0,0,0,240,0,0,0,
    252,0,0,0,32,1,0,0,45,1,0,0,56,1,0,0,97,1,0,0,113,1,0,0,126,1,0,0,140,1,0,0,
    150,1,0,0,178,1,0,0,191,1,0,0,86,2,0,0,201,2,0,0,228,2,0,0,76,3,0,0,93,3,0,0,
    144,3,0,0,206,3,0,0,236,3,0,0,12,4,0,0,34,4,0,0);

  begin with Image do begin
    Name := 'WMBlMenu'; Path := Name+'.pas';
    Pool := 59; Procs := 26; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 9; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 847;
    Imports[1].Target := 785;
    Imports[2].Target := 782;
    Imports[3].Target := 781;
    Imports[4].Target := 783;
  end end;

procedure Run787(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B104, B111, B121, B124, B133;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      104: goto B104;
      111: goto B111;
      121: goto B121;
      124: goto B124;
      133: goto B133;
    else D.Trap('invalid continuation') end;
  B104:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 255;
    begin D.Step(111); goto B111 end;
  B111:
    v1 := D.ExternalWord(D.Target(2),13);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(124); goto B124 end else begin D.Step(121); goto B121 end;
  B121:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B124:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(111); goto B111 end else begin D.Step(133); goto B133 end;
  B133:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B134, B141, B150, B157, B161, B163, B169, B171, B177, B187, B191, B193, B204, B206, B212, B218, B222, B224, B230, B236;
  var v1, v2: LongInt;
  begin
    case PC of
      134: goto B134;
      141: goto B141;
      150: goto B150;
      157: goto B157;
      161: goto B161;
      163: goto B163;
      169: goto B169;
      171: goto B171;
      177: goto B177;
      187: goto B187;
      191: goto B191;
      193: goto B193;
      204: goto B204;
      206: goto B206;
      212: goto B212;
      218: goto B218;
      222: goto B222;
      224: goto B224;
      230: goto B230;
      236: goto B236;
    else D.Trap('invalid continuation') end;
  B134:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    PC := 141;
    D.Invoke(D.Target(2),13);
    Exit;
  B141:
    v1 := D.ExternalWord(D.Target(3),2);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 150;
    D.Invoke(D.Target(3),1);
    Exit;
  B150:
    v1 := -(1);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 157;
    D.Invoke(D.Target(1),11);
    Exit;
  B157:
    D.ResultWord(0);
    PC := 161;
    D.Invoke(D.Target(3),4);
    Exit;
  B161:
    v1 := D.Argument();
    if v1=0 then begin D.Step(171); goto B171 end else begin D.Step(163); goto B163 end;
  B163:
    D.ResultWord(6);
    D.ResultWord(0);
    D.ResultWord(3);
    PC := 169;
    D.Invoke(D.Target(1),11);
    Exit;
  B169:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B171:
    D.ResultWord(7);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 177;
    D.Invoke(D.Target(1),11);
    Exit;
  B177:
    v1 := D.ExternalWord(D.Target(2),5);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalAddress(D.Target(2),3);
    D.Words[D.ExternalAddress(D.Target(2),5)] := v2;
    begin D.Step(187); goto B187 end;
  B187:
    D.ResultWord(1);
    PC := 191;
    D.Invoke(D.Target(2),6);
    Exit;
  B191:
    v1 := D.Argument();
    if v1=0 then begin D.Step(218); goto B218 end else begin D.Step(193); goto B193 end;
  B193:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 204;
    D.Invoke(D.Target(3),7);
    Exit;
  B204:
    v1 := D.Argument();
    if v1=0 then begin D.Step(187); goto B187 end else begin D.Step(206); goto B206 end;
  B206:
    D.ResultWord(9);
    D.ResultWord(0);
    D.ResultWord(3);
    PC := 212;
    D.Invoke(D.Target(1),11);
    Exit;
  B212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(2),5)] := v1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B218:
    D.ResultWord(0);
    PC := 222;
    D.Invoke(D.Target(3),5);
    Exit;
  B222:
    v1 := D.Argument();
    if v1=0 then begin D.Step(236); goto B236 end else begin D.Step(224); goto B224 end;
  B224:
    D.ResultWord(13);
    D.ResultWord(0);
    D.ResultWord(3);
    PC := 230;
    D.Invoke(D.Target(1),11);
    Exit;
  B230:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(2),5)] := v1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B236:
    D.Words[D.Global(2)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B240, B241, B243, B244, B247;
  var v1: LongInt;
  begin
    case PC of
      240: goto B240;
      241: goto B241;
      243: goto B243;
      244: goto B244;
      247: goto B247;
    else D.Trap('invalid continuation') end;
  B240:
    PC := 241;
    D.Enter(3,D.Frame^);
    Exit;
  B241:
    v1 := D.Argument();
    if v1=0 then begin D.Step(244); goto B244 end else begin D.Step(243); goto B243 end;
  B243:
    D.ReturnFrame();
    Exit;
  B244:
    PC := 247;
    D.Invoke(D.Target(2),3);
    Exit;
  B247:
    D.Words[D.ExternalAddress(D.Target(2),2)] := 5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B252, B261, B262, B265, B271, B274, B277, B278, B283;
  var v1, v2: LongInt;
  begin
    case PC of
      252: goto B252;
      261: goto B261;
      262: goto B262;
      265: goto B265;
      271: goto B271;
      274: goto B274;
      277: goto B277;
      278: goto B278;
      283: goto B283;
    else D.Trap('invalid continuation') end;
  B252:
    v1 := D.ExternalWord(D.Target(3),2);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 261;
    D.Invoke(D.Target(3),1);
    Exit;
  B261:
    PC := 262;
    D.Enter(2,D.Frame^);
    Exit;
  B262:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(278); goto B278 end else begin D.Step(265); goto B265 end;
  B265:
    D.ResultWord(14);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 271;
    D.Invoke(D.Target(1),11);
    Exit;
  B271:
    PC := 274;
    D.Invoke(D.Target(1),12);
    Exit;
  B274:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(278); goto B278 end else begin D.Step(277); goto B277 end;
  B277:
    D.ReturnFrame();
    Exit;
  B278:
    D.Words[D.Global(2)] := 0;
    PC := 283;
    D.Invoke(D.Target(2),3);
    Exit;
  B283:
    D.Words[D.ExternalAddress(D.Target(2),2)] := 5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B288, B289, B291, B292, B296;
  var v1: LongInt;
  begin
    case PC of
      288: goto B288;
      289: goto B289;
      291: goto B291;
      292: goto B292;
      296: goto B296;
    else D.Trap('invalid continuation') end;
  B288:
    PC := 289;
    D.Enter(3,D.Frame^);
    Exit;
  B289:
    v1 := D.Argument();
    if v1=0 then begin D.Step(292); goto B292 end else begin D.Step(291); goto B291 end;
  B291:
    D.ReturnFrame();
    Exit;
  B292:
    D.ResultWord(11);
    PC := 296;
    D.Invoke(D.Target(2),1);
    Exit;
  B296:
    D.Words[D.ExternalAddress(D.Target(2),2)] := 7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B301, B302, B304, B305, B311;
  var v1: LongInt;
  begin
    case PC of
      301: goto B301;
      302: goto B302;
      304: goto B304;
      305: goto B305;
      311: goto B311;
    else D.Trap('invalid continuation') end;
  B301:
    PC := 302;
    D.Enter(3,D.Frame^);
    Exit;
  B302:
    v1 := D.Argument();
    if v1=0 then begin D.Step(305); goto B305 end else begin D.Step(304); goto B304 end;
  B304:
    D.ReturnFrame();
    Exit;
  B305:
    D.ResultWord(15);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 311;
    D.Invoke(D.Target(1),11);
    Exit;
  B311:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B312, B324, B343, B347, B348, B352;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      312: goto B312;
      324: goto B324;
      343: goto B343;
      347: goto B347;
      348: goto B348;
      352: goto B352;
    else D.Trap('invalid continuation') end;
  B312:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(2),14);
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>13) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(348); goto B348 end else begin D.Step(324); goto B324 end;
  B324:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>13) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.ExternalWord(D.Target(2),6);
    v6 := D.ExternalWord(D.Target(2),8);
    v7 := LongInt(Int64(v5) + (v6));
    v8 := Ord(v4 = v7);
    if v8=0 then begin D.Step(348); goto B348 end else begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 347;
    D.Invoke(D.Target(2),2);
    Exit;
  B347:
    D.ReturnFrame();
    Exit;
  B348:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 352;
    D.Invoke(D.Target(2),1);
    Exit;
  B352:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B353, B358, B361, B363, B367, B368;
  var v1, v2: LongInt;
  begin
    case PC of
      353: goto B353;
      358: goto B358;
      361: goto B361;
      363: goto B363;
      367: goto B367;
      368: goto B368;
    else D.Trap('invalid continuation') end;
  B353:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 358;
    D.Invoke(D.Target(2),1);
    Exit;
  B358:
    PC := 361;
    D.Invoke(D.Target(4),4);
    Exit;
  B361:
    v1 := D.Argument();
    if v1=0 then begin D.Step(368); goto B368 end else begin D.Step(363); goto B363 end;
  B363:
    D.ResultWord(3);
    PC := 367;
    D.Invoke(D.Target(4),14);
    Exit;
  B367:
    D.ReturnFrame();
    Exit;
  B368:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B369, B373, B377, B381;
  begin
    case PC of
      369: goto B369;
      373: goto B373;
      377: goto B377;
      381: goto B381;
    else D.Trap('invalid continuation') end;
  B369:
    D.ResultWord(13);
    PC := 373;
    D.Invoke(D.Target(2),2);
    Exit;
  B373:
    D.ResultWord(12);
    PC := 377;
    D.Invoke(D.Target(2),2);
    Exit;
  B377:
    D.ResultWord(3);
    PC := 381;
    D.Invoke(D.Target(4),14);
    Exit;
  B381:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B382, B386, B388, B395;
  var v1: LongInt;
  begin
    case PC of
      382: goto B382;
      386: goto B386;
      388: goto B388;
      395: goto B395;
    else D.Trap('invalid continuation') end;
  B382:
    D.ResultWord(0);
    PC := 386;
    D.Invoke(D.Target(3),11);
    Exit;
  B386:
    v1 := D.Argument();
    if v1=0 then begin D.Step(395); goto B395 end else begin D.Step(388); goto B388 end;
  B388:
    D.ResultWord(18);
    D.ResultWord(0);
    D.ResultWord(3);
    PC := 395;
    D.Invoke(D.Target(1),11);
    Exit;
  B395:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B396, B402, B404, B405;
  var v1: LongInt;
  begin
    case PC of
      396: goto B396;
      402: goto B402;
      404: goto B404;
      405: goto B405;
    else D.Trap('invalid continuation') end;
  B396:
    D.ResultWord(19);
    D.ResultWord(0);
    PC := 402;
    D.Invoke(D.Target(1),14);
    Exit;
  B402:
    v1 := D.Argument();
    if v1=0 then begin D.Step(405); goto B405 end else begin D.Step(404); goto B404 end;
  B404:
    PC := 405;
    D.Enter(11,D.Frame^);
    Exit;
  B405:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B406, B412, B415, B417, B421, B423, B430, B432;
  var v1, v2: LongInt;
  begin
    case PC of
      406: goto B406;
      412: goto B412;
      415: goto B415;
      417: goto B417;
      421: goto B421;
      423: goto B423;
      430: goto B430;
      432: goto B432;
    else D.Trap('invalid continuation') end;
  B406:
    D.ResultWord(25);
    D.ResultWord(0);
    PC := 412;
    D.Invoke(D.Target(1),14);
    Exit;
  B412:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(417); goto B417 end else begin D.Step(415); goto B415 end;
  B415:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B417:
    D.ResultWord(0);
    PC := 421;
    D.Invoke(D.Target(3),3);
    Exit;
  B421:
    v1 := D.Argument();
    if v1=0 then begin D.Step(432); goto B432 end else begin D.Step(423); goto B423 end;
  B423:
    D.ResultWord(23);
    D.ResultWord(0);
    D.ResultWord(3);
    PC := 430;
    D.Invoke(D.Target(1),11);
    Exit;
  B430:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B432:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B434, B438, B440, B446;
  var v1: LongInt;
  begin
    case PC of
      434: goto B434;
      438: goto B438;
      440: goto B440;
      446: goto B446;
    else D.Trap('invalid continuation') end;
  B434:
    D.ResultWord(0);
    PC := 438;
    D.Invoke(D.Target(3),6);
    Exit;
  B438:
    v1 := D.Argument();
    if v1=0 then begin D.Step(446); goto B446 end else begin D.Step(440); goto B440 end;
  B440:
    D.ResultWord(13);
    D.ResultWord(0);
    D.ResultWord(3);
    PC := 446;
    D.Invoke(D.Target(1),11);
    Exit;
  B446:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B447, B455, B459, B470, B472, B475, B477, B481, B488, B491, B494, B496, B501, B505, B508, B511, B520, B523, B526, B529, B538, B540, B544;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      447: goto B447;
      455: goto B455;
      459: goto B459;
      470: goto B470;
      472: goto B472;
      475: goto B475;
      477: goto B477;
      481: goto B481;
      488: goto B488;
      491: goto B491;
      494: goto B494;
      496: goto B496;
      501: goto B501;
      505: goto B505;
      508: goto B508;
      511: goto B511;
      520: goto B520;
      523: goto B523;
      526: goto B526;
      529: goto B529;
      538: goto B538;
      540: goto B540;
      544: goto B544;
    else D.Trap('invalid continuation') end;
  B447:
    D.Reserve(3);
    D.ResultWord(11);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 455;
    D.Invoke(D.Target(1),11);
    Exit;
  B455:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(459); goto B459 end;
  B459:
    v1 := D.ExternalWord(D.Target(2),17);
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 470;
    D.Invoke(D.Target(3),8);
    Exit;
  B470:
    v1 := D.Argument();
    if v1=0 then begin D.Step(496); goto B496 end else begin D.Step(472); goto B472 end;
  B472:
    PC := 475;
    D.Invoke(D.Target(2),7);
    Exit;
  B475:
    v1 := D.Argument();
    if v1=0 then begin D.Step(481); goto B481 end else begin D.Step(477); goto B477 end;
  B477:
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(496); goto B496 end;
  B481:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(1);
    PC := 488;
    D.Invoke(D.Target(2),6);
    Exit;
  B488:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(459); goto B459 end else begin D.Step(491); goto B491 end;
  B491:
    D.Trap('TRAP 72');
    Exit;
  B494:
    begin D.Step(459); goto B459 end;
  B496:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 501;
    D.Invoke(D.Target(2),17);
    Exit;
  B501:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(508); goto B508 end else begin D.Step(505); goto B505 end;
  B505:
    D.Trap('TRAP 72');
    Exit;
  B508:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(540); goto B540 end else begin D.Step(511); goto B511 end;
  B511:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(538); goto B538 end else begin D.Step(520); goto B520 end;
  B520:
    PC := 523;
    D.Invoke(D.Target(2),8);
    Exit;
  B523:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(529); goto B529 end else begin D.Step(526); goto B526 end;
  B526:
    D.Trap('TRAP 72');
    Exit;
  B529:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(520); goto B520 end else begin D.Step(538); goto B538 end;
  B538:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B540:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 544;
    D.Invoke(D.Target(2),5);
    Exit;
  B544:
    v1 := D.ExternalWord(D.Target(2),14);
    D.Words[D.Check(Int64(v1)+39)] := 1;
    v2 := D.ExternalWord(D.Target(2),14);
    v3 := D.ExternalWord(D.Target(2),6);
    v4 := D.ExternalWord(D.Target(2),8);
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(Int64(v2)+40)] := v5;
    v6 := D.ExternalWord(D.Target(2),14);
    D.Words[D.Check(Int64(v6)+41)] := 1;
    v7 := D.ExternalWord(D.Target(2),14);
    D.Words[D.Check(Int64(v7)+36)] := 1;
    v8 := D.ExternalWord(D.Target(2),14);
    v9 := D.ExternalWord(D.Target(2),6);
    v10 := D.ExternalWord(D.Target(2),8);
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v11) + (v12));
    v14 := LongInt(Int64(v13) - (1));
    D.Words[D.Check(Int64(v8)+37)] := v14;
    v15 := D.ExternalWord(D.Target(2),14);
    D.Words[D.Check(Int64(v15)+38)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B598, B604, B608, B629, B640, B642, B649, B656, B659, B665, B666, B668, B672, B675, B679, B688, B705, B707, B711;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      598: goto B598;
      604: goto B604;
      608: goto B608;
      629: goto B629;
      640: goto B640;
      642: goto B642;
      649: goto B649;
      656: goto B656;
      659: goto B659;
      665: goto B665;
      666: goto B666;
      668: goto B668;
      672: goto B672;
      675: goto B675;
      679: goto B679;
      688: goto B688;
      705: goto B705;
      707: goto B707;
      711: goto B711;
    else D.Trap('invalid continuation') end;
  B598:
    D.Reserve(2);
    D.ResultWord(11);
    PC := 604;
    D.Invoke(D.Target(2),1);
    Exit;
  B604:
    D.ResultWord(13);
    PC := 608;
    D.Invoke(D.Target(4),9);
    Exit;
  B608:
    D.Words[D.Check(D.Frame^+4)] := 1;
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := D.Words[D.Check(Int64(v1)+37)];
    v3 := D.ExternalWord(D.Target(2),14);
    v4 := D.Words[D.Check(Int64(v3)+40)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := Ord(v6 >= 1);
    if v7=0 then begin D.Step(688); goto B688 end else begin D.Step(629); goto B629 end;
  B629:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 640;
    D.Invoke(D.Target(3),7);
    Exit;
  B640:
    v1 := D.Argument();
    if v1=0 then begin D.Step(668); goto B668 end else begin D.Step(642); goto B642 end;
  B642:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 649;
    D.Invoke(D.Target(2),17);
    Exit;
  B649:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Argument();
    v5 := Ord(v4 <> v3);
    if v5=0 then begin D.Step(659); goto B659 end else begin D.Step(656); goto B656 end;
  B656:
    D.Trap('TRAP 72');
    Exit;
  B659:
    D.ResultWord(9);
    D.ResultWord(0);
    D.ResultWord(3);
    PC := 665;
    D.Invoke(D.Target(1),11);
    Exit;
  B665:
    PC := 666;
    D.Enter(11,D.Frame^);
    Exit;
  B666:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B668:
    D.ResultWord(1);
    PC := 672;
    D.Invoke(D.Target(2),6);
    Exit;
  B672:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(679); goto B679 end else begin D.Step(675); goto B675 end;
  B675:
    v1 := D.ExternalAddress(D.Target(2),6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(679); goto B679 end;
  B679:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(629); goto B629 end else begin D.Step(688); goto B688 end;
  B688:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := D.Words[D.Check(Int64(v1)+37)];
    v3 := D.ExternalWord(D.Target(2),14);
    v4 := D.Words[D.Check(Int64(v3)+40)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 705;
    D.Invoke(D.Target(4),6);
    Exit;
  B705:
    v1 := D.Argument();
    if v1=0 then begin D.Step(711); goto B711 end else begin D.Step(707); goto B707 end;
  B707:
    D.ResultWord(3);
    PC := 711;
    D.Invoke(D.Target(4),14);
    Exit;
  B711:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B713, B714, B716, B717, B718, B720, B721, B722, B729, B732, B733, B737;
  var v1: LongInt;
  begin
    case PC of
      713: goto B713;
      714: goto B714;
      716: goto B716;
      717: goto B717;
      718: goto B718;
      720: goto B720;
      721: goto B721;
      722: goto B722;
      729: goto B729;
      732: goto B732;
      733: goto B733;
      737: goto B737;
    else D.Trap('invalid continuation') end;
  B713:
    PC := 714;
    D.Enter(13,D.Frame^);
    Exit;
  B714:
    v1 := D.Argument();
    if v1=0 then begin D.Step(717); goto B717 end else begin D.Step(716); goto B716 end;
  B716:
    D.ReturnFrame();
    Exit;
  B717:
    PC := 718;
    D.Enter(15,D.Frame^);
    Exit;
  B718:
    v1 := D.Argument();
    if v1=0 then begin D.Step(722); goto B722 end else begin D.Step(720); goto B720 end;
  B720:
    PC := 721;
    D.Enter(14,D.Frame^);
    Exit;
  B721:
    D.ReturnFrame();
    Exit;
  B722:
    v1 := D.ExternalWord(D.Target(2),8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 729;
    D.Invoke(D.Target(1),3);
    Exit;
  B729:
    PC := 732;
    D.Invoke(D.Target(5),8);
    Exit;
  B732:
    PC := 733;
    D.Enter(14,D.Frame^);
    Exit;
  B733:
    D.ResultWord(2);
    PC := 737;
    D.Invoke(D.Target(4),14);
    Exit;
  B737:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B740, B743, B745, B746, B751, B762, B764, B767, B777, B780, B783, B785, B788, B791, B798, B801, B804, B815, B818, B820, B828, B831, B838, B842, B843;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      740: goto B740;
      743: goto B743;
      745: goto B745;
      746: goto B746;
      751: goto B751;
      762: goto B762;
      764: goto B764;
      767: goto B767;
      777: goto B777;
      780: goto B780;
      783: goto B783;
      785: goto B785;
      788: goto B788;
      791: goto B791;
      798: goto B798;
      801: goto B801;
      804: goto B804;
      815: goto B815;
      818: goto B818;
      820: goto B820;
      828: goto B828;
      831: goto B831;
      838: goto B838;
      842: goto B842;
      843: goto B843;
    else D.Trap('invalid continuation') end;
  B740:
    D.Reserve(1);
    PC := 743;
    D.Enter(13,D.Frame^);
    Exit;
  B743:
    v1 := D.Argument();
    if v1=0 then begin D.Step(746); goto B746 end else begin D.Step(745); goto B745 end;
  B745:
    D.ReturnFrame();
    Exit;
  B746:
    D.Words[D.Check(D.Frame^+4)] := 1;
    PC := 751;
    D.Invoke(D.Target(5),3);
    Exit;
  B751:
    v1 := D.ExternalWord(D.Target(2),17);
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 762;
    D.Invoke(D.Target(3),8);
    Exit;
  B762:
    v1 := D.Argument();
    if v1=0 then begin D.Step(820); goto B820 end else begin D.Step(764); goto B764 end;
  B764:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(820); goto B820 end else begin D.Step(767); goto B767 end;
  B767:
    v1 := D.ExternalWord(D.Target(2),17);
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 777;
    D.Invoke(D.Target(4),1);
    Exit;
  B777:
    PC := 780;
    D.Invoke(D.Target(5),3);
    Exit;
  B780:
    PC := 783;
    D.Invoke(D.Target(1),2);
    Exit;
  B783:
    v1 := D.Argument();
    if v1=0 then begin D.Step(751); goto B751 end else begin D.Step(785); goto B785 end;
  B785:
    PC := 788;
    D.Invoke(D.Target(1),1);
    Exit;
  B788:
    PC := 791;
    D.Invoke(D.Target(1),22);
    Exit;
  B791:
    D.ResultWord(27);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 798;
    D.Invoke(D.Target(1),11);
    Exit;
  B798:
    PC := 801;
    D.Invoke(D.Target(1),1);
    Exit;
  B801:
    PC := 804;
    D.Invoke(D.Target(1),8);
    Exit;
  B804:
    v1 := D.Argument();
    v2 := Ord(v1 <> 89);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.ExternalWord(D.Target(1),4);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 815;
    D.Invoke(D.Target(1),3);
    Exit;
  B815:
    PC := 818;
    D.Invoke(D.Target(5),7);
    Exit;
  B818:
    begin D.Step(751); goto B751 end;
  B820:
    D.Words[D.ExternalAddress(D.Target(2),19)] := 255;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(838); goto B838 end else begin D.Step(828); goto B828 end;
  B828:
    PC := 831;
    D.Invoke(D.Target(5),3);
    Exit;
  B831:
    v1 := -(1);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(3);
    PC := 838;
    D.Invoke(D.Target(1),11);
    Exit;
  B838:
    D.ResultWord(3);
    PC := 842;
    D.Invoke(D.Target(4),14);
    Exit;
  B842:
    PC := 843;
    D.Enter(14,D.Frame^);
    Exit;
  B843:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B844, B847, B849, B851, B859;
  var v1: LongInt;
  begin
    case PC of
      844: goto B844;
      847: goto B847;
      849: goto B849;
      851: goto B851;
      859: goto B859;
    else D.Trap('invalid continuation') end;
  B844:
    PC := 847;
    D.Invoke(D.Target(4),4);
    Exit;
  B847:
    v1 := D.Argument();
    if v1=0 then begin D.Step(851); goto B851 end else begin D.Step(849); goto B849 end;
  B849:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B851:
    v1 := -(1);
    D.ResultWord(22);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 859;
    D.Invoke(D.Target(1),11);
    Exit;
  B859:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B861, B863, B865, B866, B872, B875, B876, B880, B882, B888, B889, B891, B893, B894, B898, B900, B906, B907, B911;
  var v1, v2: LongInt;
  begin
    case PC of
      861: goto B861;
      863: goto B863;
      865: goto B865;
      866: goto B866;
      872: goto B872;
      875: goto B875;
      876: goto B876;
      880: goto B880;
      882: goto B882;
      888: goto B888;
      889: goto B889;
      891: goto B891;
      893: goto B893;
      894: goto B894;
      898: goto B898;
      900: goto B900;
      906: goto B906;
      907: goto B907;
      911: goto B911;
    else D.Trap('invalid continuation') end;
  B861:
    PC := 863;
    D.Enter(19,D.Frame^);
    Exit;
  B863:
    v1 := D.Argument();
    if v1=0 then begin D.Step(866); goto B866 end else begin D.Step(865); goto B865 end;
  B865:
    D.ReturnFrame();
    Exit;
  B866:
    D.ResultWord(25);
    D.ResultWord(0);
    PC := 872;
    D.Invoke(D.Target(1),14);
    Exit;
  B872:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(876); goto B876 end else begin D.Step(875); goto B875 end;
  B875:
    D.ReturnFrame();
    Exit;
  B876:
    D.ResultWord(0);
    PC := 880;
    D.Invoke(D.Target(3),4);
    Exit;
  B880:
    v1 := D.Argument();
    if v1=0 then begin D.Step(889); goto B889 end else begin D.Step(882); goto B882 end;
  B882:
    D.ResultWord(6);
    D.ResultWord(0);
    D.ResultWord(3);
    PC := 888;
    D.Invoke(D.Target(1),11);
    Exit;
  B888:
    D.ReturnFrame();
    Exit;
  B889:
    PC := 891;
    D.Enter(16,D.Frame^);
    Exit;
  B891:
    v1 := D.Argument();
    if v1=0 then begin D.Step(894); goto B894 end else begin D.Step(893); goto B893 end;
  B893:
    D.ReturnFrame();
    Exit;
  B894:
    D.ResultWord(0);
    PC := 898;
    D.Invoke(D.Target(3),5);
    Exit;
  B898:
    v1 := D.Argument();
    if v1=0 then begin D.Step(907); goto B907 end else begin D.Step(900); goto B900 end;
  B900:
    D.ResultWord(13);
    D.ResultWord(0);
    D.ResultWord(3);
    PC := 906;
    D.Invoke(D.Target(1),11);
    Exit;
  B906:
    PC := 907;
    D.Enter(11,D.Frame^);
    Exit;
  B907:
    D.ResultWord(13);
    PC := 911;
    D.Invoke(D.Target(4),9);
    Exit;
  B911:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B912, B933, B936, B939, B942, B951, B954, B957, B973;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      912: goto B912;
      933: goto B933;
      936: goto B936;
      939: goto B939;
      942: goto B942;
      951: goto B951;
      954: goto B954;
      957: goto B957;
      973: goto B973;
    else D.Trap('invalid continuation') end;
  B912:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := D.Words[D.Check(Int64(v1)+40)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.ExternalWord(D.Target(2),14);
    v4 := D.Words[D.Check(Int64(v3)+37)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v2 <= v5);
    if v6=0 then begin D.Step(951); goto B951 end else begin D.Step(933); goto B933 end;
  B933:
    PC := 936;
    D.Invoke(D.Target(2),8);
    Exit;
  B936:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(942); goto B942 end else begin D.Step(939); goto B939 end;
  B939:
    D.Trap('TRAP 72');
    Exit;
  B942:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(933); goto B933 end else begin D.Step(951); goto B951 end;
  B951:
    PC := 954;
    D.Invoke(D.Target(2),8);
    Exit;
  B954:
    PC := 957;
    D.Invoke(D.Target(1),22);
    Exit;
  B957:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := D.Words[D.Check(Int64(v1)+37)];
    v3 := D.ExternalWord(D.Target(2),14);
    v4 := D.Words[D.Check(Int64(v3)+40)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v6);
    PC := 973;
    D.Invoke(D.Target(2),4);
    Exit;
  B973:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B974, B976, B978, B979, B983, B987, B989, B993, B997, B1001;
  var v1: LongInt;
  begin
    case PC of
      974: goto B974;
      976: goto B976;
      978: goto B978;
      979: goto B979;
      983: goto B983;
      987: goto B987;
      989: goto B989;
      993: goto B993;
      997: goto B997;
      1001: goto B1001;
    else D.Trap('invalid continuation') end;
  B974:
    PC := 976;
    D.Enter(19,D.Frame^);
    Exit;
  B976:
    v1 := D.Argument();
    if v1=0 then begin D.Step(979); goto B979 end else begin D.Step(978); goto B978 end;
  B978:
    D.ReturnFrame();
    Exit;
  B979:
    D.ResultWord(11);
    PC := 983;
    D.Invoke(D.Target(2),1);
    Exit;
  B983:
    D.ResultWord(13);
    PC := 987;
    D.Invoke(D.Target(4),9);
    Exit;
  B987:
    PC := 989;
    D.Enter(21,D.Frame^);
    Exit;
  B989:
    D.ResultWord(13);
    PC := 993;
    D.Invoke(D.Target(2),2);
    Exit;
  B993:
    D.ResultWord(12);
    PC := 997;
    D.Invoke(D.Target(2),2);
    Exit;
  B997:
    D.ResultWord(3);
    PC := 1001;
    D.Invoke(D.Target(4),14);
    Exit;
  B1001:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1004, B1008, B1010, B1016, B1017, B1019, B1023, B1024, B1026, B1027, B1029, B1030, B1034;
  var v1: LongInt;
  begin
    case PC of
      1004: goto B1004;
      1008: goto B1008;
      1010: goto B1010;
      1016: goto B1016;
      1017: goto B1017;
      1019: goto B1019;
      1023: goto B1023;
      1024: goto B1024;
      1026: goto B1026;
      1027: goto B1027;
      1029: goto B1029;
      1030: goto B1030;
      1034: goto B1034;
    else D.Trap('invalid continuation') end;
  B1004:
    D.ResultWord(0);
    PC := 1008;
    D.Invoke(D.Target(3),10);
    Exit;
  B1008:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1019); goto B1019 end else begin D.Step(1010); goto B1010 end;
  B1010:
    D.ResultWord(9);
    D.ResultWord(0);
    D.ResultWord(3);
    PC := 1016;
    D.Invoke(D.Target(1),11);
    Exit;
  B1016:
    PC := 1017;
    D.Enter(11,D.Frame^);
    Exit;
  B1017:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1019:
    D.ResultWord(11);
    PC := 1023;
    D.Invoke(D.Target(4),9);
    Exit;
  B1023:
    PC := 1024;
    D.Enter(15,D.Frame^);
    Exit;
  B1024:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1029); goto B1029 end else begin D.Step(1026); goto B1026 end;
  B1026:
    PC := 1027;
    D.Enter(11,D.Frame^);
    Exit;
  B1027:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1029:
    PC := 1030;
    D.Enter(11,D.Frame^);
    Exit;
  B1030:
    D.ResultWord(3);
    PC := 1034;
    D.Invoke(D.Target(4),14);
    Exit;
  B1034:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1036, B1038, B1040, B1041, B1045, B1047, B1049, B1050, B1054, B1056, B1057;
  var v1: LongInt;
  begin
    case PC of
      1036: goto B1036;
      1038: goto B1038;
      1040: goto B1040;
      1041: goto B1041;
      1045: goto B1045;
      1047: goto B1047;
      1049: goto B1049;
      1050: goto B1050;
      1054: goto B1054;
      1056: goto B1056;
      1057: goto B1057;
    else D.Trap('invalid continuation') end;
  B1036:
    PC := 1038;
    D.Enter(19,D.Frame^);
    Exit;
  B1038:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1041); goto B1041 end else begin D.Step(1040); goto B1040 end;
  B1040:
    D.ReturnFrame();
    Exit;
  B1041:
    D.ResultWord(0);
    PC := 1045;
    D.Invoke(D.Target(3),9);
    Exit;
  B1045:
    PC := 1047;
    D.Enter(16,D.Frame^);
    Exit;
  B1047:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1050); goto B1050 end else begin D.Step(1049); goto B1049 end;
  B1049:
    D.ReturnFrame();
    Exit;
  B1050:
    D.Words[D.Global(2)] := 1;
    PC := 1054;
    D.Enter(23,D.Frame^);
    Exit;
  B1054:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1057); goto B1057 end else begin D.Step(1056); goto B1056 end;
  B1056:
    D.ReturnFrame();
    Exit;
  B1057:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1058, B1060, B1062, B1063, B1067, B1081, B1083, B1084, B1086, B1088, B1089, B1093, B1095, B1099;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1058: goto B1058;
      1060: goto B1060;
      1062: goto B1062;
      1063: goto B1063;
      1067: goto B1067;
      1081: goto B1081;
      1083: goto B1083;
      1084: goto B1084;
      1086: goto B1086;
      1088: goto B1088;
      1089: goto B1089;
      1093: goto B1093;
      1095: goto B1095;
      1099: goto B1099;
    else D.Trap('invalid continuation') end;
  B1058:
    PC := 1060;
    D.Enter(19,D.Frame^);
    Exit;
  B1060:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1063); goto B1063 end else begin D.Step(1062); goto B1062 end;
  B1062:
    D.ReturnFrame();
    Exit;
  B1063:
    D.ResultWord(0);
    PC := 1067;
    D.Invoke(D.Target(3),9);
    Exit;
  B1067:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := D.Check(Int64(v1)+30);
    v3 := D.ExternalWord(D.Target(2),14);
    v4 := D.Check(Int64(v3)+39);
    D.ForwardWords(v2,v4,3);
    PC := 1081;
    D.Enter(16,D.Frame^);
    Exit;
  B1081:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1084); goto B1084 end else begin D.Step(1083); goto B1083 end;
  B1083:
    D.ReturnFrame();
    Exit;
  B1084:
    PC := 1086;
    D.Enter(23,D.Frame^);
    Exit;
  B1086:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1089); goto B1089 end else begin D.Step(1088); goto B1088 end;
  B1088:
    D.ReturnFrame();
    Exit;
  B1089:
    D.ResultWord(10);
    PC := 1093;
    D.Invoke(D.Target(4),9);
    Exit;
  B1093:
    PC := 1095;
    D.Enter(21,D.Frame^);
    Exit;
  B1095:
    D.ResultWord(13);
    PC := 1099;
    D.Invoke(D.Target(4),9);
    Exit;
  B1099:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1102, B1111, B1118, B1121, B1131, B1134, B1136, B1137, B1139, B1140, B1141, B1142, B1143, B1144, B1145, B1146, B1148, B1149, B1151, B1152, B1153, B1154, B1156, B1157, B1158, B1159, B1161, B1162, B1164, B1165, B1166, B1167, B1169, B1170, B1175, B1176, B1177, B1180;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1102: goto B1102;
      1111: goto B1111;
      1118: goto B1118;
      1121: goto B1121;
      1131: goto B1131;
      1134: goto B1134;
      1136: goto B1136;
      1137: goto B1137;
      1139: goto B1139;
      1140: goto B1140;
      1141: goto B1141;
      1142: goto B1142;
      1143: goto B1143;
      1144: goto B1144;
      1145: goto B1145;
      1146: goto B1146;
      1148: goto B1148;
      1149: goto B1149;
      1151: goto B1151;
      1152: goto B1152;
      1153: goto B1153;
      1154: goto B1154;
      1156: goto B1156;
      1157: goto B1157;
      1158: goto B1158;
      1159: goto B1159;
      1161: goto B1161;
      1162: goto B1162;
      1164: goto B1164;
      1165: goto B1165;
      1166: goto B1166;
      1167: goto B1167;
      1169: goto B1169;
      1170: goto B1170;
      1175: goto B1175;
      1176: goto B1176;
      1177: goto B1177;
      1180: goto B1180;
    else D.Trap('invalid continuation') end;
  B1102:
    D.Reserve(2);
    v1 := D.Pool()+3;
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1111;
    D.Invoke(D.Target(1),15);
    Exit;
  B1111:
    D.Words[D.ExternalAddress(D.Target(2),2)] := 0;
    PC := 1118;
    D.Invoke(D.Target(1),1);
    Exit;
  B1118:
    PC := 1121;
    D.Invoke(D.Target(1),7);
    Exit;
  B1121:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(Int64(v1) - (2));
    v3 := Ord((v2>=0) and (v2<=55));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1176); goto B1176 end else begin D.Step(1131); goto B1131 end;
  B1131:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1134:
    D.ResultWord(13);
    PC := 1136;
    D.Enter(9,D.Frame^);
    Exit;
  B1136:
    D.ReturnFrame();
    Exit;
  B1137:
    PC := 1139;
    D.Enter(24,D.Frame^);
    Exit;
  B1139:
    D.ReturnFrame();
    Exit;
  B1140:
    PC := 1141;
    D.Enter(4,D.Frame^);
    Exit;
  B1141:
    D.ReturnFrame();
    Exit;
  B1142:
    PC := 1143;
    D.Enter(10,D.Frame^);
    Exit;
  B1143:
    D.ReturnFrame();
    Exit;
  B1144:
    PC := 1145;
    D.Enter(12,D.Frame^);
    Exit;
  B1145:
    D.ReturnFrame();
    Exit;
  B1146:
    D.ResultWord(12);
    PC := 1148;
    D.Enter(9,D.Frame^);
    Exit;
  B1148:
    D.ReturnFrame();
    Exit;
  B1149:
    PC := 1151;
    D.Enter(18,D.Frame^);
    Exit;
  B1151:
    D.ReturnFrame();
    Exit;
  B1152:
    PC := 1153;
    D.Enter(5,D.Frame^);
    Exit;
  B1153:
    D.ReturnFrame();
    Exit;
  B1154:
    PC := 1156;
    D.Enter(17,D.Frame^);
    Exit;
  B1156:
    D.ReturnFrame();
    Exit;
  B1157:
    PC := 1158;
    D.Enter(6,D.Frame^);
    Exit;
  B1158:
    D.ReturnFrame();
    Exit;
  B1159:
    PC := 1161;
    D.Enter(25,D.Frame^);
    Exit;
  B1161:
    D.ReturnFrame();
    Exit;
  B1162:
    PC := 1164;
    D.Enter(20,D.Frame^);
    Exit;
  B1164:
    D.ReturnFrame();
    Exit;
  B1165:
    PC := 1166;
    D.Enter(7,D.Frame^);
    Exit;
  B1166:
    D.ReturnFrame();
    Exit;
  B1167:
    PC := 1169;
    D.Enter(22,D.Frame^);
    Exit;
  B1169:
    D.ReturnFrame();
    Exit;
  B1170:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (48));
    D.ResultWord(v2);
    PC := 1175;
    D.Enter(8,D.Frame^);
    Exit;
  B1175:
    D.ReturnFrame();
    Exit;
  B1176:
    v1 := D.Argument();
    begin D.Step(1177); goto B1177 end;
  B1177:
    PC := 1180;
    D.Invoke(D.Target(1),10);
    Exit;
  B1180:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1181;
  begin
    case PC of
      1181: goto B1181;
    else D.Trap('invalid continuation') end;
  B1181:
    D.Words[D.Global(2)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    104..133: Routine2;
    134..236: Routine3;
    240..247: Routine4;
    252..283: Routine5;
    288..296: Routine6;
    301..311: Routine7;
    312..352: Routine8;
    353..368: Routine9;
    369..381: Routine10;
    382..395: Routine11;
    396..405: Routine12;
    406..432: Routine13;
    434..446: Routine14;
    447..544: Routine15;
    598..711: Routine16;
    713..737: Routine17;
    740..843: Routine18;
    844..859: Routine19;
    861..911: Routine20;
    912..973: Routine21;
    974..1001: Routine22;
    1004..1034: Routine23;
    1036..1057: Routine24;
    1058..1099: Routine25;
    1102..1180: Routine1;
    1181..1181: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
