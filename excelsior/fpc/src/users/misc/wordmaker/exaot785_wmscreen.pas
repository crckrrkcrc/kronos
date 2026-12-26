unit ExAot785_WMScreen;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from wordmaker/WMScreen.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init785(var Image: TCodeModule);
procedure Run785(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init785(var Image: TCodeModule);
  const DataBytes: array[0..475] of Byte = (
    87,77,83,99,114,101,101,110,0,0,0,0,37,51,100,0,37,53,100,0,149,4,0,0,152,4,0,0,152,4,0,0,
    152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,
    152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,
    152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,149,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,
    152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,149,4,0,0,149,4,0,0,149,4,0,0,149,4,0,0,
    149,4,0,0,149,4,0,0,149,4,0,0,149,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,
    152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,149,4,0,0,149,4,0,0,
    149,4,0,0,149,4,0,0,149,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,
    152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,
    152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,
    152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,152,4,0,0,149,4,0,0,
    152,4,0,0,149,4,0,0,147,5,0,0,150,5,0,0,153,5,0,0,156,5,0,0,215,5,0,0,168,0,0,0,
    125,1,0,0,148,0,0,0,94,1,0,0,137,3,0,0,202,3,0,0,36,4,0,0,164,5,0,0,57,4,0,0,
    119,4,0,0,130,4,0,0,154,4,0,0,190,4,0,0,200,5,0,0,105,5,0,0,12,5,0,0,235,4,0,0,
    100,0,0,0,117,0,0,0,163,1,0,0,250,1,0,0,35,2,0,0,100,2,0,0,16,3,0,0);

  begin with Image do begin
    Name := 'WMScreen'; Path := Name+'.pas';
    Pool := 94; Procs := 25; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 9; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 867;
    Imports[1].Target := 847;
    Imports[2].Target := 783;
    Imports[3].Target := 781;
  end end;

procedure Run785(var PC: Integer; const D: TDirectContext);
  procedure Routine18;
  label B100, B107, B111, B112, B116;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      100: goto B100;
      107: goto B107;
      111: goto B111;
      112: goto B112;
      116: goto B116;
    else D.Trap('invalid continuation') end;
  B100:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 32);
    if v3=0 then begin D.Step(112); goto B112 end else begin D.Step(107); goto B107 end;
  B107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 111;
    D.Invoke(D.Target(3),2);
    Exit;
  B111:
    D.ReturnFrame();
    Exit;
  B112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 116;
    D.Invoke(D.Target(2),6);
    Exit;
  B116:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B117, B119, B121, B130, B139, B142, B145;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      117: goto B117;
      119: goto B119;
      121: goto B121;
      130: goto B130;
      139: goto B139;
      142: goto B142;
      145: goto B145;
    else D.Trap('invalid continuation') end;
  B117:
    v1 := D.Argument();
    D.Store(v1);
    PC := 119;
    D.Enter(4,D.Frame^);
    Exit;
  B119:
    v1 := D.Argument();
    if v1=0 then begin D.Step(145); goto B145 end else begin D.Step(121); goto B121 end;
  B121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),14);
    v3 := D.Words[D.Check(Int64(v2)+40)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(145); goto B145 end else begin D.Step(130); goto B130 end;
  B130:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),14);
    v3 := D.Words[D.Check(Int64(v2)+37)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(145); goto B145 end else begin D.Step(139); goto B139 end;
  B139:
    PC := 142;
    D.Invoke(D.Target(2),18);
    Exit;
  B142:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B145:
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B148, B158, B161, B164, B167;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      148: goto B148;
      158: goto B158;
      161: goto B161;
      164: goto B164;
      167: goto B167;
    else D.Trap('invalid continuation') end;
  B148:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(1),6);
    v3 := D.ExternalWord(D.Target(1),8);
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v4);
    PC := 158;
    D.Enter(19,D.Frame^);
    Exit;
  B158:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 161;
    D.Enter(18,D.Frame^);
    Exit;
  B161:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(167); goto B167 end else begin D.Step(164); goto B164 end;
  B164:
    PC := 167;
    D.Invoke(D.Target(2),19);
    Exit;
  B167:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B168, B181, B188, B189, B195, B200, B205, B216, B221, B230, B239, B251, B257, B261, B263, B267, B272, B278, B286, B291, B300, B302, B303, B313, B314, B321, B329, B331, B336, B338, B346;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      168: goto B168;
      181: goto B181;
      188: goto B188;
      189: goto B189;
      195: goto B195;
      200: goto B200;
      205: goto B205;
      216: goto B216;
      221: goto B221;
      230: goto B230;
      239: goto B239;
      251: goto B251;
      257: goto B257;
      261: goto B261;
      263: goto B263;
      267: goto B267;
      272: goto B272;
      278: goto B278;
      286: goto B286;
      291: goto B291;
      300: goto B300;
      302: goto B302;
      303: goto B303;
      313: goto B313;
      314: goto B314;
      321: goto B321;
      329: goto B329;
      331: goto B331;
      336: goto B336;
      338: goto B338;
      346: goto B346;
    else D.Trap('invalid continuation') end;
  B168:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Global(3)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 1;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    begin D.Step(181); goto B181 end;
  B181:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(189); goto B189 end else begin D.Step(188); goto B188 end;
  B188:
    D.ReturnFrame();
    Exit;
  B189:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 >= v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(205); goto B205 end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Global(3);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 200;
    D.Enter(12,D.Frame^);
    Exit;
  B200:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(181); goto B181 end;
  B205:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(230); goto B230 end else begin D.Step(216); goto B216 end;
  B216:
    D.ResultWord(32);
    PC := 221;
    D.Invoke(D.Target(3),2);
    Exit;
  B221:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(216); goto B216 end else begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(2),5);
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(314); goto B314 end else begin D.Step(239); goto B239 end;
  B239:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 <> 9);
    if v4=0 then begin D.Step(272); goto B272 end else begin D.Step(251); goto B251 end;
  B251:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 >= 32);
    if v2=0 then begin D.Step(263); goto B263 end else begin D.Step(257); goto B257 end;
  B257:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 261;
    D.Invoke(D.Target(3),2);
    Exit;
  B261:
    begin D.Step(267); goto B267 end;
  B263:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 267;
    D.Invoke(D.Target(2),6);
    Exit;
  B267:
    v1 := D.Global(3);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(303); goto B303 end;
  B272:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    PC := 278;
    D.Enter(7,D.Frame^);
    Exit;
  B278:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Argument();
    v5 := Ord(v4 <= v3);
    if v5=0 then begin D.Step(300); goto B300 end else begin D.Step(286); goto B286 end;
  B286:
    D.ResultWord(32);
    PC := 291;
    D.Invoke(D.Target(3),2);
    Exit;
  B291:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(286); goto B286 end else begin D.Step(300); goto B300 end;
  B300:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 302;
    D.Enter(7,D.Frame^);
    Exit;
  B302:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    begin D.Step(303); goto B303 end;
  B303:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(230); goto B230 end else begin D.Step(313); goto B313 end;
  B313:
    D.ReturnFrame();
    Exit;
  B314:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v1 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(329); goto B329 end end else begin D.Step(321); goto B321 end;
  B321:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 9);
    D.ResultWord(v4);
    begin D.Step(329); goto B329 end;
  B329:
    v1 := D.Argument();
    if v1=0 then begin D.Step(338); goto B338 end else begin D.Step(331); goto B331 end;
  B331:
    D.ResultWord(43);
    PC := 336;
    D.Invoke(D.Target(3),2);
    Exit;
  B336:
    begin D.Step(346); goto B346 end;
  B338:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 346;
    D.Enter(18,D.Frame^);
    Exit;
  B346:
    v1 := D.Global(3);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B350, B357, B364, B377, B379;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      350: goto B350;
      357: goto B357;
      364: goto B364;
      377: goto B377;
      379: goto B379;
    else D.Trap('invalid continuation') end;
  B350:
    v1 := D.ExternalWord(D.Target(1),14);
    v2 := D.Words[D.Check(Int64(v1)+39)];
    if v2=0 then begin D.Step(379); goto B379 end else begin D.Step(357); goto B357 end;
  B357:
    v1 := D.ExternalWord(D.Target(1),14);
    v2 := D.Words[D.Check(Int64(v1)+36)];
    if v2=0 then begin D.Step(379); goto B379 end else begin D.Step(364); goto B364 end;
  B364:
    v1 := D.ExternalWord(D.Target(1),14);
    v2 := D.Words[D.Check(Int64(v1)+40)];
    v3 := D.ExternalWord(D.Target(1),14);
    v4 := D.Words[D.Check(Int64(v3)+37)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(379); goto B379 end else begin D.Step(377); goto B377 end;
  B377:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B379:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B381, B389, B395, B398, B405, B410, B415, B418;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      381: goto B381;
      389: goto B389;
      395: goto B395;
      398: goto B398;
      405: goto B405;
      410: goto B410;
      415: goto B415;
      418: goto B418;
    else D.Trap('invalid continuation') end;
  B381:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 389;
    D.Enter(19,D.Frame^);
    Exit;
  B389:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),7);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 395;
    D.Enter(1,D.Frame^);
    Exit;
  B395:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(418); goto B418 end else begin D.Step(398); goto B398 end;
  B398:
    v1 := D.Words[D.Global(3)];
    v2 := D.ExternalWord(D.Target(2),5);
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(415); goto B415 end else begin D.Step(405); goto B405 end;
  B405:
    D.ResultWord(32);
    PC := 410;
    D.Invoke(D.Target(3),2);
    Exit;
  B410:
    v1 := D.Global(3);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(398); goto B398 end;
  B415:
    PC := 418;
    D.Invoke(D.Target(2),19);
    Exit;
  B418:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B419, B422, B424, B425, B436, B439, B441, B442, B460, B465, B467, B468, B479, B482, B484, B485, B503;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      419: goto B419;
      422: goto B422;
      424: goto B424;
      425: goto B425;
      436: goto B436;
      439: goto B439;
      441: goto B441;
      442: goto B442;
      460: goto B460;
      465: goto B465;
      467: goto B467;
      468: goto B468;
      479: goto B479;
      482: goto B482;
      484: goto B484;
      485: goto B485;
      503: goto B503;
    else D.Trap('invalid continuation') end;
  B419:
    PC := 422;
    D.Invoke(D.Target(2),2);
    Exit;
  B422:
    v1 := D.Argument();
    if v1=0 then begin D.Step(425); goto B425 end else begin D.Step(424); goto B424 end;
  B424:
    D.ReturnFrame();
    Exit;
  B425:
    v1 := D.ExternalWord(D.Target(1),11);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(27);
    PC := 436;
    D.Invoke(D.Target(2),3);
    Exit;
  B436:
    PC := 439;
    D.Invoke(D.Target(2),2);
    Exit;
  B439:
    v1 := D.Argument();
    if v1=0 then begin D.Step(442); goto B442 end else begin D.Step(441); goto B441 end;
  B441:
    D.ReturnFrame();
    Exit;
  B442:
    v1 := D.Pool()+3;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(1),7);
    v4 := D.ExternalWord(D.Target(1),9);
    v5 := LongInt(Int64(v3) + (v4));
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 460;
    D.Invoke(D.Target(3),1);
    Exit;
  B460:
    D.Release(1);
    PC := 465;
    D.Invoke(D.Target(2),2);
    Exit;
  B465:
    v1 := D.Argument();
    if v1=0 then begin D.Step(468); goto B468 end else begin D.Step(467); goto B467 end;
  B467:
    D.ReturnFrame();
    Exit;
  B468:
    v1 := D.ExternalWord(D.Target(1),11);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(17);
    PC := 479;
    D.Invoke(D.Target(2),3);
    Exit;
  B479:
    PC := 482;
    D.Invoke(D.Target(2),2);
    Exit;
  B482:
    v1 := D.Argument();
    if v1=0 then begin D.Step(485); goto B485 end else begin D.Step(484); goto B484 end;
  B484:
    D.ReturnFrame();
    Exit;
  B485:
    v1 := D.Pool()+4;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(1),6);
    v4 := D.ExternalWord(D.Target(1),8);
    v5 := LongInt(Int64(v3) + (v4));
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 503;
    D.Invoke(D.Target(3),1);
    Exit;
  B503:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B506, B517, B528, B542, B546;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      506: goto B506;
      517: goto B517;
      528: goto B528;
      542: goto B542;
      546: goto B546;
    else D.Trap('invalid continuation') end;
  B506:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.ExternalWord(D.Target(1),7);
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(546); goto B546 end else begin D.Step(517); goto B517 end;
  B517:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),7);
    v3 := D.ExternalWord(D.Target(2),5);
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(546); goto B546 end else begin D.Step(528); goto B528 end;
  B528:
    v1 := D.ExternalWord(D.Target(1),11);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.ExternalWord(D.Target(1),7);
    v6 := LongInt(Int64(v4) - (v5));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 542;
    D.Invoke(D.Target(2),3);
    Exit;
  B542:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 546;
    D.Invoke(D.Target(3),2);
    Exit;
  B546:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B547, B556, B557, B560, B567, B570, B575, B586, B591, B598, B605, B611;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      547: goto B547;
      556: goto B556;
      557: goto B557;
      560: goto B560;
      567: goto B567;
      570: goto B570;
      575: goto B575;
      586: goto B586;
      591: goto B591;
      598: goto B598;
      605: goto B605;
      611: goto B611;
    else D.Trap('invalid continuation') end;
  B547:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(2),3);
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(557); goto B557 end else begin D.Step(556); goto B556 end;
  B556:
    D.ReturnFrame();
    Exit;
  B557:
    PC := 560;
    D.Invoke(D.Target(2),17);
    Exit;
  B560:
    v1 := D.ExternalWord(D.Target(2),4);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 567;
    D.Invoke(D.Target(2),3);
    Exit;
  B567:
    PC := 570;
    D.Invoke(D.Target(3),7);
    Exit;
  B570:
    v1 := D.ExternalWord(D.Target(1),20);
    if v1=0 then begin D.Step(591); goto B591 end else begin D.Step(575); goto B575 end;
  B575:
    v1 := D.ExternalWord(D.Target(1),11);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 586;
    D.Invoke(D.Target(2),3);
    Exit;
  B586:
    D.ResultWord(33);
    PC := 591;
    D.Invoke(D.Target(2),9);
    Exit;
  B591:
    v1 := D.ExternalWord(D.Target(1),27);
    D.ResultWord(v1);
    D.ResultWord(60);
    PC := 598;
    D.Enter(21,D.Frame^);
    Exit;
  B598:
    v1 := D.ExternalWord(D.Target(1),26);
    D.ResultWord(v1);
    D.ResultWord(62);
    PC := 605;
    D.Enter(21,D.Frame^);
    Exit;
  B605:
    D.Words[D.ExternalAddress(D.Target(2),3)] := 0;
    PC := 611;
    D.Enter(20,D.Frame^);
    Exit;
  B611:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B612, B621, B622, B625, B627, B632, B639, B644, B656, B658, B672, B676, B683, B686, B689, B697, B700, B705, B717, B724, B727, B730, B732, B738, B742, B744, B748, B751, B764, B768, B771, B774, B783;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      612: goto B612;
      621: goto B621;
      622: goto B622;
      625: goto B625;
      627: goto B627;
      632: goto B632;
      639: goto B639;
      644: goto B644;
      656: goto B656;
      658: goto B658;
      672: goto B672;
      676: goto B676;
      683: goto B683;
      686: goto B686;
      689: goto B689;
      697: goto B697;
      700: goto B700;
      705: goto B705;
      717: goto B717;
      724: goto B724;
      727: goto B727;
      730: goto B730;
      732: goto B732;
      738: goto B738;
      742: goto B742;
      744: goto B744;
      748: goto B748;
      751: goto B751;
      764: goto B764;
      768: goto B768;
      771: goto B771;
      774: goto B774;
      783: goto B783;
    else D.Trap('invalid continuation') end;
  B612:
    D.Reserve(3);
    v1 := D.ExternalWord(D.Target(2),3);
    v2 := Ord(v1 > 2);
    if v2=0 then begin D.Step(622); goto B622 end else begin D.Step(621); goto B621 end;
  B621:
    D.ReturnFrame();
    Exit;
  B622:
    PC := 625;
    D.Invoke(D.Target(2),2);
    Exit;
  B625:
    v1 := D.Argument();
    if v1=0 then begin D.Step(632); goto B632 end else begin D.Step(627); goto B627 end;
  B627:
    D.Words[D.ExternalAddress(D.Target(2),3)] := 2;
    D.ReturnFrame();
    Exit;
  B632:
    v1 := D.ExternalWord(D.Target(1),8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 639;
    D.Invoke(D.Target(2),3);
    Exit;
  B639:
    v1 := D.ExternalWord(D.Target(1),12);
    if v1=0 then begin D.Step(658); goto B658 end else begin D.Step(644); goto B644 end;
  B644:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.ExternalWord(D.Target(1),6);
    v3 := D.ExternalWord(D.Target(1),8);
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 656;
    D.Enter(2,D.Frame^);
    Exit;
  B656:
    begin D.Step(672); goto B672 end;
  B658:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(1),6);
    v4 := D.ExternalWord(D.Target(1),8);
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 672;
    D.Enter(2,D.Frame^);
    Exit;
  B672:
    D.ResultWord(1);
    PC := 676;
    D.Invoke(D.Target(1),6);
    Exit;
  B676:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(1),8);
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(683); goto B683 end;
  B683:
    PC := 686;
    D.Invoke(D.Target(2),2);
    Exit;
  B686:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(727); goto B727 end else begin D.Step(689); goto B689 end;
  B689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),11);
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(727); goto B727 end else begin D.Step(697); goto B697 end;
  B697:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(727); goto B727 end else begin D.Step(700); goto B700 end;
  B700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 705;
    D.Invoke(D.Target(2),3);
    Exit;
  B705:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(1),6);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 717;
    D.Enter(2,D.Frame^);
    Exit;
  B717:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(1);
    PC := 724;
    D.Invoke(D.Target(1),6);
    Exit;
  B724:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(683); goto B683 end;
  B727:
    PC := 730;
    D.Invoke(D.Target(2),2);
    Exit;
  B730:
    v1 := D.Argument();
    if v1=0 then begin D.Step(738); goto B738 end else begin D.Step(732); goto B732 end;
  B732:
    D.Words[D.ExternalAddress(D.Target(2),3)] := 2;
    begin D.Step(742); goto B742 end;
  B738:
    D.Words[D.ExternalAddress(D.Target(2),3)] := 1;
    begin D.Step(742); goto B742 end;
  B742:
    PC := 744;
    D.Enter(22,D.Frame^);
    Exit;
  B744:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(751); goto B751 end else begin D.Step(748); goto B748 end;
  B748:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(751); goto B751 end;
  B751:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(1),8);
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(783); goto B783 end else begin D.Step(764); goto B764 end;
  B764:
    D.ResultWord(0);
    PC := 768;
    D.Invoke(D.Target(1),6);
    Exit;
  B768:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(774); goto B774 end else begin D.Step(771); goto B771 end;
  B771:
    D.Trap('TRAP 72');
    Exit;
  B774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(764); goto B764 end else begin D.Step(783); goto B783 end;
  B783:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B784, B800, B806, B822, B830, B833, B835, B855, B858, B860, B866, B871, B883, B887, B890, B893, B902, B904;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      784: goto B784;
      800: goto B800;
      806: goto B806;
      822: goto B822;
      830: goto B830;
      833: goto B833;
      835: goto B835;
      855: goto B855;
      858: goto B858;
      860: goto B860;
      866: goto B866;
      871: goto B871;
      883: goto B883;
      887: goto B887;
      890: goto B890;
      893: goto B893;
      902: goto B902;
      904: goto B904;
    else D.Trap('invalid continuation') end;
  B784:
    D.Reserve(4);
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := D.ExternalWord(D.Target(1),11);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := -(v4);
    D.ResultWord(v5);
    PC := 800;
    D.Invoke(D.Target(1),17);
    Exit;
  B800:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(822); goto B822 end else begin D.Step(806); goto B806 end;
  B806:
    v1 := D.ExternalAddress(D.Target(1),8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    Dec(D.Words[D.Check(v1)],v4);
    v5 := D.ExternalWord(D.Target(1),11);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(1) - (v6));
    D.Words[D.ExternalAddress(D.Target(1),6)] := v7;
    begin D.Step(822); goto B822 end;
  B822:
    v1 := D.ExternalWord(D.Target(1),11);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 830;
    D.Invoke(D.Target(2),3);
    Exit;
  B830:
    PC := 833;
    D.Invoke(D.Target(3),8);
    Exit;
  B833:
    PC := 835;
    D.Enter(20,D.Frame^);
    Exit;
  B835:
    D.Words[D.ExternalAddress(D.Target(2),3)] := 2;
    v1 := D.ExternalWord(D.Target(1),11);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.ExternalWord(D.Target(1),8);
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(902); goto B902 end else begin D.Step(855); goto B855 end;
  B855:
    PC := 858;
    D.Invoke(D.Target(2),2);
    Exit;
  B858:
    v1 := D.Argument();
    if v1=0 then begin D.Step(866); goto B866 end else begin D.Step(860); goto B860 end;
  B860:
    D.Words[D.ExternalAddress(D.Target(2),3)] := 3;
    begin D.Step(883); goto B883 end;
  B866:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 871;
    D.Invoke(D.Target(2),3);
    Exit;
  B871:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(1),6);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 883;
    D.Enter(2,D.Frame^);
    Exit;
  B883:
    D.ResultWord(1);
    PC := 887;
    D.Invoke(D.Target(1),6);
    Exit;
  B887:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(893); goto B893 end else begin D.Step(890); goto B890 end;
  B890:
    D.Trap('TRAP 72');
    Exit;
  B893:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(855); goto B855 end else begin D.Step(902); goto B902 end;
  B902:
    PC := 904;
    D.Enter(23,D.Frame^);
    Exit;
  B904:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B905, B914, B917, B920, B927, B930, B933, B938, B946, B949, B967, B969;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      905: goto B905;
      914: goto B914;
      917: goto B917;
      920: goto B920;
      927: goto B927;
      930: goto B930;
      933: goto B933;
      938: goto B938;
      946: goto B946;
      949: goto B949;
      967: goto B967;
      969: goto B969;
    else D.Trap('invalid continuation') end;
  B905:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(1),11);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 914;
    D.Invoke(D.Target(2),3);
    Exit;
  B914:
    PC := 917;
    D.Invoke(D.Target(2),4);
    Exit;
  B917:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(938); goto B938 end else begin D.Step(920); goto B920 end;
  B920:
    v1 := D.ExternalWord(D.Target(2),4);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 927;
    D.Invoke(D.Target(2),3);
    Exit;
  B927:
    PC := 930;
    D.Invoke(D.Target(3),7);
    Exit;
  B930:
    PC := 933;
    D.Invoke(D.Target(3),3);
    Exit;
  B933:
    D.Words[D.ExternalAddress(D.Target(1),19)] := 255;
    begin D.Step(938); goto B938 end;
  B938:
    v1 := D.ExternalWord(D.Target(1),11);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 946;
    D.Invoke(D.Target(2),3);
    Exit;
  B946:
    PC := 949;
    D.Invoke(D.Target(3),7);
    Exit;
  B949:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),6);
    v3 := D.ExternalWord(D.Target(1),11);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.ExternalWord(D.Target(1),11);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Int64(v2) + (v8));
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v9);
    PC := 967;
    D.Enter(2,D.Frame^);
    Exit;
  B967:
    D.ResultWord(1);
    PC := 969;
    D.Enter(14,D.Frame^);
    Exit;
  B969:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B970, B986, B996, B998, B1001, B1024, B1048, B1050;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      970: goto B970;
      986: goto B986;
      996: goto B996;
      998: goto B998;
      1001: goto B1001;
      1024: goto B1024;
      1048: goto B1048;
      1050: goto B1050;
    else D.Trap('invalid continuation') end;
  B970:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(1),8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.ExternalWord(D.Target(1),11);
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v5 < v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(996); goto B996 end end else begin D.Step(986); goto B986 end;
  B986:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.ExternalWord(D.Target(1),11);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 > v5);
    D.ResultWord(v6);
    begin D.Step(996); goto B996 end;
  B996:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1050); goto B1050 end else begin D.Step(998); goto B998 end;
  B998:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1024); goto B1024 end else begin D.Step(1001); goto B1001 end;
  B1001:
    v1 := D.ExternalAddress(D.Target(1),6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(1),8);
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.ExternalWord(D.Target(1),11);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) - (v6));
    Inc(D.Words[D.Check(v1)],v7);
    v8 := D.ExternalWord(D.Target(1),11);
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.ExternalAddress(D.Target(1),8)] := v9;
    begin D.Step(1048); goto B1048 end;
  B1024:
    v1 := D.ExternalWord(D.Target(1),6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.ExternalWord(D.Target(1),8);
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.ExternalWord(D.Target(1),11);
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.ExternalAddress(D.Target(1),6)] := v8;
    v9 := D.ExternalWord(D.Target(1),11);
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.ExternalAddress(D.Target(1),8)] := v10;
    begin D.Step(1048); goto B1048 end;
  B1048:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1050:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.ExternalAddress(D.Target(1),8)] := v3;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1060, B1077;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1060: goto B1060;
      1077: goto B1077;
    else D.Trap('invalid continuation') end;
  B1060:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := SarLongInt(v3,3 and 31);
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Cardinal(v5) shl (3 and 31));
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v7);
    D.ResultWord(255);
    PC := 1077;
    D.Invoke(D.Target(4),1);
    Exit;
  B1077:
    v1 := D.Argument();
    if (v1<0) or (v1>255) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1081, B1096, B1104, B1105, B1127, B1132, B1135, B1138, B1140, B1142;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1081: goto B1081;
      1096: goto B1096;
      1104: goto B1104;
      1105: goto B1105;
      1127: goto B1127;
      1132: goto B1132;
      1135: goto B1135;
      1138: goto B1138;
      1140: goto B1140;
      1142: goto B1142;
    else D.Trap('invalid continuation') end;
  B1081:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(1),14);
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>13) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1105); goto B1105 end else begin D.Step(1096); goto B1096 end;
  B1096:
    v1 := -(1);
    D.ResultWord(31);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1104;
    D.Invoke(D.Target(2),11);
    Exit;
  B1104:
    D.ReturnFrame();
    Exit;
  B1105:
    v1 := D.ExternalWord(D.Target(1),14);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>13) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.ExternalWord(D.Target(1),6);
    v6 := D.ExternalWord(D.Target(1),8);
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v4) - (v7));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v9);
    PC := 1127;
    D.Invoke(D.Target(1),17);
    Exit;
  B1127:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(1135); goto B1135 end else begin D.Step(1132); goto B1132 end;
  B1132:
    D.Trap('TRAP 72');
    Exit;
  B1135:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1138;
    D.Enter(6,D.Frame^);
    Exit;
  B1138:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1142); goto B1142 end else begin D.Step(1140); goto B1140 end;
  B1140:
    D.ResultWord(3);
    PC := 1142;
    D.Enter(14,D.Frame^);
    Exit;
  B1142:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1143, B1150, B1153;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1143: goto B1143;
      1150: goto B1150;
      1153: goto B1153;
    else D.Trap('invalid continuation') end;
  B1143:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 32);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1153); goto B1153 end end else begin D.Step(1150); goto B1150 end;
  B1150:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 9);
    D.ResultWord(v2);
    begin D.Step(1153); goto B1153 end;
  B1153:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1154, B1170, B1173, B1175, B1176;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1154: goto B1154;
      1170: goto B1170;
      1173: goto B1173;
      1175: goto B1175;
      1176: goto B1176;
    else D.Trap('invalid continuation') end;
  B1154:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+5;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (9));
    v5 := Ord((v4>=0) and (v4<=84));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1175); goto B1175 end else begin D.Step(1170); goto B1170 end;
  B1170:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1173:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1175:
    v1 := D.Argument();
    begin D.Step(1176); goto B1176 end;
  B1176:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1178, B1193, B1196, B1203, B1208, B1211;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1178: goto B1178;
      1193: goto B1193;
      1196: goto B1196;
      1203: goto B1203;
      1208: goto B1208;
      1211: goto B1211;
    else D.Trap('invalid continuation') end;
  B1178:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := Ord(v6 <> 9);
    if v7=0 then begin D.Step(1196); goto B1196 end else begin D.Step(1193); goto B1193 end;
  B1193:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(1211); goto B1211 end else begin D.Step(1203); goto B1203 end;
  B1203:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 1208;
    D.Enter(7,D.Frame^);
    Exit;
  B1208:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B1211:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1214, B1231, B1236, B1245, B1251, B1256;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1214: goto B1214;
      1231: goto B1231;
      1236: goto B1236;
      1245: goto B1245;
      1251: goto B1251;
      1256: goto B1256;
    else D.Trap('invalid continuation') end;
  B1214:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 >= 1);
    if v5=0 then begin D.Step(1245); goto B1245 end else begin D.Step(1231); goto B1231 end;
  B1231:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1236;
    D.Enter(12,D.Frame^);
    Exit;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1231); goto B1231 end else begin D.Step(1245); goto B1245 end;
  B1245:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(1256); goto B1256 end else begin D.Step(1251); goto B1251 end;
  B1251:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if (v1<0) or (v1>255) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1256:
    D.ResultWord(255);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1259, B1267, B1272, B1277, B1282, B1288;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1259: goto B1259;
      1267: goto B1267;
      1272: goto B1272;
      1277: goto B1277;
      1282: goto B1282;
      1288: goto B1288;
    else D.Trap('invalid continuation') end;
  B1259:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(1267); goto B1267 end;
  B1267:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1282); goto B1282 end else begin D.Step(1272); goto B1272 end;
  B1272:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1277;
    D.Enter(12,D.Frame^);
    Exit;
  B1277:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1267); goto B1267 end;
  B1282:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1288;
    D.Invoke(D.Target(4),1);
    Exit;
  B1288:
    v1 := D.Argument();
    if (v1<0) or (v1>255) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1292, B1303, B1316, B1321, B1329, B1342, B1344, B1346, B1357, B1374, B1376;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1292: goto B1292;
      1303: goto B1303;
      1316: goto B1316;
      1321: goto B1321;
      1329: goto B1329;
      1342: goto B1342;
      1344: goto B1344;
      1346: goto B1346;
      1357: goto B1357;
      1374: goto B1374;
      1376: goto B1376;
    else D.Trap('invalid continuation') end;
  B1292:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(1),10);
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(1316); goto B1316 end else begin D.Step(1303); goto B1303 end;
  B1303:
    D.Words[D.ExternalAddress(D.Target(1),10)] := 255;
    v1 := -(1);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1316;
    D.Invoke(D.Target(2),11);
    Exit;
  B1316:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1321;
    D.Enter(13,D.Frame^);
    Exit;
  B1321:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(1),7);
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1346); goto B1346 end else begin D.Step(1329); goto B1329 end;
  B1329:
    v1 := D.ExternalAddress(D.Target(1),7);
    Dec(D.Words[D.Check(v1)],25);
    v2 := D.ExternalWord(D.Target(1),7);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1329); goto B1329 end else begin D.Step(1342); goto B1342 end;
  B1342:
    D.ResultWord(3);
    PC := 1344;
    D.Enter(14,D.Frame^);
    Exit;
  B1344:
    begin D.Step(1376); goto B1376 end;
  B1346:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),7);
    v3 := D.ExternalWord(D.Target(2),5);
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(1376); goto B1376 end else begin D.Step(1357); goto B1357 end;
  B1357:
    v1 := D.ExternalAddress(D.Target(1),7);
    Inc(D.Words[D.Check(v1)],25);
    v2 := D.ExternalWord(D.Target(1),7);
    v3 := D.ExternalWord(D.Target(2),5);
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1357); goto B1357 end else begin D.Step(1374); goto B1374 end;
  B1374:
    D.ResultWord(3);
    PC := 1376;
    D.Enter(14,D.Frame^);
    Exit;
  B1376:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),7);
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.ExternalAddress(D.Target(1),9)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1385, B1396, B1401, B1403, B1410, B1413, B1416, B1424, B1427, B1429, B1430, B1432, B1433, B1435, B1436, B1438, B1439, B1443;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1385: goto B1385;
      1396: goto B1396;
      1401: goto B1401;
      1403: goto B1403;
      1410: goto B1410;
      1413: goto B1413;
      1416: goto B1416;
      1424: goto B1424;
      1427: goto B1427;
      1429: goto B1429;
      1430: goto B1430;
      1432: goto B1432;
      1433: goto B1433;
      1435: goto B1435;
      1436: goto B1436;
      1438: goto B1438;
      1439: goto B1439;
      1443: goto B1443;
    else D.Trap('invalid continuation') end;
  B1385:
    D.Reserve(1);
    v1 := D.Pool()+90;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(1),12);
    if v2=0 then begin D.Step(1403); goto B1403 end else begin D.Step(1396); goto B1396 end;
  B1396:
    v1 := D.ExternalWord(D.Target(1),13);
    D.ResultWord(v1);
    PC := 1401;
    D.Enter(16,D.Frame^);
    Exit;
  B1401:
    begin D.Step(1410); goto B1410 end;
  B1403:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1410;
    D.Enter(16,D.Frame^);
    Exit;
  B1410:
    PC := 1413;
    D.Invoke(D.Target(2),2);
    Exit;
  B1413:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1443); goto B1443 end else begin D.Step(1416); goto B1416 end;
  B1416:
    v1 := D.ExternalWord(D.Target(2),3);
    v2 := Ord((v1>=0) and (v1<=3));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1439); goto B1439 end else begin D.Step(1424); goto B1424 end;
  B1424:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1427:
    PC := 1429;
    D.Enter(20,D.Frame^);
    Exit;
  B1429:
    D.ReturnFrame();
    Exit;
  B1430:
    PC := 1432;
    D.Enter(22,D.Frame^);
    Exit;
  B1432:
    D.ReturnFrame();
    Exit;
  B1433:
    PC := 1435;
    D.Enter(23,D.Frame^);
    Exit;
  B1435:
    D.ReturnFrame();
    Exit;
  B1436:
    PC := 1438;
    D.Enter(24,D.Frame^);
    Exit;
  B1438:
    D.ReturnFrame();
    Exit;
  B1439:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1443:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1444, B1454, B1461, B1468, B1470, B1475;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1444: goto B1444;
      1454: goto B1454;
      1461: goto B1461;
      1468: goto B1468;
      1470: goto B1470;
      1475: goto B1475;
    else D.Trap('invalid continuation') end;
  B1444:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 63+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(1454); goto B1454 end;
  B1454:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(1475); goto B1475 end else begin D.Step(1461); goto B1461 end;
  B1461:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 1468;
    D.Enter(10,D.Frame^);
    Exit;
  B1468:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1475); goto B1475 end else begin D.Step(1470); goto B1470 end;
  B1470:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1454); goto B1454 end;
  B1475:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if (v1<0) or (v1>255) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1480, B1488, B1494;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1480: goto B1480;
      1488: goto B1488;
      1494: goto B1494;
    else D.Trap('invalid continuation') end;
  B1480:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(2),3);
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1494); goto B1494 end else begin D.Step(1488); goto B1488 end;
  B1488:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if (v1<0) or (v1>3) then D.Trap('range');
    D.Words[D.ExternalAddress(D.Target(2),3)] := v1;
    begin D.Step(1494); goto B1494 end;
  B1494:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1495;
  begin
    case PC of
      1495: goto B1495;
    else D.Trap('invalid continuation') end;
  B1495:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    100..116: Routine18;
    117..145: Routine19;
    148..167: Routine3;
    168..346: Routine1;
    350..379: Routine4;
    381..418: Routine2;
    419..503: Routine20;
    506..546: Routine21;
    547..611: Routine22;
    612..783: Routine23;
    784..904: Routine24;
    905..969: Routine5;
    970..1050: Routine6;
    1060..1077: Routine7;
    1081..1142: Routine9;
    1143..1153: Routine10;
    1154..1176: Routine11;
    1178..1211: Routine12;
    1214..1256: Routine13;
    1259..1288: Routine17;
    1292..1376: Routine16;
    1385..1443: Routine15;
    1444..1475: Routine8;
    1480..1494: Routine14;
    1495..1495: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
