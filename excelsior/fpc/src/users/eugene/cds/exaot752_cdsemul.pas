unit ExAot752_cdsEmul;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/cdsEmul.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init752(var Image: TCodeModule);
procedure Run752(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init752(var Image: TCodeModule);
  const DataBytes: array[0..379] of Byte = (
    99,100,115,69,109,117,108,0,73,118,101,110,116,115,32,116,97,98,108,101,32,111,118,101,114,102,108,111,119,44,32,115,
    111,114,114,121,46,46,46,92,110,0,0,0,46,46,102,114,101,101,46,46,0,0,0,0,66,85,70,0,78,79,84,0,
    78,79,84,0,65,78,68,0,79,82,0,0,77,105,115,115,105,110,103,32,116,121,112,101,32,102,111,114,32,37,115,92,
    110,0,0,0,66,85,70,0,78,79,84,0,65,78,68,0,79,82,0,0,88,79,82,0,77,105,115,115,105,110,103,32,
    101,109,117,108,97,116,105,111,110,32,109,111,100,101,108,32,37,115,32,102,111,114,32,37,115,92,110,0,77,105,115,115,
    105,110,103,32,112,105,110,58,32,37,115,92,110,0,0,0,115,101,116,32,112,105,110,32,37,115,32,37,100,32,116,111,
    32,37,100,92,110,0,0,0,46,46,102,114,101,101,46,46,0,0,0,0,71,78,68,0,37,53,115,32,37,50,100,32,
    45,32,37,100,92,110,0,0,80,114,101,115,115,32,97,110,121,32,107,101,121,32,102,111,114,32,99,111,110,116,105,110,
    117,101,46,46,46,92,114,0,92,110,0,0,116,105,109,101,32,37,100,32,109,115,32,37,100,32,112,115,92,110,0,0,
    185,4,0,0,155,3,0,0,40,4,0,0,76,0,0,0,17,1,0,0,129,2,0,0,35,1,0,0,163,1,0,0,
    84,2,0,0,100,2,0,0,113,2,0,0,231,2,0,0,10,3,0,0,34,3,0,0,61,3,0,0,77,3,0,0,
    87,3,0,0,129,3,0,0,134,3,0,0,7,0,0,0,208,7,0,0,6,0,0,0,224,46,0,0);

  begin with Image do begin
    Name := 'cdsEmul'; Path := Name+'.pas';
    Pool := 72; Procs := 19; Code := Procs;
    Multi := 2; Extra := 14000;
    Globals := 25; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 854;
    Imports[1].Target := 845;
    Imports[2].Target := 847;
    Imports[3].Target := 55;
    Imports[4].Target := 556;
  end end;

procedure Run752(var PC: Integer; const D: TDirectContext);
  procedure Routine3;
  label B76, B98, B107, B116, B117, B127, B128, B132, B143, B146, B165, B169, B180, B183, B200, B211, B217, B228, B233, B239, B259, B266;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      76: goto B76;
      98: goto B98;
      107: goto B107;
      116: goto B116;
      117: goto B117;
      127: goto B127;
      128: goto B128;
      132: goto B132;
      143: goto B143;
      146: goto B146;
      165: goto B165;
      169: goto B169;
      180: goto B180;
      183: goto B183;
      200: goto B200;
      211: goto B211;
      217: goto B217;
      228: goto B228;
      233: goto B233;
      239: goto B239;
      259: goto B259;
      266: goto B266;
    else D.Trap('invalid continuation') end;
  B76:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(165); goto B165 end else begin D.Step(98); goto B98 end;
  B98:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 107;
    D.Invoke(D.Target(1),11);
    Exit;
  B107:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(117); goto B117 end else begin D.Step(116); goto B116 end;
  B116:
    D.ReturnFrame();
    Exit;
  B117:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Pool()+11;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(128); goto B128 end else begin D.Step(127); goto B127 end;
  B127:
    D.ReturnFrame();
    Exit;
  B128:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(146); goto B146 end else begin D.Step(132); goto B132 end;
  B132:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 143;
    D.Invoke(D.Target(3),1);
    Exit;
  B143:
    D.Finished^ := True;
    Exit;
  B146:
    v1 := D.Global(8);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(8)];
    if (v3<0) or (v3>1999) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v6)+5)] := 1;
    begin D.Step(200); goto B200 end;
  B165:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(183); goto B183 end else begin D.Step(169); goto B169 end;
  B169:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 180;
    D.Invoke(D.Target(3),1);
    Exit;
  B180:
    D.Finished^ := True;
    Exit;
  B183:
    v1 := D.Global(8);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(8)];
    if (v3<0) or (v3>1999) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    begin D.Step(200); goto B200 end;
  B200:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(Int64(v3)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v7)+2)] := v8;
    begin D.Step(211); goto B211 end;
  B211:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(13)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(228); goto B228 end else begin D.Step(217); goto B217 end;
  B217:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(13)];
    Dec(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v4) + (2));
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(211); goto B211 end;
  B228:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Global(9);
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(233); goto B233 end;
  B233:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 2147483520);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(266); goto B266 end else begin D.Step(239); goto B239 end;
  B239:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 > v4);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := Ord(v7 = v9);
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := Ord(v12 >= v14);
    v16 := v10 and (v15);
    v17 := v5 or (v16);
    v18 := Ord(v17=0);
    if v18=0 then begin D.Step(266); goto B266 end else begin D.Step(259); goto B259 end;
  B259:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    begin D.Step(233); goto B233 end;
  B266:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B273, B287;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      273: goto B273;
      287: goto B287;
    else D.Trap('invalid continuation') end;
  B273:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 287;
    D.Invoke(D.Target(1),11);
    Exit;
  B287:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B291, B310, B318, B320, B324, B326, B331, B332, B334, B340, B342, B347, B357, B362, B366, B368, B374, B376, B386, B389, B390, B393, B403, B406, B407, B410, B414, B418;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      291: goto B291;
      310: goto B310;
      318: goto B318;
      320: goto B320;
      324: goto B324;
      326: goto B326;
      331: goto B331;
      332: goto B332;
      334: goto B334;
      340: goto B340;
      342: goto B342;
      347: goto B347;
      357: goto B357;
      362: goto B362;
      366: goto B366;
      368: goto B368;
      374: goto B374;
      376: goto B376;
      386: goto B386;
      389: goto B389;
      390: goto B390;
      393: goto B393;
      403: goto B403;
      406: goto B406;
      407: goto B407;
      410: goto B410;
      414: goto B414;
      418: goto B418;
    else D.Trap('invalid continuation') end;
  B291:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := LongInt(Int64(v4) + (11));
    v6 := D.Pool()+14;
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 = v8);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(318); goto B318 end end else begin D.Step(310); goto B310 end;
  B310:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Pool()+15;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    D.ResultWord(v6);
    begin D.Step(318); goto B318 end;
  B318:
    v1 := D.Argument();
    if v1=0 then begin D.Step(324); goto B324 end else begin D.Step(320); goto B320 end;
  B320:
    D.Words[D.Check(D.Frame^+10)] := 2;
    begin D.Step(326); goto B326 end;
  B324:
    D.Words[D.Check(D.Frame^+10)] := 3;
    begin D.Step(326); goto B326 end;
  B326:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(332); goto B332 end else begin D.Step(331); goto B331 end;
  B331:
    D.ReturnFrame();
    Exit;
  B332:
    D.ResultWord(1);
    PC := 334;
    D.Enter(4,D.Frame^);
    Exit;
  B334:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(342); goto B342 end else begin D.Step(340); goto B340 end;
  B340:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(342); goto B342 end;
  B342:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(366); goto B366 end else begin D.Step(347); goto B347 end;
  B347:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Pool()+16;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(362); goto B362 end else begin D.Step(357); goto B357 end;
  B357:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(414); goto B414 end;
  B362:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(414); goto B414 end;
  B366:
    D.ResultWord(2);
    PC := 368;
    D.Enter(4,D.Frame^);
    Exit;
  B368:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(376); goto B376 end else begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(376); goto B376 end;
  B376:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Pool()+17;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(393); goto B393 end else begin D.Step(386); goto B386 end;
  B386:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(390); goto B390 end end else begin D.Step(389); goto B389 end;
  B389:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    begin D.Step(390); goto B390 end;
  B390:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(414); goto B414 end;
  B393:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Pool()+18;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(410); goto B410 end else begin D.Step(403); goto B403 end;
  B403:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(407); goto B407 end end else begin D.Step(406); goto B406 end;
  B406:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    begin D.Step(407); goto B407 end;
  B407:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(414); goto B414 end;
  B410:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 <> v2);
    D.Words[D.Check(D.Frame^+9)] := v3;
    begin D.Step(414); goto B414 end;
  B414:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 418;
    D.Enter(3,D.Frame^);
    Exit;
  B418:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B419, B428, B432, B433, B441, B456, B462, B467, B469, B470, B480, B488, B490, B494, B504, B514, B522, B524, B528, B547, B553, B558, B568, B572, B587, B593, B595;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      419: goto B419;
      428: goto B428;
      432: goto B432;
      433: goto B433;
      441: goto B441;
      456: goto B456;
      462: goto B462;
      467: goto B467;
      469: goto B469;
      470: goto B470;
      480: goto B480;
      488: goto B488;
      490: goto B490;
      494: goto B494;
      504: goto B504;
      514: goto B514;
      522: goto B522;
      524: goto B524;
      528: goto B528;
      547: goto B547;
      553: goto B553;
      558: goto B558;
      568: goto B568;
      572: goto B572;
      587: goto B587;
      593: goto B593;
      595: goto B595;
    else D.Trap('invalid continuation') end;
  B419:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 428;
    D.Invoke(D.Target(1),1);
    Exit;
  B428:
    v1 := D.Argument();
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(433); goto B433 end else begin D.Step(432); goto B432 end;
  B432:
    D.ReturnFrame();
    Exit;
  B433:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(462); goto B462 end else begin D.Step(441); goto B441 end;
  B441:
    v1 := D.Pool()+19;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 456;
    D.Invoke(D.Target(3),1);
    Exit;
  B456:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B462:
    D.ResultWord(112);
    PC := 467;
    D.Invoke(D.Target(4),4);
    Exit;
  B467:
    v1 := D.Argument();
    if v1=0 then begin D.Step(470); goto B470 end else begin D.Step(469); goto B469 end;
  B469:
    D.ReturnFrame();
    Exit;
  B470:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Pool()+25;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(488); goto B488 end end else begin D.Step(480); goto B480 end;
  B480:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Pool()+26;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    D.ResultWord(v6);
    begin D.Step(488); goto B488 end;
  B488:
    v1 := D.Argument();
    if v1=0 then begin D.Step(494); goto B494 end else begin D.Step(490); goto B490 end;
  B490:
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(553); goto B553 end;
  B494:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Pool()+27;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(522); goto B522 end end else begin D.Step(504); goto B504 end;
  B504:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Pool()+28;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(522); goto B522 end end else begin D.Step(514); goto B514 end;
  B514:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Pool()+29;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    D.ResultWord(v6);
    begin D.Step(522); goto B522 end;
  B522:
    v1 := D.Argument();
    if v1=0 then begin D.Step(528); goto B528 end else begin D.Step(524); goto B524 end;
  B524:
    D.Words[D.Check(D.Frame^+6)] := 3;
    begin D.Step(553); goto B553 end;
  B528:
    v1 := D.Pool()+30;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (11));
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 547;
    D.Invoke(D.Target(3),1);
    Exit;
  B547:
    D.Release(2);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B553:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(595); goto B595 end else begin D.Step(558); goto B558 end;
  B558:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 568;
    D.Invoke(D.Target(1),11);
    Exit;
  B568:
    v1 := D.Argument();
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(553); goto B553 end else begin D.Step(572); goto B572 end;
  B572:
    v1 := D.Pool()+39;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 587;
    D.Invoke(D.Target(3),1);
    Exit;
  B587:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B593:
    begin D.Step(553); goto B553 end;
  B595:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B596, B601, B605, B608;
  var v1, v2: LongInt;
  begin
    case PC of
      596: goto B596;
      601: goto B601;
      605: goto B605;
      608: goto B608;
    else D.Trap('invalid continuation') end;
  B596:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 601;
    D.Invoke(D.Target(1),1);
    Exit;
  B601:
    v1 := D.Argument();
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(608); goto B608 end else begin D.Step(605); goto B605 end;
  B605:
    D.Trap('TRAP 72');
    Exit;
  B608:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B612, B624;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      612: goto B612;
      624: goto B624;
    else D.Trap('invalid continuation') end;
  B612:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Global(11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Global(14)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 624;
    D.Enter(5,D.Frame^);
    Exit;
  B624:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B625, B630, B634, B637;
  var v1, v2: LongInt;
  begin
    case PC of
      625: goto B625;
      630: goto B630;
      634: goto B634;
      637: goto B637;
    else D.Trap('invalid continuation') end;
  B625:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 630;
    D.Invoke(D.Target(1),1);
    Exit;
  B630:
    v1 := D.Argument();
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(637); goto B637 end else begin D.Step(634); goto B634 end;
  B634:
    D.Trap('TRAP 72');
    Exit;
  B637:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B641, B658, B664, B667, B672, B674, B693, B695, B701, B718, B728, B738, B742;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      641: goto B641;
      658: goto B658;
      664: goto B664;
      667: goto B667;
      672: goto B672;
      674: goto B674;
      693: goto B693;
      695: goto B695;
      701: goto B701;
      718: goto B718;
      728: goto B728;
      738: goto B738;
      742: goto B742;
    else D.Trap('invalid continuation') end;
  B641:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Words[D.Global(11)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 658;
    D.Invoke(D.Target(1),11);
    Exit;
  B658:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(667); goto B667 end else begin D.Step(664); goto B664 end;
  B664:
    D.Trap('TRAP 72');
    Exit;
  B667:
    D.ResultWord(99);
    PC := 672;
    D.Invoke(D.Target(4),4);
    Exit;
  B672:
    v1 := D.Argument();
    if v1=0 then begin D.Step(695); goto B695 end else begin D.Step(674); goto B674 end;
  B674:
    v1 := D.Pool()+44;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(11)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 693;
    D.Invoke(D.Target(3),1);
    Exit;
  B693:
    D.Release(3);
    begin D.Step(695); goto B695 end;
  B695:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(742); goto B742 end else begin D.Step(701); goto B701 end;
  B701:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v5) + (11));
    v7 := D.Pool()+50;
    D.CompareText(v6,v7,v8,v9);
    v10 := Ord(v8 <> v9);
    if v10=0 then begin D.Step(738); goto B738 end else begin D.Step(718); goto B718 end;
  B718:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Token(0,10);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 728;
    D.Invoke(D.Target(1),9);
    Exit;
  B728:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Token(0,9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 738;
    D.Invoke(D.Target(1),9);
    Exit;
  B738:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(11)] := v2;
    begin D.Step(742); goto B742 end;
  B742:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B743, B750, B754, B757, B763, B777;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      743: goto B743;
      750: goto B750;
      754: goto B754;
      757: goto B757;
      763: goto B763;
      777: goto B777;
    else D.Trap('invalid continuation') end;
  B743:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 750;
    D.Invoke(D.Target(1),1);
    Exit;
  B750:
    v1 := D.Argument();
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(757); goto B757 end else begin D.Step(754); goto B754 end;
  B754:
    D.Trap('TRAP 72');
    Exit;
  B757:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(777); goto B777 end else begin D.Step(763); goto B763 end;
  B763:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Pool()+53;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 <> v6);
    D.Words[D.Check(Int64(v1)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.Words[D.Global(11)] := v9;
    begin D.Step(777); goto B777 end;
  B777:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B778, B789, B792, B797, B801;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      778: goto B778;
      789: goto B789;
      792: goto B792;
      797: goto B797;
      801: goto B801;
    else D.Trap('invalid continuation') end;
  B778:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Global(11)] := v3;
    D.ResultWord(112);
    PC := 789;
    D.Invoke(D.Target(4),4);
    Exit;
  B789:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(801); goto B801 end else begin D.Step(792); goto B792 end;
  B792:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(801); goto B801 end else begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 801;
    D.Enter(6,D.Frame^);
    Exit;
  B801:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B802, B826;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      802: goto B802;
      826: goto B826;
    else D.Trap('invalid continuation') end;
  B802:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Pool()+54;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v5) + (11));
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (1));
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.Store(v11);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 826;
    D.Invoke(D.Target(3),1);
    Exit;
  B826:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B829, B834, B836, B837, B844;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      829: goto B829;
      834: goto B834;
      836: goto B836;
      837: goto B837;
      844: goto B844;
    else D.Trap('invalid continuation') end;
  B829:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 834;
    D.Invoke(D.Target(1),1);
    Exit;
  B834:
    v1 := D.Argument();
    if v1=0 then begin D.Step(837); goto B837 end else begin D.Step(836); goto B836 end;
  B836:
    D.ReturnFrame();
    Exit;
  B837:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 844;
    D.Invoke(D.Target(1),9);
    Exit;
  B844:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B845;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      845: goto B845;
    else D.Trap('invalid continuation') end;
  B845:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Global(16);
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B855, B860, B862, B863, B869, B878, B885, B888;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      855: goto B855;
      860: goto B860;
      862: goto B862;
      863: goto B863;
      869: goto B869;
      878: goto B878;
      885: goto B885;
      888: goto B888;
    else D.Trap('invalid continuation') end;
  B855:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 860;
    D.Invoke(D.Target(1),1);
    Exit;
  B860:
    v1 := D.Argument();
    if v1=0 then begin D.Step(863); goto B863 end else begin D.Step(862); goto B862 end;
  B862:
    D.ReturnFrame();
    Exit;
  B863:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 869;
    D.Invoke(D.Target(1),4);
    Exit;
  B869:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 878;
    D.Invoke(D.Target(1),9);
    Exit;
  B878:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(17)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(888); goto B888 end else begin D.Step(885); goto B885 end;
  B885:
    D.Trap('TRAP 72');
    Exit;
  B888:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Global(16);
    Inc(D.Words[D.Check(v3)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B897;
  var v1, v2: LongInt;
  begin
    case PC of
      897: goto B897;
    else D.Trap('invalid continuation') end;
  B897:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Global(17);
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B902, B907, B909, B910, B919;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      902: goto B902;
      907: goto B907;
      909: goto B909;
      910: goto B910;
      919: goto B919;
    else D.Trap('invalid continuation') end;
  B902:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 907;
    D.Invoke(D.Target(1),1);
    Exit;
  B907:
    v1 := D.Argument();
    if v1=0 then begin D.Step(910); goto B910 end else begin D.Step(909); goto B909 end;
  B909:
    D.ReturnFrame();
    Exit;
  B910:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,17);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 919;
    D.Invoke(D.Target(1),9);
    Exit;
  B919:
    v1 := D.Global(17);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B923, B935, B948, B961, B966, B968, B981, B992, B995, B1006, B1019, B1025, B1032, B1044, B1051, B1063;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      923: goto B923;
      935: goto B935;
      948: goto B948;
      961: goto B961;
      966: goto B966;
      968: goto B968;
      981: goto B981;
      992: goto B992;
      995: goto B995;
      1006: goto B1006;
      1019: goto B1019;
      1025: goto B1025;
      1032: goto B1032;
      1044: goto B1044;
      1051: goto B1051;
      1063: goto B1063;
    else D.Trap('invalid continuation') end;
  B923:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Token(0,7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 935;
    D.Invoke(D.Target(1),9);
    Exit;
  B935:
    v1 := D.Token(0,8);
    D.Words[D.Global(12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Token(0,14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 948;
    D.Invoke(D.Target(1),9);
    Exit;
  B948:
    v1 := D.Token(0,11);
    D.Words[D.Global(12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Token(0,14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 961;
    D.Invoke(D.Target(1),9);
    Exit;
  B961:
    D.ResultWord(102);
    PC := 966;
    D.Invoke(D.Target(4),4);
    Exit;
  B966:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1006); goto B1006 end else begin D.Step(968); goto B968 end;
  B968:
    v1 := D.Token(0,13);
    D.Words[D.Global(12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Token(0,14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 981;
    D.Invoke(D.Target(1),9);
    Exit;
  B981:
    v1 := D.Pool()+58;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 992;
    D.Invoke(D.Target(3),1);
    Exit;
  B992:
    PC := 995;
    D.Invoke(D.Target(3),11);
    Exit;
  B995:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+66;
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1006;
    D.Invoke(D.Target(3),1);
    Exit;
  B1006:
    v1 := D.Token(0,12);
    D.Words[D.Global(12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Token(0,14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1019;
    D.Invoke(D.Target(1),9);
    Exit;
  B1019:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1032); goto B1032 end else begin D.Step(1025); goto B1025 end;
  B1025:
    v1 := D.Global(15);
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1032;
    D.Invoke(D.Target(5),3);
    Exit;
  B1032:
    D.Words[D.Global(17)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,18);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1044;
    D.Invoke(D.Target(1),9);
    Exit;
  B1044:
    v1 := D.Global(15);
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1051;
    D.Invoke(D.Target(5),1);
    Exit;
  B1051:
    D.Words[D.Global(16)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,16);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1063;
    D.Invoke(D.Target(1),9);
    Exit;
  B1063:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1064, B1071, B1076, B1080, B1097, B1102, B1103, B1110, B1124, B1137, B1143, B1151, B1164, B1169, B1171, B1176, B1178, B1191, B1206;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1064: goto B1064;
      1071: goto B1071;
      1076: goto B1076;
      1080: goto B1080;
      1097: goto B1097;
      1102: goto B1102;
      1103: goto B1103;
      1110: goto B1110;
      1124: goto B1124;
      1137: goto B1137;
      1143: goto B1143;
      1151: goto B1151;
      1164: goto B1164;
      1169: goto B1169;
      1171: goto B1171;
      1176: goto B1176;
      1178: goto B1178;
      1191: goto B1191;
      1206: goto B1206;
    else D.Trap('invalid continuation') end;
  B1064:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Global(4)] := 0;
    begin D.Step(1071); goto B1071 end;
  B1071:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1164); goto B1164 end else begin D.Step(1076); goto B1076 end;
  B1076:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1164); goto B1164 end else begin D.Step(1080); goto B1080 end;
  B1080:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Global(10)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(9)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Global(2)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Global(3)] := v6;
    v7 := D.Words[D.Global(10)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := Ord(v8 > 0);
    if v9=0 then begin D.Step(1143); goto B1143 end else begin D.Step(1097); goto B1097 end;
  B1097:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1102;
    D.Invoke(D.Target(1),3);
    Exit;
  B1102:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1103); goto B1103 end;
  B1103:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1151); goto B1151 end else begin D.Step(1110); goto B1110 end;
  B1110:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Global(10)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := Ord(v6 <> v8);
    if v9=0 then begin D.Step(1103); goto B1103 end else begin D.Step(1124); goto B1124 end;
  B1124:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Global(11)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Global(5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Global(10)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1137;
    D.Enter(6,D.Frame^);
    Exit;
  B1137:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    begin D.Step(1103); goto B1103 end;
  B1143:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Global(11)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1151;
    D.Enter(6,D.Frame^);
    Exit;
  B1151:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>1999) then D.Trap('range');
    v3 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Global(8);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(1071); goto B1071 end;
  B1164:
    D.ResultWord(118);
    PC := 1169;
    D.Invoke(D.Target(4),4);
    Exit;
  B1169:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1176); goto B1176 end end else begin D.Step(1171); goto B1171 end;
  B1171:
    D.ResultWord(112);
    PC := 1176;
    D.Invoke(D.Target(4),4);
    Exit;
  B1176:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1191); goto B1191 end else begin D.Step(1178); goto B1178 end;
  B1178:
    v1 := D.Token(0,13);
    D.Words[D.Global(12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Token(0,14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1191;
    D.Invoke(D.Target(1),9);
    Exit;
  B1191:
    v1 := D.Pool()+67;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    v4 := D.Words[D.Global(2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1206;
    D.Invoke(D.Target(3),1);
    Exit;
  B1206:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1209, B1236, B1261;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1209: goto B1209;
      1236: goto B1236;
      1261: goto B1261;
    else D.Trap('invalid continuation') end;
  B1209:
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(13)] := 1000000000;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(18)] := 1999;
    begin D.Step(1236); goto B1236 end;
  B1236:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>1999) then D.Trap('range');
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(8)];
    if (v4<0) or (v4>1999) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*6);
    D.Words[D.Check(Int64(v1)+(v2))] := v5;
    v6 := D.Words[D.Global(8)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Global(8)] := v7;
    v8 := D.Words[D.Global(18)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1236); goto B1236 end else begin D.Step(1261); goto B1261 end;
  B1261:
    D.Words[D.Global(8)] := 2000;
    D.Words[D.Global(17)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    76..266: Routine3;
    273..287: Routine4;
    291..418: Routine6;
    419..595: Routine7;
    596..608: Routine8;
    612..624: Routine9;
    625..637: Routine10;
    641..742: Routine5;
    743..777: Routine11;
    778..801: Routine12;
    802..826: Routine13;
    829..844: Routine14;
    845..845: Routine15;
    855..888: Routine16;
    897..897: Routine17;
    902..919: Routine18;
    923..1063: Routine1;
    1064..1206: Routine2;
    1209..1261: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
