unit ExAot141_netKernel;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from net/netKernel.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init141(var Image: TCodeModule);
procedure Run141(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init141(var Image: TCodeModule);
  const DataBytes: array[0..139] of Byte = (
    110,101,116,75,101,114,110,101,108,0,0,0,245,4,0,0,104,0,0,0,118,0,0,0,210,0,0,0,13,1,0,0,
    24,1,0,0,35,1,0,0,161,1,0,0,22,2,0,0,194,2,0,0,229,2,0,0,101,4,0,0,124,3,0,0,
    88,3,0,0,236,3,0,0,207,3,0,0,231,2,0,0,1,3,0,0,103,4,0,0,154,4,0,0,195,4,0,0,
    12,2,0,0,85,2,0,0,130,2,0,0,146,2,0,0,176,2,0,0,8,0,0,0,4,0,0,0,6,0,0,0,
    5,0,0,0,2,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'netKernel'; Path := Name+'.pas';
    Pool := 3; Procs := 26; Code := Procs;
    Multi := 3; Extra := 13;
    Globals := 16; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 56;
    Imports[2].Target := 0;
  end end;

procedure Run141(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B104;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      104: goto B104;
    else D.Trap('invalid continuation') end;
  B104:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Cardinal(v5) shl (3 and 31));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Cardinal(v7) shl (3 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.BitTransfer(False);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B118, B119, B124, B130, B131, B137, B138, B144, B152, B163, B172, B188, B201, B209;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      118: goto B118;
      119: goto B119;
      124: goto B124;
      130: goto B130;
      131: goto B131;
      137: goto B137;
      138: goto B138;
      144: goto B144;
      152: goto B152;
      163: goto B163;
      172: goto B172;
      188: goto B188;
      201: goto B201;
      209: goto B209;
    else D.Trap('invalid continuation') end;
  B118:
    D.SaveValues();
    begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(209); goto B209 end else begin D.Step(124); goto B124 end;
  B124:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(131); goto B131 end else begin D.Step(130); goto B130 end;
  B130:
    D.ReturnFrame();
    Exit;
  B131:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(138); goto B138 end else begin D.Step(137); goto B137 end;
  B137:
    D.ReturnFrame();
    Exit;
  B138:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(163); goto B163 end else begin D.Step(144); goto B144 end;
  B144:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 152;
    D.Enter(1,D.Frame^);
    Exit;
  B152:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v5)],v6);
    D.ReturnFrame();
    Exit;
  B163:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 172;
    D.Enter(1,D.Frame^);
    Exit;
  B172:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Check(D.Frame^+4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    Dec(D.Words[D.Check(v4)],v6);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := Ord(v8 = 2147483520);
    if v9=0 then begin D.Step(201); goto B201 end else begin D.Step(188); goto B188 end;
  B188:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    Inc(D.Words[D.Check(v2)],v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+2)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B201:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ForwardWords(v1,v2,4);
    begin D.Step(119); goto B119 end;
  B209:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B210, B214, B219, B225, B236, B247, B260, B268;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      210: goto B210;
      214: goto B214;
      219: goto B219;
      225: goto B225;
      236: goto B236;
      247: goto B247;
      260: goto B260;
      268: goto B268;
    else D.Trap('invalid continuation') end;
  B210:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(214); goto B214 end;
  B214:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(268); goto B268 end else begin D.Step(219); goto B219 end;
  B219:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(236); goto B236 end else begin D.Step(225); goto B225 end;
  B225:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v5)],v6);
    D.ReturnFrame();
    Exit;
  B236:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    Dec(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(260); goto B260 end else begin D.Step(247); goto B247 end;
  B247:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    Inc(D.Words[D.Check(v2)],v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+2)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B260:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ForwardWords(v1,v2,4);
    begin D.Step(214); goto B214 end;
  B268:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B269, B279;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      269: goto B269;
      279: goto B279;
    else D.Trap('invalid continuation') end;
  B269:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 279;
    D.Invoke(D.Target(1),28);
    Exit;
  B279:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B280, B290;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      280: goto B280;
      290: goto B290;
    else D.Trap('invalid continuation') end;
  B280:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 290;
    D.Invoke(D.Target(1),29);
    Exit;
  B290:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B291, B322, B325, B327, B328, B332, B336, B338, B342, B351, B354, B360, B365, B371, B375, B378, B386, B390, B395, B396, B405, B408;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      291: goto B291;
      322: goto B322;
      325: goto B325;
      327: goto B327;
      328: goto B328;
      332: goto B332;
      336: goto B336;
      338: goto B338;
      342: goto B342;
      351: goto B351;
      354: goto B354;
      360: goto B360;
      365: goto B365;
      371: goto B371;
      375: goto B375;
      378: goto B378;
      386: goto B386;
      390: goto B390;
      395: goto B395;
      396: goto B396;
      405: goto B405;
      408: goto B408;
    else D.Trap('invalid continuation') end;
  B291:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := LongInt(Int64(v5) + (4));
    v7 := LongInt(Int64(v6) - (1));
    v8 := SarLongInt(v7,2 and 31);
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := LongInt(Int64(v11) + (4));
    v13 := LongInt(Int64(v12) - (1));
    v14 := SarLongInt(v13,2 and 31);
    D.Words[D.Check(D.Frame^+10)] := v14;
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := Ord(v15 < 0);
    if v16<>0 then begin D.ResultWord(1); begin D.Step(325); goto B325 end end else begin D.Step(322); goto B322 end;
  B322:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(325); goto B325 end;
  B325:
    v1 := D.Argument();
    if v1=0 then begin D.Step(328); goto B328 end else begin D.Step(327); goto B327 end;
  B327:
    D.ReturnFrame();
    Exit;
  B328:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(336); goto B336 end end else begin D.Step(332); goto B332 end;
  B332:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    D.ResultWord(v3);
    begin D.Step(336); goto B336 end;
  B336:
    v1 := D.Argument();
    if v1=0 then begin D.Step(371); goto B371 end else begin D.Step(338); goto B338 end;
  B338:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(351); goto B351 end else begin D.Step(342); goto B342 end;
  B342:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B351:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 354;
    D.Enter(4,D.Frame^);
    Exit;
  B354:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(365); goto B365 end else begin D.Step(360); goto B360 end;
  B360:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B365:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B371:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(386); goto B386 end else begin D.Step(375); goto B375 end;
  B375:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 378;
    D.Enter(5,D.Frame^);
    Exit;
  B378:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B386:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 390;
    D.Enter(4,D.Frame^);
    Exit;
  B390:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(396); goto B396 end else begin D.Step(395); goto B395 end;
  B395:
    D.ReturnFrame();
    Exit;
  B396:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 405;
    D.Enter(1,D.Frame^);
    Exit;
  B405:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 408;
    D.Enter(5,D.Frame^);
    Exit;
  B408:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B417, B434, B441, B451, B463, B473, B477, B485, B491, B501, B511, B521;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      417: goto B417;
      434: goto B434;
      441: goto B441;
      451: goto B451;
      463: goto B463;
      473: goto B473;
      477: goto B477;
      485: goto B485;
      491: goto B491;
      501: goto B501;
      511: goto B511;
      521: goto B521;
    else D.Trap('invalid continuation') end;
  B417:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Mask^;
    v4 := v3 and not (3);
    D.Mask^ := v4;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(441); goto B441 end else begin D.Step(434); goto B434 end;
  B434:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Mask^ := v3;
    D.ReturnFrame();
    Exit;
  B441:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(463); goto B463 end else begin D.Step(451); goto B451 end;
  B451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(4)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    begin D.Step(521); goto B521 end;
  B463:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v3 >= v5);
    if v6=0 then begin D.Step(501); goto B501 end else begin D.Step(473); goto B473 end;
  B473:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(477); goto B477 end;
  B477:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(491); goto B491 end else begin D.Step(485); goto B485 end;
  B485:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(477); goto B477 end;
  B491:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    begin D.Step(511); goto B511 end;
  B501:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    begin D.Step(511); goto B511 end;
  B511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    begin D.Step(521); goto B521 end;
  B521:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B524, B533;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      524: goto B524;
      533: goto B533;
    else D.Trap('invalid continuation') end;
  B524:
    v1 := D.Words[D.Global(4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Global(4);
    D.ResultWord(v3);
    PC := 533;
    D.Enter(19,D.Frame^);
    Exit;
  B533:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B534, B549, B552, B561, B564, B569, B573, B578, B582, B594;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      534: goto B534;
      549: goto B549;
      552: goto B552;
      561: goto B561;
      564: goto B564;
      569: goto B569;
      573: goto B573;
      578: goto B578;
      582: goto B582;
      594: goto B594;
    else D.Trap('invalid continuation') end;
  B534:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(552); goto B552 end else begin D.Step(549); goto B549 end;
  B549:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  B552:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(564); goto B564 end else begin D.Step(561); goto B561 end;
  B561:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  B564:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(573); goto B573 end else begin D.Step(569); goto B569 end;
  B569:
    v1 := D.Words[D.Global(4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(4)] := v2;
    begin D.Step(573); goto B573 end;
  B573:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(582); goto B582 end else begin D.Step(578); goto B578 end;
  B578:
    D.Words[D.Global(4)] := 2147483520;
    begin D.Step(594); goto B594 end;
  B582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    begin D.Step(594); goto B594 end;
  B594:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B597, B601, B607, B612, B617, B619, B620, B622, B626, B630, B638, B640;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      597: goto B597;
      601: goto B601;
      607: goto B607;
      612: goto B612;
      617: goto B617;
      619: goto B619;
      620: goto B620;
      622: goto B622;
      626: goto B626;
      630: goto B630;
      638: goto B638;
      640: goto B640;
    else D.Trap('invalid continuation') end;
  B597:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    begin D.Step(601); goto B601 end;
  B601:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(607); goto B607 end;
  B607:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(617); goto B617 end end else begin D.Step(612); goto B612 end;
  B612:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 <= v3);
    D.ResultWord(v4);
    begin D.Step(617); goto B617 end;
  B617:
    v1 := D.Argument();
    if v1=0 then begin D.Step(622); goto B622 end else begin D.Step(619); goto B619 end;
  B619:
    PC := 620;
    D.Enter(13,D.Frame^);
    Exit;
  B620:
    begin D.Step(607); goto B607 end;
  B622:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 626;
    D.Enter(21,D.Frame^);
    Exit;
  B626:
    D.ResultWord(63);
    PC := 630;
    D.Enter(16,D.Frame^);
    Exit;
  B630:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 638;
    D.IndirectCall();
    Exit;
  B638:
    PC := 640;
    D.Enter(17,D.Frame^);
    Exit;
  B640:
    begin D.Step(601); goto B601 end;
  end;
  procedure Routine23;
  label B642, B650, B654, B656;
  var v1, v2: LongInt;
  begin
    case PC of
      642: goto B642;
      650: goto B650;
      654: goto B654;
      656: goto B656;
    else D.Trap('invalid continuation') end;
  B642:
    D.Reserve(1);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(650); goto B650 end;
  B650:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 654;
    D.Invoke(D.Target(1),15);
    Exit;
  B654:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 656;
    D.Enter(15,D.Frame^);
    Exit;
  B656:
    begin D.Step(650); goto B650 end;
  end;
  procedure Routine24;
  label B658, B670, B677, B683, B687;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      658: goto B658;
      670: goto B670;
      677: goto B677;
      683: goto B683;
      687: goto B687;
    else D.Trap('invalid continuation') end;
  B658:
    D.Reserve(1);
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.ProcessBase^;
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(687); goto B687 end else begin D.Step(670); goto B670 end;
  B670:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(687); goto B687 end else begin D.Step(677); goto B677 end;
  B677:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(687); goto B687 end else begin D.Step(683); goto B683 end;
  B683:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 687;
    D.Invoke(D.Target(1),12);
    Exit;
  B687:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B688, B700, B705;
  var v1, v2: LongInt;
  begin
    case PC of
      688: goto B688;
      700: goto B700;
      705: goto B705;
    else D.Trap('invalid continuation') end;
  B688:
    D.Reserve(1);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Token(0,24);
    D.ResultWord(v2);
    PC := 700;
    D.Invoke(D.Target(1),23);
    Exit;
  B700:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 705;
    D.Invoke(D.Target(1),3);
    Exit;
  B705:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B706, B716, B718, B720;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      706: goto B706;
      716: goto B716;
      718: goto B718;
      720: goto B720;
    else D.Trap('invalid continuation') end;
  B706:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 716;
    D.Invoke(D.Target(1),41);
    Exit;
  B716:
    v1 := D.Argument();
    if v1=0 then begin D.Step(720); goto B720 end else begin D.Step(718); goto B718 end;
  B718:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B720:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+3)] := 0;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+5)] := v10;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B741;
  var v1: LongInt;
  begin
    case PC of
      741: goto B741;
    else D.Trap('invalid continuation') end;
  B741:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B743, B759, B762;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      743: goto B743;
      759: goto B759;
      762: goto B762;
    else D.Trap('invalid continuation') end;
  B743:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v4 := D.Words[D.Global(10)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v5 >= v6);
    if v7=0 then begin D.Step(762); goto B762 end else begin D.Step(759); goto B759 end;
  B759:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  B762:
    v1 := D.Words[D.Global(10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B769, B798, B805, B807, B810, B815, B824, B832, B853;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      769: goto B769;
      798: goto B798;
      805: goto B805;
      807: goto B807;
      810: goto B810;
      815: goto B815;
      824: goto B824;
      832: goto B832;
      853: goto B853;
    else D.Trap('invalid continuation') end;
  B769:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Words[D.Global(10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Global(10)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Global(10)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Global(10)];
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := Ord(v9 = 2147483520);
    if v10<>0 then begin D.ResultWord(1); begin D.Step(805); goto B805 end end else begin D.Step(798); goto B798 end;
  B798:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <= v4);
    D.ResultWord(v5);
    begin D.Step(805); goto B805 end;
  B805:
    v1 := D.Argument();
    if v1=0 then begin D.Step(810); goto B810 end else begin D.Step(807); goto B807 end;
  B807:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  B810:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(832); goto B832 end else begin D.Step(815); goto B815 end;
  B815:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(832); goto B832 end else begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(810); goto B810 end;
  B832:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(10)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Global(10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Global(10)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 853;
    D.TransferProcess();
    Exit;
  B853:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B856, B877, B882, B884, B889;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      856: goto B856;
      877: goto B877;
      882: goto B882;
      884: goto B884;
      889: goto B889;
    else D.Trap('invalid continuation') end;
  B856:
    D.Reserve(2);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v3 := D.Words[D.Global(10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v4 := D.Words[D.Global(10)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Global(10)] := v5;
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(884); goto B884 end else begin D.Step(877); goto B877 end;
  B877:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Global(10)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 882;
    D.TransferProcess();
    Exit;
  B882:
    begin D.Step(889); goto B889 end;
  B884:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Global(9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 889;
    D.TransferProcess();
    Exit;
  B889:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B892, B907, B910, B918, B924, B926, B936, B938, B940, B947, B957, B963, B972;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      892: goto B892;
      907: goto B907;
      910: goto B910;
      918: goto B918;
      924: goto B924;
      926: goto B926;
      936: goto B936;
      938: goto B938;
      940: goto B940;
      947: goto B947;
      957: goto B957;
      963: goto B963;
      972: goto B972;
    else D.Trap('invalid continuation') end;
  B892:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    if v5=0 then begin D.Step(910); goto B910 end else begin D.Step(907); goto B907 end;
  B907:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  B910:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 1;
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(924); goto B924 end end else begin D.Step(918); goto B918 end;
  B918:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(924); goto B924 end;
  B924:
    v1 := D.Argument();
    if v1=0 then begin D.Step(938); goto B938 end else begin D.Step(926); goto B926 end;
  B926:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(10)] := v3;
    v4 := D.Check(D.Frame^+7);
    v5 := D.Words[D.Global(10)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 936;
    D.TransferProcess();
    Exit;
  B936:
    begin D.Step(972); goto B972 end;
  B938:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(940); goto B940 end;
  B940:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(963); goto B963 end else begin D.Step(947); goto B947 end;
  B947:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 >= v5);
    if v6=0 then begin D.Step(963); goto B963 end else begin D.Step(957); goto B957 end;
  B957:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(940); goto B940 end;
  B963:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    begin D.Step(972); goto B972 end;
  B972:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B975, B1001;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      975: goto B975;
      1001: goto B1001;
    else D.Trap('invalid continuation') end;
  B975:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := 1;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(10)] := v7;
    v8 := D.ProcessBase^;
    D.Words[D.Global(9)] := v8;
    v9 := D.Check(D.Frame^+6);
    v10 := D.Words[D.Global(10)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1001;
    D.TransferProcess();
    Exit;
  B1001:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1004, B1023, B1033, B1039, B1041, B1048, B1050, B1057, B1067, B1073, B1082, B1087, B1094, B1096, B1103, B1108, B1110, B1115, B1117, B1122;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1004: goto B1004;
      1023: goto B1023;
      1033: goto B1033;
      1039: goto B1039;
      1041: goto B1041;
      1048: goto B1048;
      1050: goto B1050;
      1057: goto B1057;
      1067: goto B1067;
      1073: goto B1073;
      1082: goto B1082;
      1087: goto B1087;
      1094: goto B1094;
      1096: goto B1096;
      1103: goto B1103;
      1108: goto B1108;
      1110: goto B1110;
      1115: goto B1115;
      1117: goto B1117;
      1122: goto B1122;
    else D.Trap('invalid continuation') end;
  B1004:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Mask^;
    v4 := v3 and not (3);
    D.Mask^ := v4;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(1117); goto B1117 end else begin D.Step(1023); goto B1023 end;
  B1023:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+3)] := 1;
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1039); goto B1039 end end else begin D.Step(1033); goto B1033 end;
  B1033:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(1039); goto B1039 end;
  B1039:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1048); goto B1048 end else begin D.Step(1041); goto B1041 end;
  B1041:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(10)] := v3;
    begin D.Step(1082); goto B1082 end;
  B1048:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1050); goto B1050 end;
  B1050:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1073); goto B1073 end else begin D.Step(1057); goto B1057 end;
  B1057:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 >= v5);
    if v6=0 then begin D.Step(1073); goto B1073 end else begin D.Step(1067); goto B1067 end;
  B1067:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1050); goto B1050 end;
  B1073:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    begin D.Step(1082); goto B1082 end;
  B1082:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1096); goto B1096 end else begin D.Step(1087); goto B1087 end;
  B1087:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(9)] := v1;
    v2 := D.Check(D.Frame^+7);
    v3 := D.Words[D.Global(10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1094;
    D.TransferProcess();
    Exit;
  B1094:
    begin D.Step(1122); goto B1122 end;
  B1096:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1110); goto B1110 end else begin D.Step(1103); goto B1103 end;
  B1103:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Global(10)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1108;
    D.TransferProcess();
    Exit;
  B1108:
    begin D.Step(1122); goto B1122 end;
  B1110:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1115;
    D.TransferProcess();
    Exit;
  B1115:
    begin D.Step(1122); goto B1122 end;
  B1117:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1122;
    D.TransferProcess();
    Exit;
  B1122:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1125;
  var v1: LongInt;
  begin
    case PC of
      1125: goto B1125;
    else D.Trap('invalid continuation') end;
  B1125:
    v1 := D.ProcessBase^;
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1127, B1137, B1153;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1127: goto B1127;
      1137: goto B1137;
      1153: goto B1153;
    else D.Trap('invalid continuation') end;
  B1127:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1153); goto B1153 end else begin D.Step(1137); goto B1137 end;
  B1137:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    D.ReturnFrame();
    Exit;
  B1153:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+0)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1178, B1188, B1192;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1178: goto B1178;
      1188: goto B1188;
      1192: goto B1192;
    else D.Trap('invalid continuation') end;
  B1178:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v4 = v6);
    if v7=0 then begin D.Step(1192); goto B1192 end else begin D.Step(1188); goto B1188 end;
  B1188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1192:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v3)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+1)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v9)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v13)+0)] := v15;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1219, B1229, B1230, B1236, B1242, B1248, B1252;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1219: goto B1219;
      1229: goto B1229;
      1230: goto B1230;
      1236: goto B1236;
      1242: goto B1242;
      1248: goto B1248;
      1252: goto B1252;
    else D.Trap('invalid continuation') end;
  B1219:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1230); goto B1230 end else begin D.Step(1229); goto B1229 end;
  B1229:
    D.ReturnFrame();
    Exit;
  B1230:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(1242); goto B1242 end else begin D.Step(1236); goto B1236 end;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1242); goto B1242 end;
  B1242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(1252); goto B1252 end else begin D.Step(1248); goto B1248 end;
  B1248:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1269, B1293, B1299, B1310, B1312, B1316, B1325, B1328, B1332, B1335, B1338, B1348, B1354, B1358, B1364, B1366, B1370, B1374;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1269: goto B1269;
      1293: goto B1293;
      1299: goto B1299;
      1310: goto B1310;
      1312: goto B1312;
      1316: goto B1316;
      1325: goto B1325;
      1328: goto B1328;
      1332: goto B1332;
      1335: goto B1335;
      1338: goto B1338;
      1348: goto B1348;
      1354: goto B1354;
      1358: goto B1358;
      1364: goto B1364;
      1366: goto B1366;
      1370: goto B1370;
      1374: goto B1374;
    else D.Trap('invalid continuation') end;
  B1269:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1293;
    D.Invoke(D.Target(1),11);
    Exit;
  B1293:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(1);
    PC := 1299;
    D.Invoke(D.Target(1),11);
    Exit;
  B1299:
    v1 := D.Global(7);
    v2 := D.Token(0,23);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(256);
    PC := 1310;
    D.Invoke(D.Target(1),41);
    Exit;
  B1310:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1316); goto B1316 end else begin D.Step(1312); goto B1312 end;
  B1312:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1316:
    v1 := D.Words[D.Global(6)];
    v2 := D.Token(0,22);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(256);
    D.ResultWord(10);
    PC := 1325;
    D.Enter(9,D.Frame^);
    Exit;
  B1325:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1332); goto B1332 end else begin D.Step(1328); goto B1328 end;
  B1328:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1332:
    PC := 1335;
    D.Invoke(D.Target(1),6);
    Exit;
  B1335:
    PC := 1338;
    D.Invoke(D.Target(1),1);
    Exit;
  B1338:
    v1 := D.Argument();
    D.Words[D.Global(11)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Global(3)] := v3;
    PC := 1348;
    D.Invoke(D.Target(1),33);
    Exit;
  B1348:
    v1 := D.Token(0,25);
    D.ResultWord(v1);
    PC := 1354;
    D.Invoke(D.Target(1),40);
    Exit;
  B1354:
    v1 := D.Argument();
    PC := 1358;
    D.Invoke(D.Target(1),7);
    Exit;
  B1358:
    v1 := D.Token(0,24);
    D.ResultWord(v1);
    PC := 1364;
    D.Invoke(D.Target(1),22);
    Exit;
  B1364:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1370); goto B1370 end else begin D.Step(1366); goto B1366 end;
  B1366:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1370:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 1374;
    D.Invoke(D.Target(1),2);
    Exit;
  B1374:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    104..104: Routine1;
    118..209: Routine2;
    210..268: Routine3;
    269..279: Routine4;
    280..290: Routine5;
    291..408: Routine6;
    417..521: Routine7;
    524..533: Routine21;
    534..594: Routine8;
    597..640: Routine22;
    642..656: Routine23;
    658..687: Routine24;
    688..705: Routine25;
    706..720: Routine9;
    741..741: Routine10;
    743..762: Routine16;
    769..853: Routine17;
    856..889: Routine13;
    892..972: Routine12;
    975..1001: Routine15;
    1004..1122: Routine14;
    1125..1125: Routine11;
    1127..1153: Routine18;
    1178..1192: Routine19;
    1219..1252: Routine20;
    1269..1374: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
