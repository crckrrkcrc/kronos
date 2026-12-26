unit ExAot147_tcp;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from net/tcp.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init147(var Image: TCodeModule);
procedure Run147(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init147(var Image: TCodeModule);
  const DataBytes: array[0..391] of Byte = (
    116,99,112,0,98,97,100,58,32,119,114,105,116,101,95,102,97,105,108,92,110,0,0,0,121,7,0,0,129,7,0,0,
    129,7,0,0,114,7,0,0,40,15,0,0,83,15,0,0,167,15,0,0,37,16,0,0,220,15,0,0,246,15,0,0,
    14,16,0,0,211,12,0,0,35,13,0,0,156,13,0,0,109,16,0,0,161,16,0,0,121,16,0,0,121,16,0,0,
    121,16,0,0,161,16,0,0,161,16,0,0,161,16,0,0,134,16,0,0,147,16,0,0,18,19,0,0,18,19,0,0,
    37,19,0,0,37,19,0,0,26,19,0,0,26,19,0,0,37,19,0,0,26,19,0,0,26,19,0,0,26,19,0,0,
    81,21,0,0,77,21,0,0,85,21,0,0,89,21,0,0,93,21,0,0,37,22,0,0,54,21,0,0,172,0,0,0,
    224,0,0,0,127,1,0,0,166,1,0,0,184,1,0,0,218,1,0,0,1,2,0,0,83,2,0,0,204,2,0,0,
    83,3,0,0,12,4,0,0,39,4,0,0,69,4,0,0,98,4,0,0,128,4,0,0,158,4,0,0,187,4,0,0,
    227,4,0,0,76,5,0,0,48,6,0,0,153,7,0,0,154,9,0,0,248,9,0,0,71,10,0,0,197,10,0,0,
    68,11,0,0,43,12,0,0,172,11,0,0,222,11,0,0,42,16,0,0,170,16,0,0,188,16,0,0,6,17,0,0,
    82,18,0,0,132,18,0,0,233,18,0,0,138,19,0,0,29,20,0,0,103,21,0,0,117,21,0,0,128,21,0,0,
    15,0,0,0,128,3,0,0,9,0,0,0,4,0,0,0,8,0,0,0,4,0,0,0,7,0,0,0,4,0,0,0,
    6,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'tcp'; Path := Name+'.pas';
    Pool := 45; Procs := 43; Code := Procs;
    Multi := 5; Extra := 912;
    Globals := 24; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 55;
    Imports[2].Target := 139;
    Imports[3].Target := 142;
    Imports[4].Target := 0;
    Imports[5].Target := 56;
    Imports[6].Target := 141;
  end end;

procedure Run147(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B172, B182, B183, B191, B199, B207, B208, B220;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      172: goto B172;
      182: goto B182;
      183: goto B183;
      191: goto B191;
      199: goto B199;
      207: goto B207;
      208: goto B208;
      220: goto B220;
    else D.Trap('invalid continuation') end;
  B172:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(183); goto B183 end else begin D.Step(182); goto B182 end;
  B182:
    D.ReturnFrame();
    Exit;
  B183:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(208); goto B208 end else begin D.Step(191); goto B191 end;
  B191:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(208); goto B208 end else begin D.Step(199); goto B199 end;
  B199:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(208); goto B208 end else begin D.Step(207); goto B207 end;
  B207:
    D.ReturnFrame();
    Exit;
  B208:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(183); goto B183 end else begin D.Step(220); goto B220 end;
  B220:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B224, B234, B235, B243, B251, B259, B260, B272, B280, B287, B295, B296, B308, B316, B324, B331, B332, B344, B352, B359, B366, B367, B379;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      224: goto B224;
      234: goto B234;
      235: goto B235;
      243: goto B243;
      251: goto B251;
      259: goto B259;
      260: goto B260;
      272: goto B272;
      280: goto B280;
      287: goto B287;
      295: goto B295;
      296: goto B296;
      308: goto B308;
      316: goto B316;
      324: goto B324;
      331: goto B331;
      332: goto B332;
      344: goto B344;
      352: goto B352;
      359: goto B359;
      366: goto B366;
      367: goto B367;
      379: goto B379;
    else D.Trap('invalid continuation') end;
  B224:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(235); goto B235 end else begin D.Step(234); goto B234 end;
  B234:
    D.ReturnFrame();
    Exit;
  B235:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(260); goto B260 end else begin D.Step(243); goto B243 end;
  B243:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(260); goto B260 end else begin D.Step(251); goto B251 end;
  B251:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(260); goto B260 end else begin D.Step(259); goto B259 end;
  B259:
    D.ReturnFrame();
    Exit;
  B260:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(4)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(235); goto B235 end else begin D.Step(272); goto B272 end;
  B272:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(296); goto B296 end else begin D.Step(280); goto B280 end;
  B280:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(296); goto B296 end else begin D.Step(287); goto B287 end;
  B287:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(296); goto B296 end else begin D.Step(295); goto B295 end;
  B295:
    D.ReturnFrame();
    Exit;
  B296:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(4)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(272); goto B272 end else begin D.Step(308); goto B308 end;
  B308:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(332); goto B332 end else begin D.Step(316); goto B316 end;
  B316:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(332); goto B332 end else begin D.Step(324); goto B324 end;
  B324:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(332); goto B332 end else begin D.Step(331); goto B331 end;
  B331:
    D.ReturnFrame();
    Exit;
  B332:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(4)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(308); goto B308 end else begin D.Step(344); goto B344 end;
  B344:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(367); goto B367 end else begin D.Step(352); goto B352 end;
  B352:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(367); goto B367 end else begin D.Step(359); goto B359 end;
  B359:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(367); goto B367 end else begin D.Step(366); goto B366 end;
  B366:
    D.ReturnFrame();
    Exit;
  B367:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(4)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(344); goto B344 end else begin D.Step(379); goto B379 end;
  B379:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B383, B398, B402, B404, B410, B416;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      383: goto B383;
      398: goto B398;
      402: goto B402;
      404: goto B404;
      410: goto B410;
      416: goto B416;
    else D.Trap('invalid continuation') end;
  B383:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(404); goto B404 end else begin D.Step(398); goto B398 end;
  B398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 402;
    D.Invoke(D.Target(1),8);
    Exit;
  B402:
    begin D.Step(416); goto B416 end;
  B404:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(416); goto B416 end else begin D.Step(410); goto B410 end;
  B410:
    v1 := D.Global(11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 416;
    D.Invoke(D.Target(1),20);
    Exit;
  B416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B422, B429, B435, B439;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      422: goto B422;
      429: goto B429;
      435: goto B435;
      439: goto B439;
    else D.Trap('invalid continuation') end;
  B422:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Global(12);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 429;
    D.Invoke(D.Target(1),18);
    Exit;
  B429:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(439); goto B439 end else begin D.Step(435); goto B435 end;
  B435:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 439;
    D.Invoke(D.Target(3),12);
    Exit;
  B439:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B440, B457, B473;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      440: goto B440;
      457: goto B457;
      473: goto B473;
    else D.Trap('invalid continuation') end;
  B440:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+7)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v7 > 0);
    if v8=0 then begin D.Step(473); goto B473 end else begin D.Step(457); goto B457 end;
  B457:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Token(0,5);
    D.Words[D.Check(Int64(v1)+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (7));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 473;
    D.Invoke(D.Target(1),7);
    Exit;
  B473:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B474, B489, B493, B495, B501, B507;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      474: goto B474;
      489: goto B489;
      493: goto B493;
      495: goto B495;
      501: goto B501;
      507: goto B507;
    else D.Trap('invalid continuation') end;
  B474:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(495); goto B495 end else begin D.Step(489); goto B489 end;
  B489:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 493;
    D.Invoke(D.Target(1),8);
    Exit;
  B493:
    begin D.Step(507); goto B507 end;
  B495:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(507); goto B507 end else begin D.Step(501); goto B501 end;
  B501:
    v1 := D.Global(12);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 507;
    D.Invoke(D.Target(1),20);
    Exit;
  B507:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B513, B518, B528, B546, B553, B570, B579, B584, B592, B594;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      513: goto B513;
      518: goto B518;
      528: goto B528;
      546: goto B546;
      553: goto B553;
      570: goto B570;
      579: goto B579;
      584: goto B584;
      592: goto B592;
      594: goto B594;
    else D.Trap('invalid continuation') end;
  B513:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(518); goto B518 end;
  B518:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(594); goto B594 end else begin D.Step(528); goto B528 end;
  B528:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Mask^;
    v4 := v3 and not (3);
    D.Mask^ := v4;
    D.Words[D.Check(D.Frame^+5)] := v3;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+14)];
    v7 := Ord(v6 > 0);
    if v7=0 then begin D.Step(553); goto B553 end else begin D.Step(546); goto B546 end;
  B546:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+15)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v2;
    D.ReturnFrame();
    Exit;
  B553:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+20)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+20)];
    v7 := Ord(v6 <> 2147483520);
    if v7=0 then begin D.Step(579); goto B579 end else begin D.Step(570); goto B570 end;
  B570:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    begin D.Step(579); goto B579 end;
  B579:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 584;
    D.Enter(7,D.Frame^);
    Exit;
  B584:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.ResultWord(v4);
    PC := 592;
    D.IndirectCall();
    Exit;
  B592:
    begin D.Step(518); goto B518 end;
  B594:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B595, B629, B634, B648, B654, B657, B676, B694, B698, B703, B707, B711, B715;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      595: goto B595;
      629: goto B629;
      634: goto B634;
      648: goto B648;
      654: goto B654;
      657: goto B657;
      676: goto B676;
      694: goto B694;
      698: goto B698;
      703: goto B703;
      707: goto B707;
      711: goto B711;
      715: goto B715;
    else D.Trap('invalid continuation') end;
  B595:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+30);
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+38)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+39)];
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+27)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+25)];
    v13 := LongInt(Int64(v10) - (v12));
    D.Words[D.Check(D.Frame^+6)] := v13;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(629); goto B629 end;
  B629:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(676); goto B676 end else begin D.Step(634); goto B634 end;
  B634:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (14));
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5<>0 then begin D.ResultWord(1); begin D.Step(657); goto B657 end end else begin D.Step(648); goto B648 end;
  B648:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(657); goto B657 end end else begin D.Step(654); goto B654 end;
  B654:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+15)];
    D.ResultWord(v2);
    begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+9)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    Dec(D.Words[D.Check(v3)],v7);
    v8 := D.Words[D.Check(D.Frame^+9)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(629); goto B629 end;
  B676:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(10)] := v5;
    v6 := D.Words[D.Global(9)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v7 <> 2147483520);
    if v8=0 then begin D.Step(698); goto B698 end else begin D.Step(694); goto B694 end;
  B694:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 698;
    D.Invoke(D.Target(3),12);
    Exit;
  B698:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=0 then begin D.Step(715); goto B715 end else begin D.Step(703); goto B703 end;
  B703:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 707;
    D.Invoke(D.Target(3),15);
    Exit;
  B707:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 711;
    D.Enter(8,D.Frame^);
    Exit;
  B711:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 715;
    D.Invoke(D.Target(3),12);
    Exit;
  B715:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B716, B732, B743, B772, B777, B791, B797, B800, B819, B837, B841, B846, B850;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      716: goto B716;
      732: goto B732;
      743: goto B743;
      772: goto B772;
      777: goto B777;
      791: goto B791;
      797: goto B797;
      800: goto B800;
      819: goto B819;
      837: goto B837;
      841: goto B841;
      846: goto B846;
      850: goto B850;
    else D.Trap('invalid continuation') end;
  B716:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = -1879048191);
    if v4=0 then begin D.Step(743); goto B743 end else begin D.Step(732); goto B732 end;
  B732:
    v1 := D.Pool()+1;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 743;
    D.Invoke(D.Target(7),5);
    Exit;
  B743:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+30);
    Dec(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+38)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+39)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+27)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+25)];
    v12 := LongInt(Int64(v9) - (v11));
    D.Words[D.Check(D.Frame^+6)] := v12;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(772); goto B772 end;
  B772:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(819); goto B819 end else begin D.Step(777); goto B777 end;
  B777:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (14));
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5<>0 then begin D.ResultWord(1); begin D.Step(800); goto B800 end end else begin D.Step(791); goto B791 end;
  B791:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(800); goto B800 end end else begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+15)];
    D.ResultWord(v2);
    begin D.Step(800); goto B800 end;
  B800:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+9)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    Dec(D.Words[D.Check(v3)],v7);
    v8 := D.Words[D.Check(D.Frame^+9)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(772); goto B772 end;
  B819:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(10)] := v5;
    v6 := D.Words[D.Global(9)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v7 <> 2147483520);
    if v8=0 then begin D.Step(841); goto B841 end else begin D.Step(837); goto B837 end;
  B837:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 841;
    D.Invoke(D.Target(3),12);
    Exit;
  B841:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=0 then begin D.Step(850); goto B850 end else begin D.Step(846); goto B846 end;
  B846:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 850;
    D.Enter(8,D.Frame^);
    Exit;
  B850:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B851, B862, B867, B871, B873, B887, B912, B1006, B1012, B1018, B1024, B1031, B1033, B1035;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39: LongInt;
  begin
    case PC of
      851: goto B851;
      862: goto B862;
      867: goto B867;
      871: goto B871;
      873: goto B873;
      887: goto B887;
      912: goto B912;
      1006: goto B1006;
      1012: goto B1012;
      1018: goto B1018;
      1024: goto B1024;
      1031: goto B1031;
      1033: goto B1033;
      1035: goto B1035;
    else D.Trap('invalid continuation') end;
  B851:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(862); goto B862 end;
  B862:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(873); goto B873 end else begin D.Step(867); goto B867 end;
  B867:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 871;
    D.Invoke(D.Target(3),15);
    Exit;
  B871:
    begin D.Step(862); goto B862 end;
  B873:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(10)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Global(10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Mask^ := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 and (16);
    if v6=0 then begin D.Step(912); goto B912 end else begin D.Step(887); goto B887 end;
  B887:
    v1 := D.Words[D.Check(D.Frame^-2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^-2)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+43)];
    D.Words[D.Check(Int64(v1)+18)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^-2)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+18)];
    D.Words[D.Check(Int64(v4)+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^-2)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+18)];
    D.Words[D.Check(D.Frame^+6)] := v8;
    begin D.Step(912); goto B912 end;
  B912:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+40);
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Global(2)];
    v5 := v3 and (v4);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Global(2)];
    v8 := v6 and (v7);
    v9 := LongInt(RolDWord(Cardinal(v8),16 and 31));
    v10 := v5 or (v9);
    D.Words[D.Check(Int64(v2)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Check(Int64(v11)+40);
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+9)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Check(Int64(v14)+40);
    v16 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v15)+2)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Check(Int64(v17)+40);
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := v19 and (63);
    v21 := LongInt(RolDWord(Cardinal(v20),10 and 31));
    v22 := 5 or (v21);
    v23 := D.Words[D.Check(D.Frame^-2)];
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := D.Words[D.Check(Int64(v23)+32)];
    v25 := LongInt(RolDWord(Cardinal(v24),16 and 31));
    v26 := v22 or (v25);
    D.Words[D.Check(Int64(v18)+3)] := v26;
    v27 := D.Words[D.Check(D.Frame^+9)];
    if v27=$7FFFFF80 then D.Trap('NIL');
    v28 := D.Check(Int64(v27)+40);
    D.Words[D.Check(Int64(v28)+4)] := 0;
    v29 := D.Words[D.Check(D.Frame^+9)];
    if v29=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v29)+38)] := 2147483520;
    v30 := D.Words[D.Check(D.Frame^+9)];
    if v30=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v30)+26)] := 2147483520;
    v31 := D.Words[D.Check(D.Frame^+9)];
    if v31=$7FFFFF80 then D.Trap('NIL');
    v32 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v31)+1)] := v32;
    v33 := D.Words[D.Check(D.Frame^-2)];
    if v33=$7FFFFF80 then D.Trap('NIL');
    v34 := D.Check(Int64(v33)+30);
    Inc(D.Words[D.Check(v34)],1);
    v35 := D.Words[D.Check(D.Frame^+9)];
    if v35=$7FFFFF80 then D.Trap('NIL');
    v36 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v35)+22)] := v36;
    v37 := D.Words[D.Check(D.Frame^+9)];
    if v37=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v37)+27)] := 20;
    v38 := D.Words[D.Check(D.Frame^+4)];
    v39 := v38 and (16);
    if v39=0 then begin D.Step(1012); goto B1012 end else begin D.Step(1006); goto B1006 end;
  B1006:
    v1 := D.Words[D.Check(D.Frame^-2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+18);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1012); goto B1012 end;
  B1012:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(1024); goto B1024 end else begin D.Step(1018); goto B1018 end;
  B1018:
    v1 := D.Words[D.Check(D.Frame^-2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+18);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1024); goto B1024 end;
  B1024:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1031;
    D.Invoke(D.Target(5),2);
    Exit;
  B1031:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1035); goto B1035 end else begin D.Step(1033); goto B1033 end;
  B1033:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1035;
    D.Enter(10,D.Frame^);
    Exit;
  B1035:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1036, B1060;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1036: goto B1036;
      1060: goto B1060;
    else D.Trap('invalid continuation') end;
  B1036:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+18)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 1060;
    D.Enter(11,D.Frame^);
    Exit;
  B1060:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1063, B1090;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1063: goto B1063;
      1090: goto B1090;
    else D.Trap('invalid continuation') end;
  B1063:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+18)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+31)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(18);
    PC := 1090;
    D.Enter(11,D.Frame^);
    Exit;
  B1090:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1093, B1119;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1093: goto B1093;
      1119: goto B1119;
    else D.Trap('invalid continuation') end;
  B1093:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+18)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+31)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(2);
    PC := 1119;
    D.Enter(11,D.Frame^);
    Exit;
  B1119:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1122, B1149;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1122: goto B1122;
      1149: goto B1149;
    else D.Trap('invalid continuation') end;
  B1122:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+18)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+31)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(34);
    PC := 1149;
    D.Enter(11,D.Frame^);
    Exit;
  B1149:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1152, B1179;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1152: goto B1152;
      1179: goto B1179;
    else D.Trap('invalid continuation') end;
  B1152:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+18)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+31)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(32);
    PC := 1179;
    D.Enter(11,D.Frame^);
    Exit;
  B1179:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1182, B1208;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1182: goto B1182;
      1208: goto B1208;
    else D.Trap('invalid continuation') end;
  B1182:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+18)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+31)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(8);
    PC := 1208;
    D.Enter(11,D.Frame^);
    Exit;
  B1208:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1211, B1229, B1235, B1237, B1240, B1250;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1211: goto B1211;
      1229: goto B1229;
      1235: goto B1235;
      1237: goto B1237;
      1240: goto B1240;
      1250: goto B1250;
    else D.Trap('invalid continuation') end;
  B1211:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Mask^;
    v4 := v3 and not (3);
    D.Mask^ := v4;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+27)];
    v7 := Ord(v6 >= 0);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(1235); goto B1235 end end else begin D.Step(1229); goto B1229 end;
  B1229:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+25)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(1235); goto B1235 end;
  B1235:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1240); goto B1240 end else begin D.Step(1237); goto B1237 end;
  B1237:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  B1240:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+25);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1250;
    D.Invoke(D.Target(1),7);
    Exit;
  B1250:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1251, B1302, B1314, B1334;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      1251: goto B1251;
      1302: goto B1302;
      1314: goto B1314;
      1334: goto B1334;
    else D.Trap('invalid continuation') end;
  B1251:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+40);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Global(2)];
    v6 := v4 and (v5);
    v7 := D.Words[D.Check(D.Frame^+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Global(2)];
    v10 := v8 and (v9);
    v11 := LongInt(RolDWord(Cardinal(v10),16 and 31));
    v12 := v6 or (v11);
    D.Words[D.Check(Int64(v2)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Check(Int64(v13)+40);
    v15 := D.Words[D.Check(D.Frame^+8)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+11)];
    D.Words[D.Check(Int64(v14)+1)] := v16;
    v17 := D.Words[D.Check(D.Frame^+7)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Check(Int64(v17)+40);
    v19 := D.Words[D.Check(D.Frame^+8)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+31)];
    D.Words[D.Check(Int64(v18)+2)] := v20;
    v21 := D.Words[D.Check(D.Frame^+7)];
    if v21=$7FFFFF80 then D.Trap('NIL');
    v22 := D.Check(Int64(v21)+40);
    D.Words[D.Check(Int64(v22)+4)] := 0;
    v23 := D.Words[D.Check(D.Frame^+5)];
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := D.Words[D.Check(Int64(v23)+16)];
    v25 := Ord(v24 = 3);
    if v25=0 then begin D.Step(1314); goto B1314 end else begin D.Step(1302); goto B1302 end;
  B1302:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+38)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+26)] := 2147483520;
    begin D.Step(1334); goto B1334 end;
  B1314:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+38)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+34);
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v4,v5,4);
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Check(Int64(v7)+34);
    D.Words[D.Check(Int64(v6)+26)] := v8;
    begin D.Step(1334); goto B1334 end;
  B1334:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+39)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Check(Int64(v5)+30);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+8)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.Words[D.Check(Int64(v7)+22)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1356, B1372, B1373, B1379, B1384, B1388, B1390, B1412, B1429, B1434, B1448, B1453, B1465, B1473, B1480, B1485, B1501, B1516, B1522, B1535, B1537, B1541, B1579, B1581, B1583;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1356: goto B1356;
      1372: goto B1372;
      1373: goto B1373;
      1379: goto B1379;
      1384: goto B1384;
      1388: goto B1388;
      1390: goto B1390;
      1412: goto B1412;
      1429: goto B1429;
      1434: goto B1434;
      1448: goto B1448;
      1453: goto B1453;
      1465: goto B1465;
      1473: goto B1473;
      1480: goto B1480;
      1485: goto B1485;
      1501: goto B1501;
      1516: goto B1516;
      1522: goto B1522;
      1535: goto B1535;
      1537: goto B1537;
      1541: goto B1541;
      1579: goto B1579;
      1581: goto B1581;
      1583: goto B1583;
    else D.Trap('invalid continuation') end;
  B1356:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(1373); goto B1373 end else begin D.Step(1372); goto B1372 end;
  B1372:
    D.ReturnFrame();
    Exit;
  B1373:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1379); goto B1379 end;
  B1379:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1390); goto B1390 end else begin D.Step(1384); goto B1384 end;
  B1384:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 1388;
    D.Invoke(D.Target(3),15);
    Exit;
  B1388:
    begin D.Step(1379); goto B1379 end;
  B1390:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Global(10)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Global(10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (7));
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+12)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 1412;
    D.Enter(19,D.Frame^);
    Exit;
  B1412:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+18)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := Ord(v7 < v8);
    if v9=0 then begin D.Step(1434); goto B1434 end else begin D.Step(1429); goto B1429 end;
  B1429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1434); goto B1434 end;
  B1434:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+22)];
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(1453); goto B1453 end else begin D.Step(1448); goto B1448 end;
  B1448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+22)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1453); goto B1453 end;
  B1453:
    D.Words[D.Check(D.Frame^+6)] := 2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    begin D.Step(1465); goto B1465 end;
  B1465:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1480); goto B1480 end else begin D.Step(1473); goto B1473 end;
  B1473:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 or (32);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1541); goto B1541 end;
  B1480:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1541); goto B1541 end else begin D.Step(1485); goto B1485 end;
  B1485:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (14));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+11)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := Ord(v6 <= v7);
    if v8=0 then begin D.Step(1537); goto B1537 end else begin D.Step(1501); goto B1501 end;
  B1501:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+11)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := v6 and (1);
    if v7=0 then begin D.Step(1522); goto B1522 end else begin D.Step(1516); goto B1516 end;
  B1516:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 or (4);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1522); goto B1522 end;
  B1522:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 0;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(1465); goto B1465 end else begin D.Step(1535); goto B1535 end;
  B1535:
    begin D.Step(1541); goto B1541 end;
  B1537:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(1541); goto B1541 end;
  B1541:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+25)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+27)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Check(Int64(v6)+40);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := v8 and (63);
    v10 := LongInt(RolDWord(Cardinal(v9),10 and 31));
    v11 := 5 or (v10);
    v12 := D.Words[D.Check(D.Frame^+4)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+32)];
    v14 := LongInt(RolDWord(Cardinal(v13),16 and 31));
    v15 := v11 or (v14);
    D.Words[D.Check(Int64(v7)+3)] := v15;
    v16 := D.Words[D.Check(D.Frame^+10)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := LongInt(Int64(v16) + (2));
    D.ResultWord(v17);
    PC := 1579;
    D.Invoke(D.Target(5),2);
    Exit;
  B1579:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1583); goto B1583 end else begin D.Step(1581); goto B1581 end;
  B1581:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 1583;
    D.Enter(10,D.Frame^);
    Exit;
  B1583:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1584, B1601, B1604, B1606, B1607, B1616, B1624, B1632, B1640, B1643, B1649, B1654, B1658, B1660, B1683, B1698, B1703, B1707, B1717, B1737, B1742, B1765, B1782, B1788, B1809, B1823, B1844, B1887, B1903, B1906, B1913, B1920, B1921, B1924, B1931, B1934, B1936, B1939, B1944;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1584: goto B1584;
      1601: goto B1601;
      1604: goto B1604;
      1606: goto B1606;
      1607: goto B1607;
      1616: goto B1616;
      1624: goto B1624;
      1632: goto B1632;
      1640: goto B1640;
      1643: goto B1643;
      1649: goto B1649;
      1654: goto B1654;
      1658: goto B1658;
      1660: goto B1660;
      1683: goto B1683;
      1698: goto B1698;
      1703: goto B1703;
      1707: goto B1707;
      1717: goto B1717;
      1737: goto B1737;
      1742: goto B1742;
      1765: goto B1765;
      1782: goto B1782;
      1788: goto B1788;
      1809: goto B1809;
      1823: goto B1823;
      1844: goto B1844;
      1887: goto B1887;
      1903: goto B1903;
      1906: goto B1906;
      1913: goto B1913;
      1920: goto B1920;
      1921: goto B1921;
      1924: goto B1924;
      1931: goto B1931;
      1934: goto B1934;
      1936: goto B1936;
      1939: goto B1939;
      1944: goto B1944;
    else D.Trap('invalid continuation') end;
  B1584:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+6;
    D.Words[D.Check(D.Frame^+13)] := v3;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(1607); goto B1607 end else begin D.Step(1601); goto B1601 end;
  B1601:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1606); goto B1606 end else begin D.Step(1604); goto B1604 end;
  B1604:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1606;
    D.Enter(14,D.Frame^);
    Exit;
  B1606:
    D.ReturnFrame();
    Exit;
  B1607:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+11)] := v5;
    begin D.Step(1616); goto B1616 end;
  B1616:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1939); goto B1939 end else begin D.Step(1624); goto B1624 end;
  B1624:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := Ord(v1 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1640); goto B1640 end end else begin D.Step(1632); goto B1632 end;
  B1632:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+13)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v3 = 3);
    D.ResultWord(v4);
    begin D.Step(1640); goto B1640 end;
  B1640:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1939); goto B1939 end else begin D.Step(1643); goto B1643 end;
  B1643:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1649); goto B1649 end;
  B1649:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1660); goto B1660 end else begin D.Step(1654); goto B1654 end;
  B1654:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 1658;
    D.Invoke(D.Target(3),15);
    Exit;
  B1658:
    begin D.Step(1649); goto B1649 end;
  B1660:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Global(10)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Global(10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (14));
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+13)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+19)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 1683;
    D.Enter(19,D.Frame^);
    Exit;
  B1683:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+22)];
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(1703); goto B1703 end else begin D.Step(1698); goto B1698 end;
  B1698:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+22)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1703); goto B1703 end;
  B1703:
    D.Words[D.Check(D.Frame^+7)] := 2;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1707); goto B1707 end;
  B1707:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+13)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v3 = 3);
    if v4=0 then begin D.Step(1737); goto B1737 end else begin D.Step(1717); goto B1717 end;
  B1717:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+13)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+19)] := 0;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := v6 or (32);
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(1844); goto B1844 end;
  B1737:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1844); goto B1844 end else begin D.Step(1742); goto B1742 end;
  B1742:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+13)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (14));
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+13)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+19)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := Ord(v9 <= v10);
    if v11=0 then begin D.Step(1823); goto B1823 end else begin D.Step(1765); goto B1765 end;
  B1765:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+13)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := v7 and (1);
    if v8=0 then begin D.Step(1788); goto B1788 end else begin D.Step(1782); goto B1782 end;
  B1782:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 or (4);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1788); goto B1788 end;
  B1788:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+13)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+19)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+13)];
    v8 := Ord(v7 = 2147483520);
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(1844); goto B1844 end else begin D.Step(1809); goto B1809 end;
  B1809:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+13)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Check(Int64(v4)+17);
    D.ForwardWords(v2,v5,4);
    begin D.Step(1707); goto B1707 end;
  B1823:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+19);
    v3 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Check(D.Frame^+9);
    v5 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (14));
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+19)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 1844;
    D.Invoke(D.Target(1),3);
    Exit;
  B1844:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+25)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+27)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Check(Int64(v6)+40);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := v8 and (63);
    v10 := LongInt(RolDWord(Cardinal(v9),10 and 31));
    v11 := 5 or (v10);
    v12 := D.Words[D.Check(D.Frame^+5)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+32)];
    v14 := LongInt(RolDWord(Cardinal(v13),16 and 31));
    v15 := v11 or (v14);
    D.Words[D.Check(Int64(v7)+3)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Check(Int64(v16)+18);
    v18 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v17)],v18);
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := v19 and (32);
    if v20=0 then begin D.Step(1924); goto B1924 end else begin D.Step(1887); goto B1887 end;
  B1887:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+18);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+45)];
    v5 := LongInt(Int64(v4) - (3));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(1920); goto B1920 end else begin D.Step(1903); goto B1903 end;
  B1903:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1906:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+45)] := 8;
    begin D.Step(1924); goto B1924 end;
  B1913:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+45)] := 4;
    begin D.Step(1924); goto B1924 end;
  B1920:
    v1 := D.Argument();
    begin D.Step(1921); goto B1921 end;
  B1921:
    D.Trap('TRAP 69');
    Exit;
  B1924:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1931;
    D.Invoke(D.Target(5),2);
    Exit;
  B1931:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1616); goto B1616 end else begin D.Step(1934); goto B1934 end;
  B1934:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 1936;
    D.Enter(10,D.Frame^);
    Exit;
  B1936:
    begin D.Step(1616); goto B1616 end;
  B1939:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(100);
    PC := 1944;
    D.Enter(18,D.Frame^);
    Exit;
  B1944:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1945, B1956, B1964, B1971, B1985, B1989, B2017, B2023, B2031, B2038, B2050, B2055, B2062, B2071, B2073, B2102, B2142, B2148, B2152, B2176, B2181, B2189, B2191, B2199, B2202, B2207, B2236, B2241, B2249, B2256, B2262, B2264, B2265, B2268, B2278, B2298, B2299, B2322, B2331, B2341, B2349, B2355, B2358, B2363, B2369, B2377, B2379, B2393, B2439, B2444, B2450, B2455, B2457;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      1945: goto B1945;
      1956: goto B1956;
      1964: goto B1964;
      1971: goto B1971;
      1985: goto B1985;
      1989: goto B1989;
      2017: goto B2017;
      2023: goto B2023;
      2031: goto B2031;
      2038: goto B2038;
      2050: goto B2050;
      2055: goto B2055;
      2062: goto B2062;
      2071: goto B2071;
      2073: goto B2073;
      2102: goto B2102;
      2142: goto B2142;
      2148: goto B2148;
      2152: goto B2152;
      2176: goto B2176;
      2181: goto B2181;
      2189: goto B2189;
      2191: goto B2191;
      2199: goto B2199;
      2202: goto B2202;
      2207: goto B2207;
      2236: goto B2236;
      2241: goto B2241;
      2249: goto B2249;
      2256: goto B2256;
      2262: goto B2262;
      2264: goto B2264;
      2265: goto B2265;
      2268: goto B2268;
      2278: goto B2278;
      2298: goto B2298;
      2299: goto B2299;
      2322: goto B2322;
      2331: goto B2331;
      2341: goto B2341;
      2349: goto B2349;
      2355: goto B2355;
      2358: goto B2358;
      2363: goto B2363;
      2369: goto B2369;
      2377: goto B2377;
      2379: goto B2379;
      2393: goto B2393;
      2439: goto B2439;
      2444: goto B2444;
      2450: goto B2450;
      2455: goto B2455;
      2457: goto B2457;
    else D.Trap('invalid continuation') end;
  B1945:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1956); goto B1956 end;
  B1956:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+31)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(2023); goto B2023 end else begin D.Step(1964); goto B1964 end;
  B1964:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2023); goto B2023 end else begin D.Step(1971); goto B1971 end;
  B1971:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(1989); goto B1989 end else begin D.Step(1985); goto B1985 end;
  B1985:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1989); goto B1989 end;
  B1989:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (6));
    v8 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v7)],v8);
    v9 := D.Words[D.Check(D.Frame^+8)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := LongInt(Int64(v9) + (7));
    v11 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v10)],v11);
    v12 := D.Words[D.Check(D.Frame^+8)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+7)];
    v14 := Ord(v13=0);
    if v14=0 then begin D.Step(1956); goto B1956 end else begin D.Step(2017); goto B2017 end;
  B2017:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1956); goto B1956 end;
  B2023:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2191); goto B2191 end else begin D.Step(2031); goto B2031 end;
  B2031:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2191); goto B2191 end else begin D.Step(2038); goto B2038 end;
  B2038:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+34)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    begin D.Step(2050); goto B2050 end;
  B2050:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2148); goto B2148 end else begin D.Step(2055); goto B2055 end;
  B2055:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2148); goto B2148 end else begin D.Step(2062); goto B2062 end;
  B2062:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2073); goto B2073 end else begin D.Step(2071); goto B2071 end;
  B2071:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(2073); goto B2073 end;
  B2073:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+33)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+19)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+34)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+8)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 2102;
    D.Invoke(D.Target(1),1);
    Exit;
  B2102:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Check(D.Frame^+9);
    v5 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (7));
    v8 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v7)],v8);
    v9 := D.Words[D.Check(D.Frame^+6)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := LongInt(Int64(v9) + (8));
    v11 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v10)],v11);
    v12 := D.Words[D.Check(D.Frame^+7)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Check(Int64(v12)+34);
    v14 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v13)],v14);
    v15 := D.Words[D.Check(D.Frame^+7)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Check(Int64(v15)+31);
    v17 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v16)],v17);
    v18 := D.Words[D.Check(D.Frame^+8)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+7)];
    v20 := Ord(v19=0);
    if v20=0 then begin D.Step(2050); goto B2050 end else begin D.Step(2142); goto B2142 end;
  B2142:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(2050); goto B2050 end;
  B2148:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2023); goto B2023 end else begin D.Step(2152); goto B2152 end;
  B2152:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+34)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+33)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+11)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v3)+17)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Check(Int64(v6)+33);
    D.ResultWord(v7);
    PC := 2176;
    D.Invoke(D.Target(1),19);
    Exit;
  B2176:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 2181;
    D.Enter(7,D.Frame^);
    Exit;
  B2181:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.ResultWord(v4);
    PC := 2189;
    D.IndirectCall();
    Exit;
  B2189:
    begin D.Step(2023); goto B2023 end;
  B2191:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2249); goto B2249 end else begin D.Step(2199); goto B2199 end;
  B2199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2249); goto B2249 end else begin D.Step(2202); goto B2202 end;
  B2202:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2249); goto B2249 end else begin D.Step(2207); goto B2207 end;
  B2207:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+34)];
    D.Words[D.Check(Int64(v2)+17)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+5)] := 1;
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+34)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Check(Int64(v7)+33);
    D.ResultWord(v8);
    PC := 2236;
    D.Invoke(D.Target(1),19);
    Exit;
  B2236:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 2241;
    D.Enter(7,D.Frame^);
    Exit;
  B2241:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.ResultWord(v4);
    PC := 2249;
    D.IndirectCall();
    Exit;
  B2249:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <= 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2262); goto B2262 end end else begin D.Step(2256); goto B2256 end;
  B2256:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+32)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(2262); goto B2262 end;
  B2262:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2265); goto B2265 end else begin D.Step(2264); goto B2264 end;
  B2264:
    D.ReturnFrame();
    Exit;
  B2265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2322); goto B2322 end else begin D.Step(2268); goto B2268 end;
  B2268:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+32)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(2322); goto B2322 end else begin D.Step(2278); goto B2278 end;
  B2278:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+42)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+40)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v3,v5,kdMod);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+41)];
    v9 := Ord(v6 = v8);
    if v9=0 then begin D.Step(2299); goto B2299 end else begin D.Step(2298); goto B2298 end;
  B2298:
    D.ReturnFrame();
    Exit;
  B2299:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+42)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+38)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+40)];
    if v12=0 then D.Trap('division by zero');
    v13 := KronosDivide(v10,v12,kdMod);
    D.Words[D.Check(Int64(v2)+(v4))] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v14)+42)] := v15;
    begin D.Step(2322); goto B2322 end;
  B2322:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+38)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+37)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(2341); goto B2341 end else begin D.Step(2331); goto B2331 end;
  B2331:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+36)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+38)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(2349); goto B2349 end;
  B2341:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+37)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+38)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(2349); goto B2349 end;
  B2349:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(2358); goto B2358 end else begin D.Step(2355); goto B2355 end;
  B2355:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(2358); goto B2358 end;
  B2358:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2444); goto B2444 end else begin D.Step(2363); goto B2363 end;
  B2363:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2444); goto B2444 end else begin D.Step(2369); goto B2369 end;
  B2369:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2379); goto B2379 end else begin D.Step(2377); goto B2377 end;
  B2377:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(2379); goto B2379 end;
  B2379:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+35)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+38)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2393;
    D.Invoke(D.Target(1),1);
    Exit;
  B2393:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Check(D.Frame^+9);
    v5 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (7));
    v8 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v7)],v8);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (8));
    v11 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v10)],v11);
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Check(Int64(v12)+32);
    v14 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v13)],v14);
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Check(Int64(v15)+31);
    v17 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v16)],v17);
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(Int64(v18)+38)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v19) + (v20));
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := D.Words[D.Check(Int64(v22)+36)];
    if v23=0 then D.Trap('division by zero');
    v24 := KronosDivide(v21,v23,kdMod);
    D.Words[D.Check(Int64(v18)+38)] := v24;
    v25 := D.Words[D.Check(D.Frame^+8)];
    v26 := D.Words[D.Check(Int64(v25)+7)];
    v27 := Ord(v26=0);
    if v27=0 then begin D.Step(2358); goto B2358 end else begin D.Step(2439); goto B2439 end;
  B2439:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(2358); goto B2358 end;
  B2444:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <= 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2455); goto B2455 end end else begin D.Step(2450); goto B2450 end;
  B2450:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+32)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(2455); goto B2455 end;
  B2455:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2322); goto B2322 end else begin D.Step(2457); goto B2457 end;
  B2457:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2458, B2468, B2469, B2474, B2478, B2486, B2491, B2503, B2516, B2520, B2534, B2543, B2549, B2551;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2458: goto B2458;
      2468: goto B2468;
      2469: goto B2469;
      2474: goto B2474;
      2478: goto B2478;
      2486: goto B2486;
      2491: goto B2491;
      2503: goto B2503;
      2516: goto B2516;
      2520: goto B2520;
      2534: goto B2534;
      2543: goto B2543;
      2549: goto B2549;
      2551: goto B2551;
    else D.Trap('invalid continuation') end;
  B2458:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(2469); goto B2469 end else begin D.Step(2468); goto B2468 end;
  B2468:
    D.ReturnFrame();
    Exit;
  B2469:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2486); goto B2486 end else begin D.Step(2474); goto B2474 end;
  B2474:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+25);
    D.ResultWord(v2);
    PC := 2478;
    D.Enter(4,D.Frame^);
    Exit;
  B2478:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+25);
    D.ResultWord(v2);
    D.ResultWord(100);
    PC := 2486;
    D.Invoke(D.Target(1),7);
    Exit;
  B2486:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2549); goto B2549 end else begin D.Step(2491); goto B2491 end;
  B2491:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(2520); goto B2520 end else begin D.Step(2503); goto B2503 end;
  B2503:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (7));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+12)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 2516;
    D.Invoke(D.Target(1),3);
    Exit;
  B2516:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(2486); goto B2486 end;
  B2520:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+12)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6 <> 2147483520);
    if v7=0 then begin D.Step(2543); goto B2543 end else begin D.Step(2534); goto B2534 end;
  B2534:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Check(Int64(v4)+17);
    D.ForwardWords(v2,v5,4);
    begin D.Step(2543); goto B2543 end;
  B2543:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(2486); goto B2486 end;
  B2549:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2551;
    D.Enter(8,D.Frame^);
    Exit;
  B2551:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2552, B2559, B2561, B2568, B2570, B2572, B2578, B2585, B2592, B2597, B2599, B2611, B2617, B2629;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2552: goto B2552;
      2559: goto B2559;
      2561: goto B2561;
      2568: goto B2568;
      2570: goto B2570;
      2572: goto B2572;
      2578: goto B2578;
      2585: goto B2585;
      2592: goto B2592;
      2597: goto B2597;
      2599: goto B2599;
      2611: goto B2611;
      2617: goto B2617;
      2629: goto B2629;
    else D.Trap('invalid continuation') end;
  B2552:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (2);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2561); goto B2561 end else begin D.Step(2559); goto B2559 end;
  B2559:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2561:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(2572); goto B2572 end else begin D.Step(2568); goto B2568 end;
  B2568:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2570;
    D.Enter(14,D.Frame^);
    Exit;
  B2570:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2572:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(2611); goto B2611 end else begin D.Step(2578); goto B2578 end;
  B2578:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2597); goto B2597 end end else begin D.Step(2585); goto B2585 end;
  B2585:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2611); goto B2611 end else begin D.Step(2592); goto B2592 end;
  B2592:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <= v3);
    D.ResultWord(v4);
    begin D.Step(2597); goto B2597 end;
  B2597:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2611); goto B2611 end else begin D.Step(2599); goto B2599 end;
  B2599:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+21)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+23)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+24)] := v6;
    begin D.Step(2611); goto B2611 end;
  B2611:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(2629); goto B2629 end else begin D.Step(2617); goto B2617 end;
  B2617:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2629;
    D.Enter(23,D.Frame^);
    Exit;
  B2629:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2631, B2642, B2647, B2657, B2671, B2677, B2684, B2694, B2705, B2711, B2713, B2720, B2722, B2729, B2747, B2753, B2755;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2631: goto B2631;
      2642: goto B2642;
      2647: goto B2647;
      2657: goto B2657;
      2671: goto B2671;
      2677: goto B2677;
      2684: goto B2684;
      2694: goto B2694;
      2705: goto B2705;
      2711: goto B2711;
      2713: goto B2713;
      2720: goto B2720;
      2722: goto B2722;
      2729: goto B2729;
      2747: goto B2747;
      2753: goto B2753;
      2755: goto B2755;
    else D.Trap('invalid continuation') end;
  B2631:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+33)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(2677); goto B2677 end else begin D.Step(2642); goto B2642 end;
  B2642:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+34)];
    if v2=0 then begin D.Step(2677); goto B2677 end else begin D.Step(2647); goto B2647 end;
  B2647:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+33)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+33);
    D.ResultWord(v4);
    PC := 2657;
    D.Invoke(D.Target(1),19);
    Exit;
  B2657:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+34)];
    D.Words[D.Check(Int64(v1)+17)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+34)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (7));
    D.ResultWord(v6);
    PC := 2671;
    D.Enter(7,D.Frame^);
    Exit;
  B2671:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.ResultWord(v4);
    PC := 2677;
    D.IndirectCall();
    Exit;
  B2677:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2713); goto B2713 end else begin D.Step(2684); goto B2684 end;
  B2684:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+33)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+33);
    D.ResultWord(v4);
    PC := 2694;
    D.Invoke(D.Target(1),19);
    Exit;
  B2694:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+17)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (7));
    D.ResultWord(v5);
    PC := 2705;
    D.Enter(7,D.Frame^);
    Exit;
  B2705:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.ResultWord(v4);
    PC := 2711;
    D.IndirectCall();
    Exit;
  B2711:
    begin D.Step(2677); goto B2677 end;
  B2713:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+30)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2722); goto B2722 end else begin D.Step(2720); goto B2720 end;
  B2720:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2722:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2755); goto B2755 end else begin D.Step(2729); goto B2729 end;
  B2729:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+20)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (7));
    D.ResultWord(v9);
    PC := 2747;
    D.Enter(7,D.Frame^);
    Exit;
  B2747:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.ResultWord(v4);
    PC := 2753;
    D.IndirectCall();
    Exit;
  B2753:
    begin D.Step(2722); goto B2722 end;
  B2755:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2757, B2774, B2781, B2787, B2789, B2796, B2802, B2804, B2810, B2814, B2816, B2829, B2838, B2845, B2849, B2855, B2856, B2872, B2879, B2883;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2757: goto B2757;
      2774: goto B2774;
      2781: goto B2781;
      2787: goto B2787;
      2789: goto B2789;
      2796: goto B2796;
      2802: goto B2802;
      2804: goto B2804;
      2810: goto B2810;
      2814: goto B2814;
      2816: goto B2816;
      2829: goto B2829;
      2838: goto B2838;
      2845: goto B2845;
      2849: goto B2849;
      2855: goto B2855;
      2856: goto B2856;
      2872: goto B2872;
      2879: goto B2879;
      2883: goto B2883;
    else D.Trap('invalid continuation') end;
  B2757:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+46)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+47)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Check(Int64(v8)+25);
    D.ResultWord(v9);
    PC := 2774;
    D.Enter(4,D.Frame^);
    Exit;
  B2774:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(7) shr (v2 and 31)));
    if v3=0 then begin D.Step(2789); goto B2789 end else begin D.Step(2781); goto B2781 end;
  B2781:
    v1 := D.Global(4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2787;
    D.Invoke(D.Target(1),20);
    Exit;
  B2787:
    begin D.Step(2810); goto B2810 end;
  B2789:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(2804); goto B2804 end else begin D.Step(2796); goto B2796 end;
  B2796:
    v1 := D.Global(5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2802;
    D.Invoke(D.Target(1),20);
    Exit;
  B2802:
    begin D.Step(2810); goto B2810 end;
  B2804:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2810;
    D.Invoke(D.Target(1),20);
    Exit;
  B2810:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2814;
    D.Enter(25,D.Frame^);
    Exit;
  B2814:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2856); goto B2856 end else begin D.Step(2816); goto B2816 end;
  B2816:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+35);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+36)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := SarLongInt(v5,2 and 31);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 2829;
    D.Invoke(D.Target(1),5);
    Exit;
  B2829:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+39);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+40)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2838;
    D.Invoke(D.Target(1),5);
    Exit;
  B2838:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(50);
    PC := 2845;
    D.Invoke(D.Target(1),5);
    Exit;
  B2845:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 2849;
    D.Invoke(D.Target(3),12);
    Exit;
  B2849:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2855;
    D.IndirectCall();
    Exit;
  B2855:
    D.ReturnFrame();
    Exit;
  B2856:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+45)] := 10;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+5)] := v5;
    v6 := D.Global(5);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2872;
    D.Invoke(D.Target(1),18);
    Exit;
  B2872:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+25);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 2879;
    D.Invoke(D.Target(1),7);
    Exit;
  B2879:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 2883;
    D.Invoke(D.Target(3),12);
    Exit;
  B2883:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2884, B2894, B2899, B2909, B2923, B2929, B2936, B2946, B2959, B2965, B2967, B2973, B2977, B2987;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2884: goto B2884;
      2894: goto B2894;
      2899: goto B2899;
      2909: goto B2909;
      2923: goto B2923;
      2929: goto B2929;
      2936: goto B2936;
      2946: goto B2946;
      2959: goto B2959;
      2965: goto B2965;
      2967: goto B2967;
      2973: goto B2973;
      2977: goto B2977;
      2987: goto B2987;
    else D.Trap('invalid continuation') end;
  B2884:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+33)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(2929); goto B2929 end else begin D.Step(2894); goto B2894 end;
  B2894:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+34)];
    if v2=0 then begin D.Step(2929); goto B2929 end else begin D.Step(2899); goto B2899 end;
  B2899:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+33)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(Int64(v3)+33);
    D.ResultWord(v4);
    PC := 2909;
    D.Invoke(D.Target(1),19);
    Exit;
  B2909:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+34)];
    D.Words[D.Check(Int64(v1)+17)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+34)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (7));
    D.ResultWord(v6);
    PC := 2923;
    D.Enter(7,D.Frame^);
    Exit;
  B2923:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.ResultWord(v4);
    PC := 2929;
    D.IndirectCall();
    Exit;
  B2929:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2967); goto B2967 end else begin D.Step(2936); goto B2936 end;
  B2936:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+33)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(Int64(v3)+33);
    D.ResultWord(v4);
    PC := 2946;
    D.Invoke(D.Target(1),19);
    Exit;
  B2946:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+17)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+2)] := 256;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (7));
    D.ResultWord(v4);
    PC := 2959;
    D.Enter(7,D.Frame^);
    Exit;
  B2959:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.ResultWord(v4);
    PC := 2965;
    D.IndirectCall();
    Exit;
  B2965:
    begin D.Step(2929); goto B2929 end;
  B2967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+31);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 2973;
    D.Enter(14,D.Frame^);
    Exit;
  B2973:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 2977;
    D.Invoke(D.Target(3),12);
    Exit;
  B2977:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+47)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 2987;
    D.IndirectCall();
    Exit;
  B2987:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2988, B2996, B3014, B3017, B3035;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2988: goto B2988;
      2996: goto B2996;
      3014: goto B3014;
      3017: goto B3017;
      3035: goto B3035;
    else D.Trap('invalid continuation') end;
  B2988:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=0 then begin D.Step(3017); goto B3017 end else begin D.Step(2996); goto B2996 end;
  B2996:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(10);
    PC := 3014;
    D.Enter(11,D.Frame^);
    Exit;
  B3014:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B3017:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(8);
    PC := 3035;
    D.Enter(11,D.Frame^);
    Exit;
  B3035:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3038, B3051, B3056, B3062, B3064, B3074, B3080, B3085, B3093, B3113;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3038: goto B3038;
      3051: goto B3051;
      3056: goto B3056;
      3062: goto B3062;
      3064: goto B3064;
      3074: goto B3074;
      3080: goto B3080;
      3085: goto B3085;
      3093: goto B3093;
      3113: goto B3113;
    else D.Trap('invalid continuation') end;
  B3038:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 3051;
    D.Enter(2,D.Frame^);
    Exit;
  B3051:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3064); goto B3064 end else begin D.Step(3056); goto B3056 end;
  B3056:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(141);
    D.ResultWord(1);
    PC := 3062;
    D.Enter(26,D.Frame^);
    Exit;
  B3062:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3064:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+45)] := 3;
    v2 := D.Global(4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3074;
    D.Invoke(D.Target(1),20);
    Exit;
  B3074:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3080;
    D.Invoke(D.Target(1),18);
    Exit;
  B3080:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := LongInt(Int64(v2) + (7));
    D.ResultWord(v3);
    PC := 3085;
    D.Enter(7,D.Frame^);
    Exit;
  B3085:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    D.ResultWord(v6);
    PC := 3093;
    D.IndirectCall();
    Exit;
  B3093:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+20)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+36)];
    D.Words[D.Check(Int64(v7)+32)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    PC := 3113;
    D.Enter(14,D.Frame^);
    Exit;
  B3113:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B3115, B3138, B3142, B3144, B3145, B3149, B3214, B3218, B3219, B3247, B3253, B3260, B3265, B3269, B3270, B3279, B3283, B3289, B3293, B3294, B3299, B3303, B3304, B3309, B3314, B3318, B3319, B3325, B3354, B3358, B3362, B3363, B3369, B3373, B3374, B3379, B3385, B3390, B3396, B3402, B3407, B3411, B3412, B3415, B3420, B3424, B3431, B3435, B3436, B3442, B3446, B3464, B3466, B3469, B3472, B3473, B3475, B3479, B3483, B3484, B3489, B3492, B3497, B3502, B3504, B3510, B3512, B3516, B3517, B3522, B3529, B3537, B3553, B3560, B3564, B3565, B3571, B3576, B3583, B3587, B3588, B3594, B3598, B3599, B3605, B3610, B3616, B3621, B3625, B3626, B3632, B3635, B3636, B3642, B3649, B3650;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      3115: goto B3115;
      3138: goto B3138;
      3142: goto B3142;
      3144: goto B3144;
      3145: goto B3145;
      3149: goto B3149;
      3214: goto B3214;
      3218: goto B3218;
      3219: goto B3219;
      3247: goto B3247;
      3253: goto B3253;
      3260: goto B3260;
      3265: goto B3265;
      3269: goto B3269;
      3270: goto B3270;
      3279: goto B3279;
      3283: goto B3283;
      3289: goto B3289;
      3293: goto B3293;
      3294: goto B3294;
      3299: goto B3299;
      3303: goto B3303;
      3304: goto B3304;
      3309: goto B3309;
      3314: goto B3314;
      3318: goto B3318;
      3319: goto B3319;
      3325: goto B3325;
      3354: goto B3354;
      3358: goto B3358;
      3362: goto B3362;
      3363: goto B3363;
      3369: goto B3369;
      3373: goto B3373;
      3374: goto B3374;
      3379: goto B3379;
      3385: goto B3385;
      3390: goto B3390;
      3396: goto B3396;
      3402: goto B3402;
      3407: goto B3407;
      3411: goto B3411;
      3412: goto B3412;
      3415: goto B3415;
      3420: goto B3420;
      3424: goto B3424;
      3431: goto B3431;
      3435: goto B3435;
      3436: goto B3436;
      3442: goto B3442;
      3446: goto B3446;
      3464: goto B3464;
      3466: goto B3466;
      3469: goto B3469;
      3472: goto B3472;
      3473: goto B3473;
      3475: goto B3475;
      3479: goto B3479;
      3483: goto B3483;
      3484: goto B3484;
      3489: goto B3489;
      3492: goto B3492;
      3497: goto B3497;
      3502: goto B3502;
      3504: goto B3504;
      3510: goto B3510;
      3512: goto B3512;
      3516: goto B3516;
      3517: goto B3517;
      3522: goto B3522;
      3529: goto B3529;
      3537: goto B3537;
      3553: goto B3553;
      3560: goto B3560;
      3564: goto B3564;
      3565: goto B3565;
      3571: goto B3571;
      3576: goto B3576;
      3583: goto B3583;
      3587: goto B3587;
      3588: goto B3588;
      3594: goto B3594;
      3598: goto B3598;
      3599: goto B3599;
      3605: goto B3605;
      3610: goto B3610;
      3616: goto B3616;
      3621: goto B3621;
      3625: goto B3625;
      3626: goto B3626;
      3632: goto B3632;
      3635: goto B3635;
      3636: goto B3636;
      3642: goto B3642;
      3649: goto B3649;
      3650: goto B3650;
    else D.Trap('invalid continuation') end;
  B3115:
    D.Reserve(17);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+10;
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := D.Pool()+17;
    D.Words[D.Check(D.Frame^+19)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v6 < 20);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(3142); goto B3142 end end else begin D.Step(3138); goto B3138 end;
  B3138:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := v2 and (3);
    D.ResultWord(v3);
    begin D.Step(3142); goto B3142 end;
  B3142:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3145); goto B3145 end else begin D.Step(3144); goto B3144 end;
  B3144:
    D.ReturnFrame();
    Exit;
  B3145:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3149;
    D.Invoke(D.Target(3),15);
    Exit;
  B3149:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+14)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Global(2)];
    v9 := v7 and (v8);
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(RorDWord(Cardinal(v11),16 and 31));
    v13 := D.Words[D.Global(2)];
    v14 := v12 and (v13);
    D.Words[D.Check(D.Frame^+6)] := v14;
    v15 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v15)],1);
    v16 := D.Words[D.Check(D.Frame^+14)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    D.Words[D.Check(D.Frame^+7)] := v17;
    v18 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v18)],1);
    v19 := D.Words[D.Check(D.Frame^+14)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    D.Words[D.Check(D.Frame^+8)] := v20;
    v21 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v21)],1);
    v22 := D.Words[D.Check(D.Frame^+14)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := LongInt(RorDWord(Cardinal(v23),16 and 31));
    v25 := D.Words[D.Global(2)];
    v26 := v24 and (v25);
    D.Words[D.Check(D.Frame^+9)] := v26;
    v27 := D.Words[D.Check(D.Frame^+14)];
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := LongInt(RorDWord(Cardinal(v28),10 and 31));
    v30 := v29 and (63);
    D.Words[D.Check(D.Frame^+12)] := v30;
    v31 := D.Words[D.Check(D.Frame^+14)];
    v32 := D.Words[D.Check(Int64(v31)+0)];
    v33 := v32 and (15);
    v34 := LongInt(Cardinal(v33) shl (2 and 31));
    D.Words[D.Check(D.Frame^+10)] := v34;
    v35 := Ord(v34 <> 20);
    if v35=0 then begin D.Step(3219); goto B3219 end else begin D.Step(3214); goto B3214 end;
  B3214:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3218;
    D.Invoke(D.Target(3),12);
    Exit;
  B3218:
    D.ReturnFrame();
    Exit;
  B3219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v5)+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v8) + (6));
    v10 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v9)],v10);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := LongInt(Int64(v12) + (7));
    v14 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v13)],v14);
    v15 := D.Words[D.Global(3)];
    v16 := D.Check(D.Frame^+15);
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(Int64(v19)+2)];
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v20);
    PC := 3247;
    D.Enter(2,D.Frame^);
    Exit;
  B3247:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin PC := 3662; Exit end else begin D.Step(3253); goto B3253 end;
  B3253:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3260;
    D.Enter(3,D.Frame^);
    Exit;
  B3260:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3270); goto B3270 end else begin D.Step(3265); goto B3265 end;
  B3265:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3269;
    D.Invoke(D.Target(3),12);
    Exit;
  B3269:
    D.ReturnFrame();
    Exit;
  B3270:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    v3 := Ord((v2>=0) and (v2<=2));
    D.ResultWord(v2);
    if v3=0 then begin PC := 3655; Exit end else begin D.Step(3279); goto B3279 end;
  B3279:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3283:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(3294); goto B3294 end else begin D.Step(3289); goto B3289 end;
  B3289:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3293;
    D.Invoke(D.Target(3),12);
    Exit;
  B3293:
    D.ReturnFrame();
    Exit;
  B3294:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(3304); goto B3304 end else begin D.Step(3299); goto B3299 end;
  B3299:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3303;
    D.Invoke(D.Target(3),12);
    Exit;
  B3303:
    D.ReturnFrame();
    Exit;
  B3304:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (2);
    if v2=0 then begin D.Step(3319); goto B3319 end else begin D.Step(3309); goto B3309 end;
  B3309:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3314;
    D.Enter(29,D.Frame^);
    Exit;
  B3314:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3318;
    D.Invoke(D.Target(3),12);
    Exit;
  B3318:
    D.ReturnFrame();
    Exit;
  B3319:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (16);
    if v2=0 then begin D.Step(3358); goto B3358 end else begin D.Step(3325); goto B3325 end;
  B3325:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+31)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+32)] := v5;
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(Int64(v6)+48)] := v7;
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+15)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    D.Words[D.Check(Int64(v10)+49)] := v11;
    v12 := D.Words[D.Check(D.Frame^+15)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    D.Words[D.Check(Int64(v12)+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v15);
    PC := 3354;
    D.Enter(13,D.Frame^);
    Exit;
  B3354:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+45)] := 2;
    begin D.Step(3358); goto B3358 end;
  B3358:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3362;
    D.Invoke(D.Target(3),12);
    Exit;
  B3362:
    D.ReturnFrame();
    Exit;
  B3363:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(3374); goto B3374 end else begin D.Step(3369); goto B3369 end;
  B3369:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3373;
    D.Invoke(D.Target(3),12);
    Exit;
  B3373:
    D.ReturnFrame();
    Exit;
  B3374:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (2);
    if v2=0 then begin D.Step(3415); goto B3415 end else begin D.Step(3379); goto B3379 end;
  B3379:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(3390); goto B3390 end end else begin D.Step(3385); goto B3385 end;
  B3385:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := Ord(v1 <= v3);
    D.ResultWord(v4);
    begin D.Step(3390); goto B3390 end;
  B3390:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3412); goto B3412 end else begin D.Step(3396); goto B3396 end;
  B3396:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (8);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3407); goto B3407 end else begin D.Step(3402); goto B3402 end;
  B3402:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3407;
    D.Enter(29,D.Frame^);
    Exit;
  B3407:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3411;
    D.Invoke(D.Target(3),12);
    Exit;
  B3411:
    D.ReturnFrame();
    Exit;
  B3412:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    begin D.Step(3415); goto B3415 end;
  B3415:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(3436); goto B3436 end else begin D.Step(3420); goto B3420 end;
  B3420:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.Step(3431); goto B3431 end else begin D.Step(3424); goto B3424 end;
  B3424:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(257);
    D.ResultWord(1);
    PC := 3431;
    D.Enter(26,D.Frame^);
    Exit;
  B3431:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3435;
    D.Invoke(D.Target(3),12);
    Exit;
  B3435:
    D.ReturnFrame();
    Exit;
  B3436:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (16);
    if v2=0 then begin D.Step(3479); goto B3479 end else begin D.Step(3442); goto B3442 end;
  B3442:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Check(Int64(v1)+25);
    D.ResultWord(v2);
    PC := 3446;
    D.Enter(4,D.Frame^);
    Exit;
  B3446:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+31)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+44)] := v5;
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(Int64(v8)+43)];
    v10 := Ord(v7 > v9);
    if v10=0 then begin D.Step(3473); goto B3473 end else begin D.Step(3464); goto B3464 end;
  B3464:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 3466;
    D.Enter(14,D.Frame^);
    Exit;
  B3466:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 3469;
    D.Enter(30,D.Frame^);
    Exit;
  B3469:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3479); goto B3479 end else begin D.Step(3472); goto B3472 end;
  B3472:
    D.ReturnFrame();
    Exit;
  B3473:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 3475;
    D.Enter(13,D.Frame^);
    Exit;
  B3475:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+45)] := 2;
    begin D.Step(3479); goto B3479 end;
  B3479:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3483;
    D.Invoke(D.Target(3),12);
    Exit;
  B3483:
    D.ReturnFrame();
    Exit;
  B3484:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+32)];
    if v2=0 then begin D.Step(3492); goto B3492 end else begin D.Step(3489); goto B3489 end;
  B3489:
    D.Trap('TRAP 72');
    Exit;
  B3492:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3502); goto B3502 end end else begin D.Step(3497); goto B3497 end;
  B3497:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+31)];
    v4 := Ord(v1 <> v3);
    D.ResultWord(v4);
    begin D.Step(3502); goto B3502 end;
  B3502:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3517); goto B3517 end else begin D.Step(3504); goto B3504 end;
  B3504:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (8);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3512); goto B3512 end else begin D.Step(3510); goto B3510 end;
  B3510:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 3512;
    D.Enter(14,D.Frame^);
    Exit;
  B3512:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3516;
    D.Invoke(D.Target(3),12);
    Exit;
  B3516:
    D.ReturnFrame();
    Exit;
  B3517:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(3565); goto B3565 end else begin D.Step(3522); goto B3522 end;
  B3522:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+31)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(3560); goto B3560 end else begin D.Step(3529); goto B3529 end;
  B3529:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(3553); goto B3553 end else begin D.Step(3537); goto B3537 end;
  B3537:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+45)] := 0;
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+48)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+49)];
    D.Words[D.Check(Int64(v4)+5)] := v5;
    begin D.Step(3560); goto B3560 end;
  B3553:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(257);
    D.ResultWord(1);
    PC := 3560;
    D.Enter(26,D.Frame^);
    Exit;
  B3560:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3564;
    D.Invoke(D.Target(3),12);
    Exit;
  B3564:
    D.ReturnFrame();
    Exit;
  B3565:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (16);
    if v2=0 then begin D.Step(3588); goto B3588 end else begin D.Step(3571); goto B3571 end;
  B3571:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3576;
    D.Enter(29,D.Frame^);
    Exit;
  B3576:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(257);
    D.ResultWord(1);
    PC := 3583;
    D.Enter(26,D.Frame^);
    Exit;
  B3583:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3587;
    D.Invoke(D.Target(3),12);
    Exit;
  B3587:
    D.ReturnFrame();
    Exit;
  B3588:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (2);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3599); goto B3599 end else begin D.Step(3594); goto B3594 end;
  B3594:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3598;
    D.Invoke(D.Target(3),12);
    Exit;
  B3598:
    D.ReturnFrame();
    Exit;
  B3599:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(3610); goto B3610 end end else begin D.Step(3605); goto B3605 end;
  B3605:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := Ord(v1 <= v3);
    D.ResultWord(v4);
    begin D.Step(3610); goto B3610 end;
  B3610:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3626); goto B3626 end else begin D.Step(3616); goto B3616 end;
  B3616:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3621;
    D.Enter(29,D.Frame^);
    Exit;
  B3621:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3625;
    D.Invoke(D.Target(3),12);
    Exit;
  B3625:
    D.ReturnFrame();
    Exit;
  B3626:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v3);
    PC := 3632;
    D.Enter(30,D.Frame^);
    Exit;
  B3632:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3636); goto B3636 end else begin D.Step(3635); goto B3635 end;
  B3635:
    D.ReturnFrame();
    Exit;
  B3636:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(3650); goto B3650 end else begin D.Step(3642); goto B3642 end;
  B3642:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+45)] := 6;
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    PC := 3649;
    D.Enter(27,D.Frame^);
    Exit;
  B3649:
    D.ReturnFrame();
    Exit;
  B3650:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3654;
    D.Invoke(D.Target(3),12);
    Exit;
  end;
  procedure Routine28_1;
  label B3654, B3655, B3659, B3662, B3666, B3672, B3681, B3688, B3697, B3701, B3708, B3719, B3726, B3728, B3735, B3738, B3743, B3745, B3749, B3750, B3755, B3762, B3763, B3769, B3774, B3781, B3782, B3788, B3792, B3793, B3800, B3802, B3806, B3807, B3813, B3820, B3827, B3832, B3834, B3846, B3852, B3866, B3876, B3880, B3895, B3904, B3910, B3917, B3918, B3922, B3923, B3931, B3935, B3939, B3954, B3960, B3967, B3974, B3975, B3983, B3991, B3994, B3995, B4003, B4005, B4007, B4022, B4028, B4036, B4044, B4047, B4048, B4056, B4058, B4060, B4068, B4072, B4084, B4086, B4094, B4098, B4105, B4109, B4110, B4112, B4116, B4124, B4128, B4129, B4133, B4137;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3654: goto B3654;
      3655: goto B3655;
      3659: goto B3659;
      3662: goto B3662;
      3666: goto B3666;
      3672: goto B3672;
      3681: goto B3681;
      3688: goto B3688;
      3697: goto B3697;
      3701: goto B3701;
      3708: goto B3708;
      3719: goto B3719;
      3726: goto B3726;
      3728: goto B3728;
      3735: goto B3735;
      3738: goto B3738;
      3743: goto B3743;
      3745: goto B3745;
      3749: goto B3749;
      3750: goto B3750;
      3755: goto B3755;
      3762: goto B3762;
      3763: goto B3763;
      3769: goto B3769;
      3774: goto B3774;
      3781: goto B3781;
      3782: goto B3782;
      3788: goto B3788;
      3792: goto B3792;
      3793: goto B3793;
      3800: goto B3800;
      3802: goto B3802;
      3806: goto B3806;
      3807: goto B3807;
      3813: goto B3813;
      3820: goto B3820;
      3827: goto B3827;
      3832: goto B3832;
      3834: goto B3834;
      3846: goto B3846;
      3852: goto B3852;
      3866: goto B3866;
      3876: goto B3876;
      3880: goto B3880;
      3895: goto B3895;
      3904: goto B3904;
      3910: goto B3910;
      3917: goto B3917;
      3918: goto B3918;
      3922: goto B3922;
      3923: goto B3923;
      3931: goto B3931;
      3935: goto B3935;
      3939: goto B3939;
      3954: goto B3954;
      3960: goto B3960;
      3967: goto B3967;
      3974: goto B3974;
      3975: goto B3975;
      3983: goto B3983;
      3991: goto B3991;
      3994: goto B3994;
      3995: goto B3995;
      4003: goto B4003;
      4005: goto B4005;
      4007: goto B4007;
      4022: goto B4022;
      4028: goto B4028;
      4036: goto B4036;
      4044: goto B4044;
      4047: goto B4047;
      4048: goto B4048;
      4056: goto B4056;
      4058: goto B4058;
      4060: goto B4060;
      4068: goto B4068;
      4072: goto B4072;
      4084: goto B4084;
      4086: goto B4086;
      4094: goto B4094;
      4098: goto B4098;
      4105: goto B4105;
      4109: goto B4109;
      4110: goto B4110;
      4112: goto B4112;
      4116: goto B4116;
      4124: goto B4124;
      4128: goto B4128;
      4129: goto B4129;
      4133: goto B4133;
      4137: goto B4137;
    else D.Trap('invalid continuation') end;
  B3654:
    D.ReturnFrame();
    Exit;
  B3655:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B3659:
    begin D.Step(4133); goto B4133 end;
  B3662:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3701); goto B3701 end else begin D.Step(3666); goto B3666 end;
  B3666:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+32)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3681); goto B3681 end else begin D.Step(3672); goto B3672 end;
  B3672:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+31)];
    v4 := Ord(v1 = v3);
    D.Words[D.Check(D.Frame^+17)] := v4;
    begin D.Step(3728); goto B3728 end;
  B3681:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(3697); goto B3697 end end else begin D.Step(3688); goto B3688 end;
  B3688:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+31)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+32)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 < v6);
    D.ResultWord(v7);
    begin D.Step(3697); goto B3697 end;
  B3697:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    begin D.Step(3728); goto B3728 end;
  B3701:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+32)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(3726); goto B3726 end end else begin D.Step(3708); goto B3708 end;
  B3708:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+31)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+32)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 < v6);
    if v7=0 then begin D.ResultWord(0); begin D.Step(3726); goto B3726 end end else begin D.Step(3719); goto B3719 end;
  B3719:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := Ord(v2 < v5);
    D.ResultWord(v6);
    begin D.Step(3726); goto B3726 end;
  B3726:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    begin D.Step(3728); goto B3728 end;
  B3728:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+31)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(3738); goto B3738 end else begin D.Step(3735); goto B3735 end;
  B3735:
    D.Words[D.Check(D.Frame^+17)] := 0;
    begin D.Step(3738); goto B3738 end;
  B3738:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3750); goto B3750 end else begin D.Step(3743); goto B3743 end;
  B3743:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 3745;
    D.Enter(14,D.Frame^);
    Exit;
  B3745:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3749;
    D.Invoke(D.Target(3),12);
    Exit;
  B3749:
    D.ReturnFrame();
    Exit;
  B3750:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(3763); goto B3763 end else begin D.Step(3755); goto B3755 end;
  B3755:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(257);
    D.ResultWord(1);
    PC := 3762;
    D.Enter(26,D.Frame^);
    Exit;
  B3762:
    D.ReturnFrame();
    Exit;
  B3763:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (16);
    if v2=0 then begin D.Step(3782); goto B3782 end else begin D.Step(3769); goto B3769 end;
  B3769:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3774;
    D.Enter(29,D.Frame^);
    Exit;
  B3774:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(257);
    D.ResultWord(1);
    PC := 3781;
    D.Enter(26,D.Frame^);
    Exit;
  B3781:
    D.ReturnFrame();
    Exit;
  B3782:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (2);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3793); goto B3793 end else begin D.Step(3788); goto B3788 end;
  B3788:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3792;
    D.Invoke(D.Target(3),12);
    Exit;
  B3792:
    D.ReturnFrame();
    Exit;
  B3793:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(3807); goto B3807 end else begin D.Step(3800); goto B3800 end;
  B3800:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 3802;
    D.Enter(14,D.Frame^);
    Exit;
  B3802:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3806;
    D.Invoke(D.Target(3),12);
    Exit;
  B3806:
    D.ReturnFrame();
    Exit;
  B3807:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(3846); goto B3846 end else begin D.Step(3813); goto B3813 end;
  B3813:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3832); goto B3832 end end else begin D.Step(3820); goto B3820 end;
  B3820:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3846); goto B3846 end else begin D.Step(3827); goto B3827 end;
  B3827:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <= v3);
    D.ResultWord(v4);
    begin D.Step(3832); goto B3832 end;
  B3832:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3846); goto B3846 end else begin D.Step(3834); goto B3834 end;
  B3834:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+21)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+23)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+24)] := v6;
    begin D.Step(3846); goto B3846 end;
  B3846:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(3866); goto B3866 end else begin D.Step(3852); goto B3852 end;
  B3852:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+18)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3866;
    D.Enter(23,D.Frame^);
    Exit;
  B3866:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=6));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(4129); goto B4129 end else begin D.Step(3876); goto B3876 end;
  B3876:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3880:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+31)];
    D.Words[D.Check(D.Frame^+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := v6 and (4);
    v8 := Ord(v7 <> 0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 3895;
    D.Enter(22,D.Frame^);
    Exit;
  B3895:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+31)];
    v5 := Ord(v2 <> v4);
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3904;
    D.Enter(21,D.Frame^);
    Exit;
  B3904:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(3918); goto B3918 end else begin D.Step(3910); goto B3910 end;
  B3910:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+45)] := 6;
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    PC := 3917;
    D.Enter(27,D.Frame^);
    Exit;
  B3917:
    D.ReturnFrame();
    Exit;
  B3918:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3922;
    D.Invoke(D.Target(3),12);
    Exit;
  B3922:
    D.ReturnFrame();
    Exit;
  B3923:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(3939); goto B3939 end else begin D.Step(3931); goto B3931 end;
  B3931:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Check(Int64(v1)+25);
    D.ResultWord(v2);
    PC := 3935;
    D.Enter(4,D.Frame^);
    Exit;
  B3935:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+45)] := 5;
    begin D.Step(3939); goto B3939 end;
  B3939:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+31)];
    D.Words[D.Check(D.Frame^+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := v6 and (4);
    v8 := Ord(v7 <> 0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 3954;
    D.Enter(22,D.Frame^);
    Exit;
  B3954:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(3995); goto B3995 end else begin D.Step(3960); goto B3960 end;
  B3960:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(3975); goto B3975 end else begin D.Step(3967); goto B3967 end;
  B3967:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+45)] := 7;
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    PC := 3974;
    D.Enter(27,D.Frame^);
    Exit;
  B3974:
    D.ReturnFrame();
    Exit;
  B3975:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+45)] := 9;
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Check(Int64(v2)+25);
    D.ResultWord(v3);
    PC := 3983;
    D.Enter(4,D.Frame^);
    Exit;
  B3983:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Check(Int64(v1)+25);
    D.ResultWord(v2);
    D.ResultWord(100);
    PC := 3991;
    D.Invoke(D.Target(1),7);
    Exit;
  B3991:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 3994;
    D.Enter(27,D.Frame^);
    Exit;
  B3994:
    D.ReturnFrame();
    Exit;
  B3995:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+31)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(4133); goto B4133 end else begin D.Step(4003); goto B4003 end;
  B4003:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 4005;
    D.Enter(14,D.Frame^);
    Exit;
  B4005:
    begin D.Step(4133); goto B4133 end;
  B4007:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+31)];
    D.Words[D.Check(D.Frame^+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := v6 and (4);
    v8 := Ord(v7 <> 0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 4022;
    D.Enter(22,D.Frame^);
    Exit;
  B4022:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(4048); goto B4048 end else begin D.Step(4028); goto B4028 end;
  B4028:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+45)] := 9;
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Check(Int64(v2)+25);
    D.ResultWord(v3);
    PC := 4036;
    D.Enter(4,D.Frame^);
    Exit;
  B4036:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Check(Int64(v1)+25);
    D.ResultWord(v2);
    D.ResultWord(100);
    PC := 4044;
    D.Invoke(D.Target(1),7);
    Exit;
  B4044:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 4047;
    D.Enter(27,D.Frame^);
    Exit;
  B4047:
    D.ReturnFrame();
    Exit;
  B4048:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+31)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(4133); goto B4133 end else begin D.Step(4056); goto B4056 end;
  B4056:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 4058;
    D.Enter(14,D.Frame^);
    Exit;
  B4058:
    begin D.Step(4133); goto B4133 end;
  B4060:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(4133); goto B4133 end else begin D.Step(4068); goto B4068 end;
  B4068:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Check(Int64(v1)+25);
    D.ResultWord(v2);
    PC := 4072;
    D.Enter(4,D.Frame^);
    Exit;
  B4072:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+45)] := 9;
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Check(Int64(v2)+25);
    D.ResultWord(v3);
    D.ResultWord(100);
    PC := 4084;
    D.Invoke(D.Target(1),7);
    Exit;
  B4084:
    begin D.Step(4133); goto B4133 end;
  B4086:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(4105); goto B4105 end else begin D.Step(4094); goto B4094 end;
  B4094:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Check(Int64(v1)+25);
    D.ResultWord(v2);
    PC := 4098;
    D.Enter(4,D.Frame^);
    Exit;
  B4098:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(257);
    D.ResultWord(2);
    PC := 4105;
    D.Enter(26,D.Frame^);
    Exit;
  B4105:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4109;
    D.Invoke(D.Target(3),12);
    Exit;
  B4109:
    D.ReturnFrame();
    Exit;
  B4110:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 4112;
    D.Enter(14,D.Frame^);
    Exit;
  B4112:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Check(Int64(v1)+25);
    D.ResultWord(v2);
    PC := 4116;
    D.Enter(4,D.Frame^);
    Exit;
  B4116:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Check(Int64(v1)+25);
    D.ResultWord(v2);
    D.ResultWord(100);
    PC := 4124;
    D.Invoke(D.Target(1),7);
    Exit;
  B4124:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4128;
    D.Invoke(D.Target(3),12);
    Exit;
  B4128:
    D.ReturnFrame();
    Exit;
  B4129:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B4133:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4137;
    D.Invoke(D.Target(3),12);
    Exit;
  B4137:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B4138, B4144, B4150, B4155, B4159, B4161, B4165, B4171, B4175, B4177, B4186, B4202, B4205, B4207, B4215, B4217, B4220, B4228, B4230, B4237, B4241, B4243, B4250, B4254, B4256, B4257, B4260, B4264;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4138: goto B4138;
      4144: goto B4144;
      4150: goto B4150;
      4155: goto B4155;
      4159: goto B4159;
      4161: goto B4161;
      4165: goto B4165;
      4171: goto B4171;
      4175: goto B4175;
      4177: goto B4177;
      4186: goto B4186;
      4202: goto B4202;
      4205: goto B4205;
      4207: goto B4207;
      4215: goto B4215;
      4217: goto B4217;
      4220: goto B4220;
      4228: goto B4228;
      4230: goto B4230;
      4237: goto B4237;
      4241: goto B4241;
      4243: goto B4243;
      4250: goto B4250;
      4254: goto B4254;
      4256: goto B4256;
      4257: goto B4257;
      4260: goto B4260;
      4264: goto B4264;
    else D.Trap('invalid continuation') end;
  B4138:
    D.Reserve(4);
    v1 := D.Pool()+20;
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(4144); goto B4144 end;
  B4144:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(4150); goto B4150 end;
  B4150:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4161); goto B4161 end else begin D.Step(4155); goto B4155 end;
  B4155:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 4159;
    D.Invoke(D.Target(3),15);
    Exit;
  B4159:
    begin D.Step(4150); goto B4150 end;
  B4161:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4165;
    D.Invoke(D.Target(3),15);
    Exit;
  B4165:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 <> 2147483520);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4177); goto B4177 end else begin D.Step(4171); goto B4171 end;
  B4171:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4175;
    D.Invoke(D.Target(3),12);
    Exit;
  B4175:
    begin D.Step(4150); goto B4150 end;
  B4177:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Global(11);
    D.ResultWord(v3);
    PC := 4186;
    D.Invoke(D.Target(1),19);
    Exit;
  B4186:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+45)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=9));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(4256); goto B4256 end else begin D.Step(4202); goto B4202 end;
  B4202:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4205:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4207;
    D.Enter(12,D.Frame^);
    Exit;
  B4207:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+25);
    D.ResultWord(v2);
    D.ResultWord(50);
    PC := 4215;
    D.Invoke(D.Target(1),7);
    Exit;
  B4215:
    begin D.Step(4260); goto B4260 end;
  B4217:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4220;
    D.Enter(20,D.Frame^);
    Exit;
  B4220:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+25);
    D.ResultWord(v2);
    D.ResultWord(100);
    PC := 4228;
    D.Invoke(D.Target(1),7);
    Exit;
  B4228:
    begin D.Step(4260); goto B4260 end;
  B4230:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(257);
    D.ResultWord(2);
    PC := 4237;
    D.Enter(26,D.Frame^);
    Exit;
  B4237:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4241;
    D.Invoke(D.Target(3),15);
    Exit;
  B4241:
    begin D.Step(4260); goto B4260 end;
  B4243:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4250;
    D.Enter(26,D.Frame^);
    Exit;
  B4250:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4254;
    D.Invoke(D.Target(3),15);
    Exit;
  B4254:
    begin D.Step(4260); goto B4260 end;
  B4256:
    v1 := D.Argument();
    begin D.Step(4257); goto B4257 end;
  B4257:
    D.Trap('TRAP 72');
    Exit;
  B4260:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4264;
    D.Invoke(D.Target(3),12);
    Exit;
  B4264:
    begin D.Step(4144); goto B4144 end;
  end;
  procedure Routine32;
  label B4266, B4273, B4279, B4283;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4266: goto B4266;
      4273: goto B4273;
      4279: goto B4279;
      4283: goto B4283;
    else D.Trap('invalid continuation') end;
  B4266:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Global(11);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4273;
    D.Invoke(D.Target(1),18);
    Exit;
  B4273:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(4283); goto B4283 end else begin D.Step(4279); goto B4279 end;
  B4279:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 4283;
    D.Invoke(D.Target(3),12);
    Exit;
  B4283:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B4284, B4286, B4292, B4297, B4301, B4303, B4307, B4313, B4317, B4319, B4328, B4344, B4347, B4356;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4284: goto B4284;
      4286: goto B4286;
      4292: goto B4292;
      4297: goto B4297;
      4301: goto B4301;
      4303: goto B4303;
      4307: goto B4307;
      4313: goto B4313;
      4317: goto B4317;
      4319: goto B4319;
      4328: goto B4328;
      4344: goto B4344;
      4347: goto B4347;
      4356: goto B4356;
    else D.Trap('invalid continuation') end;
  B4284:
    D.Reserve(3);
    begin D.Step(4286); goto B4286 end;
  B4286:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(4292); goto B4292 end;
  B4292:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4303); goto B4303 end else begin D.Step(4297); goto B4297 end;
  B4297:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 4301;
    D.Invoke(D.Target(3),15);
    Exit;
  B4301:
    begin D.Step(4292); goto B4292 end;
  B4303:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4307;
    D.Invoke(D.Target(3),15);
    Exit;
  B4307:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 2147483520);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4319); goto B4319 end else begin D.Step(4313); goto B4313 end;
  B4313:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4317;
    D.Invoke(D.Target(3),12);
    Exit;
  B4317:
    begin D.Step(4292); goto B4292 end;
  B4319:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Global(12);
    D.ResultWord(v3);
    PC := 4328;
    D.Invoke(D.Target(1),19);
    Exit;
  B4328:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+45)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(1025) shr (v4 and 31)));
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(4347); goto B4347 end else begin D.Step(4344); goto B4344 end;
  B4344:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4347;
    D.Enter(17,D.Frame^);
    Exit;
  B4347:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(-2147483135);
    D.ResultWord(3);
    PC := 4356;
    D.Enter(26,D.Frame^);
    Exit;
  B4356:
    begin D.Step(4286); goto B4286 end;
  end;
  procedure Routine34;
  label B4358, B4372, B4379, B4381, B4386, B4393, B4400, B4402, B4407, B4417, B4420, B4425, B4431, B4437, B4442, B4456, B4464, B4470, B4475, B4487, B4495, B4501, B4515, B4520;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70: LongInt;
  begin
    case PC of
      4358: goto B4358;
      4372: goto B4372;
      4379: goto B4379;
      4381: goto B4381;
      4386: goto B4386;
      4393: goto B4393;
      4400: goto B4400;
      4402: goto B4402;
      4407: goto B4407;
      4417: goto B4417;
      4420: goto B4420;
      4425: goto B4425;
      4431: goto B4431;
      4437: goto B4437;
      4442: goto B4442;
      4456: goto B4456;
      4464: goto B4464;
      4470: goto B4470;
      4475: goto B4475;
      4487: goto B4487;
      4495: goto B4495;
      4501: goto B4501;
      4515: goto B4515;
      4520: goto B4520;
    else D.Trap('invalid continuation') end;
  B4358:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    v6 := Ord(v5 <= 0);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(4379); goto B4379 end end else begin D.Step(4372); goto B4372 end;
  B4372:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 > 65535);
    D.ResultWord(v3);
    begin D.Step(4379); goto B4379 end;
  B4379:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4386); goto B4386 end else begin D.Step(4381); goto B4381 end;
  B4381:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B4386:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord(v2 <= 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4400); goto B4400 end end else begin D.Step(4393); goto B4393 end;
  B4393:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord(v2 > 65535);
    D.ResultWord(v3);
    begin D.Step(4400); goto B4400 end;
  B4400:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4407); goto B4407 end else begin D.Step(4402); goto B4402 end;
  B4402:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B4407:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4417;
    D.Invoke(D.Target(5),1);
    Exit;
  B4417:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4425); goto B4425 end else begin D.Step(4420); goto B4420 end;
  B4420:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B4425:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(50);
    PC := 4431;
    D.Invoke(D.Target(1),4);
    Exit;
  B4431:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(4442); goto B4442 end else begin D.Step(4437); goto B4437 end;
  B4437:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 128;
    D.ReturnFrame();
    Exit;
  B4442:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(Int64(v2)+35);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := SarLongInt(v6,2 and 31);
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 4456;
    D.Invoke(D.Target(1),4);
    Exit;
  B4456:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(4475); goto B4475 end else begin D.Step(4464); goto B4464 end;
  B4464:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(50);
    PC := 4470;
    D.Invoke(D.Target(1),5);
    Exit;
  B4470:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 128;
    D.ReturnFrame();
    Exit;
  B4475:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(Int64(v2)+39);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+21)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 4487;
    D.Invoke(D.Target(1),4);
    Exit;
  B4487:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(4520); goto B4520 end else begin D.Step(4495); goto B4495 end;
  B4495:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(50);
    PC := 4501;
    D.Invoke(D.Target(1),5);
    Exit;
  B4501:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(Int64(v2)+35);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := SarLongInt(v6,2 and 31);
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 4515;
    D.Invoke(D.Target(1),5);
    Exit;
  B4515:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 128;
    D.ReturnFrame();
    Exit;
  B4520:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+22)];
    D.Words[D.Check(Int64(v2)+46)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+23)];
    D.Words[D.Check(Int64(v5)+47)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+20)];
    D.Words[D.Check(Int64(v8)+36)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+21)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(Int64(v11)+40)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v15)+37)] := 0;
    v16 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v16)+41)] := 0;
    v17 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v17)+38)] := 0;
    v18 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v18)+42)] := 0;
    v19 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v19)+13)] := 2147483520;
    v20 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v20)+33)] := 2147483520;
    v21 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v21)+22)] := 16384;
    v22 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v22)+30)] := 0;
    v23 := D.Words[D.Check(D.Frame^+8)];
    v24 := D.ExternalWord(D.Target(3),4);
    v25 := D.ExternalWord(D.Target(3),5);
    v26 := LongInt(Int64(v24) * (v25));
    v27 := LongInt(Int64(v26) + (v26));
    D.Words[D.Check(Int64(v23)+11)] := v27;
    v28 := D.Words[D.Check(D.Frame^+8)];
    v29 := D.Words[D.Check(Int64(v28)+11)];
    D.Words[D.Check(Int64(v28)+18)] := v29;
    v30 := D.Words[D.Check(D.Frame^+8)];
    v31 := D.Words[D.Check(Int64(v30)+11)];
    D.Words[D.Check(Int64(v30)+43)] := v31;
    v32 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v32)+23)] := 0;
    v33 := D.Words[D.Check(D.Frame^+8)];
    v34 := D.Words[D.Check(Int64(v33)+11)];
    D.Words[D.Check(Int64(v33)+24)] := v34;
    v35 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v35)+44)] := 0;
    v36 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v36)+12)] := 0;
    v37 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v37)+19)] := 0;
    v38 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v38)+34)] := 0;
    v39 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v39)+32)] := 0;
    v40 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v40)+21)] := 0;
    v41 := D.Words[D.Check(D.Frame^+8)];
    v42 := D.Words[D.Check(D.Frame^+5)];
    v43 := D.Words[D.Check(Int64(v42)+17)];
    D.Words[D.Check(Int64(v41)+3)] := v43;
    v44 := D.Words[D.Check(D.Frame^+8)];
    v45 := D.Words[D.Check(D.Frame^+5)];
    v46 := D.Words[D.Check(Int64(v45)+18)];
    D.Words[D.Check(Int64(v44)+4)] := v46;
    v47 := D.Words[D.Check(D.Frame^+8)];
    v48 := D.Words[D.Check(D.Frame^+5)];
    v49 := D.Words[D.Check(Int64(v48)+19)];
    D.Words[D.Check(Int64(v47)+5)] := v49;
    v50 := D.Words[D.Check(D.Frame^+8)];
    v51 := -(1);
    D.Words[D.Check(Int64(v50)+27)] := v51;
    v52 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v52)+25)] := 2147483520;
    v53 := D.Words[D.Check(D.Frame^+8)];
    v54 := D.Token(0,32);
    D.Words[D.Check(Int64(v53)+28)] := v54;
    v55 := D.Words[D.Check(D.Frame^+8)];
    v56 := D.Words[D.Check(D.Frame^+4)];
    v57 := D.Words[D.Check(Int64(v56)+0)];
    D.Words[D.Check(Int64(v55)+29)] := v57;
    v58 := D.Words[D.Check(D.Frame^+8)];
    v59 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v58)+6)] := v59;
    v60 := D.Words[D.Check(D.Frame^+8)];
    v61 := D.Words[D.Check(Int64(v60)+6)];
    D.Words[D.Check(Int64(v61)+0)] := 2147483520;
    v62 := D.Words[D.Check(D.Frame^+8)];
    v63 := D.Words[D.Check(Int64(v62)+6)];
    v64 := D.Words[D.Check(D.Frame^+4)];
    v65 := D.Words[D.Check(Int64(v64)+0)];
    v66 := D.Words[D.Check(Int64(v65)+6)];
    D.Words[D.Check(Int64(v63)+1)] := v66;
    v67 := D.Words[D.Check(D.Frame^+8)];
    v68 := D.Words[D.Check(D.Frame^+4)];
    v69 := D.Words[D.Check(Int64(v68)+0)];
    v70 := D.Words[D.Check(Int64(v69)+6)];
    D.Words[D.Check(Int64(v67)+20)] := v70;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B4690, B4699, B4704, B4709, B4714, B4715, B4726, B4729, B4735, B4739;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4690: goto B4690;
      4699: goto B4699;
      4704: goto B4704;
      4709: goto B4709;
      4714: goto B4714;
      4715: goto B4715;
      4726: goto B4726;
      4729: goto B4729;
      4735: goto B4735;
      4739: goto B4739;
    else D.Trap('invalid continuation') end;
  B4690:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+17)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4704); goto B4704 end else begin D.Step(4699); goto B4699 end;
  B4699:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B4704:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4709;
    D.Enter(34,D.Frame^);
    Exit;
  B4709:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4715); goto B4715 end else begin D.Step(4714); goto B4714 end;
  B4714:
    D.ReturnFrame();
    Exit;
  B4715:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+45)] := 0;
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v4);
    PC := 4726;
    D.Invoke(D.Target(3),15);
    Exit;
  B4726:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4729;
    D.Enter(6,D.Frame^);
    Exit;
  B4729:
    v1 := D.Global(4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4735;
    D.Invoke(D.Target(1),18);
    Exit;
  B4735:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4739;
    D.Invoke(D.Target(3),12);
    Exit;
  B4739:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B4740, B4749, B4755, B4759, B4761, B4766, B4779, B4784, B4789, B4794, B4799, B4800, B4817, B4823, B4825, B4833, B4836, B4840;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4740: goto B4740;
      4749: goto B4749;
      4755: goto B4755;
      4759: goto B4759;
      4761: goto B4761;
      4766: goto B4766;
      4779: goto B4779;
      4784: goto B4784;
      4789: goto B4789;
      4794: goto B4794;
      4799: goto B4799;
      4800: goto B4800;
      4817: goto B4817;
      4823: goto B4823;
      4825: goto B4825;
      4833: goto B4833;
      4836: goto B4836;
      4840: goto B4840;
    else D.Trap('invalid continuation') end;
  B4740:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+19)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4759); goto B4759 end end else begin D.Step(4749); goto B4749 end;
  B4749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4759); goto B4759 end end else begin D.Step(4755); goto B4755 end;
  B4755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(4759); goto B4759 end;
  B4759:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4766); goto B4766 end else begin D.Step(4761); goto B4761 end;
  B4761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B4766:
    v1 := D.Words[D.Global(3)];
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 4779;
    D.Enter(2,D.Frame^);
    Exit;
  B4779:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4789); goto B4789 end else begin D.Step(4784); goto B4784 end;
  B4784:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 141;
    D.ReturnFrame();
    Exit;
  B4789:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4794;
    D.Enter(34,D.Frame^);
    Exit;
  B4794:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4800); goto B4800 end else begin D.Step(4799); goto B4799 end;
  B4799:
    D.ReturnFrame();
    Exit;
  B4800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+14)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+15)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+45)] := 1;
    v6 := D.Words[D.Global(6)];
    D.ResultWord(v6);
    PC := 4817;
    D.Invoke(D.Target(3),15);
    Exit;
  B4817:
    v1 := D.Global(4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4823;
    D.Invoke(D.Target(1),18);
    Exit;
  B4823:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4825;
    D.Enter(12,D.Frame^);
    Exit;
  B4825:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+25);
    D.ResultWord(v2);
    D.ResultWord(50);
    PC := 4833;
    D.Invoke(D.Target(1),7);
    Exit;
  B4833:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4836;
    D.Enter(6,D.Frame^);
    Exit;
  B4836:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4840;
    D.Invoke(D.Target(3),12);
    Exit;
  B4840:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B4841, B4856, B4861, B4865, B4879, B4882, B4889, B4890, B4899, B4900, B4901, B4908, B4918, B4927, B4928, B4934, B4941, B4947, B4953, B4960, B4973, B4990, B4994, B4997, B5001;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4841: goto B4841;
      4856: goto B4856;
      4861: goto B4861;
      4865: goto B4865;
      4879: goto B4879;
      4882: goto B4882;
      4889: goto B4889;
      4890: goto B4890;
      4899: goto B4899;
      4900: goto B4900;
      4901: goto B4901;
      4908: goto B4908;
      4918: goto B4918;
      4927: goto B4927;
      4928: goto B4928;
      4934: goto B4934;
      4941: goto B4941;
      4947: goto B4947;
      4953: goto B4953;
      4960: goto B4960;
      4973: goto B4973;
      4990: goto B4990;
      4994: goto B4994;
      4997: goto B4997;
      5001: goto B5001;
    else D.Trap('invalid continuation') end;
  B4841:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+30;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(4861); goto B4861 end else begin D.Step(4856); goto B4856 end;
  B4856:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B4861:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4865;
    D.Invoke(D.Target(3),15);
    Exit;
  B4865:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+4)] := 1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+45)];
    v5 := Ord((v4>=0) and (v4<=9));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(4900); goto B4900 end else begin D.Step(4879); goto B4879 end;
  B4879:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4882:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(1);
    PC := 4889;
    D.Enter(26,D.Frame^);
    Exit;
  B4889:
    D.ReturnFrame();
    Exit;
  B4890:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 256;
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    PC := 4899;
    D.Invoke(D.Target(3),12);
    Exit;
  B4899:
    D.ReturnFrame();
    Exit;
  B4900:
    v1 := D.Argument();
    begin D.Step(4901); goto B4901 end;
  B4901:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(4928); goto B4928 end else begin D.Step(4908); goto B4908 end;
  B4908:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(4928); goto B4928 end else begin D.Step(4918); goto B4918 end;
  B4918:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 256;
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    PC := 4927;
    D.Invoke(D.Target(3),12);
    Exit;
  B4927:
    D.ReturnFrame();
    Exit;
  B4928:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(4941); goto B4941 end else begin D.Step(4934); goto B4934 end;
  B4934:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+19)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+13)] := v3;
    begin D.Step(4941); goto B4941 end;
  B4941:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(4953); goto B4953 end else begin D.Step(4947); goto B4947 end;
  B4947:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+12)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+6)] := v3;
    begin D.Step(4953); goto B4953 end;
  B4953:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(4973); goto B4973 end else begin D.Step(4960); goto B4960 end;
  B4960:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+20)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+20)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    begin D.Step(4990); goto B4990 end;
  B4973:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+20)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+20)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+20)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+1)] := v11;
    begin D.Step(4990); goto B4990 end;
  B4990:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 4994;
    D.Enter(21,D.Frame^);
    Exit;
  B4994:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4997;
    D.Enter(6,D.Frame^);
    Exit;
  B4997:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 5001;
    D.Invoke(D.Target(3),12);
    Exit;
  B5001:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B5002, B5013, B5018, B5024, B5029, B5039, B5047, B5051, B5056, B5065, B5080, B5086, B5100, B5107, B5120, B5137, B5140, B5144, B5148;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      5002: goto B5002;
      5013: goto B5013;
      5018: goto B5018;
      5024: goto B5024;
      5029: goto B5029;
      5039: goto B5039;
      5047: goto B5047;
      5051: goto B5051;
      5056: goto B5056;
      5065: goto B5065;
      5080: goto B5080;
      5086: goto B5086;
      5100: goto B5100;
      5107: goto B5107;
      5120: goto B5120;
      5137: goto B5137;
      5140: goto B5140;
      5144: goto B5144;
      5148: goto B5148;
    else D.Trap('invalid continuation') end;
  B5002:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(5018); goto B5018 end else begin D.Step(5013); goto B5013 end;
  B5013:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B5018:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(5029); goto B5029 end else begin D.Step(5024); goto B5024 end;
  B5024:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B5029:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+15)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+14)] := 0;
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v3);
    PC := 5039;
    D.Invoke(D.Target(3),15);
    Exit;
  B5039:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(8) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5056); goto B5056 end else begin D.Step(5047); goto B5047 end;
  B5047:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 5051;
    D.Invoke(D.Target(3),12);
    Exit;
  B5051:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B5056:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(5080); goto B5080 end else begin D.Step(5065); goto B5065 end;
  B5065:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+19)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (14));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Check(Int64(v6)+17);
    D.ForwardWords(v5,v7,4);
    begin D.Step(5080); goto B5080 end;
  B5080:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(5100); goto B5100 end else begin D.Step(5086); goto B5086 end;
  B5086:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+12)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (7));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Check(Int64(v6)+17);
    D.ForwardWords(v5,v7,4);
    begin D.Step(5100); goto B5100 end;
  B5100:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(5120); goto B5120 end else begin D.Step(5107); goto B5107 end;
  B5107:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+20)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+20)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    begin D.Step(5137); goto B5137 end;
  B5120:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+20)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+20)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+20)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+1)] := v11;
    begin D.Step(5137); goto B5137 end;
  B5137:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5140;
    D.Enter(6,D.Frame^);
    Exit;
  B5140:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 5144;
    D.Enter(21,D.Frame^);
    Exit;
  B5144:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 5148;
    D.Invoke(D.Target(3),12);
    Exit;
  B5148:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B5149, B5160, B5165, B5171, B5176, B5180, B5190, B5197, B5200, B5202, B5224, B5239, B5249, B5261, B5266, B5283, B5289, B5296, B5298, B5303, B5312, B5322, B5330, B5335, B5337, B5351, B5378, B5382, B5392, B5394, B5401, B5412, B5416, B5421, B5425, B5429;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      5149: goto B5149;
      5160: goto B5160;
      5165: goto B5165;
      5171: goto B5171;
      5176: goto B5176;
      5180: goto B5180;
      5190: goto B5190;
      5197: goto B5197;
      5200: goto B5200;
      5202: goto B5202;
      5224: goto B5224;
      5239: goto B5239;
      5249: goto B5249;
      5261: goto B5261;
      5266: goto B5266;
      5283: goto B5283;
      5289: goto B5289;
      5296: goto B5296;
      5298: goto B5298;
      5303: goto B5303;
      5312: goto B5312;
      5322: goto B5322;
      5330: goto B5330;
      5335: goto B5335;
      5337: goto B5337;
      5351: goto B5351;
      5378: goto B5378;
      5382: goto B5382;
      5392: goto B5392;
      5394: goto B5394;
      5401: goto B5401;
      5412: goto B5412;
      5416: goto B5416;
      5421: goto B5421;
      5425: goto B5425;
      5429: goto B5429;
    else D.Trap('invalid continuation') end;
  B5149:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(5165); goto B5165 end else begin D.Step(5160); goto B5160 end;
  B5160:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B5165:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(5176); goto B5176 end else begin D.Step(5171); goto B5171 end;
  B5171:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B5176:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 5180;
    D.Invoke(D.Target(3),15);
    Exit;
  B5180:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+33)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(5202); goto B5202 end else begin D.Step(5190); goto B5190 end;
  B5190:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+33);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5197;
    D.Invoke(D.Target(1),18);
    Exit;
  B5197:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5200;
    D.Enter(6,D.Frame^);
    Exit;
  B5200:
    begin D.Step(5425); goto B5425 end;
  B5202:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+32)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+19)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+41)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+42)];
    v11 := Ord(v8 <> v10);
    if v11=0 then begin D.Step(5283); goto B5283 end else begin D.Step(5224); goto B5224 end;
  B5224:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+41)];
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+37)];
    v8 := Ord(v5 >= v7);
    if v8=0 then begin D.Step(5249); goto B5249 end else begin D.Step(5239); goto B5239 end;
  B5239:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+37)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(5261); goto B5261 end;
  B5249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+36)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+37)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    begin D.Step(5261); goto B5261 end;
  B5261:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5283); goto B5283 end else begin D.Step(5266); goto B5266 end;
  B5266:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+41)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+40)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v3,v5,kdMod);
    D.Words[D.Check(Int64(v1)+41)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+5)] := 1;
    begin D.Step(5283); goto B5283 end;
  B5283:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+32)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5296); goto B5296 end end else begin D.Step(5289); goto B5289 end;
  B5289:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+37)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+38)];
    v5 := Ord(v2 <> v4);
    D.ResultWord(v5);
    begin D.Step(5296); goto B5296 end;
  B5296:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5378); goto B5378 end else begin D.Step(5298); goto B5298 end;
  B5298:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5378); goto B5378 end else begin D.Step(5303); goto B5303 end;
  B5303:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+37)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+38)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(5322); goto B5322 end else begin D.Step(5312); goto B5312 end;
  B5312:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+36)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+37)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(5330); goto B5330 end;
  B5322:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+38)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+37)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(5330); goto B5330 end;
  B5330:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(5337); goto B5337 end else begin D.Step(5335); goto B5335 end;
  B5335:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(5337); goto B5337 end;
  B5337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+35)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+37)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 5351;
    D.Invoke(D.Target(1),1);
    Exit;
  B5351:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+32);
    v3 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+36)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v7,v9,kdMod);
    D.Words[D.Check(Int64(v4)+37)] := v10;
    v11 := D.Check(D.Frame^+8);
    v12 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v11)],v12);
    v13 := D.Check(D.Frame^+7);
    v14 := D.Words[D.Check(D.Frame^+6)];
    Dec(D.Words[D.Check(v13)],v14);
    begin D.Step(5283); goto B5283 end;
  B5378:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5394); goto B5394 end else begin D.Step(5382); goto B5382 end;
  B5382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    D.ResultWord(v6);
    PC := 5392;
    D.IndirectCall();
    Exit;
  B5392:
    begin D.Step(5412); goto B5412 end;
  B5394:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+33);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5401;
    D.Invoke(D.Target(1),18);
    Exit;
  B5401:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+19)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+34)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5412;
    D.Enter(6,D.Frame^);
    Exit;
  B5412:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5425); goto B5425 end else begin D.Step(5416); goto B5416 end;
  B5416:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+32)];
    if v2=0 then begin D.Step(5425); goto B5425 end else begin D.Step(5421); goto B5421 end;
  B5421:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5425;
    D.Enter(21,D.Frame^);
    Exit;
  B5425:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 5429;
    D.Invoke(D.Target(3),12);
    Exit;
  B5429:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B5430, B5450, B5453, B5456, B5457, B5460, B5461, B5464, B5465, B5468, B5469, B5472, B5473;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5430: goto B5430;
      5450: goto B5450;
      5453: goto B5453;
      5456: goto B5456;
      5457: goto B5457;
      5460: goto B5460;
      5461: goto B5461;
      5464: goto B5464;
      5465: goto B5465;
      5468: goto B5468;
      5469: goto B5469;
      5472: goto B5472;
      5473: goto B5473;
    else D.Trap('invalid continuation') end;
  B5430:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+40;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+16)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := Ord((v6>=0) and (v6<=4));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(5473); goto B5473 end else begin D.Step(5450); goto B5450 end;
  B5450:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5453:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5456;
    D.Enter(35,D.Frame^);
    Exit;
  B5456:
    D.ReturnFrame();
    Exit;
  B5457:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5460;
    D.Enter(36,D.Frame^);
    Exit;
  B5460:
    D.ReturnFrame();
    Exit;
  B5461:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5464;
    D.Enter(37,D.Frame^);
    Exit;
  B5464:
    D.ReturnFrame();
    Exit;
  B5465:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5468;
    D.Enter(38,D.Frame^);
    Exit;
  B5468:
    D.ReturnFrame();
    Exit;
  B5469:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5472;
    D.Enter(39,D.Frame^);
    Exit;
  B5472:
    D.ReturnFrame();
    Exit;
  B5473:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 133;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B5479, B5486, B5488, B5492;
  var v1: LongInt;
  begin
    case PC of
      5479: goto B5479;
      5486: goto B5486;
      5488: goto B5488;
      5492: goto B5492;
    else D.Trap('invalid continuation') end;
  B5479:
    v1 := D.Token(0,28);
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 5486;
    D.Invoke(D.Target(5),3);
    Exit;
  B5486:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5492); goto B5492 end else begin D.Step(5488); goto B5488 end;
  B5488:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B5492:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B5493, B5498, B5503;
  var v1: LongInt;
  begin
    case PC of
      5493: goto B5493;
      5498: goto B5498;
      5503: goto B5503;
    else D.Trap('invalid continuation') end;
  B5493:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5498;
    D.Invoke(D.Target(3),3);
    Exit;
  B5498:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5503;
    D.Invoke(D.Target(3),3);
    Exit;
  B5503:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B5504, B5524, B5530, B5536, B5542, B5546, B5609, B5620, B5622, B5626, B5637, B5639, B5643, B5646, B5652, B5654, B5658, B5662, B5666, B5668;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      5504: goto B5504;
      5524: goto B5524;
      5530: goto B5530;
      5536: goto B5536;
      5542: goto B5542;
      5546: goto B5546;
      5609: goto B5609;
      5620: goto B5620;
      5622: goto B5622;
      5626: goto B5626;
      5637: goto B5637;
      5639: goto B5639;
      5643: goto B5643;
      5646: goto B5646;
      5652: goto B5652;
      5654: goto B5654;
      5658: goto B5658;
      5662: goto B5662;
      5666: goto B5666;
      5668: goto B5668;
    else D.Trap('invalid continuation') end;
  B5504:
    D.Reserve(3);
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 5524;
    D.Invoke(D.Target(3),11);
    Exit;
  B5524:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 5530;
    D.Invoke(D.Target(3),11);
    Exit;
  B5530:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 5536;
    D.Invoke(D.Target(3),11);
    Exit;
  B5536:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 5542;
    D.Invoke(D.Target(3),11);
    Exit;
  B5542:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 15;
    begin D.Step(5546); goto B5546 end;
  B5546:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v1)+Int64(v2)*56);
    v4 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(15)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Check(Int64(v5)+Int64(v6)*56);
    D.Words[D.Global(10)] := v7;
    D.Words[D.Check(Int64(v7)+7)] := v7;
    v8 := D.Words[D.Global(10)];
    v9 := D.Token(0,9);
    D.Words[D.Check(Int64(v8)+31)] := v9;
    v10 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v10)+4)] := 6;
    v11 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v11)+28)] := 0;
    v12 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v12)+29)] := 4;
    v13 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v13)+30)] := 100;
    v14 := D.Words[D.Global(10)];
    v15 := D.Check(Int64(v14)+23);
    D.Words[D.Check(D.Frame^+6)] := v15;
    v16 := D.Words[D.Global(10)];
    v17 := D.Check(Int64(v16)+40);
    D.Words[D.Check(Int64(v15)+0)] := v17;
    v18 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v18)+1)] := 0;
    v19 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v19)+2)] := 20;
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := LongInt(Int64(v20) + (1));
    D.Words[D.Check(D.Frame^+4)] := v21;
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := Ord(v21 > v22);
    if v23=0 then begin D.Step(5546); goto B5546 end else begin D.Step(5609); goto B5609 end;
  B5609:
    v1 := D.Global(13);
    v2 := D.Token(0,31);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(512);
    PC := 5620;
    D.Invoke(D.Target(3),41);
    Exit;
  B5620:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5626); goto B5626 end else begin D.Step(5622); goto B5622 end;
  B5622:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B5626:
    v1 := D.Global(14);
    v2 := D.Token(0,33);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(512);
    PC := 5637;
    D.Invoke(D.Target(3),41);
    Exit;
  B5637:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5643); goto B5643 end else begin D.Step(5639); goto B5639 end;
  B5639:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B5643:
    PC := 5646;
    D.Invoke(D.Target(3),33);
    Exit;
  B5646:
    v1 := D.Token(0,41);
    D.ResultWord(v1);
    PC := 5652;
    D.Invoke(D.Target(3),40);
    Exit;
  B5652:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5658); goto B5658 end else begin D.Step(5654); goto B5654 end;
  B5654:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B5658:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 5662;
    D.Invoke(D.Target(3),2);
    Exit;
  B5662:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 5666;
    D.Invoke(D.Target(3),2);
    Exit;
  B5666:
    PC := 5668;
    D.Enter(40,D.Frame^);
    Exit;
  B5668:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B5669, B5691;
  begin
    case PC of
      5669: goto B5669;
      5691: goto B5691;
    else D.Trap('invalid continuation') end;
  B5669:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(2)] := 65535;
    PC := 5691;
    D.Enter(42,D.Frame^);
    Exit;
  B5691:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    172..220: Routine2;
    224..379: Routine3;
    383..416: Routine4;
    422..439: Routine5;
    440..473: Routine6;
    474..507: Routine7;
    513..594: Routine8;
    595..715: Routine9;
    716..850: Routine10;
    851..1035: Routine11;
    1036..1060: Routine12;
    1063..1090: Routine13;
    1093..1119: Routine14;
    1122..1149: Routine15;
    1152..1179: Routine16;
    1182..1208: Routine17;
    1211..1250: Routine18;
    1251..1334: Routine19;
    1356..1583: Routine20;
    1584..1944: Routine21;
    1945..2457: Routine22;
    2458..2551: Routine23;
    2552..2629: Routine24;
    2631..2755: Routine25;
    2757..2883: Routine26;
    2884..2987: Routine27;
    2988..3035: Routine29;
    3038..3113: Routine30;
    3115..3650: Routine28;
    3654..4137: Routine28_1;
    4138..4264: Routine31;
    4266..4283: Routine32;
    4284..4356: Routine33;
    4358..4520: Routine34;
    4690..4739: Routine35;
    4740..4840: Routine36;
    4841..5001: Routine37;
    5002..5148: Routine38;
    5149..5429: Routine39;
    5430..5473: Routine1;
    5479..5492: Routine40;
    5493..5503: Routine41;
    5504..5668: Routine42;
    5669..5691: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
