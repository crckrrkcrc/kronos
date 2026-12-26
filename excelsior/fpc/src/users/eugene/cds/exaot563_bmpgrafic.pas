unit ExAot563_bmpGrafic;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/bmpGrafic.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init563(var Image: TCodeModule);
procedure Run563(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init563(var Image: TCodeModule);
  const DataBytes: array[0..159] of Byte = (
    98,109,112,71,114,97,102,105,99,0,0,0,37,115,92,114,0,0,0,0,174,5,0,0,186,5,0,0,198,5,0,0,
    210,5,0,0,37,115,46,98,109,112,0,0,70,79,78,84,46,102,110,116,0,0,0,0,12,9,0,0,47,8,0,0,
    112,8,0,0,165,8,0,0,88,0,0,0,133,0,0,0,187,0,0,0,137,1,0,0,241,1,0,0,24,2,0,0,
    55,2,0,0,194,4,0,0,7,5,0,0,81,5,0,0,122,5,0,0,154,5,0,0,230,5,0,0,90,6,0,0,
    184,6,0,0,60,7,0,0,134,7,0,0,192,7,0,0,16,0,0,0,20,0,0,0,14,0,0,0,0,3,0,0);

  begin with Image do begin
    Name := 'bmpGrafic'; Path := Name+'.pas';
    Pool := 14; Procs := 22; Code := Procs;
    Multi := 2; Extra := 788;
    Globals := 33; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 565;
    Imports[1].Target := 846;
    Imports[2].Target := 843;
    Imports[3].Target := 844;
    Imports[4].Target := 854;
    Imports[5].Target := 559;
    Imports[6].Target := 847;
    Imports[7].Target := 852;
    Imports[8].Target := 858;
    Imports[9].Target := 55;
    Imports[10].Target := 556;
  end end;

procedure Run563(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B88, B99, B109, B132;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      88: goto B88;
      99: goto B99;
      109: goto B109;
      132: goto B132;
    else D.Trap('invalid continuation') end;
  B88:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(6)];
    v5 := Ord(v3 >= v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(7)];
    v8 := Ord(v6 <= v7);
    v9 := v5 and (v8);
    D.ResultWord(v9);
    begin D.Step(99); goto B99 end;
  B99:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 >= v2);
    v4 := D.Argument();
    v5 := v4 and (v3);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(9)];
    v8 := Ord(v6 <= v7);
    v9 := v5 and (v8);
    if v9=0 then begin D.Step(132); goto B132 end else begin D.Step(109); goto B109 end;
  B109:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(8)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Global(10)];
    v8 := LongInt(Int64(v6) * (v7));
    v9 := LongInt(Int64(v3) + (v8));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Global(4)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := SarLongInt(v11,5 and 31);
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := v14 and (31);
    if (v15<0) or (v15>31) then D.Trap('range');
    v16 := D.Check(v13);
    if Cardinal(v15)>31 then D.Trap('set element');
    D.Words[v16] := D.Words[v16] or (1 shl v15);
    begin D.Step(132); goto B132 end;
  B132:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B133, B142, B147, B164, B185;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      133: goto B133;
      142: goto B142;
      147: goto B147;
      164: goto B164;
      185: goto B185;
    else D.Trap('invalid continuation') end;
  B133:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and (1);
    if v4=0 then begin D.Step(185); goto B185 end else begin D.Step(142); goto B142 end;
  B142:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(185); goto B185 end else begin D.Step(147); goto B147 end;
  B147:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v1 >= v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(7)];
    v6 := Ord(v4 <= v5);
    v7 := v3 and (v6);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Global(8)];
    v10 := Ord(v8 >= v9);
    v11 := v7 and (v10);
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Global(9)];
    v14 := Ord(v12 <= v13);
    v15 := v11 and (v14);
    if v15=0 then begin D.Step(185); goto B185 end else begin D.Step(164); goto B164 end;
  B164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(8)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Global(10)];
    v8 := LongInt(Int64(v6) * (v7));
    v9 := LongInt(Int64(v3) + (v8));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := v9 and (31);
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := SarLongInt(v12,5 and 31);
    v14 := D.Words[D.Check(Int64(v11)+(v13))];
    v15 := Ord((Cardinal(v10)<32) and Odd(Cardinal(v14) shr (v10 and 31)));
    D.ResultWord(v15);
    D.ReturnFrame();
    Exit;
  B185:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B187, B195, B200, B205, B206, B211, B216, B221, B226, B231, B236, B237, B242, B247, B252, B279, B284, B289, B294, B295, B300, B305, B308, B317, B326, B331, B336, B341, B346, B351, B352, B357, B362, B365, B374, B383, B388;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      187: goto B187;
      195: goto B195;
      200: goto B200;
      205: goto B205;
      206: goto B206;
      211: goto B211;
      216: goto B216;
      221: goto B221;
      226: goto B226;
      231: goto B231;
      236: goto B236;
      237: goto B237;
      242: goto B242;
      247: goto B247;
      252: goto B252;
      279: goto B279;
      284: goto B284;
      289: goto B289;
      294: goto B294;
      295: goto B295;
      300: goto B300;
      305: goto B305;
      308: goto B308;
      317: goto B317;
      326: goto B326;
      331: goto B331;
      336: goto B336;
      341: goto B341;
      346: goto B346;
      351: goto B351;
      352: goto B352;
      357: goto B357;
      362: goto B362;
      365: goto B365;
      374: goto B374;
      383: goto B383;
      388: goto B388;
    else D.Trap('invalid continuation') end;
  B187:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(221); goto B221 end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 200;
    D.IndirectCall();
    Exit;
  B200:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(206); goto B206 end else begin D.Step(205); goto B205 end;
  B205:
    D.ReturnFrame();
    Exit;
  B206:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(216); goto B216 end else begin D.Step(211); goto B211 end;
  B211:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(195); goto B195 end;
  B216:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(195); goto B195 end;
  B221:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(252); goto B252 end else begin D.Step(226); goto B226 end;
  B226:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 231;
    D.IndirectCall();
    Exit;
  B231:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(237); goto B237 end else begin D.Step(236); goto B236 end;
  B236:
    D.ReturnFrame();
    Exit;
  B237:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(247); goto B247 end else begin D.Step(242); goto B242 end;
  B242:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(226); goto B226 end;
  B247:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(226); goto B226 end;
  B252:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := Abs(v7);
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := Abs(v9);
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := SarLongInt(v11,1 and 31);
    D.Words[D.Check(D.Frame^+10)] := v12;
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := SarLongInt(v13,1 and 31);
    D.Words[D.Check(D.Frame^+11)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(336); goto B336 end else begin D.Step(279); goto B279 end;
  B279:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 284;
    D.IndirectCall();
    Exit;
  B284:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(295); goto B295 end else begin D.Step(289); goto B289 end;
  B289:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 294;
    D.IndirectCall();
    Exit;
  B294:
    D.ReturnFrame();
    Exit;
  B295:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(305); goto B305 end else begin D.Step(300); goto B300 end;
  B300:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(308); goto B308 end;
  B305:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(308); goto B308 end;
  B308:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(279); goto B279 end else begin D.Step(317); goto B317 end;
  B317:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(331); goto B331 end else begin D.Step(326); goto B326 end;
  B326:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(279); goto B279 end;
  B331:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(279); goto B279 end;
  B336:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 341;
    D.IndirectCall();
    Exit;
  B341:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(352); goto B352 end else begin D.Step(346); goto B346 end;
  B346:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 351;
    D.IndirectCall();
    Exit;
  B351:
    D.ReturnFrame();
    Exit;
  B352:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(362); goto B362 end else begin D.Step(357); goto B357 end;
  B357:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(365); goto B365 end;
  B362:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(365); goto B365 end;
  B365:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(336); goto B336 end else begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+13)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(388); goto B388 end else begin D.Step(383); goto B383 end;
  B383:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(336); goto B336 end;
  B388:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(336); goto B336 end;
  end;
  procedure Routine7;
  label B393, B400, B404, B419, B430, B441, B460, B469, B478, B487, B496;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      393: goto B393;
      400: goto B400;
      404: goto B404;
      419: goto B419;
      430: goto B430;
      441: goto B441;
      460: goto B460;
      469: goto B469;
      478: goto B478;
      487: goto B487;
      496: goto B496;
    else D.Trap('invalid continuation') end;
  B393:
    D.SaveValues();
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 11;
    begin D.Step(400); goto B400 end;
  B400:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 7;
    begin D.Step(404); goto B404 end;
  B404:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>11) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v6) shr (v1 and 31)));
    if v7=0 then begin D.Step(478); goto B478 end else begin D.Step(419); goto B419 end;
  B419:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(478); goto B478 end else begin D.Step(430); goto B430 end;
  B430:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(469); goto B469 end else begin D.Step(441); goto B441 end;
  B441:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := LongInt(Int64(11) - (v10));
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v11) * (v12));
    v14 := LongInt(Int64(v9) + (v13));
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := LongInt(Int64(v14) + (v15));
    D.ResultWord(v8);
    D.ResultWord(v16);
    PC := 460;
    D.IndirectCall();
    Exit;
  B460:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(441); goto B441 end else begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(430); goto B430 end else begin D.Step(478); goto B478 end;
  B478:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(404); goto B404 end else begin D.Step(487); goto B487 end;
  B487:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(400); goto B400 end else begin D.Step(496); goto B496 end;
  B496:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B497, B504, B509, B516, B525, B535;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      497: goto B497;
      504: goto B504;
      509: goto B509;
      516: goto B516;
      525: goto B525;
      535: goto B535;
    else D.Trap('invalid continuation') end;
  B497:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(504); goto B504 end;
  B504:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(535); goto B535 end else begin D.Step(509); goto B509 end;
  B509:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(535); goto B535 end else begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v6);
    PC := 525;
    D.Enter(7,D.Frame^);
    Exit;
  B525:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],20);
    v2 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(504); goto B504 end;
  B535:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B536, B544, B546, B550, B565;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      536: goto B536;
      544: goto B544;
      546: goto B546;
      550: goto B550;
      565: goto B565;
    else D.Trap('invalid continuation') end;
  B536:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 2);
    if v3=0 then begin D.Step(546); goto B546 end else begin D.Step(544); goto B544 end;
  B544:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B546:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(550); goto B550 end;
  B550:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v5,v6,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 >= v8);
    if v9=0 then begin D.Step(550); goto B550 end else begin D.Step(565); goto B565 end;
  B565:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B567, B595, B611, B616, B622, B627, B633, B669, B706, B707, B762, B780, B796, B834, B837, B841, B844, B849, B854, B870, B876, B892, B898, B904, B920, B926, B932, B948, B954, B972, B977, B982, B998, B1004, B1020, B1026, B1032, B1048, B1054, B1060, B1076, B1082, B1100, B1113, B1117, B1123, B1129, B1136, B1141, B1152, B1165, B1174, B1176, B1183, B1185, B1192, B1204, B1217;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39: LongInt;
  begin
    case PC of
      567: goto B567;
      595: goto B595;
      611: goto B611;
      616: goto B616;
      622: goto B622;
      627: goto B627;
      633: goto B633;
      669: goto B669;
      706: goto B706;
      707: goto B707;
      762: goto B762;
      780: goto B780;
      796: goto B796;
      834: goto B834;
      837: goto B837;
      841: goto B841;
      844: goto B844;
      849: goto B849;
      854: goto B854;
      870: goto B870;
      876: goto B876;
      892: goto B892;
      898: goto B898;
      904: goto B904;
      920: goto B920;
      926: goto B926;
      932: goto B932;
      948: goto B948;
      954: goto B954;
      972: goto B972;
      977: goto B977;
      982: goto B982;
      998: goto B998;
      1004: goto B1004;
      1020: goto B1020;
      1026: goto B1026;
      1032: goto B1032;
      1048: goto B1048;
      1054: goto B1054;
      1060: goto B1060;
      1076: goto B1076;
      1082: goto B1082;
      1100: goto B1100;
      1113: goto B1113;
      1117: goto B1117;
      1123: goto B1123;
      1129: goto B1129;
      1136: goto B1136;
      1141: goto B1141;
      1152: goto B1152;
      1165: goto B1165;
      1174: goto B1174;
      1176: goto B1176;
      1183: goto B1183;
      1185: goto B1185;
      1192: goto B1192;
      1204: goto B1204;
      1217: goto B1217;
    else D.Trap('invalid continuation') end;
  B567:
    D.Reserve(24);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(6),3);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.ExternalWord(D.Target(6),5);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.ExternalWord(D.Target(6),6);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := Ord(v7 < v8);
    if v9=0 then begin D.Step(611); goto B611 end else begin D.Step(595); goto B595 end;
  B595:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+25)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+24)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+25)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+24)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(611); goto B611 end;
  B611:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(622); goto B622 end else begin D.Step(616); goto B616 end;
  B616:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(707); goto B707 end;
  B622:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(633); goto B633 end else begin D.Step(627); goto B627 end;
  B627:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(707); goto B707 end;
  B633:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) * (v1));
    v3 := RealBits(v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v6) * (v9));
    v11 := RealBits(v10);
    v12 := RealBits(RealValue(v3) * RealValue(v11));
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := LongInt(Int64(v13) - (v14));
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := LongInt(Int64(v16) - (v17));
    v19 := LongInt(Int64(v15) * (v18));
    v20 := D.Words[D.Check(D.Frame^+8)];
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := LongInt(Int64(v20) - (v21));
    v23 := D.Words[D.Check(D.Frame^+8)];
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := LongInt(Int64(v23) - (v24));
    v26 := LongInt(Int64(v22) * (v25));
    v27 := LongInt(Int64(v19) + (v26));
    v28 := RealBits(v27);
    if RealValue(v28)=0 then D.Trap('real division by zero');
    v29 := RealBits(RealValue(v12) / RealValue(v28));
    v30 := Trunc(RealValue(v29));
    D.ResultWord(v30);
    PC := 669;
    D.Enter(9,D.Frame^);
    Exit;
  B669:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) * (v2));
    v4 := RealBits(v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v7) * (v10));
    v12 := RealBits(v11);
    v13 := RealBits(RealValue(v4) * RealValue(v12));
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := LongInt(Int64(v14) - (v15));
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := LongInt(Int64(v17) - (v18));
    v20 := LongInt(Int64(v16) * (v19));
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := LongInt(Int64(v21) - (v22));
    v24 := D.Words[D.Check(D.Frame^+8)];
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := LongInt(Int64(v24) - (v25));
    v27 := LongInt(Int64(v23) * (v26));
    v28 := LongInt(Int64(v20) + (v27));
    v29 := RealBits(v28);
    if RealValue(v29)=0 then D.Trap('real division by zero');
    v30 := RealBits(RealValue(v13) / RealValue(v29));
    v31 := Trunc(RealValue(v30));
    D.ResultWord(v31);
    PC := 706;
    D.Enter(9,D.Frame^);
    Exit;
  B706:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(707); goto B707 end;
  B707:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(13)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Global(13)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v4,v5,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(13)];
    if v8=0 then D.Trap('division by zero');
    v9 := KronosDivide(v7,v8,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(13)];
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v10,v11,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Global(13)];
    v15 := SarLongInt(v14,1 and 31);
    v16 := LongInt(Int64(v13) + (v15));
    v17 := D.Words[D.Global(13)];
    if v17=0 then D.Trap('division by zero');
    v18 := KronosDivide(v16,v17,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v18;
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Global(13)];
    v21 := SarLongInt(v20,1 and 31);
    v22 := LongInt(Int64(v19) + (v21));
    v23 := D.Words[D.Global(13)];
    if v23=0 then D.Trap('division by zero');
    v24 := KronosDivide(v22,v23,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v24;
    v25 := D.Words[D.Check(D.Frame^+9)];
    v26 := D.Words[D.Global(13)];
    v27 := SarLongInt(v26,1 and 31);
    v28 := LongInt(Int64(v25) + (v27));
    v29 := D.Words[D.Global(13)];
    if v29=0 then D.Trap('division by zero');
    v30 := KronosDivide(v28,v29,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v30;
    v31 := D.Words[D.Check(D.Frame^+7)];
    v32 := D.Words[D.Check(D.Frame^+9)];
    v33 := LongInt(Int64(v31) - (v32));
    D.Words[D.Check(D.Frame^+18)] := v33;
    v34 := D.Words[D.Check(D.Frame^+8)];
    v35 := D.Words[D.Check(D.Frame^+9)];
    v36 := LongInt(Int64(v34) + (v35));
    D.Words[D.Check(D.Frame^+19)] := v36;
    v37 := D.Words[D.Check(D.Frame^+6)];
    v38 := D.Words[D.Check(D.Frame^+5)];
    v39 := Ord(v37 > v38);
    if v39=0 then begin D.Step(780); goto B780 end else begin D.Step(762); goto B762 end;
  B762:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := LongInt(Int64(v7) - (v8));
    D.Words[D.Check(D.Frame^+14)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(D.Frame^+15)] := v12;
    begin D.Step(796); goto B796 end;
  B780:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+14)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(D.Frame^+15)] := v12;
    begin D.Step(796); goto B796 end;
  B796:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+20)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+21)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+22)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(D.Frame^+23)] := v12;
    v13 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(D.Frame^+25)] := v13;
    v14 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(D.Frame^+25)] := v14;
    v15 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(D.Frame^+26)] := v15;
    v16 := Ord(v14 <= v15);
    if v16=0 then begin D.Step(1217); goto B1217 end else begin D.Step(834); goto B834 end;
  B834:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(841); goto B841 end end else begin D.Step(837); goto B837 end;
  B837:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := v1 and (1);
    D.ResultWord(v2);
    begin D.Step(841); goto B841 end;
  B841:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1204); goto B1204 end else begin D.Step(844); goto B844 end;
  B844:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(898); goto B898 end else begin D.Step(849); goto B849 end;
  B849:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(876); goto B876 end else begin D.Step(854); goto B854 end;
  B854:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) * (v2));
    v4 := D.Words[D.Check(D.Frame^+25)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+25)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v6) * (v9));
    v11 := LongInt(Int64(v3) - (v10));
    D.ResultWord(v11);
    PC := 870;
    D.Enter(9,D.Frame^);
    Exit;
  B870:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+16)] := v4;
    begin D.Step(972); goto B972 end;
  B876:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) * (v2));
    v4 := D.Words[D.Check(D.Frame^+25)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+25)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v6) * (v9));
    v11 := LongInt(Int64(v3) - (v10));
    D.ResultWord(v11);
    PC := 892;
    D.Enter(9,D.Frame^);
    Exit;
  B892:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+16)] := v4;
    begin D.Step(972); goto B972 end;
  B898:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(926); goto B926 end else begin D.Step(904); goto B904 end;
  B904:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) * (v2));
    v4 := D.Words[D.Check(D.Frame^+25)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+25)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v6) * (v9));
    v11 := LongInt(Int64(v3) - (v10));
    D.ResultWord(v11);
    PC := 920;
    D.Enter(9,D.Frame^);
    Exit;
  B920:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+16)] := v4;
    begin D.Step(972); goto B972 end;
  B926:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(954); goto B954 end else begin D.Step(932); goto B932 end;
  B932:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) * (v2));
    v4 := D.Words[D.Check(D.Frame^+25)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+25)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v6) * (v9));
    v11 := LongInt(Int64(v3) - (v10));
    D.ResultWord(v11);
    PC := 948;
    D.Enter(9,D.Frame^);
    Exit;
  B948:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+16)] := v4;
    begin D.Step(972); goto B972 end;
  B954:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+25)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v6) * (v9));
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := LongInt(Int64(v11) - (v12));
    if v13=0 then D.Trap('division by zero');
    v14 := KronosDivide(v10,v13,kdDiv);
    v15 := LongInt(Int64(v3) + (v14));
    D.Words[D.Check(D.Frame^+16)] := v15;
    begin D.Step(972); goto B972 end;
  B972:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1026); goto B1026 end else begin D.Step(977); goto B977 end;
  B977:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1004); goto B1004 end else begin D.Step(982); goto B982 end;
  B982:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) * (v2));
    v4 := D.Words[D.Check(D.Frame^+25)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+25)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v6) * (v9));
    v11 := LongInt(Int64(v3) - (v10));
    D.ResultWord(v11);
    PC := 998;
    D.Enter(9,D.Frame^);
    Exit;
  B998:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+17)] := v4;
    begin D.Step(1100); goto B1100 end;
  B1004:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) * (v2));
    v4 := D.Words[D.Check(D.Frame^+25)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+25)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v6) * (v9));
    v11 := LongInt(Int64(v3) - (v10));
    D.ResultWord(v11);
    PC := 1020;
    D.Enter(9,D.Frame^);
    Exit;
  B1020:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+17)] := v4;
    begin D.Step(1100); goto B1100 end;
  B1026:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1054); goto B1054 end else begin D.Step(1032); goto B1032 end;
  B1032:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) * (v2));
    v4 := D.Words[D.Check(D.Frame^+25)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+25)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v6) * (v9));
    v11 := LongInt(Int64(v3) - (v10));
    D.ResultWord(v11);
    PC := 1048;
    D.Enter(9,D.Frame^);
    Exit;
  B1048:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+17)] := v4;
    begin D.Step(1100); goto B1100 end;
  B1054:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1082); goto B1082 end else begin D.Step(1060); goto B1060 end;
  B1060:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) * (v2));
    v4 := D.Words[D.Check(D.Frame^+25)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+25)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v6) * (v9));
    v11 := LongInt(Int64(v3) - (v10));
    D.ResultWord(v11);
    PC := 1076;
    D.Enter(9,D.Frame^);
    Exit;
  B1076:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+17)] := v4;
    begin D.Step(1100); goto B1100 end;
  B1082:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+25)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v6) * (v9));
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := LongInt(Int64(v11) - (v12));
    if v13=0 then D.Trap('division by zero');
    v14 := KronosDivide(v10,v13,kdDiv);
    v15 := LongInt(Int64(v3) + (v14));
    D.Words[D.Check(D.Frame^+17)] := v15;
    begin D.Step(1100); goto B1100 end;
  B1100:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+24)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(D.Frame^+27)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1204); goto B1204 end else begin D.Step(1113); goto B1113 end;
  B1113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1117); goto B1117 end;
  B1117:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1123); goto B1123 end;
  B1123:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1129); goto B1129 end;
  B1129:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := D.Words[D.Check(D.Frame^+25)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1136;
    D.IndirectCall();
    Exit;
  B1136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1192); goto B1192 end else begin D.Step(1141); goto B1141 end;
  B1141:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(D.Frame^+25)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := v3 and (3);
    v5 := Ord(v4 = 1);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1183); goto B1183 end end else begin D.Step(1152); goto B1152 end;
  B1152:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := v1 and (3);
    v3 := D.Words[D.Check(D.Frame^+25)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := v4 and (3);
    v6 := Ord(v2 = v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1183); goto B1183 end end else begin D.Step(1165); goto B1165 end;
  B1165:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+25)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1174;
    D.Enter(5,D.Frame^);
    Exit;
  B1174:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1183); goto B1183 end end else begin D.Step(1176); goto B1176 end;
  B1176:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(D.Frame^+25)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1183;
    D.Enter(5,D.Frame^);
    Exit;
  B1183:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1192); goto B1192 end else begin D.Step(1185); goto B1185 end;
  B1185:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := D.Words[D.Check(D.Frame^+25)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1192;
    D.IndirectCall();
    Exit;
  B1192:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+24)] := v2;
    v3 := D.Words[D.Check(D.Frame^+27)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1113); goto B1113 end else begin D.Step(1204); goto B1204 end;
  B1204:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+25)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(834); goto B834 end else begin D.Step(1217); goto B1217 end;
  B1217:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1218, B1225, B1228, B1239, B1241, B1255, B1261, B1267, B1275, B1278, B1281, B1283, B1286;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1218: goto B1218;
      1225: goto B1225;
      1228: goto B1228;
      1239: goto B1239;
      1241: goto B1241;
      1255: goto B1255;
      1261: goto B1261;
      1267: goto B1267;
      1275: goto B1275;
      1278: goto B1278;
      1281: goto B1281;
      1283: goto B1283;
      1286: goto B1286;
    else D.Trap('invalid continuation') end;
  B1218:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1225;
    D.Invoke(D.Target(1),1);
    Exit;
  B1225:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1286); goto B1286 end else begin D.Step(1228); goto B1228 end;
  B1228:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 1239;
    D.Invoke(D.Target(3),1);
    Exit;
  B1239:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1286); goto B1286 end else begin D.Step(1241); goto B1241 end;
  B1241:
    v1 := D.Pool()+3;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1255;
    D.Invoke(D.Target(5),1);
    Exit;
  B1255:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1261;
    D.Invoke(D.Target(6),2);
    Exit;
  B1261:
    v1 := D.ExternalWord(D.Target(6),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1283); goto B1283 end else begin D.Step(1267); goto B1267 end;
  B1267:
    v1 := D.Words[D.Global(17)];
    v2 := D.ExternalWord(D.Target(6),8);
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1278); goto B1278 end else begin D.Step(1275); goto B1275 end;
  B1275:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 1278;
    D.Enter(10,D.Frame^);
    Exit;
  B1278:
    PC := 1281;
    D.Invoke(D.Target(6),3);
    Exit;
  B1281:
    begin D.Step(1261); goto B1261 end;
  B1283:
    PC := 1286;
    D.Invoke(D.Target(5),7);
    Exit;
  B1286:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1287, B1298, B1319, B1324, B1333, B1346, B1351, B1360;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1287: goto B1287;
      1298: goto B1298;
      1319: goto B1319;
      1324: goto B1324;
      1333: goto B1333;
      1346: goto B1346;
      1351: goto B1351;
      1360: goto B1360;
    else D.Trap('invalid continuation') end;
  B1287:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1298;
    D.Invoke(D.Target(6),1);
    Exit;
  B1298:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(13)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(13)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v4,v5,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) - (10));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (10));
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := Ord(v8 <= v10);
    if v11=0 then begin D.Step(1333); goto B1333 end else begin D.Step(1319); goto B1319 end;
  B1319:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1324;
    D.IndirectCall();
    Exit;
  B1324:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1319); goto B1319 end else begin D.Step(1333); goto B1333 end;
  B1333:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (10));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (10));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(1360); goto B1360 end else begin D.Step(1346); goto B1346 end;
  B1346:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1351;
    D.IndirectCall();
    Exit;
  B1351:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1346); goto B1346 end else begin D.Step(1360); goto B1360 end;
  B1360:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1361, B1383, B1392, B1401;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1361: goto B1361;
      1383: goto B1383;
      1392: goto B1392;
      1401: goto B1401;
    else D.Trap('invalid continuation') end;
  B1361:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(13)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(13)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v4,v5,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Global(13)];
    if v8=0 then D.Trap('division by zero');
    v9 := KronosDivide(v7,v8,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Global(13)];
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v10,v11,kdDiv);
    D.Words[D.Check(D.Frame^+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 1383;
    D.Enter(6,D.Frame^);
    Exit;
  B1383:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1392;
    D.Enter(6,D.Frame^);
    Exit;
  B1392:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1401;
    D.Enter(6,D.Frame^);
    Exit;
  B1401:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1402, B1407, B1410, B1417, B1424, B1433;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1402: goto B1402;
      1407: goto B1407;
      1410: goto B1410;
      1417: goto B1417;
      1424: goto B1424;
      1433: goto B1433;
    else D.Trap('invalid continuation') end;
  B1402:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1407;
    D.Invoke(D.Target(1),1);
    Exit;
  B1407:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1433); goto B1433 end else begin D.Step(1410); goto B1410 end;
  B1410:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1424); goto B1424 end else begin D.Step(1417); goto B1417 end;
  B1417:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Token(0,13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1424;
    D.Invoke(D.Target(11),2);
    Exit;
  B1424:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,12);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1433;
    D.Invoke(D.Target(1),9);
    Exit;
  B1433:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1434, B1451, B1454, B1466, B1478, B1490, B1502, B1506, B1509;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1434: goto B1434;
      1451: goto B1451;
      1454: goto B1454;
      1466: goto B1466;
      1478: goto B1478;
      1490: goto B1490;
      1502: goto B1502;
      1506: goto B1506;
      1509: goto B1509;
    else D.Trap('invalid continuation') end;
  B1434:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+5;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Global(20)];
    v5 := v4 and (3);
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(1502); goto B1502 end else begin D.Step(1451); goto B1451 end;
  B1451:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1454:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(19)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(1506); goto B1506 end;
  B1466:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(19)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(1506); goto B1506 end;
  B1478:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(19)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(1506); goto B1506 end;
  B1490:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(19)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(1506); goto B1506 end;
  B1502:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1506:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1509;
    D.Enter(4,D.Frame^);
    Exit;
  B1509:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1510, B1531, B1555, B1568, B1581, B1594, B1599, B1612, B1625;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1510: goto B1510;
      1531: goto B1531;
      1555: goto B1555;
      1568: goto B1568;
      1581: goto B1581;
      1594: goto B1594;
      1599: goto B1599;
      1612: goto B1612;
      1625: goto B1625;
    else D.Trap('invalid continuation') end;
  B1510:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := LongInt(Int64(v4) + (3));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1531;
    D.Invoke(D.Target(1),11);
    Exit;
  B1531:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(13)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Global(13)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v6,v7,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) - (8));
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := LongInt(Int64(v11) - (8));
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := LongInt(Int64(v13) + (8));
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := LongInt(Int64(v15) - (8));
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(v16);
    PC := 1555;
    D.Enter(6,D.Frame^);
    Exit;
  B1555:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) - (8));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (8));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1568;
    D.Enter(6,D.Frame^);
    Exit;
  B1568:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) - (8));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (8));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1581;
    D.Enter(6,D.Frame^);
    Exit;
  B1581:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (8));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) - (8));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) - (8));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1594;
    D.Enter(6,D.Frame^);
    Exit;
  B1594:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1625); goto B1625 end else begin D.Step(1599); goto B1599 end;
  B1599:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (8));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) - (8));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (8));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1612;
    D.Enter(6,D.Frame^);
    Exit;
  B1612:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (8));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) - (8));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1625;
    D.Enter(6,D.Frame^);
    Exit;
  B1625:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1626, B1635, B1639, B1640, B1667, B1681, B1695, B1703, B1712, B1719;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1626: goto B1626;
      1635: goto B1635;
      1639: goto B1639;
      1640: goto B1640;
      1667: goto B1667;
      1681: goto B1681;
      1695: goto B1695;
      1703: goto B1703;
      1712: goto B1712;
      1719: goto B1719;
    else D.Trap('invalid continuation') end;
  B1626:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1635;
    D.Invoke(D.Target(1),1);
    Exit;
  B1635:
    v1 := D.Argument();
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(1640); goto B1640 end else begin D.Step(1639); goto B1639 end;
  B1639:
    D.ReturnFrame();
    Exit;
  B1640:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(13)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.Words[D.Global(18)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Global(13)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v6,v7,kdDiv);
    D.Words[D.Global(19)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.Words[D.Global(20)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := D.Words[D.Global(13)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v14,v15,kdDiv);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v16);
    D.ResultWord(0);
    PC := 1667;
    D.Enter(6,D.Frame^);
    Exit;
  B1667:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(13)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Global(13)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v6,v7,kdDiv);
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := D.Words[D.Global(13)];
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v10,v11,kdDiv);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 1681;
    D.Enter(6,D.Frame^);
    Exit;
  B1681:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(13)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Global(13)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v6,v7,kdDiv);
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := D.Words[D.Global(13)];
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v10,v11,kdDiv);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(v12);
    PC := 1695;
    D.Enter(6,D.Frame^);
    Exit;
  B1695:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Global(13)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1703;
    D.Enter(6,D.Frame^);
    Exit;
  B1703:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Token(0,16);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1712;
    D.Invoke(D.Target(1),9);
    Exit;
  B1712:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(10);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1719;
    D.Enter(8,D.Frame^);
    Exit;
  B1719:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1720, B1755, B1779, B1785, B1793, B1799, B1808, B1814, B1825, B1828, B1835, B1841, B1845, B1851;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1720: goto B1720;
      1755: goto B1755;
      1779: goto B1779;
      1785: goto B1785;
      1793: goto B1793;
      1799: goto B1799;
      1808: goto B1808;
      1814: goto B1814;
      1825: goto B1825;
      1828: goto B1828;
      1835: goto B1835;
      1841: goto B1841;
      1845: goto B1845;
      1851: goto B1851;
    else D.Trap('invalid continuation') end;
  B1720:
    D.Reserve(4);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 31;
    v6 := D.Pool()+9;
    D.ResultWord(v6);
    D.ResultWord(6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Global(12)];
    v9 := LongInt(Int64(v8) + (11));
    D.Words[D.Check(Int64(v7)+0)] := v9;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 1755;
    D.Invoke(D.Target(10),1);
    Exit;
  B1755:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Check(D.Frame^+5);
    D.ResultWord(v11);
    PC := 1779;
    D.Invoke(D.Target(9),3);
    Exit;
  B1779:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1785;
    D.Invoke(D.Target(9),13);
    Exit;
  B1785:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(20);
    PC := 1793;
    D.Invoke(D.Target(9),12);
    Exit;
  B1793:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1799;
    D.Invoke(D.Target(9),13);
    Exit;
  B1799:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1808;
    D.Invoke(D.Target(9),12);
    Exit;
  B1808:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1814;
    D.Invoke(D.Target(9),13);
    Exit;
  B1814:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(4096) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1825;
    D.Invoke(D.Target(9),10);
    Exit;
  B1825:
    PC := 1828;
    D.Invoke(D.Target(9),1);
    Exit;
  B1828:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 1835;
    D.Invoke(D.Target(9),6);
    Exit;
  B1835:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1841;
    D.Invoke(D.Target(9),13);
    Exit;
  B1841:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1845;
    D.Invoke(D.Target(9),2);
    Exit;
  B1845:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1851;
    D.Invoke(D.Target(9),13);
    Exit;
  B1851:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1852, B1868, B1879, B1892, B1896, B1908, B1917, B1919, B1925;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1852: goto B1852;
      1868: goto B1868;
      1879: goto B1879;
      1892: goto B1892;
      1896: goto B1896;
      1908: goto B1908;
      1917: goto B1917;
      1919: goto B1919;
      1925: goto B1925;
    else D.Trap('invalid continuation') end;
  B1852:
    D.Reserve(3);
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := SarLongInt(v3,5 and 31);
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Global(5)] := v5;
    v6 := D.Global(4);
    v7 := D.Words[D.Global(5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1868;
    D.Invoke(D.Target(7),1);
    Exit;
  B1868:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1892); goto B1892 end else begin D.Step(1879); goto B1879 end;
  B1879:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1879); goto B1879 end else begin D.Step(1892); goto B1892 end;
  B1892:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(1896); goto B1896 end;
  B1896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Global(12)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Token(0,11);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1908;
    D.Invoke(D.Target(1),9);
    Exit;
  B1908:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1896); goto B1896 end else begin D.Step(1917); goto B1917 end;
  B1917:
    PC := 1919;
    D.Enter(18,D.Frame^);
    Exit;
  B1919:
    v1 := D.Global(4);
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1925;
    D.Invoke(D.Target(7),3);
    Exit;
  B1925:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1926, B1942, B1953, B1966, B1975, B1977, B1983;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1926: goto B1926;
      1942: goto B1942;
      1953: goto B1953;
      1966: goto B1966;
      1975: goto B1975;
      1977: goto B1977;
      1983: goto B1983;
    else D.Trap('invalid continuation') end;
  B1926:
    D.Reserve(2);
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := SarLongInt(v3,5 and 31);
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Global(5)] := v5;
    v6 := D.Global(4);
    v7 := D.Words[D.Global(5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1942;
    D.Invoke(D.Target(7),1);
    Exit;
  B1942:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1966); goto B1966 end else begin D.Step(1953); goto B1953 end;
  B1953:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1953); goto B1953 end else begin D.Step(1966); goto B1966 end;
  B1966:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1975;
    D.Invoke(D.Target(1),9);
    Exit;
  B1975:
    PC := 1977;
    D.Enter(18,D.Frame^);
    Exit;
  B1977:
    v1 := D.Global(4);
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1983;
    D.Invoke(D.Target(7),3);
    Exit;
  B1983:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1984, B2000, B2011, B2024, B2033, B2050, B2064, B2078, B2086, B2088, B2094;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1984: goto B1984;
      2000: goto B2000;
      2011: goto B2011;
      2024: goto B2024;
      2033: goto B2033;
      2050: goto B2050;
      2064: goto B2064;
      2078: goto B2078;
      2086: goto B2086;
      2088: goto B2088;
      2094: goto B2094;
    else D.Trap('invalid continuation') end;
  B1984:
    D.Reserve(2);
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := SarLongInt(v3,5 and 31);
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Global(5)] := v5;
    v6 := D.Global(4);
    v7 := D.Words[D.Global(5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2000;
    D.Invoke(D.Target(7),1);
    Exit;
  B2000:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2024); goto B2024 end else begin D.Step(2011); goto B2011 end;
  B2011:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2011); goto B2011 end else begin D.Step(2024); goto B2024 end;
  B2024:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,17);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2033;
    D.Invoke(D.Target(1),9);
    Exit;
  B2033:
    D.Words[D.Global(18)] := 0;
    D.Words[D.Global(19)] := 0;
    D.Words[D.Global(20)] := 0;
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(13)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 2050;
    D.Enter(6,D.Frame^);
    Exit;
  B2050:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(13)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    v5 := D.Words[D.Global(12)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Global(13)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v6,v7,kdDiv);
    v9 := D.Words[D.Global(12)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := D.Words[D.Global(13)];
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v10,v11,kdDiv);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 2064;
    D.Enter(6,D.Frame^);
    Exit;
  B2064:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(13)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    v5 := D.Words[D.Global(12)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Global(13)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v6,v7,kdDiv);
    v9 := D.Words[D.Global(12)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := D.Words[D.Global(13)];
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v10,v11,kdDiv);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(v12);
    PC := 2078;
    D.Enter(6,D.Frame^);
    Exit;
  B2078:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Global(13)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2086;
    D.Enter(6,D.Frame^);
    Exit;
  B2086:
    PC := 2088;
    D.Enter(18,D.Frame^);
    Exit;
  B2088:
    v1 := D.Global(4);
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2094;
    D.Invoke(D.Target(7),3);
    Exit;
  B2094:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B2095, B2157, B2159;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      2095: goto B2095;
      2157: goto B2157;
      2159: goto B2159;
    else D.Trap('invalid continuation') end;
  B2095:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(13)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Global(13)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v9,v10,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := D.Words[D.Global(13)];
    if v14=0 then D.Trap('division by zero');
    v15 := KronosDivide(v13,v14,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v15;
    D.Words[D.Global(8)] := 0;
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := LongInt(Int64(v16) - (1));
    D.Words[D.Global(9)] := v17;
    D.Words[D.Global(6)] := 0;
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := LongInt(Int64(v18) - (1));
    D.Words[D.Global(7)] := v19;
    v20 := D.Words[D.Global(6)];
    v21 := LongInt(Int64(v19) - (v20));
    v22 := LongInt(Int64(v21) + (1));
    D.Words[D.Global(10)] := v22;
    v23 := D.Words[D.Global(9)];
    v24 := D.Words[D.Global(8)];
    v25 := LongInt(Int64(v23) - (v24));
    v26 := LongInt(Int64(v25) + (1));
    D.Words[D.Global(11)] := v26;
    v27 := D.Token(0,4);
    D.Words[D.Global(15)] := v27;
    v28 := D.Words[D.Global(16)];
    v29 := D.Words[D.Check(D.Frame^+5)];
    v30 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v28);
    D.ResultWord(79);
    D.ResultWord(v29);
    D.ResultWord(v30);
    PC := 2157;
    D.Invoke(D.Target(4),3);
    Exit;
  B2157:
    PC := 2159;
    D.Enter(19,D.Frame^);
    Exit;
  B2159:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B2160, B2212;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      2160: goto B2160;
      2212: goto B2212;
    else D.Trap('invalid continuation') end;
  B2160:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Global(13)];
    if v8=0 then D.Trap('division by zero');
    v9 := KronosDivide(v7,v8,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := D.Words[D.Global(13)];
    if v12=0 then D.Trap('division by zero');
    v13 := KronosDivide(v11,v12,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v13;
    D.Words[D.Global(8)] := 0;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := LongInt(Int64(v14) - (1));
    D.Words[D.Global(9)] := v15;
    D.Words[D.Global(6)] := 0;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := LongInt(Int64(v16) - (1));
    D.Words[D.Global(7)] := v17;
    v18 := D.Words[D.Global(6)];
    v19 := LongInt(Int64(v17) - (v18));
    v20 := LongInt(Int64(v19) + (1));
    D.Words[D.Global(10)] := v20;
    v21 := D.Words[D.Global(9)];
    v22 := D.Words[D.Global(8)];
    v23 := LongInt(Int64(v21) - (v22));
    v24 := LongInt(Int64(v23) + (1));
    D.Words[D.Global(11)] := v24;
    v25 := D.Token(0,4);
    D.Words[D.Global(15)] := v25;
    PC := 2212;
    D.Enter(20,D.Frame^);
    Exit;
  B2212:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B2213, B2224, B2233, B2240, B2249, B2256, B2260, B2267, B2315;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      2213: goto B2213;
      2224: goto B2224;
      2233: goto B2233;
      2240: goto B2240;
      2249: goto B2249;
      2256: goto B2256;
      2260: goto B2260;
      2267: goto B2267;
      2315: goto B2315;
    else D.Trap('invalid continuation') end;
  B2213:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+9)] := v3;
    PC := 2224;
    D.Invoke(D.Target(9),1);
    Exit;
  B2224:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Pool()+11;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 2233;
    D.Invoke(D.Target(9),4);
    Exit;
  B2233:
    v1 := D.Pool()+11;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 2240;
    D.Invoke(D.Target(9),13);
    Exit;
  B2240:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(3072);
    PC := 2249;
    D.Invoke(D.Target(9),11);
    Exit;
  B2249:
    v1 := D.Pool()+11;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 2256;
    D.Invoke(D.Target(9),13);
    Exit;
  B2256:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 2260;
    D.Invoke(D.Target(9),2);
    Exit;
  B2260:
    v1 := D.Pool()+11;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 2267;
    D.Invoke(D.Target(9),13);
    Exit;
  B2267:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Global(13)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v4,v5,kdDiv);
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Global(13)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v9,v10,kdDiv);
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+7)] := v12;
    D.Words[D.Global(8)] := 0;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := LongInt(Int64(v13) - (1));
    D.Words[D.Global(9)] := v14;
    D.Words[D.Global(6)] := 0;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := LongInt(Int64(v15) - (1));
    D.Words[D.Global(7)] := v16;
    v17 := D.Words[D.Global(6)];
    v18 := LongInt(Int64(v16) - (v17));
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Global(10)] := v19;
    v20 := D.Words[D.Global(9)];
    v21 := D.Words[D.Global(8)];
    v22 := LongInt(Int64(v20) - (v21));
    v23 := LongInt(Int64(v22) + (1));
    D.Words[D.Global(11)] := v23;
    v24 := D.Token(0,15);
    D.Words[D.Global(15)] := v24;
    PC := 2315;
    D.Enter(21,D.Frame^);
    Exit;
  B2315:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2316;
  begin
    case PC of
      2316: goto B2316;
    else D.Trap('invalid continuation') end;
  B2316:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    88..132: Routine4;
    133..185: Routine5;
    187..388: Routine6;
    393..496: Routine7;
    497..535: Routine8;
    536..565: Routine9;
    567..1217: Routine10;
    1218..1286: Routine11;
    1287..1360: Routine12;
    1361..1401: Routine13;
    1402..1433: Routine14;
    1434..1509: Routine15;
    1510..1625: Routine16;
    1626..1719: Routine17;
    1720..1851: Routine18;
    1852..1925: Routine19;
    1926..1983: Routine20;
    1984..2094: Routine21;
    2095..2159: Routine1;
    2160..2212: Routine2;
    2213..2315: Routine3;
    2316..2316: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
