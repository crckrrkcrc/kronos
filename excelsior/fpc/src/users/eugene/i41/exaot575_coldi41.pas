unit ExAot575_coldI41;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from i41/coldI41.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init575(var Image: TCodeModule);
procedure Run575(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init575(var Image: TCodeModule);
  const DataBytes: array[0..55] of Byte = (
    99,111,108,100,73,52,49,0,104,4,0,0,40,0,0,0,117,0,0,0,63,1,0,0,225,1,0,0,49,2,0,0,
    221,2,0,0,51,3,0,0,164,3,0,0,18,4,0,0,7,0,0,0,30,0,0,0);

  begin with Image do begin
    Name := 'coldI41'; Path := Name+'.pas';
    Pool := 2; Procs := 10; Code := Procs;
    Multi := 1; Extra := 30;
    Globals := 14; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run575(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B40, B52, B57, B70, B77, B81, B86, B90, B96, B100, B108, B113;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      40: goto B40;
      52: goto B52;
      57: goto B57;
      70: goto B70;
      77: goto B77;
      81: goto B81;
      86: goto B86;
      90: goto B90;
      96: goto B96;
      100: goto B100;
      108: goto B108;
      113: goto B113;
    else D.Trap('invalid continuation') end;
  B40:
    D.Reserve(2);
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(255);
    D.ResultWord(15352);
    D.ResultWord(1);
    D.TestResetByte();
    begin D.Step(52); goto B52 end;
  B52:
    v1 := D.Words[D.Global(3)];
    v2 := D.Bytes[D.ByteIndex(v1,3)];
    if v2=0 then begin D.Step(52); goto B52 end else begin D.Step(57); goto B57 end;
  B57:
    v1 := D.Words[D.Global(3)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(3)];
    D.Bytes[D.ByteIndex(v3,3)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord((Cardinal(2)<32) and Odd(Cardinal(v4) shr (2 and 31)));
    if v5=0 then begin D.Step(108); goto B108 end else begin D.Step(70); goto B70 end;
  B70:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(4)<32) and Odd(Cardinal(v1) shr (4 and 31)));
    if v2=0 then begin D.Step(81); goto B81 end else begin D.Step(77); goto B77 end;
  B77:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(81); goto B81 end;
  B81:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(5)<32) and Odd(Cardinal(v1) shr (5 and 31)));
    if v2=0 then begin D.Step(90); goto B90 end else begin D.Step(86); goto B86 end;
  B86:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(90); goto B90 end;
  B90:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(3)<32) and Odd(Cardinal(v1) shr (3 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(100); goto B100 end else begin D.Step(96); goto B96 end;
  B96:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],4);
    begin D.Step(100); goto B100 end;
  B100:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*5);
    D.Words[D.Check(Int64(v3)+4)] := 0;
    begin D.Step(108); goto B108 end;
  B108:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    if v2=0 then begin D.Step(52); goto B52 end else begin D.Step(113); goto B113 end;
  B113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(8)] := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B117, B252, B258;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      117: goto B117;
      252: goto B252;
      258: goto B258;
    else D.Trap('invalid continuation') end;
  B117:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.ResultWord(15352);
    D.ResultWord(2);
    D.TestResetByte();
    D.ResultWord(15352);
    D.ResultWord(0);
    D.TestResetByte();
    D.Words[D.Check(D.Frame^+4)] := 15974272;
    D.Bytes[D.ByteIndex(15974272,0)] := Byte(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(0);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v3,3)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v4,4)] := Byte(0);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v5,5)] := Byte(192);
    v6 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v6,0)] := Byte(1);
    v7 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v7,2)] := Byte(4);
    v8 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v8,3)] := Byte(0);
    v9 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v9,4)] := Byte(1);
    v10 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v10,5)] := Byte(192);
    v11 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v11,8)] := Byte(1);
    v12 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v12,10)] := Byte(14);
    v13 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v13,11)] := Byte(0);
    v14 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v14,12)] := Byte(0);
    v15 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v15,13)] := Byte(192);
    v16 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v16,14)] := Byte(4);
    v17 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v17,15)] := Byte(0);
    v18 := D.Words[D.Global(3)];
    D.Bytes[D.ByteIndex(v18,2)] := Byte(0);
    v19 := D.Words[D.Global(3)];
    D.Bytes[D.ByteIndex(v19,3)] := Byte(0);
    v20 := D.Words[D.Global(3)];
    D.Bytes[D.ByteIndex(v20,4)] := Byte(0);
    v21 := D.Words[D.Global(3)];
    D.Bytes[D.ByteIndex(v21,5)] := Byte(0);
    v22 := D.Words[D.Global(3)];
    D.Bytes[D.ByteIndex(v22,6)] := Byte(0);
    v23 := D.Words[D.Global(3)];
    D.Bytes[D.ByteIndex(v23,7)] := Byte(0);
    v24 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v24,1)] := Byte(255);
    D.ResultWord(15352);
    D.ResultWord(1);
    D.TestResetByte();
    begin D.Step(252); goto B252 end;
  B252:
    v1 := D.Words[D.Global(2)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(252); goto B252 end else begin D.Step(258); goto B258 end;
  B258:
    v1 := D.Words[D.Global(3)];
    D.Bytes[D.ByteIndex(v1,3)] := Byte(0);
    v2 := D.Words[D.Global(3)];
    D.Bytes[D.ByteIndex(v2,8)] := Byte(0);
    v3 := D.Words[D.Global(3)];
    D.Bytes[D.ByteIndex(v3,9)] := Byte(0);
    v4 := D.Words[D.Global(3)];
    D.Bytes[D.ByteIndex(v4,10)] := Byte(2);
    v5 := D.Words[D.Global(3)];
    D.Bytes[D.ByteIndex(v5,11)] := Byte(192);
    v6 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v6,0)] := Byte(0);
    v7 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v7,1)] := Byte(0);
    v8 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v8,2)] := Byte(0);
    v9 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v9,3)] := Byte(0);
    v10 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v10,26)] := Byte(0);
    v11 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v11,27)] := Byte(0);
    v12 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v12,28)] := Byte(0);
    v13 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v13,29)] := Byte(0);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B319, B326, B332, B336, B386, B408, B423, B426, B452;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      319: goto B319;
      326: goto B326;
      332: goto B332;
      336: goto B336;
      386: goto B386;
      408: goto B408;
      423: goto B423;
      426: goto B426;
      452: goto B452;
    else D.Trap('invalid continuation') end;
  B319:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := Ord(v1 < 4);
    if v2=0 then begin D.Step(332); goto B332 end else begin D.Step(326); goto B326 end;
  B326:
    v1 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v1,8)] := Byte(3);
    begin D.Step(336); goto B336 end;
  B332:
    v1 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v1,8)] := Byte(0);
    begin D.Step(336); goto B336 end;
  B336:
    v1 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v1,9)] := Byte(0);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := v3 and (3);
    D.Bytes[D.ByteIndex(v2,10)] := Byte(v4);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v5,11)] := Byte(v6);
    v7 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v7,12)] := Byte(1);
    v8 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v8,13)] := Byte(0);
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Check(D.Frame^-1)];
    D.Bytes[D.ByteIndex(v9,14)] := Byte(v10);
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(D.Frame^-1)];
    v13 := LongInt(RorDWord(Cardinal(v12),8 and 31));
    D.Bytes[D.ByteIndex(v11,15)] := Byte(v13);
    v14 := D.Words[D.Global(4)];
    v15 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v14,16)] := Byte(v15);
    v16 := D.Words[D.Global(4)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v16,17)] := Byte(v17);
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := Ord(v18 = 2147483520);
    if v19=0 then begin D.Step(408); goto B408 end else begin D.Step(386); goto B386 end;
  B386:
    v1 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v1,18)] := Byte(0);
    v2 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v2,19)] := Byte(0);
    v3 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v3,20)] := Byte(0);
    v4 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v4,21)] := Byte(0);
    begin D.Step(452); goto B452 end;
  B408:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (15728640));
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(426); goto B426 end else begin D.Step(423); goto B423 end;
  B423:
    D.Trap('TRAP 72');
    Exit;
  B426:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := v2 and (15);
    D.Bytes[D.ByteIndex(v1,18)] := Byte(v3);
    v4 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v4,19)] := Byte(0);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := SarLongInt(v6,4 and 31);
    D.Bytes[D.ByteIndex(v5,20)] := Byte(v7);
    v8 := D.Words[D.Global(4)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := SarLongInt(v9,12 and 31);
    D.Bytes[D.ByteIndex(v8,21)] := Byte(v10);
    begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v1,22)] := Byte(v2);
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(RorDWord(Cardinal(v4),8 and 31));
    D.Bytes[D.ByteIndex(v3,23)] := Byte(v5);
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(RorDWord(Cardinal(v7),16 and 31));
    D.Bytes[D.ByteIndex(v6,24)] := Byte(v8);
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(RorDWord(Cardinal(v10),24 and 31));
    D.Bytes[D.ByteIndex(v9,25)] := Byte(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B481, B534, B540, B544, B557, B560;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      481: goto B481;
      534: goto B534;
      540: goto B540;
      544: goto B544;
      557: goto B557;
      560: goto B560;
    else D.Trap('invalid continuation') end;
  B481:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>5) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*5);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Bytes[D.ByteIndex(v5,0)] := Byte(v7);
    v8 := D.Words[D.Global(5)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(RorDWord(Cardinal(v10),8 and 31));
    D.Bytes[D.ByteIndex(v8,1)] := Byte(v11);
    v12 := D.Words[D.Global(5)];
    D.Bytes[D.ByteIndex(v12,2)] := Byte(0);
    v13 := D.Words[D.Global(5)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.Bytes[D.ByteIndex(v13,3)] := Byte(v15);
    v16 := D.Words[D.Global(5)];
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(Int64(v17)+2)];
    D.Bytes[D.ByteIndex(v16,4)] := Byte(v18);
    v19 := D.Words[D.Global(5)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(Int64(v20)+3)];
    D.Bytes[D.ByteIndex(v19,5)] := Byte(v21);
    v22 := D.Words[D.Global(5)];
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(Int64(v23)+3)];
    v25 := LongInt(RorDWord(Cardinal(v24),8 and 31));
    D.Bytes[D.ByteIndex(v22,6)] := Byte(v25);
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := Ord(v26 < 4);
    if v27=0 then begin D.Step(540); goto B540 end else begin D.Step(534); goto B534 end;
  B534:
    v1 := D.Words[D.Global(5)];
    D.Bytes[D.ByteIndex(v1,7)] := Byte(1);
    begin D.Step(544); goto B544 end;
  B540:
    v1 := D.Words[D.Global(5)];
    D.Bytes[D.ByteIndex(v1,7)] := Byte(0);
    begin D.Step(544); goto B544 end;
  B544:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v3 := D.Words[D.Global(5)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(8);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 557;
    D.Enter(3,D.Frame^);
    Exit;
  B557:
    D.Release(2);
    PC := 560;
    D.Enter(1,D.Frame^);
    Exit;
  B560:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B561, B570, B580, B582, B595, B598, B603, B607, B620, B623, B625, B628, B635, B638, B645, B648, B655, B658, B665, B668, B675, B678, B685, B688, B695, B698, B705, B708, B715, B718, B725, B728, B730;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      561: goto B561;
      570: goto B570;
      580: goto B580;
      582: goto B582;
      595: goto B595;
      598: goto B598;
      603: goto B603;
      607: goto B607;
      620: goto B620;
      623: goto B623;
      625: goto B625;
      628: goto B628;
      635: goto B635;
      638: goto B638;
      645: goto B645;
      648: goto B648;
      655: goto B655;
      658: goto B658;
      665: goto B665;
      668: goto B668;
      675: goto B675;
      678: goto B678;
      685: goto B685;
      688: goto B688;
      695: goto B695;
      698: goto B698;
      705: goto B705;
      708: goto B708;
      715: goto B715;
      718: goto B718;
      725: goto B725;
      728: goto B728;
      730: goto B730;
    else D.Trap('invalid continuation') end;
  B561:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Global(8)];
    if v3=0 then begin D.Step(730); goto B730 end else begin D.Step(570); goto B570 end;
  B570:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Global(8)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((Cardinal(7)<32) and Odd(Cardinal(v2) shr (7 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(582); goto B582 end else begin D.Step(580); goto B580 end;
  B580:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((Cardinal(6)<32) and Odd(Cardinal(v2) shr (6 and 31)));
    v4 := Ord(v3=0);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord((Cardinal(4)<32) and Odd(Cardinal(v5) shr (4 and 31)));
    if v6=0 then begin D.Step(598); goto B598 end else begin D.Step(595); goto B595 end;
  B595:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(598); goto B598 end;
  B598:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(5)<32) and Odd(Cardinal(v1) shr (5 and 31)));
    if v2=0 then begin D.Step(607); goto B607 end else begin D.Step(603); goto B603 end;
  B603:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(607); goto B607 end;
  B607:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v3 := D.Words[D.Global(5)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(12);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 620;
    D.Enter(3,D.Frame^);
    Exit;
  B620:
    D.Release(2);
    PC := 623;
    D.Enter(1,D.Frame^);
    Exit;
  B623:
    v1 := D.Argument();
    if v1=0 then begin D.Step(628); goto B628 end else begin D.Step(625); goto B625 end;
  B625:
    D.ResultWord(42);
    D.ReturnFrame();
    Exit;
  B628:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(638); goto B638 end else begin D.Step(635); goto B635 end;
  B635:
    D.ResultWord(62);
    D.ReturnFrame();
    Exit;
  B638:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    if v3=0 then begin D.Step(648); goto B648 end else begin D.Step(645); goto B645 end;
  B645:
    D.ResultWord(43);
    D.ReturnFrame();
    Exit;
  B648:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord((Cardinal(4)<32) and Odd(Cardinal(v2) shr (4 and 31)));
    if v3=0 then begin D.Step(658); goto B658 end else begin D.Step(655); goto B655 end;
  B655:
    D.ResultWord(60);
    D.ReturnFrame();
    Exit;
  B658:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord((Cardinal(6)<32) and Odd(Cardinal(v2) shr (6 and 31)));
    if v3=0 then begin D.Step(668); goto B668 end else begin D.Step(665); goto B665 end;
  B665:
    D.ResultWord(62);
    D.ReturnFrame();
    Exit;
  B668:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord((Cardinal(7)<32) and Odd(Cardinal(v2) shr (7 and 31)));
    if v3=0 then begin D.Step(678); goto B678 end else begin D.Step(675); goto B675 end;
  B675:
    D.ResultWord(33);
    D.ReturnFrame();
    Exit;
  B678:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    if v3=0 then begin D.Step(688); goto B688 end else begin D.Step(685); goto B685 end;
  B685:
    D.ResultWord(59);
    D.ReturnFrame();
    Exit;
  B688:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := Ord((Cardinal(4)<32) and Odd(Cardinal(v2) shr (4 and 31)));
    if v3=0 then begin D.Step(698); goto B698 end else begin D.Step(695); goto B695 end;
  B695:
    D.ResultWord(58);
    D.ReturnFrame();
    Exit;
  B698:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := Ord((Cardinal(5)<32) and Odd(Cardinal(v2) shr (5 and 31)));
    if v3=0 then begin D.Step(708); goto B708 end else begin D.Step(705); goto B705 end;
  B705:
    D.ResultWord(40);
    D.ReturnFrame();
    Exit;
  B708:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := Ord((Cardinal(6)<32) and Odd(Cardinal(v2) shr (6 and 31)));
    if v3=0 then begin D.Step(718); goto B718 end else begin D.Step(715); goto B715 end;
  B715:
    D.ResultWord(55);
    D.ReturnFrame();
    Exit;
  B718:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := Ord((Cardinal(7)<32) and Odd(Cardinal(v2) shr (7 and 31)));
    if v3=0 then begin D.Step(728); goto B728 end else begin D.Step(725); goto B725 end;
  B725:
    D.ResultWord(55);
    D.ReturnFrame();
    Exit;
  B728:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B730:
    D.ResultWord(42);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B733, B768, B771, B773, B786, B789, B794, B797, B800, B802, B809, B813, B815, B817;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      733: goto B733;
      768: goto B768;
      771: goto B771;
      773: goto B773;
      786: goto B786;
      789: goto B789;
      794: goto B794;
      797: goto B797;
      800: goto B800;
      802: goto B802;
      809: goto B809;
      813: goto B813;
      815: goto B815;
      817: goto B817;
    else D.Trap('invalid continuation') end;
  B733:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*5);
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v4,v6,kdDiv);
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v8,v10,kdMod);
    D.Words[D.Check(D.Frame^+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Words[D.Check(D.Frame^+14)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    if v14=0 then D.Trap('division by zero');
    v15 := KronosDivide(v12,v14,kdDiv);
    D.Words[D.Check(D.Frame^+13)] := v15;
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := D.Words[D.Check(D.Frame^+14)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    if v18=0 then D.Trap('division by zero');
    v19 := KronosDivide(v16,v18,kdMod);
    D.Words[D.Check(D.Frame^+12)] := v19;
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := Ord(v20 < 4);
    if v21=0 then begin D.Step(771); goto B771 end else begin D.Step(768); goto B768 end;
  B768:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(771); goto B771 end;
  B771:
    D.Words[D.Check(D.Frame^+10)] := 8;
    begin D.Step(773); goto B773 end;
  B773:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(4);
    D.ResultWord(v7);
    PC := 786;
    D.Enter(3,D.Frame^);
    Exit;
  B786:
    D.Release(2);
    PC := 789;
    D.Enter(1,D.Frame^);
    Exit;
  B789:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(800); goto B800 end else begin D.Step(794); goto B794 end;
  B794:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 797;
    D.Enter(5,D.Frame^);
    Exit;
  B797:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(802); goto B802 end;
  B800:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(802); goto B802 end;
  B802:
    v1 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(815); goto B815 end end else begin D.Step(809); goto B809 end;
  B809:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(815); goto B815 end end else begin D.Step(813); goto B813 end;
  B813:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(815); goto B815 end;
  B815:
    v1 := D.Argument();
    if v1=0 then begin D.Step(773); goto B773 end else begin D.Step(817); goto B817 end;
  B817:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B819, B827, B831, B833, B846, B849, B854, B857, B858, B862, B873, B882, B888, B898, B904, B914, B920, B930;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      819: goto B819;
      827: goto B827;
      831: goto B831;
      833: goto B833;
      846: goto B846;
      849: goto B849;
      854: goto B854;
      857: goto B857;
      858: goto B858;
      862: goto B862;
      873: goto B873;
      882: goto B882;
      888: goto B888;
      898: goto B898;
      904: goto B904;
      914: goto B914;
      920: goto B920;
      930: goto B930;
    else D.Trap('invalid continuation') end;
  B819:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 827;
    D.Enter(6,D.Frame^);
    Exit;
  B827:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(833); goto B833 end else begin D.Step(831); goto B831 end;
  B831:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B833:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v3 := D.Words[D.Global(6)];
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(5);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 846;
    D.Enter(3,D.Frame^);
    Exit;
  B846:
    D.Release(2);
    PC := 849;
    D.Enter(1,D.Frame^);
    Exit;
  B849:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(858); goto B858 end else begin D.Step(854); goto B854 end;
  B854:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 857;
    D.Enter(5,D.Frame^);
    Exit;
  B857:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(858); goto B858 end;
  B858:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(930); goto B930 end else begin D.Step(862); goto B862 end;
  B862:
    v1 := D.Words[D.Global(6)];
    v2 := D.Bytes[D.ByteIndex(v1,4)];
    v3 := v2 and (48);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(882); goto B882 end else begin D.Step(873); goto B873 end;
  B873:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*5);
    D.Words[D.Check(Int64(v3)+3)] := 128;
    begin D.Step(882); goto B882 end;
  B882:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 16);
    if v2=0 then begin D.Step(898); goto B898 end else begin D.Step(888); goto B888 end;
  B888:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*5);
    D.Words[D.Check(Int64(v3)+3)] := 256;
    begin D.Step(898); goto B898 end;
  B898:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(914); goto B914 end else begin D.Step(904); goto B904 end;
  B904:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*5);
    D.Words[D.Check(Int64(v3)+3)] := 512;
    begin D.Step(914); goto B914 end;
  B914:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 48);
    if v2=0 then begin D.Step(930); goto B930 end else begin D.Step(920); goto B920 end;
  B920:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*5);
    D.Words[D.Check(Int64(v3)+3)] := 1024;
    begin D.Step(930); goto B930 end;
  B930:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B932, B942, B945, B947, B950, B971, B978, B982, B987, B990, B995, B1017, B1040;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      932: goto B932;
      942: goto B942;
      945: goto B945;
      947: goto B947;
      950: goto B950;
      971: goto B971;
      978: goto B978;
      982: goto B982;
      987: goto B987;
      990: goto B990;
      995: goto B995;
      1017: goto B1017;
      1040: goto B1040;
    else D.Trap('invalid continuation') end;
  B932:
    D.SaveValues();
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(945); goto B945 end end else begin D.Step(942); goto B942 end;
  B942:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 5);
    D.ResultWord(v2);
    begin D.Step(945); goto B945 end;
  B945:
    v1 := D.Argument();
    if v1=0 then begin D.Step(950); goto B950 end else begin D.Step(947); goto B947 end;
  B947:
    D.ResultWord(35);
    D.ReturnFrame();
    Exit;
  B950:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (12 and 31));
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>5) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*5);
    v6 := D.Words[D.Check(Int64(v5)+3)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v2,v6,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v8 >= 15728640);
    if v9=0 then begin D.ResultWord(0); begin D.Step(978); goto B978 end end else begin D.Step(971); goto B971 end;
  B971:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 15990783);
    D.ResultWord(v2);
    begin D.Step(978); goto B978 end;
  B978:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(990); goto B990 end else begin D.Step(982); goto B982 end;
  B982:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 987;
    D.Enter(6,D.Frame^);
    Exit;
  B987:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1040); goto B1040 end;
  B990:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 995;
    D.Enter(6,D.Frame^);
    Exit;
  B995:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v2,v3,v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := v7 and not (3);
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := Ord(v8 <= v10);
    if v11=0 then begin D.Step(1040); goto B1040 end else begin D.Step(1017); goto B1017 end;
  B1017:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    if (v4<0) or (v4>4095) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1017); goto B1017 end else begin D.Step(1040); goto B1040 end;
  B1040:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1042, B1077, B1079, B1082, B1084, B1086, B1089, B1092, B1096, B1102, B1104, B1106, B1108, B1111, B1114, B1118, B1124, B1126;
  var v1, v2: LongInt;
  begin
    case PC of
      1042: goto B1042;
      1077: goto B1077;
      1079: goto B1079;
      1082: goto B1082;
      1084: goto B1084;
      1086: goto B1086;
      1089: goto B1089;
      1092: goto B1092;
      1096: goto B1096;
      1102: goto B1102;
      1104: goto B1104;
      1106: goto B1106;
      1108: goto B1108;
      1111: goto B1111;
      1114: goto B1114;
      1118: goto B1118;
      1124: goto B1124;
      1126: goto B1126;
    else D.Trap('invalid continuation') end;
  B1042:
    D.Reserve(2);
    D.Words[D.Global(2)] := 15925248;
    D.Words[D.Global(3)] := 15925252;
    D.Words[D.Global(4)] := 15925256;
    D.Words[D.Global(5)] := 15925263;
    D.Words[D.Global(6)] := 15925266;
    D.Words[D.Global(8)] := 0;
    PC := 1077;
    D.Enter(2,D.Frame^);
    Exit;
  B1077:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1082); goto B1082 end else begin D.Step(1079); goto B1079 end;
  B1079:
    D.ResultWord(42);
    D.ReturnFrame();
    Exit;
  B1082:
    D.ResultWord(4);
    PC := 1084;
    D.Enter(4,D.Frame^);
    Exit;
  B1084:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1089); goto B1089 end else begin D.Step(1086); goto B1086 end;
  B1086:
    D.ResultWord(42);
    D.ReturnFrame();
    Exit;
  B1089:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1092;
    D.Enter(5,D.Frame^);
    Exit;
  B1092:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(1104); goto B1104 end else begin D.Step(1096); goto B1096 end;
  B1096:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 62);
    if v2=0 then begin D.Step(1104); goto B1104 end else begin D.Step(1102); goto B1102 end;
  B1102:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1104:
    D.ResultWord(0);
    PC := 1106;
    D.Enter(4,D.Frame^);
    Exit;
  B1106:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1111); goto B1111 end else begin D.Step(1108); goto B1108 end;
  B1108:
    D.ResultWord(42);
    D.ReturnFrame();
    Exit;
  B1111:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1114;
    D.Enter(5,D.Frame^);
    Exit;
  B1114:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(1126); goto B1126 end else begin D.Step(1118); goto B1118 end;
  B1118:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 62);
    if v2=0 then begin D.Step(1126); goto B1126 end else begin D.Step(1124); goto B1124 end;
  B1124:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1126:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1128, B1270, B1271, B1274, B1281, B1286, B1290, B1292, B1298, B1305, B1310;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      1128: goto B1128;
      1270: goto B1270;
      1271: goto B1271;
      1274: goto B1274;
      1281: goto B1281;
      1286: goto B1286;
      1290: goto B1290;
      1292: goto B1292;
      1298: goto B1298;
      1305: goto B1305;
      1310: goto B1310;
    else D.Trap('invalid continuation') end;
  B1128:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    v1 := D.Words[D.Global(7)];
    D.Words[D.Global(11)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 80;
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v2)+1)] := 1;
    v3 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v3)+2)] := 4;
    v4 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v4)+3)] := 1024;
    v5 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v5)+4)] := 0;
    v6 := D.Words[D.Global(7)];
    v7 := LongInt(Int64(v6) + (5));
    D.Words[D.Global(11)] := v7;
    D.Words[D.Check(Int64(v7)+0)] := 40;
    v8 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v8)+1)] := 2;
    v9 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v9)+2)] := 5;
    v10 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v10)+3)] := 1024;
    v11 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v11)+4)] := 0;
    v12 := D.Words[D.Global(7)];
    v13 := LongInt(Int64(v12) + (10));
    D.Words[D.Global(11)] := v13;
    D.Words[D.Check(Int64(v13)+0)] := 40;
    v14 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v14)+1)] := 2;
    v15 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v15)+2)] := 5;
    v16 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v16)+3)] := 1024;
    v17 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v17)+4)] := 0;
    v18 := D.Words[D.Global(7)];
    v19 := LongInt(Int64(v18) + (15));
    D.Words[D.Global(11)] := v19;
    D.Words[D.Check(Int64(v19)+0)] := 40;
    v20 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v20)+1)] := 2;
    v21 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v21)+2)] := 5;
    v22 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v22)+3)] := 1024;
    v23 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v23)+4)] := 0;
    v24 := D.Words[D.Global(7)];
    v25 := D.Check(Int64(v24)+20);
    D.Words[D.Global(11)] := v25;
    D.Words[D.Check(Int64(v25)+0)] := 320;
    v26 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v26)+1)] := 8;
    v27 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v27)+2)] := 9;
    v28 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v28)+3)] := 1024;
    v29 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v29)+4)] := 1;
    v30 := D.Words[D.Global(7)];
    v31 := D.Check(Int64(v30)+25);
    D.Words[D.Global(11)] := v31;
    D.Words[D.Check(Int64(v31)+0)] := 320;
    v32 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v32)+1)] := 8;
    v33 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v33)+2)] := 9;
    v34 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v34)+3)] := 1024;
    v35 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v35)+4)] := 1;
    begin D.Step(1270); goto B1270 end;
  B1270:
    PC := 1271;
    D.Enter(9,D.Frame^);
    Exit;
  B1271:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1270); goto B1270 end else begin D.Step(1274); goto B1274 end;
  B1274:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(4096);
    PC := 1281;
    D.Enter(8,D.Frame^);
    Exit;
  B1281:
    v1 := D.Argument();
    D.Words[D.Global(10)] := v1;
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1290); goto B1290 end end else begin D.Step(1286); goto B1286 end;
  B1286:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 62);
    D.ResultWord(v2);
    begin D.Step(1290); goto B1290 end;
  B1290:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1274); goto B1274 end else begin D.Step(1292); goto B1292 end;
  B1292:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 62);
    if v2=0 then begin D.Step(1310); goto B1310 end else begin D.Step(1298); goto B1298 end;
  B1298:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(4);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(4096);
    PC := 1305;
    D.Enter(8,D.Frame^);
    Exit;
  B1305:
    v1 := D.Argument();
    D.Words[D.Global(10)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1298); goto B1298 end else begin D.Step(1310); goto B1310 end;
  B1310:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    40..113: Routine1;
    117..258: Routine2;
    319..452: Routine3;
    481..560: Routine4;
    561..730: Routine5;
    733..817: Routine6;
    819..930: Routine7;
    932..1040: Routine8;
    1042..1126: Routine9;
    1128..1310: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
