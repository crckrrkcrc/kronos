unit ExAot570_pedWindow;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/pedWindow.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init570(var Image: TCodeModule);
procedure Run570(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init570(var Image: TCodeModule);
  const DataBytes: array[0..735] of Byte = (
    112,101,100,87,105,110,100,111,119,0,0,0,97,1,0,0,79,1,0,0,93,1,0,0,73,1,0,0,122,1,0,0,
    76,1,0,0,85,1,0,0,82,1,0,0,89,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,
    122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,
    122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,
    122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,
    122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,
    122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,
    122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,
    122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,
    122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,122,1,0,0,
    122,1,0,0,122,1,0,0,82,1,0,0,79,1,0,0,76,1,0,0,73,1,0,0,111,1,0,0,101,1,0,0,
    89,2,0,0,64,2,0,0,39,2,0,0,14,2,0,0,232,1,0,0,219,1,0,0,239,1,0,0,208,1,0,0,
    239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,
    239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,
    239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,
    239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,
    239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,
    239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,
    239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,
    239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,
    239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,239,1,0,0,
    239,1,0,0,239,1,0,0,184,1,0,0,239,1,0,0,160,1,0,0,126,2,0,0,120,2,0,0,36,0,0,0,
    40,0,0,0,249,0,0,0,69,0,0,0,114,0,0,0,159,0,0,0,204,0,0,0,4,0,0,0,6,0,0,0);

  begin with Image do begin
    Name := 'pedWindow'; Path := Name+'.pas';
    Pool := 173; Procs := 9; Code := Procs;
    Multi := 1; Extra := 6;
    Globals := 15; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 859;
    Imports[1].Target := 729;
    Imports[2].Target := 55;
    Imports[3].Target := 556;
    Imports[4].Target := 567;
  end end;

procedure Run570(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B36, B39;
  begin
    case PC of
      36: goto B36;
      39: goto B39;
    else D.Trap('invalid continuation') end;
  B36:
    PC := 39;
    D.Invoke(D.Target(5),1);
    Exit;
  B39:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B40;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      40: goto B40;
    else D.Trap('invalid continuation') end;
  B40:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := D.Check(Int64(v1)+24);
    v3 := KronosDivide(v2,48,kdDiv);
    v4 := LongInt(Int64(v3) * (48));
    D.Words[D.ExternalAddress(D.Target(1),3)] := v4;
    v5 := D.ExternalWord(D.Target(1),4);
    v6 := D.Check(Int64(v5)+24);
    v7 := KronosDivide(v6,48,kdDiv);
    v8 := LongInt(Int64(v7) * (48));
    D.Words[D.ExternalAddress(D.Target(1),4)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B69, B88, B113;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      69: goto B69;
      88: goto B88;
      113: goto B113;
    else D.Trap('invalid continuation') end;
  B69:
    v1 := D.ExternalAddress(D.Target(1),4);
    v2 := D.Words[D.Global(5)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.ExternalWord(D.Target(1),4);
    v4 := D.ExternalWord(D.Target(4),9);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := SarLongInt(v6,1 and 31);
    v8 := LongInt(Int64(v4) - (v7));
    v9 := Ord(v3 > v8);
    if v9=0 then begin D.Step(113); goto B113 end else begin D.Step(88); goto B88 end;
  B88:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.ExternalWord(D.Target(4),4);
    v5 := D.ExternalWord(D.Target(1),4);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.ExternalWord(D.Target(4),5);
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.ExternalWord(D.Target(4),9);
    v12 := LongInt(Int64(v10) - (v11));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v12);
    PC := 113;
    D.Invoke(D.Target(4),2);
    Exit;
  B113:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B114, B119, B133, B158;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      114: goto B114;
      119: goto B119;
      133: goto B133;
      158: goto B158;
    else D.Trap('invalid continuation') end;
  B114:
    v1 := D.ExternalAddress(D.Target(1),4);
    v2 := D.Words[D.Global(5)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(119); goto B119 end;
  B119:
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := D.ExternalWord(D.Target(4),8);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := SarLongInt(v4,1 and 31);
    v6 := LongInt(Int64(v2) + (v5));
    v7 := Ord(v1 < v6);
    if v7=0 then begin D.Step(158); goto B158 end else begin D.Step(133); goto B133 end;
  B133:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.ExternalWord(D.Target(4),4);
    v5 := D.ExternalWord(D.Target(1),4);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v5) - (v7));
    v9 := D.ExternalWord(D.Target(4),5);
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.ExternalWord(D.Target(4),8);
    v12 := LongInt(Int64(v10) - (v11));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v12);
    PC := 158;
    D.Invoke(D.Target(4),2);
    Exit;
  B158:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B159, B178, B203;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      159: goto B159;
      178: goto B178;
      203: goto B203;
    else D.Trap('invalid continuation') end;
  B159:
    v1 := D.ExternalAddress(D.Target(1),3);
    v2 := D.Words[D.Global(5)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.ExternalWord(D.Target(1),3);
    v4 := D.ExternalWord(D.Target(4),7);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := SarLongInt(v6,1 and 31);
    v8 := LongInt(Int64(v4) - (v7));
    v9 := Ord(v3 > v8);
    if v9=0 then begin D.Step(203); goto B203 end else begin D.Step(178); goto B178 end;
  B178:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.ExternalWord(D.Target(1),3);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.ExternalWord(D.Target(4),4);
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.ExternalWord(D.Target(4),7);
    v11 := LongInt(Int64(v9) - (v10));
    v12 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v3);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 203;
    D.Invoke(D.Target(4),2);
    Exit;
  B203:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B204, B223, B248;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      204: goto B204;
      223: goto B223;
      248: goto B248;
    else D.Trap('invalid continuation') end;
  B204:
    v1 := D.ExternalAddress(D.Target(1),3);
    v2 := D.Words[D.Global(5)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.ExternalWord(D.Target(1),3);
    v4 := D.ExternalWord(D.Target(4),6);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := SarLongInt(v6,1 and 31);
    v8 := LongInt(Int64(v4) + (v7));
    v9 := Ord(v3 < v8);
    if v9=0 then begin D.Step(248); goto B248 end else begin D.Step(223); goto B223 end;
  B223:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.ExternalWord(D.Target(1),3);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := D.ExternalWord(D.Target(4),4);
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.ExternalWord(D.Target(4),6);
    v11 := LongInt(Int64(v9) - (v10));
    v12 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v3);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 248;
    D.Invoke(D.Target(4),2);
    Exit;
  B248:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B249, B263, B266, B269, B270, B272, B283, B285, B300, B301, B326, B329, B330, B332, B333, B335, B336, B338, B339, B341, B342, B343, B345, B346, B347, B349, B350, B351, B353, B354, B355, B357, B361, B367, B371, B377, B378, B383, B387, B389, B395, B399, B401, B413, B416, B421, B438, B440, B445, B462, B464, B469, B475, B482, B488, B492, B494, B495, B497, B504, B507, B523, B526, B538, B548, B551, B563, B573, B576, B588, B598, B601, B613, B623, B626, B630;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      249: goto B249;
      263: goto B263;
      266: goto B266;
      269: goto B269;
      270: goto B270;
      272: goto B272;
      283: goto B283;
      285: goto B285;
      300: goto B300;
      301: goto B301;
      326: goto B326;
      329: goto B329;
      330: goto B330;
      332: goto B332;
      333: goto B333;
      335: goto B335;
      336: goto B336;
      338: goto B338;
      339: goto B339;
      341: goto B341;
      342: goto B342;
      343: goto B343;
      345: goto B345;
      346: goto B346;
      347: goto B347;
      349: goto B349;
      350: goto B350;
      351: goto B351;
      353: goto B353;
      354: goto B354;
      355: goto B355;
      357: goto B357;
      361: goto B361;
      367: goto B367;
      371: goto B371;
      377: goto B377;
      378: goto B378;
      383: goto B383;
      387: goto B387;
      389: goto B389;
      395: goto B395;
      399: goto B399;
      401: goto B401;
      413: goto B413;
      416: goto B416;
      421: goto B421;
      438: goto B438;
      440: goto B440;
      445: goto B445;
      462: goto B462;
      464: goto B464;
      469: goto B469;
      475: goto B475;
      482: goto B482;
      488: goto B488;
      492: goto B492;
      494: goto B494;
      495: goto B495;
      497: goto B497;
      504: goto B504;
      507: goto B507;
      523: goto B523;
      526: goto B526;
      538: goto B538;
      548: goto B548;
      551: goto B551;
      563: goto B563;
      573: goto B573;
      576: goto B576;
      588: goto B588;
      598: goto B598;
      601: goto B601;
      613: goto B613;
      623: goto B623;
      626: goto B626;
      630: goto B630;
    else D.Trap('invalid continuation') end;
  B249:
    D.Reserve(7);
    v1 := D.Pool()+3;
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Pool()+88;
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Pool()+92;
    D.Words[D.Check(D.Frame^+9)] := v3;
    begin D.Step(263); goto B263 end;
  B263:
    PC := 266;
    D.Invoke(D.Target(1),1);
    Exit;
  B266:
    v1 := D.Words[D.Global(2)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(270); goto B270 end end else begin D.Step(269); goto B269 end;
  B269:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    begin D.Step(270); goto B270 end;
  B270:
    v1 := D.Argument();
    if v1=0 then begin D.Step(285); goto B285 end else begin D.Step(272); goto B272 end;
  B272:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(8)];
    v3 := D.ExternalWord(D.Target(1),3);
    v4 := D.ExternalWord(D.Target(1),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 283;
    D.Invoke(D.Target(4),4);
    Exit;
  B283:
    begin D.Step(300); goto B300 end;
  B285:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := D.ExternalWord(D.Target(1),4);
    v3 := D.ExternalWord(D.Target(1),3);
    v4 := D.ExternalWord(D.Target(1),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 300;
    D.Invoke(D.Target(4),4);
    Exit;
  B300:
    PC := 301;
    D.Enter(2,D.Frame^);
    Exit;
  B301:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := LongInt(Int64(v2) * (150));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.ExternalWord(D.Target(4),3);
    v5 := LongInt(Int64(v4) * (60));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) - (49));
    v8 := Ord((v7>=0) and (v7<=84));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(377); goto B377 end else begin D.Step(326); goto B326 end;
  B326:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B329:
    PC := 330;
    D.Enter(8,D.Frame^);
    Exit;
  B330:
    begin D.Step(263); goto B263 end;
  B332:
    PC := 333;
    D.Enter(7,D.Frame^);
    Exit;
  B333:
    begin D.Step(263); goto B263 end;
  B335:
    PC := 336;
    D.Enter(6,D.Frame^);
    Exit;
  B336:
    begin D.Step(263); goto B263 end;
  B338:
    PC := 339;
    D.Enter(5,D.Frame^);
    Exit;
  B339:
    begin D.Step(263); goto B263 end;
  B341:
    PC := 342;
    D.Enter(8,D.Frame^);
    Exit;
  B342:
    PC := 343;
    D.Enter(5,D.Frame^);
    Exit;
  B343:
    begin D.Step(263); goto B263 end;
  B345:
    PC := 346;
    D.Enter(7,D.Frame^);
    Exit;
  B346:
    PC := 347;
    D.Enter(5,D.Frame^);
    Exit;
  B347:
    begin D.Step(263); goto B263 end;
  B349:
    PC := 350;
    D.Enter(7,D.Frame^);
    Exit;
  B350:
    PC := 351;
    D.Enter(6,D.Frame^);
    Exit;
  B351:
    begin D.Step(263); goto B263 end;
  B353:
    PC := 354;
    D.Enter(8,D.Frame^);
    Exit;
  B354:
    PC := 355;
    D.Enter(6,D.Frame^);
    Exit;
  B355:
    begin D.Step(263); goto B263 end;
  B357:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(263); goto B263 end else begin D.Step(361); goto B361 end;
  B361:
    D.Words[D.ExternalAddress(D.Target(1),2)] := 0;
    begin D.Step(263); goto B263 end;
  B367:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(263); goto B263 end else begin D.Step(371); goto B371 end;
  B371:
    D.Words[D.ExternalAddress(D.Target(1),2)] := 1;
    begin D.Step(263); goto B263 end;
  B377:
    v1 := D.Argument();
    begin D.Step(378); goto B378 end;
  B378:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(387); goto B387 end end else begin D.Step(383); goto B383 end;
  B383:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 126);
    D.ResultWord(v2);
    begin D.Step(387); goto B387 end;
  B387:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(399); goto B399 end end else begin D.Step(389); goto B389 end;
  B389:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 160);
    if v2=0 then begin D.Step(497); goto B497 end else begin D.Step(395); goto B395 end;
  B395:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(399); goto B399 end;
  B399:
    v1 := D.Argument();
    if v1=0 then begin D.Step(497); goto B497 end else begin D.Step(401); goto B401 end;
  B401:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(Int64(v1) - (42));
    v3 := Ord((v2>=0) and (v2<=80));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(494); goto B494 end else begin D.Step(413); goto B413 end;
  B413:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B416:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 < 5);
    if v2=0 then begin D.Step(263); goto B263 end else begin D.Step(421); goto B421 end;
  B421:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(6)];
    if (v3<0) or (v3>5) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.ExternalWord(D.Target(1),3);
    v6 := D.ExternalWord(D.Target(1),4);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 438;
    D.Invoke(D.Target(4),2);
    Exit;
  B438:
    begin D.Step(263); goto B263 end;
  B440:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(263); goto B263 end else begin D.Step(445); goto B445 end;
  B445:
    v1 := D.Global(6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(6)];
    if (v3<0) or (v3>5) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.ExternalWord(D.Target(1),3);
    v6 := D.ExternalWord(D.Target(1),4);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 462;
    D.Invoke(D.Target(4),2);
    Exit;
  B462:
    begin D.Step(263); goto B263 end;
  B464:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(263); goto B263 end else begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Words[D.Global(5)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Global(5)] := v2;
    begin D.Step(263); goto B263 end;
  B475:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 < 480);
    if v2=0 then begin D.Step(263); goto B263 end else begin D.Step(482); goto B482 end;
  B482:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Global(5)] := v2;
    begin D.Step(263); goto B263 end;
  B488:
    D.Words[D.Global(5)] := 48;
    PC := 492;
    D.Enter(3,D.Frame^);
    Exit;
  B492:
    begin D.Step(263); goto B263 end;
  B494:
    v1 := D.Argument();
    begin D.Step(495); goto B495 end;
  B495:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B497:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(5),2);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(630); goto B630 end else begin D.Step(504); goto B504 end;
  B504:
    PC := 507;
    D.Invoke(D.Target(5),1);
    Exit;
  B507:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(6)];
    if (v3<0) or (v3>5) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) - (128));
    v7 := Ord((v6>=0) and (v6<=3));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(626); goto B626 end else begin D.Step(523); goto B523 end;
  B523:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B526:
    v1 := D.ExternalAddress(D.Target(1),3);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.ExternalWord(D.Target(4),6);
    v4 := LongInt(Int64(v2) - (v3));
    Dec(D.Words[D.Check(v1)],v4);
    PC := 538;
    D.Enter(3,D.Frame^);
    Exit;
  B538:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(4),6);
    v3 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 548;
    D.Invoke(D.Target(4),2);
    Exit;
  B548:
    begin D.Step(263); goto B263 end;
  B551:
    v1 := D.ExternalAddress(D.Target(1),3);
    v2 := D.ExternalWord(D.Target(4),7);
    v3 := D.ExternalWord(D.Target(4),4);
    v4 := LongInt(Int64(v2) - (v3));
    Inc(D.Words[D.Check(v1)],v4);
    PC := 563;
    D.Enter(3,D.Frame^);
    Exit;
  B563:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(4),7);
    v3 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 573;
    D.Invoke(D.Target(4),2);
    Exit;
  B573:
    begin D.Step(263); goto B263 end;
  B576:
    v1 := D.ExternalAddress(D.Target(1),4);
    v2 := D.ExternalWord(D.Target(4),5);
    v3 := D.ExternalWord(D.Target(4),8);
    v4 := LongInt(Int64(v2) - (v3));
    Dec(D.Words[D.Check(v1)],v4);
    PC := 588;
    D.Enter(3,D.Frame^);
    Exit;
  B588:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.ExternalWord(D.Target(4),8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 598;
    D.Invoke(D.Target(4),2);
    Exit;
  B598:
    begin D.Step(263); goto B263 end;
  B601:
    v1 := D.ExternalAddress(D.Target(1),4);
    v2 := D.ExternalWord(D.Target(4),9);
    v3 := D.ExternalWord(D.Target(4),5);
    v4 := LongInt(Int64(v2) - (v3));
    Inc(D.Words[D.Check(v1)],v4);
    PC := 613;
    D.Enter(3,D.Frame^);
    Exit;
  B613:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.ExternalWord(D.Target(4),9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 623;
    D.Invoke(D.Target(4),2);
    Exit;
  B623:
    begin D.Step(263); goto B263 end;
  B626:
    v1 := D.Argument();
    begin D.Step(263); goto B263 end;
  B630:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B632, B635;
  var v1: LongInt;
  begin
    case PC of
      632: goto B632;
      635: goto B635;
    else D.Trap('invalid continuation') end;
  B632:
    D.Reserve(1);
    PC := 635;
    D.Enter(4,D.Frame^);
    Exit;
  B635:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B638;
  begin
    case PC of
      638: goto B638;
    else D.Trap('invalid continuation') end;
  B638:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    36..39: Routine2;
    40..40: Routine3;
    69..113: Routine5;
    114..158: Routine6;
    159..203: Routine7;
    204..248: Routine8;
    249..630: Routine4;
    632..635: Routine1;
    638..638: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
