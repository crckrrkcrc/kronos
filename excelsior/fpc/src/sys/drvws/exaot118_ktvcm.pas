unit ExAot118_KTVcm;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drvws/KTVcm.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init118(var Image: TCodeModule);
procedure Run118(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init118(var Image: TCodeModule);
  const DataBytes: array[0..263] of Byte = (
    75,84,86,99,109,0,0,0,252,255,255,255,0,0,0,0,1,0,0,0,255,255,255,255,254,255,255,255,2,0,0,0,
    253,255,255,255,3,0,0,0,16,3,0,0,51,3,0,0,51,3,0,0,12,3,0,0,51,3,0,0,51,3,0,0,
    51,3,0,0,51,3,0,0,51,3,0,0,51,3,0,0,51,3,0,0,51,3,0,0,51,3,0,0,51,3,0,0,
    51,3,0,0,51,3,0,0,51,3,0,0,51,3,0,0,51,3,0,0,51,3,0,0,32,3,0,0,254,3,0,0,
    7,4,0,0,14,4,0,0,103,4,0,0,152,4,0,0,156,5,0,0,109,2,0,0,123,2,0,0,140,1,0,0,
    199,1,0,0,2,2,0,0,199,2,0,0,162,3,0,0,183,3,0,0,232,3,0,0,31,4,0,0,58,4,0,0,
    203,4,0,0,234,4,0,0,8,5,0,0,77,5,0,0,138,5,0,0,96,0,0,0,113,0,0,0,9,1,0,0,
    44,2,0,0,185,2,0,0,134,3,0,0,203,3,0,0,24,0,0,0,4,0,0,0,23,0,0,0,0,16,0,0,
    20,0,0,0,0,1,0,0);

  begin with Image do begin
    Name := 'KTVcm'; Path := Name+'.pas';
    Pool := 36; Procs := 24; Code := Procs;
    Multi := 3; Extra := 4356;
    Globals := 32; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 0;
  end end;

procedure Run118(var PC: Integer; const D: TDirectContext);
  procedure Routine17;
  label B96, B109;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      96: goto B96;
      109: goto B109;
    else D.Trap('invalid continuation') end;
  B96:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    begin D.Step(109); goto B109 end;
  B109:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Argument();
    v4 := D.Argument();
    D.ForwardWords(v4,v3,v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B113, B115, B126, B136, B186, B188, B221, B239, B251, B263;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31: LongInt;
  begin
    case PC of
      113: goto B113;
      115: goto B115;
      126: goto B126;
      136: goto B136;
      186: goto B186;
      188: goto B188;
      221: goto B221;
      239: goto B239;
      251: goto B251;
      263: goto B263;
    else D.Trap('invalid continuation') end;
  B113:
    D.Reserve(3);
    begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and not (64);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(25)];
    if v4=0 then begin D.Step(251); goto B251 end else begin D.Step(126); goto B126 end;
  B126:
    v1 := D.Mask^;
    v2 := v1 or (1);
    D.Mask^ := v2;
    v3 := D.Words[D.Global(25)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(188); goto B188 end else begin D.Step(136); goto B136 end;
  B136:
    v1 := D.Words[D.Global(25)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Global(16)];
    v5 := D.Words[D.Global(26)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Cardinal(v6) shl (7 and 31));
    v8 := LongInt(Int64(v3) + (v7));
    v9 := D.Words[D.Global(15)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Global(10)];
    v12 := D.Words[D.Global(26)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := LongInt(Int64(v13) - (v14));
    v16 := LongInt(Cardinal(v15) shl (7 and 31));
    D.Words[D.Check(D.Frame^+5)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := LongInt(Cardinal(v18) shl (7 and 31));
    v20 := LongInt(Int64(v17) + (v19));
    v21 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v17,v20,v21);
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := LongInt(Int64(v22) + (v23));
    D.Words[D.Check(D.Frame^+6)] := v24;
    v25 := D.Words[D.Global(27)];
    v26 := D.Words[D.Global(10)];
    v27 := D.Words[D.Global(26)];
    v28 := LongInt(Int64(v26) - (v27));
    v29 := D.Words[D.Check(D.Frame^+4)];
    v30 := LongInt(Int64(v28) + (v29));
    v31 := LongInt(Cardinal(v30) shl (7 and 31));
    D.ResultWord(v24);
    D.ResultWord(v25);
    D.ResultWord(v31);
    PC := 186;
    D.Enter(17,D.Frame^);
    Exit;
  B186:
    begin D.Step(239); goto B239 end;
  B188:
    v1 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Global(26)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Cardinal(v5) shl (7 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Global(15)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Global(10)];
    v11 := D.Words[D.Global(26)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v12) - (v13));
    v15 := LongInt(Cardinal(v14) shl (7 and 31));
    D.Words[D.Check(D.Frame^+5)] := v15;
    v16 := D.Words[D.Global(23)];
    v17 := D.Words[D.Global(27)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := LongInt(Cardinal(v18) shl (7 and 31));
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(v19);
    PC := 221;
    D.Enter(17,D.Frame^);
    Exit;
  B221:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Cardinal(v2) shl (7 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v4,v5,v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Global(23)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Cardinal(v10) shl (7 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    D.ForwardWords(v7,v8,v12);
    begin D.Step(239); goto B239 end;
  B239:
    D.Words[D.Global(25)] := 0;
    v1 := D.Mask^;
    v2 := v1 and not (1);
    D.Mask^ := v2;
    v3 := D.Words[D.Global(24)];
    D.ResultWord(v3);
    PC := 251;
    D.Invoke(D.Target(1),12);
    Exit;
  B251:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 or (64);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Global(21);
    v5 := D.Global(22);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 263;
    D.TransferProcess();
    Exit;
  B263:
    begin D.Step(115); goto B115 end;
  end;
  procedure Routine19;
  label B265, B352, B371;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      265: goto B265;
      352: goto B352;
      371: goto B371;
    else D.Trap('invalid continuation') end;
  B265:
    D.Reserve(2);
    D.Words[D.Global(13)] := 2064384;
    D.Words[D.Check(Int64(2064384)+0)] := 0;
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(13)];
    D.ForwardWords(v2,v3,32767);
    D.Words[D.Global(13)] := 1568768;
    D.Words[D.Global(14)] := 1564675;
    v4 := D.Words[D.Check(Int64(1564675)+0)];
    v5 := v4 and not (128);
    D.Words[D.Check(Int64(1564675)+0)] := v5;
    v6 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v6)+0)] := 14880;
    v7 := D.Words[D.Global(13)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Global(13)];
    D.ForwardWords(v8,v9,4095);
    v10 := D.Words[D.Global(14)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := v11 or (128);
    D.Words[D.Check(Int64(v10)+0)] := v12;
    D.Words[D.Global(15)] := 45;
    D.Words[D.Global(16)] := 7;
    D.Words[D.Global(17)] := 4096;
    D.Words[D.Global(18)] := 8192;
    D.Words[D.Global(25)] := 0;
    D.Words[D.Global(26)] := 0;
    v13 := D.Words[D.Global(24)];
    D.ResultWord(v13);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 352;
    D.Invoke(D.Target(1),11);
    Exit;
  B352:
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    v3 := D.Token(0,18);
    v4 := D.Words[D.Global(20)];
    v5 := D.Global(21);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(256);
    D.ResultWord(v5);
    PC := 371;
    D.Invoke(D.Target(1),24);
    Exit;
  B371:
    D.Words[D.Check(D.Frame^+5)] := 62;
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(62)+0)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Global(22);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(14)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := v6 or (64);
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B396, B405, B406, B411, B417, B422, B426, B428, B433, B439, B444, B448, B450, B453, B454;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      396: goto B396;
      405: goto B405;
      406: goto B406;
      411: goto B411;
      417: goto B417;
      422: goto B422;
      426: goto B426;
      428: goto B428;
      433: goto B433;
      439: goto B439;
      444: goto B444;
      448: goto B448;
      450: goto B450;
      453: goto B453;
      454: goto B454;
    else D.Trap('invalid continuation') end;
  B396:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    if v3=0 then begin D.Step(406); goto B406 end else begin D.Step(405); goto B405 end;
  B405:
    PC := 406;
    D.Enter(2,D.Frame^);
    Exit;
  B406:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(417); goto B417 end else begin D.Step(411); goto B411 end;
  B411:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(6)] := v2;
    begin D.Step(428); goto B428 end;
  B417:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(426); goto B426 end else begin D.Step(422); goto B422 end;
  B422:
    D.Words[D.Global(6)] := 0;
    begin D.Step(428); goto B428 end;
  B426:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(6)] := v1;
    begin D.Step(428); goto B428 end;
  B428:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(439); goto B439 end else begin D.Step(433); goto B433 end;
  B433:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(7)] := v2;
    begin D.Step(450); goto B450 end;
  B439:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(448); goto B448 end else begin D.Step(444); goto B444 end;
  B444:
    D.Words[D.Global(7)] := 0;
    begin D.Step(450); goto B450 end;
  B448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(7)] := v1;
    begin D.Step(450); goto B450 end;
  B450:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(454); goto B454 end else begin D.Step(453); goto B453 end;
  B453:
    PC := 454;
    D.Enter(2,D.Frame^);
    Exit;
  B454:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B455, B461, B466, B477, B481, B499;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      455: goto B455;
      461: goto B461;
      466: goto B466;
      477: goto B477;
      481: goto B481;
      499: goto B499;
    else D.Trap('invalid continuation') end;
  B455:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(477); goto B477 end else begin D.Step(461); goto B461 end;
  B461:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(477); goto B477 end else begin D.Step(466); goto B466 end;
  B466:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (4));
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Global(19)] := v4;
    begin D.Step(477); goto B477 end;
  B477:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(499); goto B499 end else begin D.Step(481); goto B481 end;
  B481:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Global(18)];
    v3 := v1 or (v2);
    v4 := D.Words[D.Global(19)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := LongInt(RolDWord(Cardinal(v5),9 and 31));
    v7 := v3 or (v6);
    v8 := v7 or (32);
    D.Words[D.Global(27)] := v8;
    D.ReturnFrame();
    Exit;
  B499:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(19)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(RolDWord(Cardinal(v3),9 and 31));
    v5 := v1 or (v4);
    v6 := v5 or (32);
    D.Words[D.Global(27)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B514, B523, B541;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      514: goto B514;
      523: goto B523;
      541: goto B541;
    else D.Trap('invalid continuation') end;
  B514:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 0);
    D.Words[D.Global(12)] := v3;
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(541); goto B541 end else begin D.Step(523); goto B523 end;
  B523:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Global(18)];
    v3 := v1 or (v2);
    v4 := D.Words[D.Global(19)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := LongInt(RolDWord(Cardinal(v5),9 and 31));
    v7 := v3 or (v6);
    v8 := v7 or (32);
    D.Words[D.Global(27)] := v8;
    D.ReturnFrame();
    Exit;
  B541:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(19)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(RolDWord(Cardinal(v3),9 and 31));
    v5 := v1 or (v4);
    v6 := v5 or (32);
    D.Words[D.Global(27)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B556, B563, B564, B567, B587, B593, B606, B608, B616, B619, B620;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      556: goto B556;
      563: goto B563;
      564: goto B564;
      567: goto B567;
      587: goto B587;
      593: goto B593;
      606: goto B606;
      608: goto B608;
      616: goto B616;
      619: goto B619;
      620: goto B620;
    else D.Trap('invalid continuation') end;
  B556:
    D.Reserve(4);
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(564); goto B564 end else begin D.Step(563); goto B563 end;
  B563:
    PC := 564;
    D.Enter(2,D.Frame^);
    Exit;
  B564:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(608); goto B608 end else begin D.Step(567); goto B567 end;
  B567:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(16)];
    v3 := LongInt(Cardinal(v2) shl (7 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(15)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v7 := D.Words[D.Global(10)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(616); goto B616 end else begin D.Step(587); goto B587 end;
  B587:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(27)];
    v3 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 593;
    D.Enter(17,D.Frame^);
    Exit;
  B593:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+128);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(587); goto B587 end else begin D.Step(606); goto B606 end;
  B606:
    begin D.Step(616); goto B616 end;
  B608:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 616;
    D.Enter(17,D.Frame^);
    Exit;
  B616:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(620); goto B620 end else begin D.Step(619); goto B619 end;
  B619:
    PC := 620;
    D.Enter(2,D.Frame^);
    Exit;
  B620:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B621, B629, B633, B634;
  var v1, v2: LongInt;
  begin
    case PC of
      621: goto B621;
      629: goto B629;
      633: goto B633;
      634: goto B634;
    else D.Trap('invalid continuation') end;
  B621:
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(4)] := 1;
    D.ResultWord(0);
    PC := 629;
    D.Enter(4,D.Frame^);
    Exit;
  B629:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(634); goto B634 end else begin D.Step(633); goto B633 end;
  B633:
    PC := 634;
    D.Enter(2,D.Frame^);
    Exit;
  B634:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B635, B656, B668, B680, B692;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      635: goto B635;
      656: goto B656;
      668: goto B668;
      680: goto B680;
      692: goto B692;
    else D.Trap('invalid continuation') end;
  B635:
    D.Reserve(1);
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    D.Words[D.Global(5)] := v2;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Global(16)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Cardinal(v6) shl (7 and 31));
    v8 := LongInt(Int64(v3) + (v7));
    v9 := D.Words[D.Global(15)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Global(7)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(D.Frame^+4)] := v12;
    v13 := D.Words[D.Global(5)];
    if v13=0 then begin D.Step(692); goto B692 end else begin D.Step(656); goto B656 end;
  B656:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(28)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(17)];
    v6 := v4 and (v5);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(680); goto B680 end else begin D.Step(668); goto B668 end;
  B668:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := v2 xor (v3);
    v5 := v4 or (2560);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ReturnFrame();
    Exit;
  B680:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := v2 xor (v3);
    v5 := v4 or (3584);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ReturnFrame();
    Exit;
  B692:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B697, B704, B708, B710;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      697: goto B697;
      704: goto B704;
      708: goto B708;
      710: goto B710;
    else D.Trap('invalid continuation') end;
  B697:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(10)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(708); goto B708 end else begin D.Step(704); goto B704 end;
  B704:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B708:
    D.ResultWord(1);
    PC := 710;
    D.Enter(7,D.Frame^);
    Exit;
  B710:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B711, B723, B724, B733, B738, B741, B746, B753, B759, B764, B777, B780, B784, B791, B796, B798, B800, B809, B814, B816, B818, B819, B822, B829, B831, B864, B867, B876, B881, B883, B885, B889, B897, B900, B901;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      711: goto B711;
      723: goto B723;
      724: goto B724;
      733: goto B733;
      738: goto B738;
      741: goto B741;
      746: goto B746;
      753: goto B753;
      759: goto B759;
      764: goto B764;
      777: goto B777;
      780: goto B780;
      784: goto B784;
      791: goto B791;
      796: goto B796;
      798: goto B798;
      800: goto B800;
      809: goto B809;
      814: goto B814;
      816: goto B816;
      818: goto B818;
      819: goto B819;
      822: goto B822;
      829: goto B829;
      831: goto B831;
      864: goto B864;
      867: goto B867;
      876: goto B876;
      881: goto B881;
      883: goto B883;
      885: goto B885;
      889: goto B889;
      897: goto B897;
      900: goto B900;
      901: goto B901;
    else D.Trap('invalid continuation') end;
  B711:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Pool()+10;
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    if v2=0 then begin D.Step(724); goto B724 end else begin D.Step(723); goto B723 end;
  B723:
    PC := 724;
    D.Enter(2,D.Frame^);
    Exit;
  B724:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Global(18)];
    v3 := v1 or (v2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Global(12)];
    if v4=0 then begin D.Step(738); goto B738 end else begin D.Step(733); goto B733 end;
  B733:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(17)];
    v3 := v1 and not (v2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(738); goto B738 end;
  B738:
    v1 := D.Words[D.Global(3)];
    if v1=0 then begin D.Step(746); goto B746 end else begin D.Step(741); goto B741 end;
  B741:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(18)];
    v3 := v1 and not (v2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(746); goto B746 end;
  B746:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(759); goto B759 end else begin D.Step(753); goto B753 end;
  B753:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(759); goto B759 end;
  B759:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(897); goto B897 end else begin D.Step(764); goto B764 end;
  B764:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := LongInt(Int64(v3) - (10));
    v5 := Ord((v4>=0) and (v4<=20));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(818); goto B818 end else begin D.Step(777); goto B777 end;
  B777:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B780:
    D.Words[D.Global(7)] := 0;
    begin D.Step(889); goto B889 end;
  B784:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(10)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(796); goto B796 end else begin D.Step(791); goto B791 end;
  B791:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(889); goto B889 end;
  B796:
    D.ResultWord(1);
    PC := 798;
    D.Enter(7,D.Frame^);
    Exit;
  B798:
    begin D.Step(889); goto B889 end;
  B800:
    D.Words[D.Global(7)] := 0;
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(10)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(814); goto B814 end else begin D.Step(809); goto B809 end;
  B809:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(889); goto B889 end;
  B814:
    D.ResultWord(1);
    PC := 816;
    D.Enter(7,D.Frame^);
    Exit;
  B816:
    begin D.Step(889); goto B889 end;
  B818:
    v1 := D.Argument();
    begin D.Step(819); goto B819 end;
  B819:
    v1 := D.Words[D.Global(4)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(829); goto B829 end end else begin D.Step(822); goto B822 end;
  B822:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 and (127);
    v3 := Ord(v2 >= 32);
    D.ResultWord(v3);
    begin D.Step(829); goto B829 end;
  B829:
    v1 := D.Argument();
    if v1=0 then begin D.Step(889); goto B889 end else begin D.Step(831); goto B831 end;
  B831:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Cardinal(v4) shl (7 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Global(15)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Global(7)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := v11 or (v12);
    v14 := D.Words[D.Global(19)];
    v15 := LongInt(Int64(v14) + (4));
    v16 := LongInt(RolDWord(Cardinal(v15),9 and 31));
    v17 := v13 or (v16);
    D.Words[D.Check(Int64(v10)+0)] := v17;
    v18 := D.Global(7);
    Inc(D.Words[D.Check(v18)],1);
    v19 := D.Words[D.Global(7)];
    v20 := D.Words[D.Global(11)];
    v21 := Ord(v19 >= v20);
    if v21=0 then begin D.Step(889); goto B889 end else begin D.Step(864); goto B864 end;
  B864:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(885); goto B885 end else begin D.Step(867); goto B867 end;
  B867:
    D.Words[D.Global(7)] := 0;
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(10)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(881); goto B881 end else begin D.Step(876); goto B876 end;
  B876:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(889); goto B889 end;
  B881:
    D.ResultWord(1);
    PC := 883;
    D.Enter(7,D.Frame^);
    Exit;
  B883:
    begin D.Step(889); goto B889 end;
  B885:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(7)] := v2;
    begin D.Step(889); goto B889 end;
  B889:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(759); goto B759 end;
  B897:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(901); goto B901 end else begin D.Step(900); goto B900 end;
  B900:
    PC := 901;
    D.Enter(2,D.Frame^);
    Exit;
  B901:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B902, B911, B912, B923, B927, B928, B929;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      902: goto B902;
      911: goto B911;
      912: goto B912;
      923: goto B923;
      927: goto B927;
      928: goto B928;
      929: goto B929;
    else D.Trap('invalid continuation') end;
  B902:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    if v3=0 then begin D.Step(912); goto B912 end else begin D.Step(911); goto B911 end;
  B911:
    PC := 912;
    D.Enter(2,D.Frame^);
    Exit;
  B912:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(25)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(26)] := v2;
    v3 := D.Words[D.Global(24)];
    D.ResultWord(v3);
    PC := 923;
    D.Invoke(D.Target(1),15);
    Exit;
  B923:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(928); goto B928 end else begin D.Step(927); goto B927 end;
  B927:
    D.ReturnFrame();
    Exit;
  B928:
    PC := 929;
    D.Enter(2,D.Frame^);
    Exit;
  B929:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B930, B936, B937, B942, B944, B945, B950;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      930: goto B930;
      936: goto B936;
      937: goto B937;
      942: goto B942;
      944: goto B944;
      945: goto B945;
      950: goto B950;
    else D.Trap('invalid continuation') end;
  B930:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(937); goto B937 end else begin D.Step(936); goto B936 end;
  B936:
    D.ReturnFrame();
    Exit;
  B937:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(945); goto B945 end else begin D.Step(942); goto B942 end;
  B942:
    PC := 944;
    D.Enter(20,D.Frame^);
    Exit;
  B944:
    D.ReturnFrame();
    Exit;
  B945:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 950;
    D.Enter(22,D.Frame^);
    Exit;
  B950:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B951, B957, B958, B963, B965, B966, B970;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      951: goto B951;
      957: goto B957;
      958: goto B958;
      963: goto B963;
      965: goto B965;
      966: goto B966;
      970: goto B970;
    else D.Trap('invalid continuation') end;
  B951:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(958); goto B958 end else begin D.Step(957); goto B957 end;
  B957:
    D.ReturnFrame();
    Exit;
  B958:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(966); goto B966 end else begin D.Step(963); goto B963 end;
  B963:
    PC := 965;
    D.Enter(20,D.Frame^);
    Exit;
  B965:
    D.ReturnFrame();
    Exit;
  B966:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 970;
    D.Enter(22,D.Frame^);
    Exit;
  B970:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B971, B999;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      971: goto B971;
      999: goto B999;
    else D.Trap('invalid continuation') end;
  B971:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Global(16)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Cardinal(v7) shl (7 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Global(15)];
    v13 := LongInt(Int64(v11) + (v12));
    D.Words[D.Check(D.Frame^+7)] := v13;
    v14 := D.Words[D.Global(27)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := LongInt(Int64(v15) - (v16));
    v18 := LongInt(Int64(v17) + (1));
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v18);
    PC := 999;
    D.Enter(17,D.Frame^);
    Exit;
  B999:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1000, B1012, B1013, B1019, B1022, B1029, B1031, B1036, B1038, B1045, B1047, B1048, B1052, B1053, B1054;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1000: goto B1000;
      1012: goto B1012;
      1013: goto B1013;
      1019: goto B1019;
      1022: goto B1022;
      1029: goto B1029;
      1031: goto B1031;
      1036: goto B1036;
      1038: goto B1038;
      1045: goto B1045;
      1047: goto B1047;
      1048: goto B1048;
      1052: goto B1052;
      1053: goto B1053;
      1054: goto B1054;
    else D.Trap('invalid continuation') end;
  B1000:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+31;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    if v3=0 then begin D.Step(1013); goto B1013 end else begin D.Step(1012); goto B1012 end;
  B1012:
    PC := 1013;
    D.Enter(2,D.Frame^);
    Exit;
  B1013:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1047); goto B1047 end else begin D.Step(1019); goto B1019 end;
  B1019:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1022:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(11)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1029;
    D.Enter(23,D.Frame^);
    Exit;
  B1029:
    begin D.Step(1048); goto B1048 end;
  B1031:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 1036;
    D.Enter(23,D.Frame^);
    Exit;
  B1036:
    begin D.Step(1048); goto B1048 end;
  B1038:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1045;
    D.Enter(23,D.Frame^);
    Exit;
  B1045:
    begin D.Step(1048); goto B1048 end;
  B1047:
    v1 := D.Argument();
    begin D.Step(1048); goto B1048 end;
  B1048:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1053); goto B1053 end else begin D.Step(1052); goto B1052 end;
  B1052:
    D.ReturnFrame();
    Exit;
  B1053:
    PC := 1054;
    D.Enter(2,D.Frame^);
    Exit;
  B1054:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1055, B1061, B1062, B1069, B1071, B1072, B1081;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1055: goto B1055;
      1061: goto B1061;
      1062: goto B1062;
      1069: goto B1069;
      1071: goto B1071;
      1072: goto B1072;
      1081: goto B1081;
    else D.Trap('invalid continuation') end;
  B1055:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(1062); goto B1062 end else begin D.Step(1061); goto B1061 end;
  B1061:
    D.ReturnFrame();
    Exit;
  B1062:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(11)];
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(1072); goto B1072 end else begin D.Step(1069); goto B1069 end;
  B1069:
    D.ResultWord(0);
    PC := 1071;
    D.Enter(9,D.Frame^);
    Exit;
  B1071:
    D.ReturnFrame();
    Exit;
  B1072:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1081;
    D.Enter(23,D.Frame^);
    Exit;
  B1081:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1082, B1093, B1097, B1101, B1103, B1104, B1109, B1111, B1112, B1117, B1118, B1124, B1127, B1129, B1155, B1161, B1174, B1176, B1178, B1198, B1204, B1217, B1219, B1220, B1224, B1225, B1226;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1082: goto B1082;
      1093: goto B1093;
      1097: goto B1097;
      1101: goto B1101;
      1103: goto B1103;
      1104: goto B1104;
      1109: goto B1109;
      1111: goto B1111;
      1112: goto B1112;
      1117: goto B1117;
      1118: goto B1118;
      1124: goto B1124;
      1127: goto B1127;
      1129: goto B1129;
      1155: goto B1155;
      1161: goto B1161;
      1174: goto B1174;
      1176: goto B1176;
      1178: goto B1178;
      1198: goto B1198;
      1204: goto B1204;
      1217: goto B1217;
      1219: goto B1219;
      1220: goto B1220;
      1224: goto B1224;
      1225: goto B1225;
      1226: goto B1226;
    else D.Trap('invalid continuation') end;
  B1082:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+34;
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1104); goto B1104 end else begin D.Step(1093); goto B1093 end;
  B1093:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1104); goto B1104 end else begin D.Step(1097); goto B1097 end;
  B1097:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1104); goto B1104 end else begin D.Step(1101); goto B1101 end;
  B1101:
    PC := 1103;
    D.Enter(20,D.Frame^);
    Exit;
  B1103:
    D.ReturnFrame();
    Exit;
  B1104:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(1112); goto B1112 end else begin D.Step(1109); goto B1109 end;
  B1109:
    PC := 1111;
    D.Enter(20,D.Frame^);
    Exit;
  B1111:
    D.ReturnFrame();
    Exit;
  B1112:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(1118); goto B1118 end else begin D.Step(1117); goto B1117 end;
  B1117:
    PC := 1118;
    D.Enter(2,D.Frame^);
    Exit;
  B1118:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1219); goto B1219 end else begin D.Step(1124); goto B1124 end;
  B1124:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1127:
    D.ResultWord(0);
    PC := 1129;
    D.Enter(9,D.Frame^);
    Exit;
  B1129:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Cardinal(v5) shl (7 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    v8 := D.Words[D.Global(15)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v10 := D.Words[D.Global(10)];
    v11 := D.Words[D.Global(6)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := LongInt(Int64(v12) - (1));
    D.Words[D.Check(D.Frame^+9)] := v13;
    v14 := Ord(v13 >= 0);
    if v14=0 then begin D.Step(1220); goto B1220 end else begin D.Step(1155); goto B1155 end;
  B1155:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(27)];
    v3 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1161;
    D.Enter(17,D.Frame^);
    Exit;
  B1161:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+128);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1155); goto B1155 end else begin D.Step(1174); goto B1174 end;
  B1174:
    begin D.Step(1220); goto B1220 end;
  B1176:
    D.ResultWord(1);
    PC := 1178;
    D.Enter(9,D.Frame^);
    Exit;
  B1178:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(16)];
    v3 := LongInt(Cardinal(v2) shl (7 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(15)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v7 := D.Words[D.Global(6)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(1220); goto B1220 end else begin D.Step(1198); goto B1198 end;
  B1198:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(27)];
    v3 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1204;
    D.Enter(17,D.Frame^);
    Exit;
  B1204:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+128);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1198); goto B1198 end else begin D.Step(1217); goto B1217 end;
  B1217:
    begin D.Step(1220); goto B1220 end;
  B1219:
    v1 := D.Argument();
    begin D.Step(1220); goto B1220 end;
  B1220:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1225); goto B1225 end else begin D.Step(1224); goto B1224 end;
  B1224:
    D.ReturnFrame();
    Exit;
  B1225:
    PC := 1226;
    D.Enter(2,D.Frame^);
    Exit;
  B1226:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1227, B1235, B1236, B1243, B1249, B1252, B1257;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1227: goto B1227;
      1235: goto B1235;
      1236: goto B1236;
      1243: goto B1243;
      1249: goto B1249;
      1252: goto B1252;
      1257: goto B1257;
    else D.Trap('invalid continuation') end;
  B1227:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(1236); goto B1236 end else begin D.Step(1235); goto B1235 end;
  B1235:
    D.ReturnFrame();
    Exit;
  B1236:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(10)];
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(1252); goto B1252 end else begin D.Step(1243); goto B1243 end;
  B1243:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Global(7)] := 0;
    D.ResultWord(0);
    PC := 1249;
    D.Enter(11,D.Frame^);
    Exit;
  B1249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  B1252:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := -(v2);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1257;
    D.Enter(22,D.Frame^);
    Exit;
  B1257:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1258, B1266, B1267, B1274, B1280, B1283, B1287;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1258: goto B1258;
      1266: goto B1266;
      1267: goto B1267;
      1274: goto B1274;
      1280: goto B1280;
      1283: goto B1283;
      1287: goto B1287;
    else D.Trap('invalid continuation') end;
  B1258:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(1267); goto B1267 end else begin D.Step(1266); goto B1266 end;
  B1266:
    D.ReturnFrame();
    Exit;
  B1267:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(10)];
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(1283); goto B1283 end else begin D.Step(1274); goto B1274 end;
  B1274:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Global(7)] := 0;
    D.ResultWord(0);
    PC := 1280;
    D.Enter(11,D.Frame^);
    Exit;
  B1280:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  B1283:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1287;
    D.Enter(22,D.Frame^);
    Exit;
  B1287:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1288, B1296, B1297, B1304, B1306, B1307, B1312, B1313, B1350, B1354, B1355, B1356;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      1288: goto B1288;
      1296: goto B1296;
      1297: goto B1297;
      1304: goto B1304;
      1306: goto B1306;
      1307: goto B1307;
      1312: goto B1312;
      1313: goto B1313;
      1350: goto B1350;
      1354: goto B1354;
      1355: goto B1355;
      1356: goto B1356;
    else D.Trap('invalid continuation') end;
  B1288:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1296); goto B1296 end;
  B1296:
    D.ReturnFrame();
    Exit;
  B1297:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(11)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1307); goto B1307 end else begin D.Step(1304); goto B1304 end;
  B1304:
    D.ResultWord(0);
    PC := 1306;
    D.Enter(9,D.Frame^);
    Exit;
  B1306:
    D.ReturnFrame();
    Exit;
  B1307:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(1313); goto B1313 end else begin D.Step(1312); goto B1312 end;
  B1312:
    PC := 1313;
    D.Enter(2,D.Frame^);
    Exit;
  B1313:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Cardinal(v4) shl (7 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Global(7)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Global(15)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Global(11)];
    v14 := D.Words[D.Global(7)];
    v15 := LongInt(Int64(v13) - (v14));
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Int64(v15) - (v16));
    D.ForwardWords(v10,v12,v17);
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Global(11)];
    v20 := LongInt(Int64(v18) + (v19));
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := LongInt(Int64(v20) - (v21));
    v23 := D.Words[D.Global(7)];
    v24 := LongInt(Int64(v22) - (v23));
    D.Words[D.Check(D.Frame^+5)] := v24;
    v25 := D.Words[D.Global(27)];
    v26 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v24);
    D.ResultWord(v25);
    D.ResultWord(v26);
    PC := 1350;
    D.Enter(17,D.Frame^);
    Exit;
  B1350:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1355); goto B1355 end else begin D.Step(1354); goto B1354 end;
  B1354:
    D.ReturnFrame();
    Exit;
  B1355:
    PC := 1356;
    D.Enter(2,D.Frame^);
    Exit;
  B1356:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1357, B1365, B1366, B1373, B1375, B1376, B1381, B1382, B1411, B1415, B1416, B1417;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      1357: goto B1357;
      1365: goto B1365;
      1366: goto B1366;
      1373: goto B1373;
      1375: goto B1375;
      1376: goto B1376;
      1381: goto B1381;
      1382: goto B1382;
      1411: goto B1411;
      1415: goto B1415;
      1416: goto B1416;
      1417: goto B1417;
    else D.Trap('invalid continuation') end;
  B1357:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(1366); goto B1366 end else begin D.Step(1365); goto B1365 end;
  B1365:
    D.ReturnFrame();
    Exit;
  B1366:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(11)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1376); goto B1376 end else begin D.Step(1373); goto B1373 end;
  B1373:
    D.ResultWord(0);
    PC := 1375;
    D.Enter(9,D.Frame^);
    Exit;
  B1375:
    D.ReturnFrame();
    Exit;
  B1376:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(1382); goto B1382 end else begin D.Step(1381); goto B1381 end;
  B1381:
    PC := 1382;
    D.Enter(2,D.Frame^);
    Exit;
  B1382:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Cardinal(v4) shl (7 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Global(7)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Global(15)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Global(11)];
    v15 := D.Words[D.Global(7)];
    v16 := LongInt(Int64(v14) - (v15));
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := LongInt(Int64(v16) - (v17));
    D.CopyWords(v12,v13,v18);
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Global(27)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v21);
    PC := 1411;
    D.Enter(17,D.Frame^);
    Exit;
  B1411:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1416); goto B1416 end else begin D.Step(1415); goto B1415 end;
  B1415:
    D.ReturnFrame();
    Exit;
  B1416:
    PC := 1417;
    D.Enter(2,D.Frame^);
    Exit;
  B1417:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1418;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1418: goto B1418;
    else D.Trap('invalid continuation') end;
  B1418:
    D.Reserve(1);
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := v4 and not (64);
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1436, B1438, B1451, B1453, B1461, B1466, B1467;
  var v1, v2: LongInt;
  begin
    case PC of
      1436: goto B1436;
      1438: goto B1438;
      1451: goto B1451;
      1453: goto B1453;
      1461: goto B1461;
      1466: goto B1466;
      1467: goto B1467;
    else D.Trap('invalid continuation') end;
  B1436:
    PC := 1438;
    D.Enter(19,D.Frame^);
    Exit;
  B1438:
    D.Words[D.Global(10)] := 25;
    D.Words[D.Global(11)] := 80;
    v1 := -(4);
    D.Words[D.Global(9)] := v1;
    D.Words[D.Global(8)] := 3;
    D.ResultWord(0);
    PC := 1451;
    D.Enter(4,D.Frame^);
    Exit;
  B1451:
    D.ResultWord(0);
    PC := 1453;
    D.Enter(5,D.Frame^);
    Exit;
  B1453:
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(5)] := 0;
    PC := 1461;
    D.Enter(20,D.Frame^);
    Exit;
  B1461:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1466;
    D.Enter(3,D.Frame^);
    Exit;
  B1466:
    PC := 1467;
    D.Enter(1,D.Frame^);
    Exit;
  B1467:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    96..109: Routine17;
    113..263: Routine18;
    265..371: Routine19;
    396..454: Routine3;
    455..499: Routine4;
    514..541: Routine5;
    556..620: Routine20;
    621..634: Routine1;
    635..692: Routine2;
    697..710: Routine21;
    711..901: Routine6;
    902..929: Routine22;
    930..950: Routine7;
    951..970: Routine8;
    971..999: Routine23;
    1000..1054: Routine9;
    1055..1081: Routine10;
    1082..1226: Routine11;
    1227..1257: Routine12;
    1258..1287: Routine13;
    1288..1356: Routine14;
    1357..1417: Routine15;
    1418..1418: Routine16;
    1436..1467: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
