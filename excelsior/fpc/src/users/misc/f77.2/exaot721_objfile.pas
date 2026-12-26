unit ExAot721_objFile;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from f77.2/objFile.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init721(var Image: TCodeModule);
procedure Run721(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init721(var Image: TCodeModule);
  const DataBytes: array[0..243] of Byte = (
    111,98,106,70,105,108,101,0,32,37,115,32,37,115,32,92,110,0,0,0,32,37,115,32,37,115,32,92,110,0,0,0,
    32,37,115,32,37,115,32,92,110,0,0,0,120,4,0,0,205,1,0,0,150,2,0,0,40,2,0,0,184,0,0,0,
    191,0,0,0,121,1,0,0,163,1,0,0,10,1,0,0,215,0,0,0,189,2,0,0,215,2,0,0,203,2,0,0,
    229,2,0,0,243,2,0,0,1,3,0,0,15,3,0,0,50,3,0,0,35,3,0,0,70,3,0,0,84,3,0,0,
    98,3,0,0,118,3,0,0,253,3,0,0,130,3,0,0,141,3,0,0,217,3,0,0,152,3,0,0,9,4,0,0,
    167,3,0,0,175,3,0,0,232,3,0,0,183,3,0,0,197,3,0,0,24,4,0,0,31,4,0,0,38,4,0,0,
    42,4,0,0,46,4,0,0,50,4,0,0,68,4,0,0,86,4,0,0,93,4,0,0,105,4,0,0,196,0,0,0,
    204,0,0,0,4,0,0,0,20,0,0,0,3,0,0,0,20,0,0,0);

  begin with Image do begin
    Name := 'objFile'; Path := Name+'.pas';
    Pool := 11; Procs := 46; Code := Procs;
    Multi := 2; Extra := 40;
    Globals := 8; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 868;
    Imports[1].Target := 849;
  end end;

procedure Run721(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B184, B190;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      184: goto B184;
      190: goto B190;
    else D.Trap('invalid continuation') end;
  B184:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 190;
    D.Invoke(D.Target(1),40);
    Exit;
  B190:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B191, B195;
  var v1: LongInt;
  begin
    case PC of
      191: goto B191;
      195: goto B195;
    else D.Trap('invalid continuation') end;
  B191:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 195;
    D.Invoke(D.Target(1),41);
    Exit;
  B195:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B196, B197, B199;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      196: goto B196;
      197: goto B197;
      199: goto B199;
    else D.Trap('invalid continuation') end;
  B196:
    PC := 197;
    D.Enter(5,D.Frame^);
    Exit;
  B197:
    D.SaveValues();
    PC := 199;
    D.Enter(5,D.Frame^);
    Exit;
  B199:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B204, B206, B209;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      204: goto B204;
      206: goto B206;
      209: goto B209;
    else D.Trap('invalid continuation') end;
  B204:
    PC := 206;
    D.Enter(44,D.Frame^);
    Exit;
  B206:
    D.SaveValues();
    PC := 209;
    D.Enter(44,D.Frame^);
    Exit;
  B209:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(RolDWord(Cardinal(v2),16 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B215, B218, B224, B229, B233, B234, B235, B240, B241, B243, B248, B250, B251, B256, B258, B259, B262, B265;
  var v1, v2: LongInt;
  begin
    case PC of
      215: goto B215;
      218: goto B218;
      224: goto B224;
      229: goto B229;
      233: goto B233;
      234: goto B234;
      235: goto B235;
      240: goto B240;
      241: goto B241;
      243: goto B243;
      248: goto B248;
      250: goto B250;
      251: goto B251;
      256: goto B256;
      258: goto B258;
      259: goto B259;
      262: goto B262;
      265: goto B265;
    else D.Trap('invalid continuation') end;
  B215:
    D.Reserve(1);
    PC := 218;
    D.Enter(5,D.Frame^);
    Exit;
  B218:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 >= 8);
    if v2=0 then begin D.Step(229); goto B229 end else begin D.Step(224); goto B224 end;
  B224:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (128));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(235); goto B235 end else begin D.Step(233); goto B233 end;
  B233:
    PC := 234;
    D.Enter(5,D.Frame^);
    Exit;
  B234:
    D.ReturnFrame();
    Exit;
  B235:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(243); goto B243 end else begin D.Step(240); goto B240 end;
  B240:
    PC := 241;
    D.Enter(5,D.Frame^);
    Exit;
  B241:
    v1 := D.Argument();
    v2 := -(v1);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B243:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(251); goto B251 end else begin D.Step(248); goto B248 end;
  B248:
    PC := 250;
    D.Enter(44,D.Frame^);
    Exit;
  B250:
    D.ReturnFrame();
    Exit;
  B251:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(259); goto B259 end else begin D.Step(256); goto B256 end;
  B256:
    PC := 258;
    D.Enter(45,D.Frame^);
    Exit;
  B258:
    D.ReturnFrame();
    Exit;
  B259:
    D.Trap('TRAP 72');
    Exit;
  B262:
    D.Trap('TRAP 70');
    Exit;
  B265:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B266, B272, B278, B282, B283, B289, B291, B293, B294, B301, B303, B308, B312, B313, B315, B320, B329, B338, B347, B348, B355, B359, B360, B367, B369, B372, B373, B376;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      266: goto B266;
      272: goto B272;
      278: goto B278;
      282: goto B282;
      283: goto B283;
      289: goto B289;
      291: goto B291;
      293: goto B293;
      294: goto B294;
      301: goto B301;
      303: goto B303;
      308: goto B308;
      312: goto B312;
      313: goto B313;
      315: goto B315;
      320: goto B320;
      329: goto B329;
      338: goto B338;
      347: goto B347;
      348: goto B348;
      355: goto B355;
      359: goto B359;
      360: goto B360;
      367: goto B367;
      369: goto B369;
      372: goto B372;
      373: goto B373;
      376: goto B376;
    else D.Trap('invalid continuation') end;
  B266:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(348); goto B348 end else begin D.Step(272); goto B272 end;
  B272:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 128);
    if v2=0 then begin D.Step(283); goto B283 end else begin D.Step(278); goto B278 end;
  B278:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+128);
    D.ResultWord(v2);
    PC := 282;
    D.Enter(4,D.Frame^);
    Exit;
  B282:
    D.ReturnFrame();
    Exit;
  B283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(294); goto B294 end else begin D.Step(289); goto B289 end;
  B289:
    D.ResultWord(0);
    PC := 291;
    D.Enter(4,D.Frame^);
    Exit;
  B291:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 293;
    D.Enter(4,D.Frame^);
    Exit;
  B293:
    D.ReturnFrame();
    Exit;
  B294:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 65535);
    if v2=0 then begin D.Step(313); goto B313 end else begin D.Step(301); goto B301 end;
  B301:
    D.ResultWord(2);
    PC := 303;
    D.Enter(4,D.Frame^);
    Exit;
  B303:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (255);
    D.ResultWord(v2);
    PC := 308;
    D.Enter(4,D.Frame^);
    Exit;
  B308:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,8 and 31);
    D.ResultWord(v2);
    PC := 312;
    D.Enter(4,D.Frame^);
    Exit;
  B312:
    D.ReturnFrame();
    Exit;
  B313:
    D.ResultWord(3);
    PC := 315;
    D.Enter(4,D.Frame^);
    Exit;
  B315:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (255);
    D.ResultWord(v2);
    PC := 320;
    D.Enter(4,D.Frame^);
    Exit;
  B320:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := v2 and (255);
    D.ResultWord(v3);
    PC := 329;
    D.Enter(4,D.Frame^);
    Exit;
  B329:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := v2 and (255);
    D.ResultWord(v3);
    PC := 338;
    D.Enter(4,D.Frame^);
    Exit;
  B338:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := v2 and (255);
    D.ResultWord(v3);
    PC := 347;
    D.Enter(4,D.Frame^);
    Exit;
  B347:
    D.ReturnFrame();
    Exit;
  B348:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(120);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(360); goto B360 end else begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+128);
    D.ResultWord(v2);
    PC := 359;
    D.Enter(4,D.Frame^);
    Exit;
  B359:
    D.ReturnFrame();
    Exit;
  B360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(255);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(373); goto B373 end else begin D.Step(367); goto B367 end;
  B367:
    D.ResultWord(1);
    PC := 369;
    D.Enter(4,D.Frame^);
    Exit;
  B369:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 372;
    D.Enter(4,D.Frame^);
    Exit;
  B372:
    D.ReturnFrame();
    Exit;
  B373:
    D.Trap('TRAP 72');
    Exit;
  B376:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B377, B389, B394, B397, B402, B413, B418;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      377: goto B377;
      389: goto B389;
      394: goto B394;
      397: goto B397;
      402: goto B402;
      413: goto B413;
      418: goto B418;
    else D.Trap('invalid continuation') end;
  B377:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(389); goto B389 end;
  B389:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(413); goto B413 end else begin D.Step(394); goto B394 end;
  B394:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(413); goto B413 end else begin D.Step(397); goto B397 end;
  B397:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 402;
    D.Invoke(D.Target(1),40);
    Exit;
  B402:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(389); goto B389 end;
  B413:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 418;
    D.Invoke(D.Target(1),40);
    Exit;
  B418:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B419, B426, B427, B432, B435, B442, B448, B451, B454;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      419: goto B419;
      426: goto B426;
      427: goto B427;
      432: goto B432;
      435: goto B435;
      442: goto B442;
      448: goto B448;
      451: goto B451;
      454: goto B454;
    else D.Trap('invalid continuation') end;
  B419:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    PC := 426;
    D.Enter(5,D.Frame^);
    Exit;
  B426:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(427); goto B427 end;
  B427:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(448); goto B448 end else begin D.Step(432); goto B432 end;
  B432:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(448); goto B448 end else begin D.Step(435); goto B435 end;
  B435:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    PC := 442;
    D.Enter(5,D.Frame^);
    Exit;
  B442:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(427); goto B427 end;
  B448:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(454); goto B454 end else begin D.Step(451); goto B451 end;
  B451:
    D.Trap('TRAP 72');
    Exit;
  B454:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B461, B491, B497, B503, B510, B524, B529, B538, B544, B547, B551;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      461: goto B461;
      491: goto B491;
      497: goto B497;
      503: goto B503;
      510: goto B510;
      524: goto B524;
      529: goto B529;
      538: goto B538;
      544: goto B544;
      547: goto B547;
      551: goto B551;
    else D.Trap('invalid continuation') end;
  B461:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>79) then D.Trap('range');
    v7 := LongInt(Int64(v6) + (4));
    v8 := SarLongInt(v7,2 and 31);
    D.ForwardWords(v4,v5,v8);
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v9)+0)] := 111;
    v10 := D.Words[D.Global(4)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v10);
    D.ResultWord(79);
    D.ResultWord(v11);
    D.ResultWord(3);
    PC := 491;
    D.Invoke(D.Target(2),1);
    Exit;
  B491:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 497;
    D.Invoke(D.Target(1),3);
    Exit;
  B497:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(529); goto B529 end else begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 510;
    D.Invoke(D.Target(1),11);
    Exit;
  B510:
    v1 := D.Pool()+2;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    v4 := D.Words[D.Global(4)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 524;
    D.Invoke(D.Target(1),12);
    Exit;
  B524:
    D.Release(2);
    D.Finished^ := True;
    Exit;
  B529:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 538;
    D.Invoke(D.Target(2),2);
    Exit;
  B538:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 544;
    D.Invoke(D.Target(2),3);
    Exit;
  B544:
    D.ResultWord(255);
    PC := 547;
    D.Enter(4,D.Frame^);
    Exit;
  B547:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 551;
    D.Enter(6,D.Frame^);
    Exit;
  B551:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B552, B567, B573, B576, B594, B629, B635, B642, B656, B661;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      552: goto B552;
      567: goto B567;
      573: goto B573;
      576: goto B576;
      594: goto B594;
      629: goto B629;
      635: goto B635;
      642: goto B642;
      656: goto B656;
      661: goto B661;
    else D.Trap('invalid continuation') end;
  B552:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(567); goto B567 end;
  B567:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(594); goto B594 end else begin D.Step(573); goto B573 end;
  B573:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(594); goto B594 end else begin D.Step(576); goto B576 end;
  B576:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Words[D.Check(D.Frame^+7)] := v8;
    begin D.Step(567); goto B567 end;
  B594:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(46);
    v3 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(111);
    v6 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    if (v8<0) or (v8>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(0);
    v9 := D.Words[D.Global(4)];
    D.ResultWord(v9);
    D.ResultWord(79);
    PC := 629;
    D.Invoke(D.Target(1),1);
    Exit;
  B629:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(661); goto B661 end else begin D.Step(635); goto B635 end;
  B635:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 642;
    D.Invoke(D.Target(1),11);
    Exit;
  B642:
    v1 := D.Pool()+5;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    v4 := D.Words[D.Global(4)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 656;
    D.Invoke(D.Target(1),12);
    Exit;
  B656:
    D.Release(2);
    D.Finished^ := True;
    Exit;
  B661:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B662, B668, B674, B681, B695, B700;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      662: goto B662;
      668: goto B668;
      674: goto B674;
      681: goto B681;
      695: goto B695;
      700: goto B700;
    else D.Trap('invalid continuation') end;
  B662:
    D.Reserve(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 668;
    D.Invoke(D.Target(1),4);
    Exit;
  B668:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(700); goto B700 end else begin D.Step(674); goto B674 end;
  B674:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 681;
    D.Invoke(D.Target(1),11);
    Exit;
  B681:
    v1 := D.Pool()+8;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    v4 := D.Words[D.Global(4)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 695;
    D.Invoke(D.Target(1),12);
    Exit;
  B695:
    D.Release(2);
    D.Finished^ := True;
    Exit;
  B700:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B701, B705, B708, B710, B712, B714;
  var v1, v2: LongInt;
  begin
    case PC of
      701: goto B701;
      705: goto B705;
      708: goto B708;
      710: goto B710;
      712: goto B712;
      714: goto B714;
    else D.Trap('invalid continuation') end;
  B701:
    D.SaveValues();
    D.ResultWord(242);
    PC := 705;
    D.Enter(4,D.Frame^);
    Exit;
  B705:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 708;
    D.Enter(6,D.Frame^);
    Exit;
  B708:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 710;
    D.Enter(8,D.Frame^);
    Exit;
  B710:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 712;
    D.Enter(4,D.Frame^);
    Exit;
  B712:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 714;
    D.Enter(4,D.Frame^);
    Exit;
  B714:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B715, B719, B722, B724, B726;
  var v1, v2: LongInt;
  begin
    case PC of
      715: goto B715;
      719: goto B719;
      722: goto B722;
      724: goto B724;
      726: goto B726;
    else D.Trap('invalid continuation') end;
  B715:
    D.SaveValues();
    D.ResultWord(243);
    PC := 719;
    D.Enter(4,D.Frame^);
    Exit;
  B719:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 722;
    D.Enter(6,D.Frame^);
    Exit;
  B722:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 724;
    D.Enter(8,D.Frame^);
    Exit;
  B724:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 726;
    D.Enter(4,D.Frame^);
    Exit;
  B726:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B727, B731, B734, B736, B738, B740;
  var v1, v2: LongInt;
  begin
    case PC of
      727: goto B727;
      731: goto B731;
      734: goto B734;
      736: goto B736;
      738: goto B738;
      740: goto B740;
    else D.Trap('invalid continuation') end;
  B727:
    D.SaveValues();
    D.ResultWord(244);
    PC := 731;
    D.Enter(4,D.Frame^);
    Exit;
  B731:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 734;
    D.Enter(6,D.Frame^);
    Exit;
  B734:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 736;
    D.Enter(8,D.Frame^);
    Exit;
  B736:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 738;
    D.Enter(4,D.Frame^);
    Exit;
  B738:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 740;
    D.Enter(4,D.Frame^);
    Exit;
  B740:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B741, B749, B752, B754;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      741: goto B741;
      749: goto B749;
      752: goto B752;
      754: goto B754;
    else D.Trap('invalid continuation') end;
  B741:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ResultWord(241);
    PC := 749;
    D.Enter(4,D.Frame^);
    Exit;
  B749:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 752;
    D.Enter(6,D.Frame^);
    Exit;
  B752:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 754;
    D.Enter(8,D.Frame^);
    Exit;
  B754:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B755, B763, B766, B768;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      755: goto B755;
      763: goto B763;
      766: goto B766;
      768: goto B768;
    else D.Trap('invalid continuation') end;
  B755:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ResultWord(245);
    PC := 763;
    D.Enter(4,D.Frame^);
    Exit;
  B763:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 766;
    D.Enter(6,D.Frame^);
    Exit;
  B766:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 768;
    D.Enter(8,D.Frame^);
    Exit;
  B768:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B769, B773, B776, B778, B780, B782;
  var v1, v2: LongInt;
  begin
    case PC of
      769: goto B769;
      773: goto B773;
      776: goto B776;
      778: goto B778;
      780: goto B780;
      782: goto B782;
    else D.Trap('invalid continuation') end;
  B769:
    D.SaveValues();
    D.ResultWord(246);
    PC := 773;
    D.Enter(4,D.Frame^);
    Exit;
  B773:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 776;
    D.Enter(6,D.Frame^);
    Exit;
  B776:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 778;
    D.Enter(8,D.Frame^);
    Exit;
  B778:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 780;
    D.Enter(4,D.Frame^);
    Exit;
  B780:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 782;
    D.Enter(4,D.Frame^);
    Exit;
  B782:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B783, B787, B790, B795, B800;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      783: goto B783;
      787: goto B787;
      790: goto B790;
      795: goto B795;
      800: goto B800;
    else D.Trap('invalid continuation') end;
  B783:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 787;
    D.Enter(7,D.Frame^);
    Exit;
  B787:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 790;
    D.Enter(9,D.Frame^);
    Exit;
  B790:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 795;
    D.Enter(5,D.Frame^);
    Exit;
  B795:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 800;
    D.Enter(5,D.Frame^);
    Exit;
  B800:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B803, B807, B810, B815;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      803: goto B803;
      807: goto B807;
      810: goto B810;
      815: goto B815;
    else D.Trap('invalid continuation') end;
  B803:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 807;
    D.Enter(7,D.Frame^);
    Exit;
  B807:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 810;
    D.Enter(9,D.Frame^);
    Exit;
  B810:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 815;
    D.Enter(5,D.Frame^);
    Exit;
  B815:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B818, B822, B825, B830, B835;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      818: goto B818;
      822: goto B822;
      825: goto B825;
      830: goto B830;
      835: goto B835;
    else D.Trap('invalid continuation') end;
  B818:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 822;
    D.Enter(7,D.Frame^);
    Exit;
  B822:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 825;
    D.Enter(9,D.Frame^);
    Exit;
  B825:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 830;
    D.Enter(5,D.Frame^);
    Exit;
  B830:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 835;
    D.Enter(5,D.Frame^);
    Exit;
  B835:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B838, B846, B849;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      838: goto B838;
      846: goto B846;
      849: goto B849;
    else D.Trap('invalid continuation') end;
  B838:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 846;
    D.Enter(7,D.Frame^);
    Exit;
  B846:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 849;
    D.Enter(9,D.Frame^);
    Exit;
  B849:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B852, B860, B863;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      852: goto B852;
      860: goto B860;
      863: goto B863;
    else D.Trap('invalid continuation') end;
  B852:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 860;
    D.Enter(7,D.Frame^);
    Exit;
  B860:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 863;
    D.Enter(9,D.Frame^);
    Exit;
  B863:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B866, B870, B873, B878, B883;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      866: goto B866;
      870: goto B870;
      873: goto B873;
      878: goto B878;
      883: goto B883;
    else D.Trap('invalid continuation') end;
  B866:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 870;
    D.Enter(7,D.Frame^);
    Exit;
  B870:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 873;
    D.Enter(9,D.Frame^);
    Exit;
  B873:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 878;
    D.Enter(5,D.Frame^);
    Exit;
  B878:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 883;
    D.Enter(5,D.Frame^);
    Exit;
  B883:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B886, B890, B893, B895, B897;
  var v1, v2: LongInt;
  begin
    case PC of
      886: goto B886;
      890: goto B890;
      893: goto B893;
      895: goto B895;
      897: goto B897;
    else D.Trap('invalid continuation') end;
  B886:
    D.SaveValues();
    D.ResultWord(33);
    PC := 890;
    D.Enter(4,D.Frame^);
    Exit;
  B890:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 893;
    D.Enter(6,D.Frame^);
    Exit;
  B893:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 895;
    D.Enter(4,D.Frame^);
    Exit;
  B895:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 897;
    D.Enter(8,D.Frame^);
    Exit;
  B897:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B898, B905, B908;
  var v1, v2: LongInt;
  begin
    case PC of
      898: goto B898;
      905: goto B905;
      908: goto B908;
    else D.Trap('invalid continuation') end;
  B898:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(34);
    PC := 905;
    D.Enter(4,D.Frame^);
    Exit;
  B905:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 908;
    D.Enter(6,D.Frame^);
    Exit;
  B908:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B909, B916, B919;
  var v1, v2: LongInt;
  begin
    case PC of
      909: goto B909;
      916: goto B916;
      919: goto B919;
    else D.Trap('invalid continuation') end;
  B909:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(48);
    PC := 916;
    D.Enter(4,D.Frame^);
    Exit;
  B916:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 919;
    D.Enter(6,D.Frame^);
    Exit;
  B919:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B920, B924, B927, B932;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      920: goto B920;
      924: goto B924;
      927: goto B927;
      932: goto B932;
    else D.Trap('invalid continuation') end;
  B920:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 924;
    D.Enter(7,D.Frame^);
    Exit;
  B924:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 927;
    D.Enter(5,D.Frame^);
    Exit;
  B927:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 932;
    D.Enter(9,D.Frame^);
    Exit;
  B932:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B935, B942;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      935: goto B935;
      942: goto B942;
    else D.Trap('invalid continuation') end;
  B935:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 942;
    D.Enter(7,D.Frame^);
    Exit;
  B942:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B943, B950;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      943: goto B943;
      950: goto B950;
    else D.Trap('invalid continuation') end;
  B943:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 950;
    D.Enter(7,D.Frame^);
    Exit;
  B950:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B951, B955, B958, B960, B962, B964;
  var v1, v2: LongInt;
  begin
    case PC of
      951: goto B951;
      955: goto B955;
      958: goto B958;
      960: goto B960;
      962: goto B962;
      964: goto B964;
    else D.Trap('invalid continuation') end;
  B951:
    D.SaveValues();
    D.ResultWord(250);
    PC := 955;
    D.Enter(4,D.Frame^);
    Exit;
  B955:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 958;
    D.Enter(6,D.Frame^);
    Exit;
  B958:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 960;
    D.Enter(4,D.Frame^);
    Exit;
  B960:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 962;
    D.Enter(8,D.Frame^);
    Exit;
  B962:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 964;
    D.Enter(4,D.Frame^);
    Exit;
  B964:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B965, B969, B972, B977, B982;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      965: goto B965;
      969: goto B969;
      972: goto B972;
      977: goto B977;
      982: goto B982;
    else D.Trap('invalid continuation') end;
  B965:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 969;
    D.Enter(7,D.Frame^);
    Exit;
  B969:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 972;
    D.Enter(5,D.Frame^);
    Exit;
  B972:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 977;
    D.Enter(9,D.Frame^);
    Exit;
  B977:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 982;
    D.Enter(5,D.Frame^);
    Exit;
  B982:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B985, B993, B995, B997, B999;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      985: goto B985;
      993: goto B993;
      995: goto B995;
      997: goto B997;
      999: goto B999;
    else D.Trap('invalid continuation') end;
  B985:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ResultWord(32);
    PC := 993;
    D.Enter(4,D.Frame^);
    Exit;
  B993:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 995;
    D.Enter(4,D.Frame^);
    Exit;
  B995:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 997;
    D.Enter(4,D.Frame^);
    Exit;
  B997:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 999;
    D.Enter(8,D.Frame^);
    Exit;
  B999:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1000, B1008, B1013, B1018;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1000: goto B1000;
      1008: goto B1008;
      1013: goto B1013;
      1018: goto B1018;
    else D.Trap('invalid continuation') end;
  B1000:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 1008;
    D.Enter(5,D.Frame^);
    Exit;
  B1008:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 1013;
    D.Enter(5,D.Frame^);
    Exit;
  B1013:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 1018;
    D.Enter(9,D.Frame^);
    Exit;
  B1018:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1021, B1025, B1028, B1030, B1032;
  var v1, v2: LongInt;
  begin
    case PC of
      1021: goto B1021;
      1025: goto B1025;
      1028: goto B1028;
      1030: goto B1030;
      1032: goto B1032;
    else D.Trap('invalid continuation') end;
  B1021:
    D.SaveValues();
    D.ResultWord(35);
    PC := 1025;
    D.Enter(4,D.Frame^);
    Exit;
  B1025:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1028;
    D.Enter(6,D.Frame^);
    Exit;
  B1028:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1030;
    D.Enter(4,D.Frame^);
    Exit;
  B1030:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1032;
    D.Enter(4,D.Frame^);
    Exit;
  B1032:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1033, B1037, B1040, B1045;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1033: goto B1033;
      1037: goto B1037;
      1040: goto B1040;
      1045: goto B1045;
    else D.Trap('invalid continuation') end;
  B1033:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1037;
    D.Enter(7,D.Frame^);
    Exit;
  B1037:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1040;
    D.Enter(5,D.Frame^);
    Exit;
  B1040:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 1045;
    D.Enter(5,D.Frame^);
    Exit;
  B1045:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B1048, B1052, B1054;
  var v1: LongInt;
  begin
    case PC of
      1048: goto B1048;
      1052: goto B1052;
      1054: goto B1054;
    else D.Trap('invalid continuation') end;
  B1048:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(39);
    PC := 1052;
    D.Enter(4,D.Frame^);
    Exit;
  B1052:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1054;
    D.Enter(8,D.Frame^);
    Exit;
  B1054:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B1055, B1059;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1055: goto B1055;
      1059: goto B1059;
    else D.Trap('invalid continuation') end;
  B1055:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1059;
    D.Enter(9,D.Frame^);
    Exit;
  B1059:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B1062, B1065;
  begin
    case PC of
      1062: goto B1062;
      1065: goto B1065;
    else D.Trap('invalid continuation') end;
  B1062:
    D.ResultWord(40);
    PC := 1065;
    D.Enter(4,D.Frame^);
    Exit;
  B1065:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B1066, B1069;
  begin
    case PC of
      1066: goto B1066;
      1069: goto B1069;
    else D.Trap('invalid continuation') end;
  B1066:
    D.ResultWord(41);
    PC := 1069;
    D.Enter(4,D.Frame^);
    Exit;
  B1069:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B1070, B1073;
  begin
    case PC of
      1070: goto B1070;
      1073: goto B1073;
    else D.Trap('invalid continuation') end;
  B1070:
    D.ResultWord(42);
    PC := 1073;
    D.Enter(4,D.Frame^);
    Exit;
  B1073:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B1074, B1081, B1083, B1086, B1088, B1089, B1091;
  var v1, v2: LongInt;
  begin
    case PC of
      1074: goto B1074;
      1081: goto B1081;
      1083: goto B1083;
      1086: goto B1086;
      1088: goto B1088;
      1089: goto B1089;
      1091: goto B1091;
    else D.Trap('invalid continuation') end;
  B1074:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(43);
    PC := 1081;
    D.Enter(4,D.Frame^);
    Exit;
  B1081:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1083;
    D.Enter(8,D.Frame^);
    Exit;
  B1083:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1089); goto B1089 end else begin D.Step(1086); goto B1086 end;
  B1086:
    D.ResultWord(2);
    PC := 1088;
    D.Enter(4,D.Frame^);
    Exit;
  B1088:
    D.ReturnFrame();
    Exit;
  B1089:
    D.ResultWord(0);
    PC := 1091;
    D.Enter(4,D.Frame^);
    Exit;
  B1091:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B1092, B1099, B1101, B1104, B1106, B1107, B1109;
  var v1, v2: LongInt;
  begin
    case PC of
      1092: goto B1092;
      1099: goto B1099;
      1101: goto B1101;
      1104: goto B1104;
      1106: goto B1106;
      1107: goto B1107;
      1109: goto B1109;
    else D.Trap('invalid continuation') end;
  B1092:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(44);
    PC := 1099;
    D.Enter(4,D.Frame^);
    Exit;
  B1099:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1101;
    D.Enter(8,D.Frame^);
    Exit;
  B1101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1107); goto B1107 end else begin D.Step(1104); goto B1104 end;
  B1104:
    D.ResultWord(2);
    PC := 1106;
    D.Enter(4,D.Frame^);
    Exit;
  B1106:
    D.ReturnFrame();
    Exit;
  B1107:
    D.ResultWord(0);
    PC := 1109;
    D.Enter(4,D.Frame^);
    Exit;
  B1109:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B1110, B1114, B1116;
  var v1: LongInt;
  begin
    case PC of
      1110: goto B1110;
      1114: goto B1114;
      1116: goto B1116;
    else D.Trap('invalid continuation') end;
  B1110:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(45);
    PC := 1114;
    D.Enter(4,D.Frame^);
    Exit;
  B1114:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1116;
    D.Enter(8,D.Frame^);
    Exit;
  B1116:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B1117, B1124, B1126, B1128;
  var v1, v2: LongInt;
  begin
    case PC of
      1117: goto B1117;
      1124: goto B1124;
      1126: goto B1126;
      1128: goto B1128;
    else D.Trap('invalid continuation') end;
  B1117:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(46);
    PC := 1124;
    D.Enter(4,D.Frame^);
    Exit;
  B1124:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1126;
    D.Enter(8,D.Frame^);
    Exit;
  B1126:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1128;
    D.Enter(8,D.Frame^);
    Exit;
  B1128:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B1129, B1136, B1141;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1129: goto B1129;
      1136: goto B1136;
      1141: goto B1141;
    else D.Trap('invalid continuation') end;
  B1129:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.SaveValues();
    PC := 1136;
    D.Enter(9,D.Frame^);
    Exit;
  B1136:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 1141;
    D.Enter(9,D.Frame^);
    Exit;
  B1141:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1144;
  begin
    case PC of
      1144: goto B1144;
    else D.Trap('invalid continuation') end;
  B1144:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    184..190: Routine4;
    191..195: Routine5;
    196..199: Routine44;
    204..209: Routine45;
    215..265: Routine9;
    266..376: Routine8;
    377..418: Routine6;
    419..454: Routine7;
    461..551: Routine1;
    552..661: Routine3;
    662..700: Routine2;
    701..714: Routine10;
    715..726: Routine12;
    727..740: Routine11;
    741..754: Routine13;
    755..768: Routine14;
    769..782: Routine15;
    783..800: Routine16;
    803..815: Routine18;
    818..835: Routine17;
    838..849: Routine19;
    852..863: Routine20;
    866..883: Routine21;
    886..897: Routine22;
    898..908: Routine24;
    909..919: Routine25;
    920..932: Routine27;
    935..942: Routine29;
    943..950: Routine30;
    951..964: Routine32;
    965..982: Routine33;
    985..999: Routine26;
    1000..1018: Routine31;
    1021..1032: Routine23;
    1033..1045: Routine28;
    1048..1054: Routine34;
    1055..1059: Routine35;
    1062..1065: Routine36;
    1066..1069: Routine37;
    1070..1073: Routine38;
    1074..1091: Routine39;
    1092..1109: Routine40;
    1110..1116: Routine41;
    1117..1128: Routine42;
    1129..1141: Routine43;
    1144..1144: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
