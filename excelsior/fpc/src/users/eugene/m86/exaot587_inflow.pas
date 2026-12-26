unit ExAot587_inFlow;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86/inFlow.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init587(var Image: TCodeModule);
procedure Run587(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init587(var Image: TCodeModule);
  const DataBytes: array[0..47] of Byte = (
    105,110,70,108,111,119,0,0,209,0,0,0,127,1,0,0,12,2,0,0,37,3,0,0,67,3,0,0,24,0,0,0,
    102,0,0,0,118,0,0,0,184,0,0,0,128,0,0,0);

  begin with Image do begin
    Name := 'inFlow'; Path := Name+'.pas';
    Pool := 6; Procs := 6; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 14; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 227;
    Imports[2].Target := 862;
    Imports[3].Target := 591;
    Imports[4].Target := 234;
    Imports[5].Target := 231;
    Imports[6].Target := 226;
    Imports[7].Target := 232;
  end end;

procedure Run587(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B24, B35;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      24: goto B24;
      35: goto B35;
    else D.Trap('invalid continuation') end;
  B24:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 35;
    D.Invoke(D.Target(2),8);
    Exit;
  B35:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := 3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (5));
    v7 := LongInt(Int64(v6) + (1));
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (7));
    v11 := LongInt(Int64(v10) + (1));
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.Words[D.Check(Int64(v10)+0)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v13)+9)] := 0;
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v14)+10)] := 0;
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v15)+11)] := 0;
    v16 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v16)+12)] := 0;
    v17 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v17)+13)] := 0;
    v18 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v18)+14)] := 0;
    v19 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v19)+15)] := 2147483520;
    v20 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v20)+16)] := 0;
    v21 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v21);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B102, B107, B117;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      102: goto B102;
      107: goto B107;
      117: goto B117;
    else D.Trap('invalid continuation') end;
  B102:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(117); goto B117 end else begin D.Step(107); goto B107 end;
  B107:
    v1 := D.Words[D.Global(2)];
    v2 := D.ExternalWord(D.Target(1),4);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+10)] := v5;
    D.Words[D.Global(2)] := 2147483520;
    begin D.Step(117); goto B117 end;
  B117:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B118, B120;
  var v1, v2: LongInt;
  begin
    case PC of
      118: goto B118;
      120: goto B120;
    else D.Trap('invalid continuation') end;
  B118:
    v1 := D.Argument();
    D.Store(v1);
    PC := 120;
    D.Enter(2,D.Frame^);
    Exit;
  B120:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(2)] := v1;
    v2 := D.ExternalWord(D.Target(1),4);
    D.Words[D.Check(Int64(v1)+9)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B128, B153, B160, B165, B171, B172, B177, B183;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      128: goto B128;
      153: goto B153;
      160: goto B160;
      165: goto B165;
      171: goto B171;
      172: goto B172;
      177: goto B177;
      183: goto B183;
    else D.Trap('invalid continuation') end;
  B128:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(Int64(v8)+10)];
    v10 := LongInt(Int64(v6) - (v9));
    v11 := D.ExternalWord(D.Target(1),4);
    v12 := LongInt(Int64(v10) - (v11));
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    v15 := D.Words[D.Check(Int64(v14)+11)];
    v16 := LongInt(Int64(v12) + (v15));
    D.Words[D.Check(D.Frame^+4)] := v16;
    v17 := Ord(v16 <= 129);
    if v17=0 then begin D.Step(172); goto B172 end else begin D.Step(153); goto B153 end;
  B153:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(126);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(172); goto B172 end else begin D.Step(160); goto B160 end;
  B160:
    D.ResultWord(235);
    PC := 165;
    D.Invoke(D.Target(1),1);
    Exit;
  B165:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (2));
    D.ResultWord(v2);
    PC := 171;
    D.Invoke(D.Target(1),1);
    Exit;
  B171:
    D.ReturnFrame();
    Exit;
  B172:
    D.ResultWord(233);
    PC := 177;
    D.Invoke(D.Target(1),1);
    Exit;
  B177:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (3));
    D.ResultWord(v2);
    PC := 183;
    D.Invoke(D.Target(1),2);
    Exit;
  B183:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B184, B206, B209, B224, B245, B248, B253, B258, B262, B264, B279, B310, B315, B321, B323, B355, B361, B368, B376, B380, B383, B390, B394, B395, B404, B416, B419, B424, B429, B434, B439, B443, B454, B466, B472, B480, B521, B524, B530, B533, B539, B542, B549, B565, B572, B580, B586, B588, B598, B602, B607, B613, B615, B622, B638, B645, B655, B661, B663, B671, B675, B680, B686, B688, B704, B711, B719, B725, B729, B731, B747, B754, B764, B770, B774, B776, B784, B788, B793, B799, B803, B805, B811, B818, B822, B824, B828;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      184: goto B184;
      206: goto B206;
      209: goto B209;
      224: goto B224;
      245: goto B245;
      248: goto B248;
      253: goto B253;
      258: goto B258;
      262: goto B262;
      264: goto B264;
      279: goto B279;
      310: goto B310;
      315: goto B315;
      321: goto B321;
      323: goto B323;
      355: goto B355;
      361: goto B361;
      368: goto B368;
      376: goto B376;
      380: goto B380;
      383: goto B383;
      390: goto B390;
      394: goto B394;
      395: goto B395;
      404: goto B404;
      416: goto B416;
      419: goto B419;
      424: goto B424;
      429: goto B429;
      434: goto B434;
      439: goto B439;
      443: goto B443;
      454: goto B454;
      466: goto B466;
      472: goto B472;
      480: goto B480;
      521: goto B521;
      524: goto B524;
      530: goto B530;
      533: goto B533;
      539: goto B539;
      542: goto B542;
      549: goto B549;
      565: goto B565;
      572: goto B572;
      580: goto B580;
      586: goto B586;
      588: goto B588;
      598: goto B598;
      602: goto B602;
      607: goto B607;
      613: goto B613;
      615: goto B615;
      622: goto B622;
      638: goto B638;
      645: goto B645;
      655: goto B655;
      661: goto B661;
      663: goto B663;
      671: goto B671;
      675: goto B675;
      680: goto B680;
      686: goto B686;
      688: goto B688;
      704: goto B704;
      711: goto B711;
      719: goto B719;
      725: goto B725;
      729: goto B729;
      731: goto B731;
      747: goto B747;
      754: goto B754;
      764: goto B764;
      770: goto B770;
      774: goto B774;
      776: goto B776;
      784: goto B784;
      788: goto B788;
      793: goto B793;
      799: goto B799;
      803: goto B803;
      805: goto B805;
      811: goto B811;
      818: goto B818;
      822: goto B822;
      824: goto B824;
      828: goto B828;
    else D.Trap('invalid continuation') end;
  B184:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(1),4);
    D.Words[D.Check(Int64(v3)+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord((v6>=0) and (v6<=3));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(824); goto B824 end else begin D.Step(206); goto B206 end;
  B206:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B209:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=0 then begin D.Step(264); goto B264 end else begin D.Step(224); goto B224 end;
  B224:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := Ord(v8 > 65532);
    if v9=0 then begin D.Step(248); goto B248 end else begin D.Step(245); goto B245 end;
  B245:
    D.Trap('TRAP 72');
    Exit;
  B248:
    D.ResultWord(255);
    PC := 253;
    D.Invoke(D.Target(1),1);
    Exit;
  B253:
    D.ResultWord(30);
    PC := 258;
    D.Invoke(D.Target(1),1);
    Exit;
  B258:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 262;
    D.Invoke(D.Target(1),2);
    Exit;
  B262:
    begin D.Step(361); goto B361 end;
  B264:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if v7=0 then begin D.Step(323); goto B323 end else begin D.Step(279); goto B279 end;
  B279:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Global(4)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v9))];
    v12 := D.Words[D.Check(Int64(v11)+13)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+13)];
    v15 := LongInt(Int64(v12) - (v14));
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+10)];
    v18 := LongInt(Int64(v15) - (v17));
    D.Words[D.Check(D.Frame^+7)] := v18;
    D.ResultWord(14);
    PC := 310;
    D.Invoke(D.Target(1),1);
    Exit;
  B310:
    D.ResultWord(232);
    PC := 315;
    D.Invoke(D.Target(1),1);
    Exit;
  B315:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (4));
    D.ResultWord(v2);
    PC := 321;
    D.Invoke(D.Target(1),2);
    Exit;
  B321:
    begin D.Step(361); goto B361 end;
  B323:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Global(4)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v9))];
    v12 := D.Words[D.Check(Int64(v11)+13)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+13)];
    v15 := LongInt(Int64(v12) - (v14));
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+10)];
    v18 := LongInt(Int64(v15) - (v17));
    D.Words[D.Check(D.Frame^+7)] := v18;
    D.ResultWord(232);
    PC := 355;
    D.Invoke(D.Target(1),1);
    Exit;
  B355:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (3));
    D.ResultWord(v2);
    PC := 361;
    D.Invoke(D.Target(1),2);
    Exit;
  B361:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(828); goto B828 end else begin D.Step(368); goto B368 end;
  B368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(828); goto B828 end else begin D.Step(376); goto B376 end;
  B376:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.ResultWord(v3);
    PC := 380;
    D.Enter(5,D.Frame^);
    Exit;
  B380:
    begin D.Step(828); goto B828 end;
  B383:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := v1 and (1);
    if v2=0 then begin D.Step(395); goto B395 end else begin D.Step(390); goto B390 end;
  B390:
    D.ResultWord(1);
    PC := 394;
    D.Invoke(D.Target(5),4);
    Exit;
  B394:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(395); goto B395 end;
  B395:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    PC := 404;
    D.Invoke(D.Target(5),4);
    Exit;
  B404:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(5),8);
    v3 := Ord(v2 > 65536);
    if v3=0 then begin D.Step(419); goto B419 end else begin D.Step(416); goto B416 end;
  B416:
    D.Trap('TRAP 72');
    Exit;
  B419:
    D.ResultWord(209);
    PC := 424;
    D.Invoke(D.Target(1),1);
    Exit;
  B424:
    D.ResultWord(230);
    PC := 429;
    D.Invoke(D.Target(1),1);
    Exit;
  B429:
    D.ResultWord(255);
    PC := 434;
    D.Invoke(D.Target(1),1);
    Exit;
  B434:
    D.ResultWord(164);
    PC := 439;
    D.Invoke(D.Target(1),1);
    Exit;
  B439:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 443;
    D.Invoke(D.Target(1),2);
    Exit;
  B443:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(828); goto B828 end else begin D.Step(454); goto B454 end;
  B454:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(472); goto B472 end else begin D.Step(466); goto B466 end;
  B466:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(480); goto B480 end;
  B472:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(Int64(v6)+13)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    begin D.Step(480); goto B480 end;
  B480:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.ExternalWord(D.Target(5),7);
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v1,v5)] := Byte(v7);
    v8 := D.ExternalWord(D.Target(5),6);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := LongInt(Int64(v12) + (1));
    v14 := D.ExternalWord(D.Target(5),7);
    if (v13<0) or (v13>v14) then D.Trap('range');
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := LongInt(RorDWord(Cardinal(v15),8 and 31));
    D.Bytes[D.ByteIndex(v8,v13)] := Byte(v16);
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(D.Frame^+7)] := v18;
    v19 := D.Words[D.Check(D.Frame^+11)];
    v20 := Ord(v18 > v19);
    if v20=0 then begin D.Step(454); goto B454 end else begin D.Step(521); goto B521 end;
  B521:
    begin D.Step(828); goto B828 end;
  B524:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(533); goto B533 end else begin D.Step(530); goto B530 end;
  B530:
    D.Trap('TRAP 72');
    Exit;
  B533:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(542); goto B542 end else begin D.Step(539); goto B539 end;
  B539:
    D.Trap('TRAP 72');
    Exit;
  B542:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(615); goto B615 end else begin D.Step(549); goto B549 end;
  B549:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := Ord(v9 <= 129);
    if v10=0 then begin D.Step(588); goto B588 end else begin D.Step(565); goto B565 end;
  B565:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(126);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(588); goto B588 end else begin D.Step(572); goto B572 end;
  B572:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(112) + (v2));
    D.ResultWord(v3);
    PC := 580;
    D.Invoke(D.Target(1),1);
    Exit;
  B580:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (2));
    D.ResultWord(v2);
    PC := 586;
    D.Invoke(D.Target(1),1);
    Exit;
  B586:
    begin D.Step(828); goto B828 end;
  B588:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 xor (1);
    v4 := LongInt(Int64(112) + (v3));
    D.ResultWord(v4);
    PC := 598;
    D.Invoke(D.Target(1),1);
    Exit;
  B598:
    D.ResultWord(3);
    PC := 602;
    D.Invoke(D.Target(1),1);
    Exit;
  B602:
    D.ResultWord(233);
    PC := 607;
    D.Invoke(D.Target(1),1);
    Exit;
  B607:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (5));
    D.ResultWord(v2);
    PC := 613;
    D.Invoke(D.Target(1),2);
    Exit;
  B613:
    begin D.Step(828); goto B828 end;
  B615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(688); goto B688 end else begin D.Step(622); goto B622 end;
  B622:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := Ord(v9 <= 129);
    if v10=0 then begin D.Step(663); goto B663 end else begin D.Step(638); goto B638 end;
  B638:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(126);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(663); goto B663 end else begin D.Step(645); goto B645 end;
  B645:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 xor (1);
    v4 := LongInt(Int64(112) + (v3));
    D.ResultWord(v4);
    PC := 655;
    D.Invoke(D.Target(1),1);
    Exit;
  B655:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (2));
    D.ResultWord(v2);
    PC := 661;
    D.Invoke(D.Target(1),1);
    Exit;
  B661:
    begin D.Step(828); goto B828 end;
  B663:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(112) + (v2));
    D.ResultWord(v3);
    PC := 671;
    D.Invoke(D.Target(1),1);
    Exit;
  B671:
    D.ResultWord(3);
    PC := 675;
    D.Invoke(D.Target(1),1);
    Exit;
  B675:
    D.ResultWord(233);
    PC := 680;
    D.Invoke(D.Target(1),1);
    Exit;
  B680:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (5));
    D.ResultWord(v2);
    PC := 686;
    D.Invoke(D.Target(1),2);
    Exit;
  B686:
    begin D.Step(828); goto B828 end;
  B688:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := Ord(v9 <= 129);
    if v10=0 then begin D.Step(731); goto B731 end else begin D.Step(704); goto B704 end;
  B704:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(126);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(731); goto B731 end else begin D.Step(711); goto B711 end;
  B711:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(112) + (v2));
    D.ResultWord(v3);
    PC := 719;
    D.Invoke(D.Target(1),1);
    Exit;
  B719:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (2));
    D.ResultWord(v2);
    PC := 725;
    D.Invoke(D.Target(1),1);
    Exit;
  B725:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.ResultWord(v3);
    PC := 729;
    D.Enter(5,D.Frame^);
    Exit;
  B729:
    begin D.Step(828); goto B828 end;
  B731:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := Ord(v9 <= 129);
    if v10=0 then begin D.Step(776); goto B776 end else begin D.Step(747); goto B747 end;
  B747:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(126);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(776); goto B776 end else begin D.Step(754); goto B754 end;
  B754:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 xor (1);
    v4 := LongInt(Int64(112) + (v3));
    D.ResultWord(v4);
    PC := 764;
    D.Invoke(D.Target(1),1);
    Exit;
  B764:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (2));
    D.ResultWord(v2);
    PC := 770;
    D.Invoke(D.Target(1),1);
    Exit;
  B770:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.ResultWord(v3);
    PC := 774;
    D.Enter(5,D.Frame^);
    Exit;
  B774:
    begin D.Step(828); goto B828 end;
  B776:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(112) + (v2));
    D.ResultWord(v3);
    PC := 784;
    D.Invoke(D.Target(1),1);
    Exit;
  B784:
    D.ResultWord(3);
    PC := 788;
    D.Invoke(D.Target(1),1);
    Exit;
  B788:
    D.ResultWord(233);
    PC := 793;
    D.Invoke(D.Target(1),1);
    Exit;
  B793:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (5));
    D.ResultWord(v2);
    PC := 799;
    D.Invoke(D.Target(1),2);
    Exit;
  B799:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.ResultWord(v3);
    PC := 803;
    D.Enter(5,D.Frame^);
    Exit;
  B803:
    begin D.Step(828); goto B828 end;
  B805:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(828); goto B828 end else begin D.Step(811); goto B811 end;
  B811:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(828); goto B828 end else begin D.Step(818); goto B818 end;
  B818:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.ResultWord(v3);
    PC := 822;
    D.Enter(5,D.Frame^);
    Exit;
  B822:
    begin D.Step(828); goto B828 end;
  B824:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B828:
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := LongInt(Int64(v1) - (v3));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B835;
  var v1: LongInt;
  begin
    case PC of
      835: goto B835;
    else D.Trap('invalid continuation') end;
  B835:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(2)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    24..35: Routine1;
    102..117: Routine2;
    118..120: Routine3;
    128..183: Routine5;
    184..828: Routine4;
    835..835: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
