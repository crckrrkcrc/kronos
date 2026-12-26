unit ExAot749_ve;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/ve.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init749(var Image: TCodeModule);
procedure Run749(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init749(var Image: TCodeModule);
  const DataBytes: array[0..607] of Byte = (
    118,101,0,0,243,0,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,
    65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,
    65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,
    65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,
    65,1,0,0,65,1,0,0,65,1,0,0,27,1,0,0,65,1,0,0,46,1,0,0,65,1,0,0,65,1,0,0,
    65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,
    65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,
    65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,
    65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,
    65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,
    65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,
    65,1,0,0,65,1,0,0,65,1,0,0,24,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,
    65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,
    65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,
    65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,65,1,0,0,
    229,0,0,0,236,0,0,0,222,0,0,0,215,0,0,0,32,118,101,32,91,32,102,105,108,101,110,97,109,101,32,32,
    93,32,91,45,110,93,92,110,0,0,0,0,37,115,32,63,32,0,0,0,37,99,92,110,0,0,0,0,37,115,92,110,
    0,0,0,0,230,5,0,0,44,0,0,0,154,0,0,0,196,0,0,0,78,1,0,0,216,1,0,0,173,2,0,0,
    48,5,0,0,74,5,0,0,162,5,0,0,174,5,0,0,5,0,0,0,4,0,0,0,4,0,0,0,11,0,0,0);

  begin with Image do begin
    Name := 've'; Path := Name+'.pas';
    Pool := 137; Procs := 11; Code := Procs;
    Multi := 2; Extra := 15;
    Globals := 19; SetLength(Imports,12);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 859;
    Imports[1].Target := 856;
    Imports[2].Target := 558;
    Imports[3].Target := 851;
    Imports[4].Target := 850;
    Imports[5].Target := 573;
    Imports[6].Target := 572;
    Imports[7].Target := 857;
    Imports[8].Target := 845;
    Imports[9].Target := 847;
    Imports[10].Target := 55;
    Imports[11].Target := 556;
  end end;

procedure Run749(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B44, B50, B54, B58, B75, B79, B91, B100, B113, B126, B135, B139, B153;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      44: goto B44;
      50: goto B50;
      54: goto B54;
      58: goto B58;
      75: goto B75;
      79: goto B79;
      91: goto B91;
      100: goto B100;
      113: goto B113;
      126: goto B126;
      135: goto B135;
      139: goto B139;
      153: goto B153;
    else D.Trap('invalid continuation') end;
  B44:
    D.Reserve(3);
    D.ResultWord(0);
    PC := 50;
    D.Invoke(D.Target(5),5);
    Exit;
  B50:
    D.ResultWord(1);
    PC := 54;
    D.Invoke(D.Target(5),3);
    Exit;
  B54:
    D.ResultWord(1);
    PC := 58;
    D.Invoke(D.Target(5),2);
    Exit;
  B58:
    v1 := D.ExternalWord(D.Target(6),10);
    v2 := D.ExternalWord(D.Target(6),11);
    v3 := D.ExternalWord(D.Target(6),10);
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.ExternalWord(D.Target(6),10);
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 75;
    D.Invoke(D.Target(7),7);
    Exit;
  B75:
    D.ResultWord(3);
    PC := 79;
    D.Invoke(D.Target(5),2);
    Exit;
  B79:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 91;
    D.Invoke(D.Target(7),5);
    Exit;
  B91:
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(2399);
    D.ResultWord(0);
    PC := 100;
    D.Invoke(D.Target(7),9);
    Exit;
  B100:
    D.ResultWord(2399);
    D.ResultWord(0);
    D.ResultWord(2399);
    D.ResultWord(1799);
    PC := 113;
    D.Invoke(D.Target(7),9);
    Exit;
  B113:
    D.ResultWord(2399);
    D.ResultWord(1799);
    D.ResultWord(0);
    D.ResultWord(1799);
    PC := 126;
    D.Invoke(D.Target(7),9);
    Exit;
  B126:
    D.ResultWord(0);
    D.ResultWord(1799);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 135;
    D.Invoke(D.Target(7),9);
    Exit;
  B135:
    D.ResultWord(2);
    PC := 139;
    D.Invoke(D.Target(5),2);
    Exit;
  B139:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.ExternalWord(D.Target(6),6);
    v4 := D.ExternalWord(D.Target(6),8);
    D.ResultWord(v2);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 153;
    D.Invoke(D.Target(7),6);
    Exit;
  B153:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B154, B195;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      154: goto B154;
      195: goto B195;
    else D.Trap('invalid continuation') end;
  B154:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(5),15);
    v3 := D.ExternalWord(D.Target(5),14);
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) + (v4));
    v6 := D.ExternalWord(D.Target(6),7);
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v5,v6,kdDiv);
    v8 := LongInt(Int64(v1) - (v7));
    D.Words[D.ExternalAddress(D.Target(6),4)] := v8;
    v9 := D.ExternalWord(D.Target(6),3);
    v10 := D.ExternalWord(D.Target(5),16);
    v11 := D.ExternalWord(D.Target(5),17);
    v12 := LongInt(Int64(v10) - (v11));
    v13 := LongInt(Cardinal(v12) shl (2 and 31));
    v14 := D.ExternalWord(D.Target(6),7);
    if v14=0 then D.Trap('division by zero');
    v15 := KronosDivide(v13,v14,kdDiv);
    v16 := LongInt(Int64(v9) - (v15));
    D.Words[D.ExternalAddress(D.Target(6),5)] := v16;
    PC := 195;
    D.Enter(1,D.Frame^);
    Exit;
  B195:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B196, B212, B215, B222, B229, B236, B243, B248, B252, B280, B281, B283, B291, B300, B302, B309, B318, B320, B321, B327, B328, B330, B332;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      196: goto B196;
      212: goto B212;
      215: goto B215;
      222: goto B222;
      229: goto B229;
      236: goto B236;
      243: goto B243;
      248: goto B248;
      252: goto B252;
      280: goto B280;
      281: goto B281;
      283: goto B283;
      291: goto B291;
      300: goto B300;
      302: goto B302;
      309: goto B309;
      318: goto B318;
      320: goto B320;
      321: goto B321;
      327: goto B327;
      328: goto B328;
      330: goto B330;
      332: goto B332;
    else D.Trap('invalid continuation') end;
  B196:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+1;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (9));
    v5 := Ord((v4>=0) and (v4<=122));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(320); goto B320 end else begin D.Step(212); goto B212 end;
  B212:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B215:
    v1 := D.ExternalAddress(D.Target(6),2);
    v2 := D.Words[D.Global(2)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(332); goto B332 end;
  B222:
    v1 := D.ExternalAddress(D.Target(6),2);
    v2 := D.Words[D.Global(2)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(332); goto B332 end;
  B229:
    v1 := D.ExternalAddress(D.Target(6),3);
    v2 := D.Words[D.Global(2)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(332); goto B332 end;
  B236:
    v1 := D.ExternalAddress(D.Target(6),3);
    v2 := D.Words[D.Global(2)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(332); goto B332 end;
  B243:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 = 10);
    if v2=0 then begin D.Step(252); goto B252 end else begin D.Step(248); goto B248 end;
  B248:
    D.Words[D.Global(2)] := 1;
    begin D.Step(332); goto B332 end;
  B252:
    D.Words[D.Global(2)] := 10;
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := LongInt(Int64(v1) + (5));
    v3 := KronosDivide(v2,10,kdDiv);
    v4 := LongInt(Int64(v3) * (10));
    D.Words[D.ExternalAddress(D.Target(6),2)] := v4;
    v5 := D.ExternalWord(D.Target(6),3);
    v6 := LongInt(Int64(v5) + (5));
    v7 := KronosDivide(v6,10,kdDiv);
    v8 := LongInt(Int64(v7) * (10));
    D.Words[D.ExternalAddress(D.Target(6),3)] := v8;
    begin D.Step(332); goto B332 end;
  B280:
    PC := 281;
    D.Enter(2,D.Frame^);
    Exit;
  B281:
    begin D.Step(332); goto B332 end;
  B283:
    v1 := D.ExternalWord(D.Target(6),7);
    v2 := Ord(v1 < 64);
    if v2=0 then begin D.Step(332); goto B332 end else begin D.Step(291); goto B291 end;
  B291:
    v1 := D.ExternalWord(D.Target(6),7);
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.ExternalAddress(D.Target(6),7)] := v2;
    PC := 300;
    D.Enter(2,D.Frame^);
    Exit;
  B300:
    begin D.Step(332); goto B332 end;
  B302:
    v1 := D.ExternalWord(D.Target(6),7);
    v2 := Ord(v1 >= 2);
    if v2=0 then begin D.Step(332); goto B332 end else begin D.Step(309); goto B309 end;
  B309:
    v1 := D.ExternalWord(D.Target(6),7);
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.ExternalAddress(D.Target(6),7)] := v2;
    PC := 318;
    D.Enter(2,D.Frame^);
    Exit;
  B318:
    begin D.Step(332); goto B332 end;
  B320:
    v1 := D.Argument();
    begin D.Step(321); goto B321 end;
  B321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 114);
    if v2=0 then begin D.Step(330); goto B330 end else begin D.Step(327); goto B327 end;
  B327:
    PC := 328;
    D.Enter(1,D.Frame^);
    Exit;
  B328:
    begin D.Step(332); goto B332 end;
  B330:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B332:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B334, B343, B345, B353, B357, B361, B372, B382, B385, B396, B407, B409, B411, B416, B419, B421, B432, B436, B440, B451, B464, B466, B470;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      334: goto B334;
      343: goto B343;
      345: goto B345;
      353: goto B353;
      357: goto B357;
      361: goto B361;
      372: goto B372;
      382: goto B382;
      385: goto B385;
      396: goto B396;
      407: goto B407;
      409: goto B409;
      411: goto B411;
      416: goto B416;
      419: goto B419;
      421: goto B421;
      432: goto B432;
      436: goto B436;
      440: goto B440;
      451: goto B451;
      464: goto B464;
      466: goto B466;
      470: goto B470;
    else D.Trap('invalid continuation') end;
  B334:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 137);
    if v3=0 then begin D.Step(345); goto B345 end else begin D.Step(343); goto B343 end;
  B343:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B345:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(6),3);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(353); goto B353 end;
  B353:
    D.ResultWord(0);
    PC := 357;
    D.Invoke(D.Target(5),3);
    Exit;
  B357:
    D.ResultWord(3);
    PC := 361;
    D.Invoke(D.Target(5),2);
    Exit;
  B361:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(6),2);
    v4 := D.ExternalWord(D.Target(6),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 372;
    D.Invoke(D.Target(7),9);
    Exit;
  B372:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(6),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 382;
    D.Invoke(D.Target(7),10);
    Exit;
  B382:
    PC := 385;
    D.Invoke(D.Target(12),1);
    Exit;
  B385:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.ExternalWord(D.Target(6),3);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 396;
    D.Invoke(D.Target(7),10);
    Exit;
  B396:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(6),2);
    v4 := D.ExternalWord(D.Target(6),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 407;
    D.Invoke(D.Target(7),9);
    Exit;
  B407:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 409;
    D.Enter(3,D.Frame^);
    Exit;
  B409:
    v1 := D.Argument();
    if v1=0 then begin D.Step(353); goto B353 end else begin D.Step(411); goto B411 end;
  B411:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 10);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(419); goto B419 end end else begin D.Step(416); goto B416 end;
  B416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 13);
    D.ResultWord(v2);
    begin D.Step(419); goto B419 end;
  B419:
    v1 := D.Argument();
    if v1=0 then begin D.Step(466); goto B466 end else begin D.Step(421); goto B421 end;
  B421:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(6),2);
    v4 := D.ExternalWord(D.Target(6),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 432;
    D.Invoke(D.Target(7),4);
    Exit;
  B432:
    D.ResultWord(2);
    PC := 436;
    D.Invoke(D.Target(5),3);
    Exit;
  B436:
    D.ResultWord(3);
    PC := 440;
    D.Invoke(D.Target(5),2);
    Exit;
  B440:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(6),2);
    v4 := D.ExternalWord(D.Target(6),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 451;
    D.Invoke(D.Target(7),9);
    Exit;
  B451:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(6),3);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(353); goto B353 end else begin D.Step(464); goto B464 end;
  B464:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B466:
    D.ResultWord(7);
    PC := 470;
    D.Invoke(D.Target(3),2);
    Exit;
  B470:
    begin D.Step(353); goto B353 end;
  end;
  procedure Routine5;
  label B472, B481, B483, B503, B507, B511, B522, B532, B535, B546, B557, B559, B561, B566, B570, B574, B587, B647, B659, B663, B677, B679, B683;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      472: goto B472;
      481: goto B481;
      483: goto B483;
      503: goto B503;
      507: goto B507;
      511: goto B511;
      522: goto B522;
      532: goto B532;
      535: goto B535;
      546: goto B546;
      557: goto B557;
      559: goto B559;
      561: goto B561;
      566: goto B566;
      570: goto B570;
      574: goto B574;
      587: goto B587;
      647: goto B647;
      659: goto B659;
      663: goto B663;
      677: goto B677;
      679: goto B679;
      683: goto B683;
    else D.Trap('invalid continuation') end;
  B472:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 136);
    if v3=0 then begin D.Step(483); goto B483 end else begin D.Step(481); goto B481 end;
  B481:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B483:
    v1 := D.ExternalWord(D.Target(6),6);
    D.Words[D.ExternalAddress(D.Target(6),2)] := v1;
    v2 := D.ExternalWord(D.Target(6),8);
    D.Words[D.ExternalAddress(D.Target(6),3)] := v2;
    v3 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.ExternalWord(D.Target(6),3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(503); goto B503 end;
  B503:
    D.ResultWord(0);
    PC := 507;
    D.Invoke(D.Target(5),3);
    Exit;
  B507:
    D.ResultWord(3);
    PC := 511;
    D.Invoke(D.Target(5),2);
    Exit;
  B511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(6),2);
    v4 := D.ExternalWord(D.Target(6),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 522;
    D.Invoke(D.Target(7),9);
    Exit;
  B522:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(6),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 532;
    D.Invoke(D.Target(7),10);
    Exit;
  B532:
    PC := 535;
    D.Invoke(D.Target(12),1);
    Exit;
  B535:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.ExternalWord(D.Target(6),3);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 546;
    D.Invoke(D.Target(7),10);
    Exit;
  B546:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(6),2);
    v4 := D.ExternalWord(D.Target(6),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 557;
    D.Invoke(D.Target(7),9);
    Exit;
  B557:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 559;
    D.Enter(3,D.Frame^);
    Exit;
  B559:
    v1 := D.Argument();
    if v1=0 then begin D.Step(503); goto B503 end else begin D.Step(561); goto B561 end;
  B561:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 10);
    if v2=0 then begin D.Step(679); goto B679 end else begin D.Step(566); goto B566 end;
  B566:
    D.ResultWord(1);
    PC := 570;
    D.Invoke(D.Target(5),3);
    Exit;
  B570:
    D.ResultWord(0);
    PC := 574;
    D.Invoke(D.Target(5),2);
    Exit;
  B574:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),8);
    D.ResultWord(v1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 587;
    D.Invoke(D.Target(7),7);
    Exit;
  B587:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.ExternalWord(D.Target(6),2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) - (v4));
    Inc(D.Words[D.Check(v2)],v5);
    v6 := D.ExternalWord(D.Target(6),11);
    v7 := LongInt(Int64(v6) + (8));
    v8 := D.ExternalWord(D.Target(6),2);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v8) - (v9));
    Inc(D.Words[D.Check(v7)],v10);
    v11 := D.ExternalWord(D.Target(6),11);
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(6),3);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := LongInt(Int64(v13) - (v14));
    Inc(D.Words[D.Check(v12)],v15);
    v16 := D.ExternalWord(D.Target(6),11);
    v17 := LongInt(Int64(v16) + (9));
    v18 := D.ExternalWord(D.Target(6),3);
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := LongInt(Int64(v18) - (v19));
    Inc(D.Words[D.Check(v17)],v20);
    v21 := D.ExternalWord(D.Target(6),2);
    D.Words[D.ExternalAddress(D.Target(6),6)] := v21;
    v22 := D.ExternalWord(D.Target(6),3);
    D.Words[D.ExternalAddress(D.Target(6),8)] := v22;
    D.ResultWord(3);
    PC := 647;
    D.Invoke(D.Target(5),2);
    Exit;
  B647:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 659;
    D.Invoke(D.Target(7),5);
    Exit;
  B659:
    D.ResultWord(2);
    PC := 663;
    D.Invoke(D.Target(5),2);
    Exit;
  B663:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.ExternalWord(D.Target(6),6);
    v4 := D.ExternalWord(D.Target(6),8);
    D.ResultWord(v2);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 677;
    D.Invoke(D.Target(7),6);
    Exit;
  B677:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B679:
    D.ResultWord(7);
    PC := 683;
    D.Invoke(D.Target(3),2);
    Exit;
  B683:
    begin D.Step(503); goto B503 end;
  end;
  procedure Routine6;
  label B685, B693, B699, B708, B712, B716, B740, B775, B779, B791, B794, B797, B803, B812, B816, B820, B834, B861, B865, B877, B880, B886, B897, B901, B905, B918, B961, B965, B977, B986, B997, B1000, B1006, B1017, B1021, B1025, B1038, B1081, B1085, B1097, B1106, B1117, B1119, B1125, B1129, B1133, B1146, B1149, B1164, B1182, B1188, B1196, B1200, B1204, B1217, B1223, B1234, B1286, B1290, B1302, B1311, B1322, B1324, B1326;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      685: goto B685;
      693: goto B693;
      699: goto B699;
      708: goto B708;
      712: goto B712;
      716: goto B716;
      740: goto B740;
      775: goto B775;
      779: goto B779;
      791: goto B791;
      794: goto B794;
      797: goto B797;
      803: goto B803;
      812: goto B812;
      816: goto B816;
      820: goto B820;
      834: goto B834;
      861: goto B861;
      865: goto B865;
      877: goto B877;
      880: goto B880;
      886: goto B886;
      897: goto B897;
      901: goto B901;
      905: goto B905;
      918: goto B918;
      961: goto B961;
      965: goto B965;
      977: goto B977;
      986: goto B986;
      997: goto B997;
      1000: goto B1000;
      1006: goto B1006;
      1017: goto B1017;
      1021: goto B1021;
      1025: goto B1025;
      1038: goto B1038;
      1081: goto B1081;
      1085: goto B1085;
      1097: goto B1097;
      1106: goto B1106;
      1117: goto B1117;
      1119: goto B1119;
      1125: goto B1125;
      1129: goto B1129;
      1133: goto B1133;
      1146: goto B1146;
      1149: goto B1149;
      1164: goto B1164;
      1182: goto B1182;
      1188: goto B1188;
      1196: goto B1196;
      1200: goto B1200;
      1204: goto B1204;
      1217: goto B1217;
      1223: goto B1223;
      1234: goto B1234;
      1286: goto B1286;
      1290: goto B1290;
      1302: goto B1302;
      1311: goto B1311;
      1322: goto B1322;
      1324: goto B1324;
      1326: goto B1326;
    else D.Trap('invalid continuation') end;
  B685:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(3)];
    if v2=0 then begin D.Step(794); goto B794 end else begin D.Step(693); goto B693 end;
  B693:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 132);
    if v2=0 then begin D.Step(794); goto B794 end else begin D.Step(699); goto B699 end;
  B699:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1326); goto B1326 end else begin D.Step(708); goto B708 end;
  B708:
    D.ResultWord(1);
    PC := 712;
    D.Invoke(D.Target(5),3);
    Exit;
  B712:
    D.ResultWord(2);
    PC := 716;
    D.Invoke(D.Target(5),2);
    Exit;
  B716:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.ExternalWord(D.Target(6),6);
    v4 := D.ExternalWord(D.Target(6),11);
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.ExternalWord(D.Target(6),8);
    v8 := D.ExternalWord(D.Target(6),11);
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := LongInt(Int64(v7) - (v9));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 740;
    D.Invoke(D.Target(7),6);
    Exit;
  B740:
    v1 := D.ExternalAddress(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),11);
    v3 := D.Words[D.Check(Int64(v2)+6)];
    Dec(D.Words[D.Check(v1)],v3);
    v4 := D.ExternalAddress(D.Target(6),8);
    v5 := D.ExternalWord(D.Target(6),11);
    v6 := D.Words[D.Check(Int64(v5)+7)];
    Dec(D.Words[D.Check(v4)],v6);
    v7 := D.ExternalWord(D.Target(6),11);
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.ExternalWord(D.Target(6),11);
    D.Words[D.Check(Int64(v8)+2)] := v9;
    v10 := D.ExternalWord(D.Target(6),11);
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.Words[D.ExternalAddress(D.Target(6),11)] := v11;
    D.ResultWord(1);
    PC := 775;
    D.Invoke(D.Target(5),3);
    Exit;
  B775:
    D.ResultWord(3);
    PC := 779;
    D.Invoke(D.Target(5),2);
    Exit;
  B779:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 791;
    D.Invoke(D.Target(7),5);
    Exit;
  B791:
    begin D.Step(1326); goto B1326 end;
  B794:
    v1 := D.Words[D.Global(3)];
    if v1=0 then begin D.Step(880); goto B880 end else begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 133);
    if v2=0 then begin D.Step(880); goto B880 end else begin D.Step(803); goto B803 end;
  B803:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1326); goto B1326 end else begin D.Step(812); goto B812 end;
  B812:
    D.ResultWord(1);
    PC := 816;
    D.Invoke(D.Target(5),3);
    Exit;
  B816:
    D.ResultWord(1);
    PC := 820;
    D.Invoke(D.Target(5),2);
    Exit;
  B820:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.ExternalWord(D.Target(6),6);
    v4 := D.ExternalWord(D.Target(6),8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 834;
    D.Invoke(D.Target(7),7);
    Exit;
  B834:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.ExternalAddress(D.Target(6),11)] := v2;
    v3 := D.ExternalAddress(D.Target(6),6);
    v4 := D.ExternalWord(D.Target(6),11);
    v5 := D.Words[D.Check(Int64(v4)+6)];
    Inc(D.Words[D.Check(v3)],v5);
    v6 := D.ExternalAddress(D.Target(6),8);
    v7 := D.ExternalWord(D.Target(6),11);
    v8 := D.Words[D.Check(Int64(v7)+7)];
    Inc(D.Words[D.Check(v6)],v8);
    D.ResultWord(1);
    PC := 861;
    D.Invoke(D.Target(5),3);
    Exit;
  B861:
    D.ResultWord(3);
    PC := 865;
    D.Invoke(D.Target(5),2);
    Exit;
  B865:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 877;
    D.Invoke(D.Target(7),5);
    Exit;
  B877:
    begin D.Step(1326); goto B1326 end;
  B880:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 93);
    if v2=0 then begin D.Step(1000); goto B1000 end else begin D.Step(886); goto B886 end;
  B886:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(6),11);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1326); goto B1326 end else begin D.Step(897); goto B897 end;
  B897:
    D.ResultWord(1);
    PC := 901;
    D.Invoke(D.Target(5),3);
    Exit;
  B901:
    D.ResultWord(1);
    PC := 905;
    D.Invoke(D.Target(5),2);
    Exit;
  B905:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),8);
    D.ResultWord(v1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 918;
    D.Invoke(D.Target(7),7);
    Exit;
  B918:
    v1 := D.ExternalAddress(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),11);
    v3 := D.Words[D.Check(Int64(v2)+6)];
    Dec(D.Words[D.Check(v1)],v3);
    v4 := D.ExternalAddress(D.Target(6),8);
    v5 := D.ExternalWord(D.Target(6),11);
    v6 := D.Words[D.Check(Int64(v5)+7)];
    Dec(D.Words[D.Check(v4)],v6);
    v7 := D.ExternalWord(D.Target(6),11);
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.ExternalAddress(D.Target(6),11)] := v8;
    v9 := D.ExternalAddress(D.Target(6),6);
    v10 := D.ExternalWord(D.Target(6),11);
    v11 := D.Words[D.Check(Int64(v10)+6)];
    Inc(D.Words[D.Check(v9)],v11);
    v12 := D.ExternalAddress(D.Target(6),8);
    v13 := D.ExternalWord(D.Target(6),11);
    v14 := D.Words[D.Check(Int64(v13)+7)];
    Inc(D.Words[D.Check(v12)],v14);
    D.ResultWord(1);
    PC := 961;
    D.Invoke(D.Target(5),3);
    Exit;
  B961:
    D.ResultWord(3);
    PC := 965;
    D.Invoke(D.Target(5),2);
    Exit;
  B965:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 977;
    D.Invoke(D.Target(7),5);
    Exit;
  B977:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(2);
    PC := 986;
    D.Invoke(D.Target(5),2);
    Exit;
  B986:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),8);
    D.ResultWord(v1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 997;
    D.Invoke(D.Target(7),6);
    Exit;
  B997:
    begin D.Step(1326); goto B1326 end;
  B1000:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 91);
    if v2=0 then begin D.Step(1119); goto B1119 end else begin D.Step(1006); goto B1006 end;
  B1006:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.ExternalWord(D.Target(6),11);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1326); goto B1326 end else begin D.Step(1017); goto B1017 end;
  B1017:
    D.ResultWord(1);
    PC := 1021;
    D.Invoke(D.Target(5),3);
    Exit;
  B1021:
    D.ResultWord(1);
    PC := 1025;
    D.Invoke(D.Target(5),2);
    Exit;
  B1025:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),8);
    D.ResultWord(v1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1038;
    D.Invoke(D.Target(7),7);
    Exit;
  B1038:
    v1 := D.ExternalAddress(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),11);
    v3 := D.Words[D.Check(Int64(v2)+6)];
    Dec(D.Words[D.Check(v1)],v3);
    v4 := D.ExternalAddress(D.Target(6),8);
    v5 := D.ExternalWord(D.Target(6),11);
    v6 := D.Words[D.Check(Int64(v5)+7)];
    Dec(D.Words[D.Check(v4)],v6);
    v7 := D.ExternalWord(D.Target(6),11);
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.ExternalAddress(D.Target(6),11)] := v8;
    v9 := D.ExternalAddress(D.Target(6),6);
    v10 := D.ExternalWord(D.Target(6),11);
    v11 := D.Words[D.Check(Int64(v10)+6)];
    Inc(D.Words[D.Check(v9)],v11);
    v12 := D.ExternalAddress(D.Target(6),8);
    v13 := D.ExternalWord(D.Target(6),11);
    v14 := D.Words[D.Check(Int64(v13)+7)];
    Inc(D.Words[D.Check(v12)],v14);
    D.ResultWord(1);
    PC := 1081;
    D.Invoke(D.Target(5),3);
    Exit;
  B1081:
    D.ResultWord(3);
    PC := 1085;
    D.Invoke(D.Target(5),2);
    Exit;
  B1085:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1097;
    D.Invoke(D.Target(7),5);
    Exit;
  B1097:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(2);
    PC := 1106;
    D.Invoke(D.Target(5),2);
    Exit;
  B1106:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),8);
    D.ResultWord(v1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1117;
    D.Invoke(D.Target(7),6);
    Exit;
  B1117:
    begin D.Step(1326); goto B1326 end;
  B1119:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(1182); goto B1182 end else begin D.Step(1125); goto B1125 end;
  B1125:
    D.ResultWord(1);
    PC := 1129;
    D.Invoke(D.Target(5),3);
    Exit;
  B1129:
    D.ResultWord(1);
    PC := 1133;
    D.Invoke(D.Target(5),2);
    Exit;
  B1133:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),8);
    D.ResultWord(v1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1146;
    D.Invoke(D.Target(7),7);
    Exit;
  B1146:
    PC := 1149;
    D.Invoke(D.Target(7),1);
    Exit;
  B1149:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(6),11);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.ExternalWord(D.Target(6),11);
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1164;
    D.Invoke(D.Target(7),2);
    Exit;
  B1164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(6),11)] := v1;
    v2 := D.ExternalAddress(D.Target(6),6);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    Inc(D.Words[D.Check(v2)],v4);
    v5 := D.ExternalAddress(D.Target(6),8);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    Inc(D.Words[D.Check(v5)],v7);
    begin D.Step(1326); goto B1326 end;
  B1182:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(1324); goto B1324 end else begin D.Step(1188); goto B1188 end;
  B1188:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1326); goto B1326 end else begin D.Step(1196); goto B1196 end;
  B1196:
    D.ResultWord(1);
    PC := 1200;
    D.Invoke(D.Target(5),3);
    Exit;
  B1200:
    D.ResultWord(1);
    PC := 1204;
    D.Invoke(D.Target(5),2);
    Exit;
  B1204:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),8);
    D.ResultWord(v1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1217;
    D.Invoke(D.Target(7),7);
    Exit;
  B1217:
    v1 := D.ExternalWord(D.Target(6),11);
    D.ResultWord(v1);
    PC := 1223;
    D.Invoke(D.Target(7),8);
    Exit;
  B1223:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(6),11);
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1234;
    D.Invoke(D.Target(7),2);
    Exit;
  B1234:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    Inc(D.Words[D.Check(v2)],32);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (7));
    Inc(D.Words[D.Check(v4)],32);
    v5 := D.ExternalAddress(D.Target(6),6);
    v6 := D.ExternalWord(D.Target(6),11);
    v7 := D.Words[D.Check(Int64(v6)+6)];
    Dec(D.Words[D.Check(v5)],v7);
    v8 := D.ExternalAddress(D.Target(6),8);
    v9 := D.ExternalWord(D.Target(6),11);
    v10 := D.Words[D.Check(Int64(v9)+7)];
    Dec(D.Words[D.Check(v8)],v10);
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(6),11)] := v11;
    v12 := D.ExternalAddress(D.Target(6),6);
    v13 := D.ExternalWord(D.Target(6),11);
    v14 := D.Words[D.Check(Int64(v13)+6)];
    Inc(D.Words[D.Check(v12)],v14);
    v15 := D.ExternalAddress(D.Target(6),8);
    v16 := D.ExternalWord(D.Target(6),11);
    v17 := D.Words[D.Check(Int64(v16)+7)];
    Inc(D.Words[D.Check(v15)],v17);
    D.ResultWord(1);
    PC := 1286;
    D.Invoke(D.Target(5),3);
    Exit;
  B1286:
    D.ResultWord(3);
    PC := 1290;
    D.Invoke(D.Target(5),2);
    Exit;
  B1290:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1302;
    D.Invoke(D.Target(7),5);
    Exit;
  B1302:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(2);
    PC := 1311;
    D.Invoke(D.Target(5),2);
    Exit;
  B1311:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),8);
    D.ResultWord(v1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1322;
    D.Invoke(D.Target(7),6);
    Exit;
  B1322:
    begin D.Step(1326); goto B1326 end;
  B1324:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1326:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1328, B1336, B1342, B1348, B1350, B1352;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1328: goto B1328;
      1336: goto B1336;
      1342: goto B1342;
      1348: goto B1348;
      1350: goto B1350;
      1352: goto B1352;
    else D.Trap('invalid continuation') end;
  B1328:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 113);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1352); goto B1352 end else begin D.Step(1336); goto B1336 end;
  B1336:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 115);
    if v2=0 then begin D.Step(1350); goto B1350 end else begin D.Step(1342); goto B1342 end;
  B1342:
    v1 := D.ExternalWord(D.Target(6),9);
    D.ResultWord(v1);
    PC := 1348;
    D.Invoke(D.Target(10),4);
    Exit;
  B1348:
    begin D.Step(1352); goto B1352 end;
  B1350:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1352:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1354, B1367, B1371, B1375, B1385, B1388, B1395, B1400, B1403, B1405, B1415, B1417, B1419, B1421, B1423, B1425, B1427, B1429, B1431, B1433, B1435, B1439, B1441;
  var v1, v2: LongInt;
  begin
    case PC of
      1354: goto B1354;
      1367: goto B1367;
      1371: goto B1371;
      1375: goto B1375;
      1385: goto B1385;
      1388: goto B1388;
      1395: goto B1395;
      1400: goto B1400;
      1403: goto B1403;
      1405: goto B1405;
      1415: goto B1415;
      1417: goto B1417;
      1419: goto B1419;
      1421: goto B1421;
      1423: goto B1423;
      1425: goto B1425;
      1427: goto B1427;
      1429: goto B1429;
      1431: goto B1431;
      1433: goto B1433;
      1435: goto B1435;
      1439: goto B1439;
      1441: goto B1441;
    else D.Trap('invalid continuation') end;
  B1354:
    D.Reserve(1);
    D.Words[D.ExternalAddress(D.Target(6),2)] := 0;
    D.Words[D.ExternalAddress(D.Target(6),3)] := 0;
    D.Words[D.Global(2)] := 10;
    PC := 1367;
    D.Enter(1,D.Frame^);
    Exit;
  B1367:
    D.ResultWord(0);
    PC := 1371;
    D.Invoke(D.Target(5),3);
    Exit;
  B1371:
    D.ResultWord(3);
    PC := 1375;
    D.Invoke(D.Target(5),2);
    Exit;
  B1375:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(6),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1385;
    D.Invoke(D.Target(7),10);
    Exit;
  B1385:
    PC := 1388;
    D.Invoke(D.Target(12),1);
    Exit;
  B1388:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 103);
    if v2=0 then begin D.Step(1403); goto B1403 end else begin D.Step(1395); goto B1395 end;
  B1395:
    D.Words[D.Global(3)] := 1;
    PC := 1400;
    D.Invoke(D.Target(12),1);
    Exit;
  B1400:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1405); goto B1405 end;
  B1403:
    D.Words[D.Global(3)] := 0;
    begin D.Step(1405); goto B1405 end;
  B1405:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(6),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1415;
    D.Invoke(D.Target(7),10);
    Exit;
  B1415:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1417;
    D.Enter(3,D.Frame^);
    Exit;
  B1417:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1367); goto B1367 end else begin D.Step(1419); goto B1419 end;
  B1419:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1421;
    D.Enter(4,D.Frame^);
    Exit;
  B1421:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1367); goto B1367 end else begin D.Step(1423); goto B1423 end;
  B1423:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1425;
    D.Enter(5,D.Frame^);
    Exit;
  B1425:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1367); goto B1367 end else begin D.Step(1427); goto B1427 end;
  B1427:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1429;
    D.Enter(6,D.Frame^);
    Exit;
  B1429:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1367); goto B1367 end else begin D.Step(1431); goto B1431 end;
  B1431:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1433;
    D.Enter(7,D.Frame^);
    Exit;
  B1433:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1435); goto B1435 end;
  B1435:
    D.ResultWord(7);
    PC := 1439;
    D.Invoke(D.Target(3),2);
    Exit;
  B1439:
    begin D.Step(1367); goto B1367 end;
  B1441:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1442, B1453;
  var v1, v2: LongInt;
  begin
    case PC of
      1442: goto B1442;
      1453: goto B1453;
    else D.Trap('invalid continuation') end;
  B1442:
    v1 := D.Pool()+124;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1453;
    D.Invoke(D.Target(3),1);
    Exit;
  B1453:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1454, B1461, B1465, B1479, B1484, B1491, B1495, B1507, B1509;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1454: goto B1454;
      1461: goto B1461;
      1465: goto B1465;
      1479: goto B1479;
      1484: goto B1484;
      1491: goto B1491;
      1495: goto B1495;
      1507: goto B1507;
      1509: goto B1509;
    else D.Trap('invalid continuation') end;
  B1454:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1461;
    D.Invoke(D.Target(1),1);
    Exit;
  B1461:
    v1 := D.Argument();
    v2 := Ord(v1 = 7);
    if v2=0 then begin D.Step(1509); goto B1509 end else begin D.Step(1465); goto B1465 end;
  B1465:
    v1 := D.Pool()+131;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1479;
    D.Invoke(D.Target(3),1);
    Exit;
  B1479:
    D.Release(1);
    PC := 1484;
    D.Invoke(D.Target(3),11);
    Exit;
  B1484:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 121);
    if v2=0 then begin D.Step(1495); goto B1495 end else begin D.Step(1491); goto B1491 end;
  B1491:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(6),10)] := v1;
    begin D.Step(1495); goto B1495 end;
  B1495:
    v1 := D.Pool()+133;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1507;
    D.Invoke(D.Target(3),1);
    Exit;
  B1507:
    D.Release(1);
    begin D.Step(1509); goto B1509 end;
  B1509:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1510, B1514, B1516, B1530, B1536, B1539, B1544, B1549, B1551, B1555, B1557, B1558, B1561, B1566, B1568, B1572, B1584, B1604, B1606, B1611, B1623, B1630, B1633, B1654;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1510: goto B1510;
      1514: goto B1514;
      1516: goto B1516;
      1530: goto B1530;
      1536: goto B1536;
      1539: goto B1539;
      1544: goto B1544;
      1549: goto B1549;
      1551: goto B1551;
      1555: goto B1555;
      1557: goto B1557;
      1558: goto B1558;
      1561: goto B1561;
      1566: goto B1566;
      1568: goto B1568;
      1572: goto B1572;
      1584: goto B1584;
      1604: goto B1604;
      1606: goto B1606;
      1611: goto B1611;
      1623: goto B1623;
      1630: goto B1630;
      1633: goto B1633;
      1654: goto B1654;
    else D.Trap('invalid continuation') end;
  B1510:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1514;
    D.Invoke(D.Target(8),1);
    Exit;
  B1514:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1536); goto B1536 end else begin D.Step(1516); goto B1516 end;
  B1516:
    v1 := D.Pool()+135;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(8),2);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1530;
    D.Invoke(D.Target(3),1);
    Exit;
  B1530:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1536:
    PC := 1539;
    D.Invoke(D.Target(4),3);
    Exit;
  B1539:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1544;
    D.Invoke(D.Target(4),1);
    Exit;
  B1544:
    D.ResultWord(104);
    PC := 1549;
    D.Invoke(D.Target(4),4);
    Exit;
  B1549:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1555); goto B1555 end end else begin D.Step(1551); goto B1551 end;
  B1551:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(1555); goto B1555 end;
  B1555:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1561); goto B1561 end else begin D.Step(1557); goto B1557 end;
  B1557:
    PC := 1558;
    D.Enter(9,D.Frame^);
    Exit;
  B1558:
    D.Finished^ := True;
    Exit;
  B1561:
    D.ResultWord(110);
    PC := 1566;
    D.Invoke(D.Target(4),4);
    Exit;
  B1566:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1606); goto B1606 end else begin D.Step(1568); goto B1568 end;
  B1568:
    D.ResultWord(4);
    PC := 1572;
    D.Invoke(D.Target(1),14);
    Exit;
  B1572:
    v1 := D.Argument();
    D.Words[D.ExternalAddress(D.Target(6),9)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(5)];
    D.ForwardWords(v2,v3,4);
    PC := 1584;
    D.Invoke(D.Target(7),1);
    Exit;
  B1584:
    v1 := D.Argument();
    D.Words[D.ExternalAddress(D.Target(6),10)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(5)];
    D.ForwardWords(v2,v3,4);
    v4 := D.ExternalWord(D.Target(6),9);
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.ExternalWord(D.Target(6),10);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1604;
    D.Invoke(D.Target(1),7);
    Exit;
  B1604:
    begin D.Step(1633); goto B1633 end;
  B1606:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1611;
    D.Invoke(D.Target(10),1);
    Exit;
  B1611:
    v1 := D.Argument();
    D.Words[D.ExternalAddress(D.Target(6),9)] := v1;
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1623;
    D.Invoke(D.Target(1),9);
    Exit;
  B1623:
    v1 := D.ExternalWord(D.Target(6),10);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1633); goto B1633 end else begin D.Step(1630); goto B1630 end;
  B1630:
    D.Finished^ := True;
    Exit;
  B1633:
    v1 := D.ExternalWord(D.Target(6),10);
    D.Words[D.ExternalAddress(D.Target(6),11)] := v1;
    v2 := D.ExternalWord(D.Target(6),10);
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.ExternalAddress(D.Target(6),6)] := v3;
    v4 := D.ExternalWord(D.Target(6),10);
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.ExternalAddress(D.Target(6),8)] := v5;
    PC := 1654;
    D.Enter(8,D.Frame^);
    Exit;
  B1654:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    44..153: Routine1;
    154..195: Routine2;
    196..332: Routine3;
    334..470: Routine4;
    472..683: Routine5;
    685..1326: Routine6;
    1328..1352: Routine7;
    1354..1441: Routine8;
    1442..1453: Routine9;
    1454..1509: Routine10;
    1510..1654: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
