unit ExAot127_romSCSI;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drvws/romSCSI.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init127(var Image: TCodeModule);
procedure Run127(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init127(var Image: TCodeModule);
  const DataBytes: array[0..71] of Byte = (
    114,111,109,83,67,83,73,0,214,3,0,0,64,0,0,0,144,0,0,0,185,0,0,0,228,0,0,0,17,1,0,0,
    66,1,0,0,138,1,0,0,171,1,0,0,197,1,0,0,237,1,0,0,126,2,0,0,171,2,0,0,49,3,0,0,
    82,3,0,0,112,3,0,0);

  begin with Image do begin
    Name := 'romSCSI'; Path := Name+'.pas';
    Pool := 2; Procs := 16; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 13; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run127(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B64;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      64: goto B64;
    else D.Trap('invalid continuation') end;
  B64:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := 4095;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v2)+1)] := 63;
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v3)+2)] := 4095;
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v4)+3)] := 191;
    v5 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v5)+5)] := 319;
    v6 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v6)+4)] := 383;
    v7 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v7)+7)] := 447;
    v8 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v8)+6)] := 383;
    v9 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v9)+16)] := 8;
    v10 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v10)+17)] := 0;
    v11 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v11)+18)] := 0;
    v12 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v12)+19)] := 0;
    v13 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v13)+20)] := 8;
    v14 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v14)+21)] := 0;
    v15 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v15)+48)] := 255;
    v16 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v16)+80)] := 0;
    v17 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v17)+112)] := 0;
    v18 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v18)+96)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B144, B152, B168, B170, B179;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      144: goto B144;
      152: goto B152;
      168: goto B168;
      170: goto B170;
      179: goto B179;
    else D.Trap('invalid continuation') end;
  B144:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 100000;
    begin D.Step(152); goto B152 end;
  B152:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1610612736);
    v4 := Ord(v3 = 1073741824);
    if v4=0 then begin D.Step(170); goto B170 end else begin D.Step(168); goto B168 end;
  B168:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B170:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(152); goto B152 end else begin D.Step(179); goto B179 end;
  B179:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+96)] := 0;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B185, B199, B208, B218, B227;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      185: goto B185;
      199: goto B199;
      208: goto B208;
      218: goto B218;
      227: goto B227;
    else D.Trap('invalid continuation') end;
  B185:
    D.Reserve(2);
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+96)] := 67108864;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 10;
    begin D.Step(199); goto B199 end;
  B199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(199); goto B199 end else begin D.Step(208); goto B208 end;
  B208:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+96)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 1000;
    begin D.Step(218); goto B218 end;
  B218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(218); goto B218 end else begin D.Step(227); goto B227 end;
  B227:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B228, B231, B233, B235, B236, B245, B247, B249, B265, B267;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      228: goto B228;
      231: goto B231;
      233: goto B233;
      235: goto B235;
      236: goto B236;
      245: goto B245;
      247: goto B247;
      249: goto B249;
      265: goto B265;
      267: goto B267;
    else D.Trap('invalid continuation') end;
  B228:
    D.Reserve(1);
    PC := 231;
    D.Enter(2,D.Frame^);
    Exit;
  B231:
    v1 := D.Argument();
    if v1=0 then begin D.Step(235); goto B235 end else begin D.Step(233); goto B233 end;
  B233:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B235:
    PC := 236;
    D.Enter(1,D.Frame^);
    Exit;
  B236:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+96)] := 33423360;
    PC := 245;
    D.Enter(2,D.Frame^);
    Exit;
  B245:
    v1 := D.Argument();
    if v1=0 then begin D.Step(249); goto B249 end else begin D.Step(247); goto B247 end;
  B247:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B249:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1610612736);
    v4 := Ord(v3 = 1073741824);
    if v4=0 then begin D.Step(267); goto B267 end else begin D.Step(265); goto B265 end;
  B265:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B267:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+96)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B273, B278, B279, B281, B286, B292, B293, B294, B295, B299, B304, B309;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      273: goto B273;
      278: goto B278;
      279: goto B279;
      281: goto B281;
      286: goto B286;
      292: goto B292;
      293: goto B293;
      294: goto B294;
      295: goto B295;
      299: goto B299;
      304: goto B304;
      309: goto B309;
    else D.Trap('invalid continuation') end;
  B273:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 7;
    begin D.Step(278); goto B278 end;
  B278:
    PC := 279;
    D.Enter(4,D.Frame^);
    Exit;
  B279:
    v1 := D.Argument();
    if v1=0 then begin D.Step(286); goto B286 end else begin D.Step(281); goto B281 end;
  B281:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(309); goto B309 end;
  B286:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (3);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(295); goto B295 end else begin D.Step(292); goto B292 end;
  B292:
    PC := 293;
    D.Enter(3,D.Frame^);
    Exit;
  B293:
    PC := 294;
    D.Enter(4,D.Frame^);
    Exit;
  B294:
    v1 := D.Argument();
    begin D.Step(295); goto B295 end;
  B295:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(304); goto B304 end else begin D.Step(299); goto B299 end;
  B299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B304:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(278); goto B278 end;
  B309:
    D.ForwardWords(16384,8390656,1024);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B322, B344, B353, B359, B366, B371, B373, B377, B380, B386, B391;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      322: goto B322;
      344: goto B344;
      353: goto B353;
      359: goto B359;
      366: goto B366;
      371: goto B371;
      373: goto B373;
      377: goto B377;
      380: goto B380;
      386: goto B386;
      391: goto B391;
    else D.Trap('invalid continuation') end;
  B322:
    D.Reserve(2);
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := 16;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+0)] := 17;
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+0)] := 25;
    v4 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v4)+0)] := 8;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 99;
    begin D.Step(344); goto B344 end;
  B344:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(344); goto B344 end else begin D.Step(353); goto B353 end;
  B353:
    D.Words[D.Check(D.Frame^+4)] := 100000;
    begin D.Step(359); goto B359 end;
  B359:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(371); goto B371 end end else begin D.Step(366); goto B366 end;
  B366:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(371); goto B371 end;
  B371:
    v1 := D.Argument();
    if v1=0 then begin D.Step(359); goto B359 end else begin D.Step(373); goto B373 end;
  B373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(380); goto B380 end else begin D.Step(377); goto B377 end;
  B377:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B380:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (4);
    if v3=0 then begin D.Step(391); goto B391 end else begin D.Step(386); goto B386 end;
  B386:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B391:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B394;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      394: goto B394;
    else D.Trap('invalid continuation') end;
  B394:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(Int64(v3)+8)] := 133;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := SarLongInt(v7,8 and 31);
    D.Words[D.Check(Int64(v6)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := SarLongInt(v12,8 and 31);
    v14 := D.Check(Int64(v13)+128);
    D.Words[D.Check(Int64(v11)+3)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v15)+8)] := 135;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B427;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      427: goto B427;
    else D.Trap('invalid continuation') end;
  B427:
    D.Reserve(1);
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+8)] := 134;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := 84;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+8)] := 135;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B453;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      453: goto B453;
    else D.Trap('invalid continuation') end;
  B453:
    D.Reserve(1);
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+8)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+7)] := 255;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+7)] := 191;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+4)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+4)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+5)] := 255;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+5)] := 191;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+8)] := 132;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B493, B505, B511, B512, B520, B525, B536, B545, B549, B556, B561, B563, B575, B580, B584, B586, B588, B593, B599, B629, B637;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      493: goto B493;
      505: goto B505;
      511: goto B511;
      512: goto B512;
      520: goto B520;
      525: goto B525;
      536: goto B536;
      545: goto B545;
      549: goto B549;
      556: goto B556;
      561: goto B561;
      563: goto B563;
      575: goto B575;
      580: goto B580;
      584: goto B584;
      586: goto B586;
      588: goto B588;
      593: goto B593;
      599: goto B599;
      629: goto B629;
      637: goto B637;
    else D.Trap('invalid continuation') end;
  B493:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 16384;
    D.Words[D.Check(D.Frame^+7)] := 5;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 505;
    D.Enter(6,D.Frame^);
    Exit;
  B505:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(512); goto B512 end else begin D.Step(511); goto B511 end;
  B511:
    D.ReturnFrame();
    Exit;
  B512:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := 25;
    D.Words[D.Check(D.Frame^+10)] := 128;
    PC := 520;
    D.Enter(8,D.Frame^);
    Exit;
  B520:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(RolDWord(Cardinal(v1),10 and 31));
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 525;
    D.Enter(7,D.Frame^);
    Exit;
  B525:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 99;
    begin D.Step(536); goto B536 end;
  B536:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(536); goto B536 end else begin D.Step(545); goto B545 end;
  B545:
    D.Words[D.Check(D.Frame^+5)] := 50000;
    begin D.Step(549); goto B549 end;
  B549:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(561); goto B561 end end else begin D.Step(556); goto B556 end;
  B556:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(561); goto B561 end;
  B561:
    v1 := D.Argument();
    if v1=0 then begin D.Step(549); goto B549 end else begin D.Step(563); goto B563 end;
  B563:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (191);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v5 > 1);
    if v6=0 then begin D.Step(580); goto B580 end else begin D.Step(575); goto B575 end;
  B575:
    v1 := D.Words[D.Global(7)];
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    begin D.Step(580); goto B580 end;
  B580:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(586); goto B586 end end else begin D.Step(584); goto B584 end;
  B584:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    begin D.Step(586); goto B586 end;
  B586:
    v1 := D.Argument();
    if v1=0 then begin D.Step(593); goto B593 end else begin D.Step(588); goto B588 end;
  B588:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B593:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (256));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(599); goto B599 end;
  B599:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v2)+0)];
    v5 := D.Words[D.Check(Int64(v2)+0)];
    v6 := D.Words[D.Check(Int64(v2)+0)];
    v7 := LongInt(RolDWord(Cardinal(v6),8 and 31));
    v8 := v5 or (v7);
    v9 := LongInt(RolDWord(Cardinal(v8),8 and 31));
    v10 := v4 or (v9);
    v11 := LongInt(RolDWord(Cardinal(v10),8 and 31));
    v12 := v3 or (v11);
    D.Words[D.Check(Int64(v1)+0)] := v12;
    v13 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := Ord(v14 = v15);
    if v16=0 then begin D.Step(599); goto B599 end else begin D.Step(629); goto B629 end;
  B629:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(545); goto B545 end else begin D.Step(637); goto B637 end;
  B637:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B638, B643, B648, B653, B656, B658, B659, B672, B681;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      638: goto B638;
      643: goto B643;
      648: goto B648;
      653: goto B653;
      656: goto B656;
      658: goto B658;
      659: goto B659;
      672: goto B672;
      681: goto B681;
    else D.Trap('invalid continuation') end;
  B638:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 8;
    begin D.Step(643); goto B643 end;
  B643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 648;
    D.Enter(10,D.Frame^);
    Exit;
  B648:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(656); goto B656 end end else begin D.Step(653); goto B653 end;
  B653:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(656); goto B656 end;
  B656:
    v1 := D.Argument();
    if v1=0 then begin D.Step(659); goto B659 end else begin D.Step(658); goto B658 end;
  B658:
    D.ReturnFrame();
    Exit;
  B659:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := 208;
    v2 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v2)],1);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 25000;
    begin D.Step(672); goto B672 end;
  B672:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(672); goto B672 end else begin D.Step(681); goto B681 end;
  B681:
    begin D.Step(643); goto B643 end;
  end;
  procedure Routine12;
  label B683, B723, B744, B753, B774, B783, B789, B796, B802, B804, B808, B813;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      683: goto B683;
      723: goto B723;
      744: goto B744;
      753: goto B753;
      774: goto B774;
      783: goto B783;
      789: goto B789;
      796: goto B796;
      802: goto B802;
      804: goto B804;
      808: goto B808;
      813: goto B813;
    else D.Trap('invalid continuation') end;
  B683:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Global(8)] := 8650752;
    D.Words[D.Global(4)] := 8650768;
    D.Words[D.Global(6)] := 8650769;
    D.Words[D.Global(7)] := 8650770;
    D.Words[D.Global(5)] := 8650772;
    D.Words[D.Global(3)] := 8716288;
    PC := 723;
    D.Enter(9,D.Frame^);
    Exit;
  B723:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+0)] := 2;
    v4 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+0)] := 208;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 99;
    begin D.Step(744); goto B744 end;
  B744:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(744); goto B744 end else begin D.Step(753); goto B753 end;
  B753:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := 16;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+0)] := 17;
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+0)] := 25;
    v4 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v4)+0)] := 209;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 99;
    begin D.Step(774); goto B774 end;
  B774:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(774); goto B774 end else begin D.Step(783); goto B783 end;
  B783:
    D.Words[D.Check(D.Frame^+5)] := 100000;
    begin D.Step(789); goto B789 end;
  B789:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(802); goto B802 end end else begin D.Step(796); goto B796 end;
  B796:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (129);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(802); goto B802 end;
  B802:
    v1 := D.Argument();
    if v1=0 then begin D.Step(789); goto B789 end else begin D.Step(804); goto B804 end;
  B804:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(813); goto B813 end else begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B813:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B817, B840, B849;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      817: goto B817;
      840: goto B840;
      849: goto B849;
    else D.Trap('invalid continuation') end;
  B817:
    D.Reserve(2);
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+0)] := 2;
    v4 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+0)] := 208;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 99;
    begin D.Step(840); goto B840 end;
  B840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(840); goto B840 end else begin D.Step(849); goto B849 end;
  B849:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B850, B852, B855, B859, B862, B866, B867, B868, B869, B872, B875, B879;
  var v1, v2: LongInt;
  begin
    case PC of
      850: goto B850;
      852: goto B852;
      855: goto B855;
      859: goto B859;
      862: goto B862;
      866: goto B866;
      867: goto B867;
      868: goto B868;
      869: goto B869;
      872: goto B872;
      875: goto B875;
      879: goto B879;
    else D.Trap('invalid continuation') end;
  B850:
    D.Reserve(1);
    begin D.Step(852); goto B852 end;
  B852:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 855;
    D.Enter(12,D.Frame^);
    Exit;
  B855:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(868); goto B868 end else begin D.Step(859); goto B859 end;
  B859:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 862;
    D.Enter(11,D.Frame^);
    Exit;
  B862:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(868); goto B868 end else begin D.Step(866); goto B866 end;
  B866:
    PC := 867;
    D.Enter(13,D.Frame^);
    Exit;
  B867:
    D.ReturnFrame();
    Exit;
  B868:
    PC := 869;
    D.Enter(13,D.Frame^);
    Exit;
  B869:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 872;
    D.Enter(5,D.Frame^);
    Exit;
  B872:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 875;
    D.Enter(5,D.Frame^);
    Exit;
  B875:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(852); goto B852 end else begin D.Step(879); goto B879 end;
  B879:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B880, B981;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      880: goto B880;
      981: goto B981;
    else D.Trap('invalid continuation') end;
  B880:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 16128;
    D.Words[D.Check(D.Frame^+6)] := 16128;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (8));
    D.Words[D.Check(Int64(16128)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (10));
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+3)] := 0;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+5)] := 16383;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Check(Int64(v10)+20);
    D.Words[D.Check(Int64(v9)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+6)] := 0;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := LongInt(Int64(v15) + (9));
    D.Words[D.Check(Int64(v14)+0)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    D.Words[D.Check(D.Frame^+4)] := v18;
    v19 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v19)],1);
    v20 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v20)+0)] := 5;
    v21 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v21)],1);
    v22 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v22)+0)] := 0;
    v23 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v23)],1);
    v24 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v24)+0)] := 1;
    v25 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v25)],1);
    v26 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v26)+0)] := 0;
    v27 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v27)],1);
    v28 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v28)+0)] := 16384;
    v29 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v29)],1);
    v30 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v30)+0)] := 1024;
    v31 := D.Words[D.Check(D.Frame^+6)];
    v32 := D.Words[D.Check(Int64(v31)+0)];
    v33 := D.Words[D.Check(Int64(v32)+0)];
    D.Words[D.Check(D.Frame^+4)] := v33;
    D.Words[D.Check(Int64(v33)+0)] := 8488384;
    v34 := D.Check(D.Frame^+6);
    D.ResultWord(v34);
    D.ResultWord(v34);
    PC := 981;
    D.TransferProcess();
    Exit;
  B981:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B982, B988, B997, B1004, B1005;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      982: goto B982;
      988: goto B988;
      997: goto B997;
      1004: goto B1004;
      1005: goto B1005;
    else D.Trap('invalid continuation') end;
  B982:
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(10)] := 20000;
    begin D.Step(988); goto B988 end;
  B988:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(9)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(988); goto B988 end else begin D.Step(997); goto B997 end;
  B997:
    D.Words[D.Global(2)] := 8391680;
    PC := 1004;
    D.Enter(14,D.Frame^);
    Exit;
  B1004:
    PC := 1005;
    D.Enter(15,D.Frame^);
    Exit;
  B1005:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    64..64: Routine1;
    144..179: Routine2;
    185..227: Routine3;
    228..267: Routine4;
    273..309: Routine5;
    322..391: Routine6;
    394..394: Routine7;
    427..427: Routine8;
    453..453: Routine9;
    493..637: Routine10;
    638..681: Routine11;
    683..813: Routine12;
    817..849: Routine13;
    850..879: Routine14;
    880..981: Routine15;
    982..1005: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
