unit ExAot512_mcSym;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from pc/mcSym.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init512(var Image: TCodeModule);
procedure Run512(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init512(var Image: TCodeModule);
  const DataBytes: array[0..631] of Byte = (
    109,99,83,121,109,0,0,0,77,111,100,117,108,97,45,88,0,0,0,0,0,0,0,0,143,3,0,0,247,3,0,0,
    7,4,0,0,175,3,0,0,89,4,0,0,221,3,0,0,230,3,0,0,73,4,0,0,186,3,0,0,23,4,0,0,
    151,3,0,0,47,4,0,0,8,5,0,0,173,4,0,0,16,5,0,0,196,4,0,0,16,5,0,0,222,4,0,0,
    13,5,0,0,252,4,0,0,145,8,0,0,133,8,0,0,133,8,0,0,145,8,0,0,145,8,0,0,116,8,0,0,
    121,8,0,0,133,8,0,0,101,8,0,0,133,8,0,0,88,8,0,0,133,8,0,0,240,210,201,200,207,196,201,212,
    197,32,208,207,211,204,197,32,0,0,0,0,37,115,0,0,45,45,32,37,115,0,0,0,37,115,0,0,0,0,0,0,
    116,97,103,61,37,36,104,0,8,11,0,0,39,11,0,0,115,11,0,0,182,11,0,0,25,12,0,0,82,12,0,0,
    44,12,0,0,138,12,0,0,182,12,0,0,239,12,0,0,0,13,0,0,228,11,0,0,187,15,0,0,77,11,0,0,
    187,15,0,0,187,15,0,0,53,14,0,0,187,15,0,0,187,15,0,0,181,13,0,0,138,14,0,0,236,14,0,0,
    72,15,0,0,147,15,0,0,187,15,0,0,187,15,0,0,187,15,0,0,187,15,0,0,187,15,0,0,187,15,0,0,
    187,15,0,0,187,15,0,0,40,13,0,0,120,13,0,0,187,15,0,0,187,15,0,0,187,15,0,0,187,15,0,0,
    187,15,0,0,187,15,0,0,187,15,0,0,187,15,0,0,187,15,0,0,187,15,0,0,187,15,0,0,187,15,0,0,
    187,15,0,0,187,15,0,0,142,15,0,0,187,15,0,0,187,15,0,0,187,15,0,0,153,15,0,0,187,15,0,0,
    160,15,0,0,180,15,0,0,34,37,115,34,0,0,0,0,34,37,115,34,0,0,0,0,34,37,115,34,0,0,0,0,
    208,16,0,0,208,15,0,0,218,5,0,0,139,16,0,0,207,16,0,0,184,0,0,0,223,0,0,0,242,0,0,0,
    253,0,0,0,14,1,0,0,89,1,0,0,121,1,0,0,165,1,0,0,205,1,0,0,251,1,0,0,132,2,0,0,
    17,5,0,0,178,2,0,0,193,2,0,0,115,3,0,0,227,2,0,0,30,3,0,0,83,3,0,0,156,4,0,0,
    2,6,0,0,14,6,0,0,25,6,0,0,48,6,0,0,68,6,0,0,141,6,0,0,176,10,0,0,197,6,0,0,
    228,6,0,0,30,7,0,0,56,7,0,0,243,7,0,0,53,8,0,0,1,8,0,0,25,8,0,0,146,8,0,0,
    229,8,0,0,31,9,0,0,52,9,0,0,177,9,0,0,122,9,0,0,142,10,0,0);

  begin with Image do begin
    Name := 'mcSym'; Path := Name+'.pas';
    Pool := 112; Procs := 46; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 19; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 508;
    Imports[1].Target := 511;
    Imports[2].Target := 514;
    Imports[3].Target := 52;
    Imports[4].Target := 517;
    Imports[5].Target := 516;
    Imports[6].Target := 515;
    Imports[7].Target := 509;
  end end;

procedure Run512(var PC: Integer; const D: TDirectContext);
  procedure Routine5;
  label B184, B189, B190, B195, B198, B213, B218, B222;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      184: goto B184;
      189: goto B189;
      190: goto B190;
      195: goto B195;
      198: goto B198;
      213: goto B213;
      218: goto B218;
      222: goto B222;
    else D.Trap('invalid continuation') end;
  B184:
    v1 := D.ExternalWord(D.Target(7),4);
    if v1=0 then begin D.Step(190); goto B190 end else begin D.Step(189); goto B189 end;
  B189:
    D.ReturnFrame();
    Exit;
  B190:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(198); goto B198 end else begin D.Step(195); goto B195 end;
  B195:
    D.Trap('TRAP 72');
    Exit;
  B198:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Global(3);
    D.ForwardWords(v2,v3,2);
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v4)+6)] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Store(v7);
    v8 := D.Words[D.Global(2)];
    D.ResultWord(v8);
    PC := 213;
    D.IndirectCall();
    Exit;
  B213:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(222); goto B222 end else begin D.Step(218); goto B218 end;
  B218:
    D.Words[D.ExternalAddress(D.Target(7),4)] := 1;
    begin D.Step(222); goto B222 end;
  B222:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B223, B229, B230, B232;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      223: goto B223;
      229: goto B229;
      230: goto B230;
      232: goto B232;
    else D.Trap('invalid continuation') end;
  B223:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(232); goto B232 end else begin D.Step(229); goto B229 end;
  B229:
    PC := 230;
    D.Enter(5,D.Frame^);
    Exit;
  B230:
    D.Words[D.Global(7)] := 0;
    begin D.Step(232); goto B232 end;
  B232:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Global(7);
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B242, B248, B252;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      242: goto B242;
      248: goto B248;
      252: goto B252;
    else D.Trap('invalid continuation') end;
  B242:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (255);
    D.ResultWord(v3);
    PC := 248;
    D.Enter(6,D.Frame^);
    Exit;
  B248:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,8 and 31);
    D.ResultWord(v2);
    PC := 252;
    D.Enter(6,D.Frame^);
    Exit;
  B252:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B253, B260, B269;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      253: goto B253;
      260: goto B260;
      269: goto B269;
    else D.Trap('invalid continuation') end;
  B253:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (65535);
    D.ResultWord(v3);
    PC := 260;
    D.Enter(7,D.Frame^);
    Exit;
  B260:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    v3 := v2 and (65535);
    D.ResultWord(v3);
    PC := 269;
    D.Enter(7,D.Frame^);
    Exit;
  B269:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B270, B278, B284, B288, B289, B294, B300, B302, B304, B305, B310, B317, B319, B322, B323, B328, B335, B337, B339, B340, B342, B344;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      270: goto B270;
      278: goto B278;
      284: goto B284;
      288: goto B288;
      289: goto B289;
      294: goto B294;
      300: goto B300;
      302: goto B302;
      304: goto B304;
      305: goto B305;
      310: goto B310;
      317: goto B317;
      319: goto B319;
      322: goto B322;
      323: goto B323;
      328: goto B328;
      335: goto B335;
      337: goto B337;
      339: goto B339;
      340: goto B340;
      342: goto B342;
      344: goto B344;
    else D.Trap('invalid continuation') end;
  B270:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := -(120);
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(289); goto B289 end else begin D.Step(278); goto B278 end;
  B278:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(289); goto B289 end else begin D.Step(284); goto B284 end;
  B284:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+128);
    D.ResultWord(v2);
    PC := 288;
    D.Enter(6,D.Frame^);
    Exit;
  B288:
    D.ReturnFrame();
    Exit;
  B289:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(305); goto B305 end else begin D.Step(294); goto B294 end;
  B294:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(305); goto B305 end else begin D.Step(300); goto B300 end;
  B300:
    D.ResultWord(0);
    PC := 302;
    D.Enter(6,D.Frame^);
    Exit;
  B302:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 304;
    D.Enter(6,D.Frame^);
    Exit;
  B304:
    D.ReturnFrame();
    Exit;
  B305:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(323); goto B323 end else begin D.Step(310); goto B310 end;
  B310:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(255);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(323); goto B323 end else begin D.Step(317); goto B317 end;
  B317:
    D.ResultWord(1);
    PC := 319;
    D.Enter(6,D.Frame^);
    Exit;
  B319:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 322;
    D.Enter(6,D.Frame^);
    Exit;
  B322:
    D.ReturnFrame();
    Exit;
  B323:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(340); goto B340 end else begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 65535);
    if v2=0 then begin D.Step(340); goto B340 end else begin D.Step(335); goto B335 end;
  B335:
    D.ResultWord(2);
    PC := 337;
    D.Enter(6,D.Frame^);
    Exit;
  B337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 339;
    D.Enter(7,D.Frame^);
    Exit;
  B339:
    D.ReturnFrame();
    Exit;
  B340:
    D.ResultWord(3);
    PC := 342;
    D.Enter(6,D.Frame^);
    Exit;
  B342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 344;
    D.Enter(8,D.Frame^);
    Exit;
  B344:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B345, B351, B356, B363, B369, B374, B376;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      345: goto B345;
      351: goto B351;
      356: goto B356;
      363: goto B363;
      369: goto B369;
      374: goto B374;
      376: goto B376;
    else D.Trap('invalid continuation') end;
  B345:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(351); goto B351 end;
  B351:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(374); goto B374 end else begin D.Step(356); goto B356 end;
  B356:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(374); goto B374 end else begin D.Step(363); goto B363 end;
  B363:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v4);
    PC := 369;
    D.Enter(6,D.Frame^);
    Exit;
  B369:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(351); goto B351 end;
  B374:
    D.ResultWord(0);
    PC := 376;
    D.Enter(6,D.Frame^);
    Exit;
  B376:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B377, B420;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      377: goto B377;
      420: goto B420;
    else D.Trap('invalid continuation') end;
  B377:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 1297699839;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := 5;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+2)] := 20;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Global(2)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+4)] := v11;
    v12 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v12)+5)] := 19;
    v13 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v13)+6)] := 20;
    v14 := D.Words[D.Global(2)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.Store(v15);
    v16 := D.Words[D.Global(2)];
    D.ResultWord(v16);
    PC := 420;
    D.IndirectCall();
    Exit;
  B420:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B421, B432, B436, B445, B451, B460;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      421: goto B421;
      432: goto B432;
      436: goto B436;
      445: goto B445;
      451: goto B451;
      460: goto B460;
    else D.Trap('invalid continuation') end;
  B421:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(2),5);
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Global(5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 432;
    D.IndirectCall();
    Exit;
  B432:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 436;
    D.Enter(9,D.Frame^);
    Exit;
  B436:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(460); goto B460 end else begin D.Step(445); goto B445 end;
  B445:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v4);
    PC := 451;
    D.Enter(6,D.Frame^);
    Exit;
  B451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(445); goto B445 end else begin D.Step(460); goto B460 end;
  B460:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B461, B474, B477, B480, B488, B492, B497, B501, B503, B506;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      461: goto B461;
      474: goto B474;
      477: goto B477;
      480: goto B480;
      488: goto B488;
      492: goto B492;
      497: goto B497;
      501: goto B501;
      503: goto B503;
      506: goto B506;
    else D.Trap('invalid continuation') end;
  B461:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v4 <> 7);
    if v5=0 then begin D.Step(477); goto B477 end else begin D.Step(474); goto B474 end;
  B474:
    D.Trap('TRAP 72');
    Exit;
  B477:
    D.ResultWord(80);
    PC := 480;
    D.Enter(6,D.Frame^);
    Exit;
  B480:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 488;
    D.Invoke(D.Target(7),2);
    Exit;
  B488:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 492;
    D.Enter(10,D.Frame^);
    Exit;
  B492:
    v1 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 497;
    D.Enter(10,D.Frame^);
    Exit;
  B497:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v3);
    PC := 501;
    D.Enter(9,D.Frame^);
    Exit;
  B501:
    D.ResultWord(0);
    PC := 503;
    D.Enter(6,D.Frame^);
    Exit;
  B503:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 506;
    D.Enter(12,D.Frame^);
    Exit;
  B506:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B507, B521, B525, B527, B540, B545, B550, B553, B558, B563, B578, B583, B586, B591, B593, B597, B599, B601, B606, B608, B610, B615, B617, B619, B622, B626, B630, B635, B638, B643;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      507: goto B507;
      521: goto B521;
      525: goto B525;
      527: goto B527;
      540: goto B540;
      545: goto B545;
      550: goto B550;
      553: goto B553;
      558: goto B558;
      563: goto B563;
      578: goto B578;
      583: goto B583;
      586: goto B586;
      591: goto B591;
      593: goto B593;
      597: goto B597;
      599: goto B599;
      601: goto B601;
      606: goto B606;
      608: goto B608;
      610: goto B610;
      615: goto B615;
      617: goto B617;
      619: goto B619;
      622: goto B622;
      626: goto B626;
      630: goto B630;
      635: goto B635;
      638: goto B638;
      643: goto B643;
    else D.Trap('invalid continuation') end;
  B507:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Global(8)] := 32;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    D.Words[D.Global(9)] := v2;
    if v2=0 then begin D.Step(525); goto B525 end else begin D.Step(521); goto B521 end;
  B521:
    D.Words[D.Check(D.Frame^+9)] := 5;
    begin D.Step(527); goto B527 end;
  B525:
    D.Words[D.Check(D.Frame^+9)] := 6;
    begin D.Step(527); goto B527 end;
  B527:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Store(v1);
    v2 := D.Global(2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Token(7,10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 540;
    D.IndirectCall();
    Exit;
  B540:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(550); goto B550 end else begin D.Step(545); goto B545 end;
  B545:
    D.Words[D.ExternalAddress(D.Target(7),4)] := 1;
    D.ReturnFrame();
    Exit;
  B550:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 553;
    D.Enter(11,D.Frame^);
    Exit;
  B553:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(563); goto B563 end else begin D.Step(558); goto B558 end;
  B558:
    D.Words[D.ExternalAddress(D.Target(7),4)] := 1;
    D.ReturnFrame();
    Exit;
  B563:
    v1 := D.Global(3);
    v2 := D.Global(4);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(256);
    D.ResultWord(1);
    PC := 578;
    D.Invoke(D.Target(6),10);
    Exit;
  B578:
    D.Words[D.Global(7)] := 0;
    D.ResultWord(80);
    PC := 583;
    D.Enter(6,D.Frame^);
    Exit;
  B583:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 586;
    D.Enter(10,D.Frame^);
    Exit;
  B586:
    v1 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 591;
    D.Enter(10,D.Frame^);
    Exit;
  B591:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 593;
    D.Enter(9,D.Frame^);
    Exit;
  B593:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(601); goto B601 end else begin D.Step(597); goto B597 end;
  B597:
    D.ResultWord(0);
    PC := 599;
    D.Enter(6,D.Frame^);
    Exit;
  B599:
    begin D.Step(622); goto B622 end;
  B601:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(610); goto B610 end else begin D.Step(606); goto B606 end;
  B606:
    D.ResultWord(1);
    PC := 608;
    D.Enter(6,D.Frame^);
    Exit;
  B608:
    begin D.Step(622); goto B622 end;
  B610:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(619); goto B619 end else begin D.Step(615); goto B615 end;
  B615:
    D.ResultWord(2);
    PC := 617;
    D.Enter(6,D.Frame^);
    Exit;
  B617:
    begin D.Step(622); goto B622 end;
  B619:
    D.Trap('TRAP 72');
    Exit;
  B622:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 626;
    D.Enter(12,D.Frame^);
    Exit;
  B626:
    v1 := D.ExternalWord(D.Target(1),6);
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(630); goto B630 end;
  B630:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(643); goto B643 end else begin D.Step(635); goto B635 end;
  B635:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 638;
    D.Enter(13,D.Frame^);
    Exit;
  B638:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(630); goto B630 end;
  B643:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B644, B649, B652, B654, B659, B662, B664, B667, B672, B673, B680, B689;
  var v1, v2: LongInt;
  begin
    case PC of
      644: goto B644;
      649: goto B649;
      652: goto B652;
      654: goto B654;
      659: goto B659;
      662: goto B662;
      664: goto B664;
      667: goto B667;
      672: goto B672;
      673: goto B673;
      680: goto B680;
      689: goto B689;
    else D.Trap('invalid continuation') end;
  B644:
    v1 := D.ExternalWord(D.Target(7),4);
    if v1<>0 then begin D.ResultWord(1); begin D.Step(652); goto B652 end end else begin D.Step(649); goto B649 end;
  B649:
    v1 := D.ExternalWord(D.Target(7),11);
    D.ResultWord(v1);
    begin D.Step(652); goto B652 end;
  B652:
    v1 := D.Argument();
    if v1=0 then begin D.Step(659); goto B659 end else begin D.Step(654); goto B654 end;
  B654:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(673); goto B673 end;
  B659:
    D.ResultWord(86);
    PC := 662;
    D.Enter(6,D.Frame^);
    Exit;
  B662:
    D.ResultWord(2147483520);
    PC := 664;
    D.Enter(12,D.Frame^);
    Exit;
  B664:
    D.ResultWord(253);
    PC := 667;
    D.Enter(6,D.Frame^);
    Exit;
  B667:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(673); goto B673 end else begin D.Step(672); goto B672 end;
  B672:
    PC := 673;
    D.Enter(5,D.Frame^);
    Exit;
  B673:
    v1 := D.ExternalWord(D.Target(6),3);
    D.Store(v1);
    v2 := D.Global(2);
    D.ResultWord(v2);
    PC := 680;
    D.IndirectCall();
    Exit;
  B680:
    v1 := D.Global(3);
    v2 := D.Global(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 689;
    D.Invoke(D.Target(6),10);
    Exit;
  B689:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B690, B699, B704;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      690: goto B690;
      699: goto B699;
      704: goto B704;
    else D.Trap('invalid continuation') end;
  B690:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 699;
    D.Invoke(D.Target(7),2);
    Exit;
  B699:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 704;
    D.Enter(10,D.Frame^);
    Exit;
  B704:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B705, B715, B719, B724, B728, B733, B737;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      705: goto B705;
      715: goto B715;
      719: goto B719;
      724: goto B724;
      728: goto B728;
      733: goto B733;
      737: goto B737;
    else D.Trap('invalid continuation') end;
  B705:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(719); goto B719 end else begin D.Step(715); goto B715 end;
  B715:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 0);
    begin D.Step(719); goto B719 end;
  B719:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    if v2=0 then begin D.Step(728); goto B728 end else begin D.Step(724); goto B724 end;
  B724:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 1);
    begin D.Step(728); goto B728 end;
  B728:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(2)<32) and Odd(Cardinal(v1) shr (2 and 31)));
    if v2=0 then begin D.Step(737); goto B737 end else begin D.Step(733); goto B733 end;
  B733:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 2);
    begin D.Step(737); goto B737 end;
  B737:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B739, B746, B751, B757, B763, B765, B770, B773, B778, B782, B788, B789, B792, B797;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      739: goto B739;
      746: goto B746;
      751: goto B751;
      757: goto B757;
      763: goto B763;
      765: goto B765;
      770: goto B770;
      773: goto B773;
      778: goto B778;
      782: goto B782;
      788: goto B788;
      789: goto B789;
      792: goto B792;
      797: goto B797;
    else D.Trap('invalid continuation') end;
  B739:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(746); goto B746 end;
  B746:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(763); goto B763 end else begin D.Step(751); goto B751 end;
  B751:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 757;
    D.Enter(19,v4);
    Exit;
  B757:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(746); goto B746 end;
  B763:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(765); goto B765 end;
  B765:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(797); goto B797 end else begin D.Step(770); goto B770 end;
  B770:
    D.ResultWord(64);
    PC := 773;
    D.Enter(6,D.Frame^);
    Exit;
  B773:
    v1 := D.Pool()+5;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 778;
    D.Enter(10,D.Frame^);
    Exit;
  B778:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 782;
    D.Enter(9,D.Frame^);
    Exit;
  B782:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 788;
    D.Enter(18,v4);
    Exit;
  B788:
    PC := 789;
    D.Enter(9,D.Frame^);
    Exit;
  B789:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 792;
    D.Enter(12,D.Frame^);
    Exit;
  B792:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(765); goto B765 end;
  B797:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B798, B805, B810, B816, B822, B824, B829, B832, B838, B842, B845, B850;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      798: goto B798;
      805: goto B805;
      810: goto B810;
      816: goto B816;
      822: goto B822;
      824: goto B824;
      829: goto B829;
      832: goto B832;
      838: goto B838;
      842: goto B842;
      845: goto B845;
      850: goto B850;
    else D.Trap('invalid continuation') end;
  B798:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(805); goto B805 end;
  B805:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(822); goto B822 end else begin D.Step(810); goto B810 end;
  B810:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 816;
    D.Enter(19,v4);
    Exit;
  B816:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(805); goto B805 end;
  B822:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(850); goto B850 end else begin D.Step(829); goto B829 end;
  B829:
    D.ResultWord(65);
    PC := 832;
    D.Enter(6,D.Frame^);
    Exit;
  B832:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 838;
    D.Enter(17,v4);
    Exit;
  B838:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 842;
    D.Enter(9,D.Frame^);
    Exit;
  B842:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 845;
    D.Enter(12,D.Frame^);
    Exit;
  B845:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(824); goto B824 end;
  B850:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B851, B856, B861, B864, B870, B872, B874, B877, B882;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      851: goto B851;
      856: goto B856;
      861: goto B861;
      864: goto B864;
      870: goto B870;
      872: goto B872;
      874: goto B874;
      877: goto B877;
      882: goto B882;
    else D.Trap('invalid continuation') end;
  B851:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(856); goto B856 end;
  B856:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(882); goto B882 end else begin D.Step(861); goto B861 end;
  B861:
    D.ResultWord(51);
    PC := 864;
    D.Enter(6,D.Frame^);
    Exit;
  B864:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 870;
    D.Enter(17,v4);
    Exit;
  B870:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 872;
    D.Enter(9,D.Frame^);
    Exit;
  B872:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 874;
    D.Enter(9,D.Frame^);
    Exit;
  B874:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 877;
    D.Enter(12,D.Frame^);
    Exit;
  B877:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(856); goto B856 end;
  B882:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B883, B896, B899, B908, B911, B914, B917, B919, B924, B932, B935, B938, B941, B943, B949, B952, B954, B959, B965, B974, B977, B980, B982, B984, B987, B989, B993, B996, B998, B1003, B1008, B1011, B1013, B1015, B1020, B1024, B1026, B1029, B1031, B1036, B1040, B1042, B1045, B1047, B1052, B1061, B1064, B1067, B1069, B1071, B1076, B1085, B1088, B1091, B1093, B1095, B1097, B1102, B1106, B1108, B1111, B1113, B1116, B1118, B1122, B1128, B1131, B1137, B1139, B1143, B1155, B1161, B1165, B1169, B1176;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      883: goto B883;
      896: goto B896;
      899: goto B899;
      908: goto B908;
      911: goto B911;
      914: goto B914;
      917: goto B917;
      919: goto B919;
      924: goto B924;
      932: goto B932;
      935: goto B935;
      938: goto B938;
      941: goto B941;
      943: goto B943;
      949: goto B949;
      952: goto B952;
      954: goto B954;
      959: goto B959;
      965: goto B965;
      974: goto B974;
      977: goto B977;
      980: goto B980;
      982: goto B982;
      984: goto B984;
      987: goto B987;
      989: goto B989;
      993: goto B993;
      996: goto B996;
      998: goto B998;
      1003: goto B1003;
      1008: goto B1008;
      1011: goto B1011;
      1013: goto B1013;
      1015: goto B1015;
      1020: goto B1020;
      1024: goto B1024;
      1026: goto B1026;
      1029: goto B1029;
      1031: goto B1031;
      1036: goto B1036;
      1040: goto B1040;
      1042: goto B1042;
      1045: goto B1045;
      1047: goto B1047;
      1052: goto B1052;
      1061: goto B1061;
      1064: goto B1064;
      1067: goto B1067;
      1069: goto B1069;
      1071: goto B1071;
      1076: goto B1076;
      1085: goto B1085;
      1088: goto B1088;
      1091: goto B1091;
      1093: goto B1093;
      1095: goto B1095;
      1097: goto B1097;
      1102: goto B1102;
      1106: goto B1106;
      1108: goto B1108;
      1111: goto B1111;
      1113: goto B1113;
      1116: goto B1116;
      1118: goto B1118;
      1122: goto B1122;
      1128: goto B1128;
      1131: goto B1131;
      1137: goto B1137;
      1139: goto B1139;
      1143: goto B1143;
      1155: goto B1155;
      1161: goto B1161;
      1165: goto B1165;
      1169: goto B1169;
      1176: goto B1176;
    else D.Trap('invalid continuation') end;
  B883:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+6;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(899); goto B899 end else begin D.Step(896); goto B896 end;
  B896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B899:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) - (9));
    v4 := Ord((v3>=0) and (v3<=11));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1118); goto B1118 end else begin D.Step(908); goto B908 end;
  B908:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B911:
    D.ResultWord(32);
    PC := 914;
    D.Enter(6,D.Frame^);
    Exit;
  B914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 917;
    D.Enter(12,D.Frame^);
    Exit;
  B917:
    begin D.Step(1122); goto B1122 end;
  B919:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 924;
    D.Enter(21,D.Frame^);
    Exit;
  B924:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 24);
    if v4=0 then begin D.Step(935); goto B935 end else begin D.Step(932); goto B932 end;
  B932:
    D.ResultWord(87);
    PC := 935;
    D.Enter(6,D.Frame^);
    Exit;
  B935:
    D.ResultWord(37);
    PC := 938;
    D.Enter(6,D.Frame^);
    Exit;
  B938:
    D.ResultWord(31);
    PC := 941;
    D.Enter(9,D.Frame^);
    Exit;
  B941:
    begin D.Step(1122); goto B1122 end;
  B943:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 949;
    D.Invoke(D.Target(6),15);
    Exit;
  B949:
    D.ResultWord(36);
    PC := 952;
    D.Enter(6,D.Frame^);
    Exit;
  B952:
    begin D.Step(1122); goto B1122 end;
  B954:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 959;
    D.Enter(19,v3);
    Exit;
  B959:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 965;
    D.Enter(19,v4);
    Exit;
  B965:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 = 21);
    if v5=0 then begin D.Step(977); goto B977 end else begin D.Step(974); goto B974 end;
  B974:
    D.ResultWord(87);
    PC := 977;
    D.Enter(6,D.Frame^);
    Exit;
  B977:
    D.ResultWord(34);
    PC := 980;
    D.Enter(6,D.Frame^);
    Exit;
  B980:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 982;
    D.Enter(9,D.Frame^);
    Exit;
  B982:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 984;
    D.Enter(9,D.Frame^);
    Exit;
  B984:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 987;
    D.Enter(12,D.Frame^);
    Exit;
  B987:
    begin D.Step(1122); goto B1122 end;
  B989:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 993;
    D.Enter(20,D.Frame^);
    Exit;
  B993:
    D.ResultWord(39);
    PC := 996;
    D.Enter(6,D.Frame^);
    Exit;
  B996:
    begin D.Step(1122); goto B1122 end;
  B998:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1003;
    D.Enter(19,v3);
    Exit;
  B1003:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 1008;
    D.Enter(20,D.Frame^);
    Exit;
  B1008:
    D.ResultWord(40);
    PC := 1011;
    D.Enter(6,D.Frame^);
    Exit;
  B1011:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1013;
    D.Enter(9,D.Frame^);
    Exit;
  B1013:
    begin D.Step(1122); goto B1122 end;
  B1015:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1020;
    D.Enter(19,v3);
    Exit;
  B1020:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(33);
    PC := 1024;
    D.Enter(6,D.Frame^);
    Exit;
  B1024:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1026;
    D.Enter(9,D.Frame^);
    Exit;
  B1026:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1029;
    D.Enter(12,D.Frame^);
    Exit;
  B1029:
    begin D.Step(1122); goto B1122 end;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1036;
    D.Enter(19,v3);
    Exit;
  B1036:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(45);
    PC := 1040;
    D.Enter(6,D.Frame^);
    Exit;
  B1040:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1042;
    D.Enter(9,D.Frame^);
    Exit;
  B1042:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1045;
    D.Enter(12,D.Frame^);
    Exit;
  B1045:
    begin D.Step(1122); goto B1122 end;
  B1047:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1052;
    D.Enter(19,v3);
    Exit;
  B1052:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 = 23);
    if v5=0 then begin D.Step(1064); goto B1064 end else begin D.Step(1061); goto B1061 end;
  B1061:
    D.ResultWord(87);
    PC := 1064;
    D.Enter(6,D.Frame^);
    Exit;
  B1064:
    D.ResultWord(35);
    PC := 1067;
    D.Enter(6,D.Frame^);
    Exit;
  B1067:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1069;
    D.Enter(9,D.Frame^);
    Exit;
  B1069:
    begin D.Step(1122); goto B1122 end;
  B1071:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1076;
    D.Enter(19,v3);
    Exit;
  B1076:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 = 22);
    if v5=0 then begin D.Step(1088); goto B1088 end else begin D.Step(1085); goto B1085 end;
  B1085:
    D.ResultWord(87);
    PC := 1088;
    D.Enter(6,D.Frame^);
    Exit;
  B1088:
    D.ResultWord(43);
    PC := 1091;
    D.Enter(6,D.Frame^);
    Exit;
  B1091:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1093;
    D.Enter(9,D.Frame^);
    Exit;
  B1093:
    D.ResultWord(1);
    PC := 1095;
    D.Enter(9,D.Frame^);
    Exit;
  B1095:
    begin D.Step(1122); goto B1122 end;
  B1097:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1102;
    D.Enter(19,v3);
    Exit;
  B1102:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(38);
    PC := 1106;
    D.Enter(6,D.Frame^);
    Exit;
  B1106:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1108;
    D.Enter(9,D.Frame^);
    Exit;
  B1108:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1111;
    D.Enter(12,D.Frame^);
    Exit;
  B1111:
    begin D.Step(1122); goto B1122 end;
  B1113:
    D.ResultWord(41);
    PC := 1116;
    D.Enter(6,D.Frame^);
    Exit;
  B1116:
    begin D.Step(1122); goto B1122 end;
  B1118:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B1122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1143); goto B1143 end else begin D.Step(1128); goto B1128 end;
  B1128:
    D.ResultWord(54);
    PC := 1131;
    D.Enter(6,D.Frame^);
    Exit;
  B1131:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 1137;
    D.Enter(17,v4);
    Exit;
  B1137:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 1139;
    D.Enter(9,D.Frame^);
    Exit;
  B1139:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 1143;
    D.Enter(9,D.Frame^);
    Exit;
  B1143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(8);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 = 9);
    if v6=0 then begin D.Step(1176); goto B1176 end else begin D.Step(1155); goto B1155 end;
  B1155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1165); goto B1165 end else begin D.Step(1161); goto B1161 end;
  B1161:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1169); goto B1169 end;
  B1165:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1169); goto B1169 end;
  B1169:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1176;
    D.Enter(22,D.Frame^);
    Exit;
  B1176:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1180, B1194, B1197, B1202, B1206, B1211, B1213, B1216, B1219, B1220, B1225, B1229, B1234, B1236, B1241, B1242, B1245, B1246, B1252, B1253, B1258, B1262, B1267, B1269, B1272, B1275, B1276, B1279, B1284, B1287, B1288, B1291, B1292, B1293, B1296;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1180: goto B1180;
      1194: goto B1194;
      1197: goto B1197;
      1202: goto B1202;
      1206: goto B1206;
      1211: goto B1211;
      1213: goto B1213;
      1216: goto B1216;
      1219: goto B1219;
      1220: goto B1220;
      1225: goto B1225;
      1229: goto B1229;
      1234: goto B1234;
      1236: goto B1236;
      1241: goto B1241;
      1242: goto B1242;
      1245: goto B1245;
      1246: goto B1246;
      1252: goto B1252;
      1253: goto B1253;
      1258: goto B1258;
      1262: goto B1262;
      1267: goto B1267;
      1269: goto B1269;
      1272: goto B1272;
      1275: goto B1275;
      1276: goto B1276;
      1279: goto B1279;
      1284: goto B1284;
      1287: goto B1287;
      1288: goto B1288;
      1291: goto B1291;
      1292: goto B1292;
      1293: goto B1293;
      1296: goto B1296;
    else D.Trap('invalid continuation') end;
  B1180:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+18;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord((v4>=0) and (v4<=7));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1292); goto B1292 end else begin D.Step(1194); goto B1194 end;
  B1194:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1202;
    D.Enter(19,v3);
    Exit;
  B1202:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(48);
    PC := 1206;
    D.Enter(6,D.Frame^);
    Exit;
  B1206:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1211;
    D.Enter(17,v3);
    Exit;
  B1211:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1213;
    D.Enter(9,D.Frame^);
    Exit;
  B1213:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1216;
    D.Enter(9,D.Frame^);
    Exit;
  B1216:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 1219;
    D.Enter(12,D.Frame^);
    Exit;
  B1219:
    D.ReturnFrame();
    Exit;
  B1220:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1225;
    D.Enter(19,v3);
    Exit;
  B1225:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(52);
    PC := 1229;
    D.Enter(6,D.Frame^);
    Exit;
  B1229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1234;
    D.Enter(17,v3);
    Exit;
  B1234:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1236;
    D.Enter(9,D.Frame^);
    Exit;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1241;
    D.Enter(18,v3);
    Exit;
  B1241:
    PC := 1242;
    D.Enter(9,D.Frame^);
    Exit;
  B1242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 1245;
    D.Enter(12,D.Frame^);
    Exit;
  B1245:
    D.ReturnFrame();
    Exit;
  B1246:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(5)<32) and Odd(Cardinal(v2) shr (5 and 31)));
    if v3=0 then begin D.Step(1253); goto B1253 end else begin D.Step(1252); goto B1252 end;
  B1252:
    D.ReturnFrame();
    Exit;
  B1253:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1258;
    D.Enter(19,v3);
    Exit;
  B1258:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(53);
    PC := 1262;
    D.Enter(6,D.Frame^);
    Exit;
  B1262:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1267;
    D.Enter(17,v3);
    Exit;
  B1267:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1269;
    D.Enter(9,D.Frame^);
    Exit;
  B1269:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1272;
    D.Enter(9,D.Frame^);
    Exit;
  B1272:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 1275;
    D.Enter(12,D.Frame^);
    Exit;
  B1275:
    D.ReturnFrame();
    Exit;
  B1276:
    D.ResultWord(55);
    PC := 1279;
    D.Enter(6,D.Frame^);
    Exit;
  B1279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1284;
    D.Enter(17,v3);
    Exit;
  B1284:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1287;
    D.Enter(9,D.Frame^);
    Exit;
  B1287:
    D.ReturnFrame();
    Exit;
  B1288:
    D.Trap('TRAP 72');
    Exit;
  B1291:
    D.ReturnFrame();
    Exit;
  B1292:
    v1 := D.Argument();
    begin D.Step(1293); goto B1293 end;
  B1293:
    D.Trap('TRAP 72');
    Exit;
  B1296:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1297, B1315, B1316, B1321, B1325, B1329, B1334, B1341, B1350, B1355, B1360, B1364, B1369, B1375, B1382, B1386, B1394, B1397, B1401, B1403, B1406, B1411, B1415, B1420, B1426, B1433, B1436, B1441, B1447, B1449, B1453, B1457, B1460, B1462, B1464, B1469, B1475, B1478, B1480, B1486, B1489, B1491, B1494, B1497;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1297: goto B1297;
      1315: goto B1315;
      1316: goto B1316;
      1321: goto B1321;
      1325: goto B1325;
      1329: goto B1329;
      1334: goto B1334;
      1341: goto B1341;
      1350: goto B1350;
      1355: goto B1355;
      1360: goto B1360;
      1364: goto B1364;
      1369: goto B1369;
      1375: goto B1375;
      1382: goto B1382;
      1386: goto B1386;
      1394: goto B1394;
      1397: goto B1397;
      1401: goto B1401;
      1403: goto B1403;
      1406: goto B1406;
      1411: goto B1411;
      1415: goto B1415;
      1420: goto B1420;
      1426: goto B1426;
      1433: goto B1433;
      1436: goto B1436;
      1441: goto B1441;
      1447: goto B1447;
      1449: goto B1449;
      1453: goto B1453;
      1457: goto B1457;
      1460: goto B1460;
      1462: goto B1462;
      1464: goto B1464;
      1469: goto B1469;
      1475: goto B1475;
      1478: goto B1478;
      1480: goto B1480;
      1486: goto B1486;
      1489: goto B1489;
      1491: goto B1491;
      1494: goto B1494;
      1497: goto B1497;
    else D.Trap('invalid continuation') end;
  B1297:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.ExternalWord(D.Target(7),11);
    if v3=0 then begin D.Step(1316); goto B1316 end else begin D.Step(1315); goto B1315 end;
  B1315:
    D.ReturnFrame();
    Exit;
  B1316:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1321;
    D.Invoke(D.Target(6),13);
    Exit;
  B1321:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1360); goto B1360 end else begin D.Step(1325); goto B1325 end;
  B1325:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(1329); goto B1329 end;
  B1329:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1360); goto B1360 end else begin D.Step(1334); goto B1334 end;
  B1334:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(160) shr (v2 and 31)));
    if v3=0 then begin D.Step(1355); goto B1355 end else begin D.Step(1341); goto B1341 end;
  B1341:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := v2 and (288);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1355); goto B1355 end else begin D.Step(1350); goto B1350 end;
  B1350:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 1355;
    D.Enter(16,D.Frame^);
    Exit;
  B1355:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1329); goto B1329 end;
  B1360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(1364); goto B1364 end;
  B1364:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1411); goto B1411 end else begin D.Step(1369); goto B1369 end;
  B1369:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(1406); goto B1406 end else begin D.Step(1375); goto B1375 end;
  B1375:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(8)<32) and Odd(Cardinal(v2) shr (8 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1406); goto B1406 end else begin D.Step(1382); goto B1382 end;
  B1382:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1386;
    D.Enter(19,D.Frame^);
    Exit;
  B1386:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1406); goto B1406 end else begin D.Step(1394); goto B1394 end;
  B1394:
    D.ResultWord(54);
    PC := 1397;
    D.Enter(6,D.Frame^);
    Exit;
  B1397:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1401;
    D.Enter(17,D.Frame^);
    Exit;
  B1401:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1403;
    D.Enter(9,D.Frame^);
    Exit;
  B1403:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1406;
    D.Enter(9,D.Frame^);
    Exit;
  B1406:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1364); goto B1364 end;
  B1411:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(1415); goto B1415 end;
  B1415:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1420); goto B1420 end;
  B1420:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(1436); goto B1436 end else begin D.Step(1426); goto B1426 end;
  B1426:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(8)<32) and Odd(Cardinal(v2) shr (8 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1436); goto B1436 end else begin D.Step(1433); goto B1433 end;
  B1433:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1436;
    D.Enter(23,D.Frame^);
    Exit;
  B1436:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1415); goto B1415 end;
  B1441:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1447;
    D.Invoke(D.Target(6),16);
    Exit;
  B1447:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1464); goto B1464 end else begin D.Step(1449); goto B1449 end;
  B1449:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1453;
    D.Enter(19,D.Frame^);
    Exit;
  B1453:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.ResultWord(42);
    PC := 1457;
    D.Enter(6,D.Frame^);
    Exit;
  B1457:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1460;
    D.Enter(9,D.Frame^);
    Exit;
  B1460:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1462;
    D.Enter(9,D.Frame^);
    Exit;
  B1462:
    begin D.Step(1441); goto B1441 end;
  B1464:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1469;
    D.Invoke(D.Target(6),14);
    Exit;
  B1469:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(1480); goto B1480 end else begin D.Step(1475); goto B1475 end;
  B1475:
    D.ResultWord(85);
    PC := 1478;
    D.Enter(6,D.Frame^);
    Exit;
  B1478:
    begin D.Step(1494); goto B1494 end;
  B1480:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(1491); goto B1491 end else begin D.Step(1486); goto B1486 end;
  B1486:
    D.ResultWord(84);
    PC := 1489;
    D.Enter(6,D.Frame^);
    Exit;
  B1489:
    begin D.Step(1494); goto B1494 end;
  B1491:
    D.Trap('TRAP 72');
    Exit;
  B1494:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1497;
    D.Enter(9,D.Frame^);
    Exit;
  B1497:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1498, B1522, B1531, B1536, B1537;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1498: goto B1498;
      1522: goto B1522;
      1531: goto B1531;
      1536: goto B1536;
      1537: goto B1537;
    else D.Trap('invalid continuation') end;
  B1498:
    D.SaveValues();
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Global(5);
    v3 := D.Global(6);
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(255);
    PC := 1522;
    D.Invoke(D.Target(7),2);
    Exit;
  B1522:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1531;
    D.Enter(14,D.Frame^);
    Exit;
  B1531:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1536;
    D.Enter(16,D.Frame^);
    Exit;
  B1536:
    PC := 1537;
    D.Enter(15,D.Frame^);
    Exit;
  B1537:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1538;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1538: goto B1538;
    else D.Trap('invalid continuation') end;
  B1538:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Global(4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Global(7);
    Inc(D.Words[D.Check(v7)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1550;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1550: goto B1550;
    else D.Trap('invalid continuation') end;
  B1550:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Global(4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v4)];
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1561;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1561: goto B1561;
    else D.Trap('invalid continuation') end;
  B1561:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Global(4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Global(7)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Global(4)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v7,v9)];
    v12 := LongInt(Cardinal(v11) shl (8 and 31));
    v13 := LongInt(Int64(v6) + (v12));
    D.Words[D.Check(Int64(v2)+0)] := v13;
    v14 := D.Global(7);
    Inc(D.Words[D.Check(v14)],2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1584, B1591, B1595;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1584: goto B1584;
      1591: goto B1591;
      1595: goto B1595;
    else D.Trap('invalid continuation') end;
  B1584:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    PC := 1591;
    D.Enter(26,D.Frame^);
    Exit;
  B1591:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1595;
    D.Enter(26,D.Frame^);
    Exit;
  B1595:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(RolDWord(Cardinal(v3),16 and 31));
    v5 := v2 or (v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1604, B1621, B1629, B1634, B1637, B1638, B1644, B1647, B1653, B1659, B1662, B1663, B1669, B1672, B1673, B1676;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1604: goto B1604;
      1621: goto B1621;
      1629: goto B1629;
      1634: goto B1634;
      1637: goto B1637;
      1638: goto B1638;
      1644: goto B1644;
      1647: goto B1647;
      1653: goto B1653;
      1659: goto B1659;
      1662: goto B1662;
      1663: goto B1663;
      1669: goto B1669;
      1672: goto B1672;
      1673: goto B1673;
      1676: goto B1676;
    else D.Trap('invalid continuation') end;
  B1604:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Global(4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Global(7);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v9 >= 8);
    if v10=0 then begin D.Step(1629); goto B1629 end else begin D.Step(1621); goto B1621 end;
  B1621:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (128));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1629:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1638); goto B1638 end else begin D.Step(1634); goto B1634 end;
  B1634:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1637;
    D.Enter(24,D.Frame^);
    Exit;
  B1637:
    D.ReturnFrame();
    Exit;
  B1638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1653); goto B1653 end else begin D.Step(1644); goto B1644 end;
  B1644:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1647;
    D.Enter(24,D.Frame^);
    Exit;
  B1647:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1653:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1663); goto B1663 end else begin D.Step(1659); goto B1659 end;
  B1659:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1662;
    D.Enter(26,D.Frame^);
    Exit;
  B1662:
    D.ReturnFrame();
    Exit;
  B1663:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1673); goto B1673 end else begin D.Step(1669); goto B1669 end;
  B1669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1672;
    D.Enter(27,D.Frame^);
    Exit;
  B1672:
    D.ReturnFrame();
    Exit;
  B1673:
    D.Trap('TRAP 72');
    Exit;
  B1676:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1677, B1692, B1697, B1700, B1720, B1723, B1726;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1677: goto B1677;
      1692: goto B1692;
      1697: goto B1697;
      1700: goto B1700;
      1720: goto B1720;
      1723: goto B1723;
      1726: goto B1726;
    else D.Trap('invalid continuation') end;
  B1677:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Global(4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Global(7);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(1692); goto B1692 end;
  B1692:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1720); goto B1720 end else begin D.Step(1697); goto B1697 end;
  B1697:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1720); goto B1720 end else begin D.Step(1700); goto B1700 end;
  B1700:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Global(4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Global(7);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(1692); goto B1692 end;
  B1720:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1726); goto B1726 end else begin D.Step(1723); goto B1723 end;
  B1723:
    D.Trap('TRAP 72');
    Exit;
  B1726:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1733, B1746, B1763;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1733: goto B1733;
      1746: goto B1746;
      1763: goto B1763;
    else D.Trap('invalid continuation') end;
  B1733:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(1763); goto B1763 end else begin D.Step(1746); goto B1746 end;
  B1746:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1746); goto B1746 end else begin D.Step(1763); goto B1763 end;
  B1763:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B1764, B1772, B1786, B1789, B1801, B1804;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1764: goto B1764;
      1772: goto B1772;
      1786: goto B1786;
      1789: goto B1789;
      1801: goto B1801;
      1804: goto B1804;
    else D.Trap('invalid continuation') end;
  B1764:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(1789); goto B1789 end else begin D.Step(1772); goto B1772 end;
  B1772:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (11));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    v7 := D.Check(Int64(v6)+129);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 1786;
    D.Invoke(D.Target(6),10);
    Exit;
  B1786:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1789;
    D.Enter(31,v1);
    Exit;
  B1789:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v2)+(v4))];
    v8 := Ord(v7 <> 2147483520);
    if v8=0 then begin D.Step(1804); goto B1804 end else begin D.Step(1801); goto B1801 end;
  B1801:
    D.Trap('TRAP 72');
    Exit;
  B1804:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+12)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+11)];
    if (v7<0) or (v7>v9) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+(v7))] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := LongInt(Int64(v11) + (12));
    Inc(D.Words[D.Check(v12)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B1822, B1829, B1844, B1847;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1822: goto B1822;
      1829: goto B1829;
      1844: goto B1844;
      1847: goto B1847;
    else D.Trap('invalid continuation') end;
  B1822:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    PC := 1829;
    D.Enter(28,D.Frame^);
    Exit;
  B1829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v9 = 2147483520);
    if v10=0 then begin D.Step(1847); goto B1847 end else begin D.Step(1844); goto B1844 end;
  B1844:
    D.Trap('TRAP 72');
    Exit;
  B1847:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B1848, B1873, B1883, B1900, B1917, B1927, B1944;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45: LongInt;
  begin
    case PC of
      1848: goto B1848;
      1873: goto B1873;
      1883: goto B1883;
      1900: goto B1900;
      1917: goto B1917;
      1927: goto B1927;
      1944: goto B1944;
    else D.Trap('invalid continuation') end;
  B1848:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+12)] := 32;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+9)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (7));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(32);
    D.ResultWord(4);
    PC := 1873;
    D.Invoke(D.Target(6),10);
    Exit;
  B1873:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1900); goto B1900 end else begin D.Step(1883); goto B1883 end;
  B1883:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1883); goto B1883 end else begin D.Step(1900); goto B1900 end;
  B1900:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (11));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(256);
    D.ResultWord(4);
    PC := 1917;
    D.Invoke(D.Target(6),10);
    Exit;
  B1917:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1944); goto B1944 end else begin D.Step(1927); goto B1927 end;
  B1927:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1927); goto B1927 end else begin D.Step(1944); goto B1944 end;
  B1944:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if (1<0) or (1>v4) then D.Trap('range');
    v5 := D.ExternalWord(D.Target(1),15);
    D.Words[D.Check(Int64(v2)+(1))] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+11)];
    if (2<0) or (2>v9) then D.Trap('range');
    v10 := D.ExternalWord(D.Target(1),16);
    D.Words[D.Check(Int64(v7)+(2))] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+10)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+11)];
    if (3<0) or (3>v14) then D.Trap('range');
    v15 := D.ExternalWord(D.Target(1),7);
    D.Words[D.Check(Int64(v12)+(3))] := v15;
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+10)];
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := D.Words[D.Check(Int64(v18)+11)];
    if (4<0) or (4>v19) then D.Trap('range');
    v20 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Check(Int64(v17)+(4))] := v20;
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(Int64(v21)+10)];
    v23 := D.Words[D.Check(D.Frame^)];
    v24 := D.Words[D.Check(Int64(v23)+11)];
    if (5<0) or (5>v24) then D.Trap('range');
    v25 := D.ExternalWord(D.Target(1),12);
    D.Words[D.Check(Int64(v22)+(5))] := v25;
    v26 := D.Words[D.Check(D.Frame^)];
    v27 := D.Words[D.Check(Int64(v26)+10)];
    v28 := D.Words[D.Check(D.Frame^)];
    v29 := D.Words[D.Check(Int64(v28)+11)];
    if (6<0) or (6>v29) then D.Trap('range');
    v30 := D.ExternalWord(D.Target(1),10);
    D.Words[D.Check(Int64(v27)+(6))] := v30;
    v31 := D.Words[D.Check(D.Frame^)];
    v32 := D.Words[D.Check(Int64(v31)+10)];
    v33 := D.Words[D.Check(D.Frame^)];
    v34 := D.Words[D.Check(Int64(v33)+11)];
    if (7<0) or (7>v34) then D.Trap('range');
    v35 := D.ExternalWord(D.Target(1),13);
    D.Words[D.Check(Int64(v32)+(7))] := v35;
    v36 := D.Words[D.Check(D.Frame^)];
    v37 := D.Words[D.Check(Int64(v36)+10)];
    v38 := D.Words[D.Check(D.Frame^)];
    v39 := D.Words[D.Check(Int64(v38)+11)];
    if (8<0) or (8>v39) then D.Trap('range');
    v40 := D.ExternalWord(D.Target(1),14);
    D.Words[D.Check(Int64(v37)+(8))] := v40;
    v41 := D.Words[D.Check(D.Frame^)];
    v42 := D.Words[D.Check(Int64(v41)+10)];
    v43 := D.Words[D.Check(D.Frame^)];
    v44 := D.Words[D.Check(Int64(v43)+11)];
    if (9<0) or (9>v44) then D.Trap('range');
    v45 := D.ExternalWord(D.Target(1),8);
    D.Words[D.Check(Int64(v42)+(9))] := v45;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2035, B2041, B2048;
  var v1, v2: LongInt;
  begin
    case PC of
      2035: goto B2035;
      2041: goto B2041;
      2048: goto B2048;
    else D.Trap('invalid continuation') end;
  B2035:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 2041;
    D.Enter(29,D.Frame^);
    Exit;
  B2041:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 2048;
    D.Invoke(D.Target(7),1);
    Exit;
  B2048:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2049, B2054, B2059, B2070, B2072;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2049: goto B2049;
      2054: goto B2054;
      2059: goto B2059;
      2070: goto B2070;
      2072: goto B2072;
    else D.Trap('invalid continuation') end;
  B2049:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(2054); goto B2054 end;
  B2054:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2072); goto B2072 end else begin D.Step(2059); goto B2059 end;
  B2059:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(10);
    PC := 2070;
    D.Invoke(D.Target(6),9);
    Exit;
  B2070:
    begin D.Step(2054); goto B2054 end;
  B2072:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B2073, B2078, B2083, B2092, B2098, B2100;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2073: goto B2073;
      2078: goto B2078;
      2083: goto B2083;
      2092: goto B2092;
      2098: goto B2098;
      2100: goto B2100;
    else D.Trap('invalid continuation') end;
  B2073:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(2078); goto B2078 end;
  B2078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2100); goto B2100 end else begin D.Step(2083); goto B2083 end;
  B2083:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 2092;
    D.Invoke(D.Target(1),8);
    Exit;
  B2092:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 2098;
    D.Invoke(D.Target(6),9);
    Exit;
  B2098:
    begin D.Step(2078); goto B2078 end;
  B2100:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2101, B2114, B2115, B2133, B2136, B2141, B2148, B2149, B2156, B2163, B2164, B2168, B2169, B2173, B2180, B2181, B2188, B2189, B2193;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2101: goto B2101;
      2114: goto B2114;
      2115: goto B2115;
      2133: goto B2133;
      2136: goto B2136;
      2141: goto B2141;
      2148: goto B2148;
      2149: goto B2149;
      2156: goto B2156;
      2163: goto B2163;
      2164: goto B2164;
      2168: goto B2168;
      2169: goto B2169;
      2173: goto B2173;
      2180: goto B2180;
      2181: goto B2181;
      2188: goto B2188;
      2189: goto B2189;
      2193: goto B2193;
    else D.Trap('invalid continuation') end;
  B2101:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+26;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2115); goto B2115 end else begin D.Step(2114); goto B2114 end;
  B2114:
    D.ReturnFrame();
    Exit;
  B2115:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+(v4))] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v9) - (9));
    v11 := Ord((v10>=0) and (v10<=11));
    D.ResultWord(v10);
    if v11=0 then begin D.Step(2189); goto B2189 end else begin D.Step(2133); goto B2133 end;
  B2133:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2136:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 2141;
    D.Enter(38,D.Frame^);
    Exit;
  B2141:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2148;
    D.Invoke(D.Target(6),9);
    Exit;
  B2148:
    D.ReturnFrame();
    Exit;
  B2149:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2156;
    D.Enter(36,v5);
    Exit;
  B2156:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2163;
    D.Enter(36,v5);
    Exit;
  B2163:
    D.ReturnFrame();
    Exit;
  B2164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 2168;
    D.Enter(37,D.Frame^);
    Exit;
  B2168:
    D.ReturnFrame();
    Exit;
  B2169:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 2173;
    D.Enter(37,D.Frame^);
    Exit;
  B2173:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2180;
    D.Enter(36,v5);
    Exit;
  B2180:
    D.ReturnFrame();
    Exit;
  B2181:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2188;
    D.Enter(36,v5);
    Exit;
  B2188:
    D.ReturnFrame();
    Exit;
  B2189:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B2193:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B2194, B2215, B2218, B2228, B2230, B2238, B2241, B2250, B2258, B2263, B2265, B2275;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2194: goto B2194;
      2215: goto B2215;
      2218: goto B2218;
      2228: goto B2228;
      2230: goto B2230;
      2238: goto B2238;
      2241: goto B2241;
      2250: goto B2250;
      2258: goto B2258;
      2263: goto B2263;
      2265: goto B2265;
      2275: goto B2275;
    else D.Trap('invalid continuation') end;
  B2194:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := Ord(v9 = 2147483520);
    if v10=0 then begin D.Step(2218); goto B2218 end else begin D.Step(2215); goto B2215 end;
  B2215:
    D.Trap('TRAP 72');
    Exit;
  B2218:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2228;
    D.Invoke(D.Target(1),11);
    Exit;
  B2228:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2265); goto B2265 end else begin D.Step(2230); goto B2230 end;
  B2230:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v3 <> v5);
    if v6=0 then begin D.Step(2241); goto B2241 end else begin D.Step(2238); goto B2238 end;
  B2238:
    D.Trap('TRAP 72');
    Exit;
  B2241:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(298) shr (v3 and 31)));
    if v4=0 then begin D.Step(2263); goto B2263 end else begin D.Step(2250); goto B2250 end;
  B2250:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2258;
    D.Enter(36,v6);
    Exit;
  B2258:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 2263;
    D.Invoke(D.Target(6),9);
    Exit;
  B2263:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2265:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 2275;
    D.Invoke(D.Target(1),7);
    Exit;
  B2275:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B2277, B2293, B2312, B2323, B2334;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2277: goto B2277;
      2293: goto B2293;
      2312: goto B2312;
      2323: goto B2323;
      2334: goto B2334;
    else D.Trap('invalid continuation') end;
  B2277:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 32;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 >= 32);
    if v4=0 then begin D.Step(2312); goto B2312 end else begin D.Step(2293); goto B2293 end;
  B2293:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v3))];
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(2293); goto B2293 end else begin D.Step(2312); goto B2312 end;
  B2312:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (11));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 2323;
    D.Invoke(D.Target(6),10);
    Exit;
  B2323:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (8));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 2334;
    D.Invoke(D.Target(6),10);
    Exit;
  B2334:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B2335, B2341, B2346, B2350, B2355;
  var v1, v2: LongInt;
  begin
    case PC of
      2335: goto B2335;
      2341: goto B2341;
      2346: goto B2346;
      2350: goto B2350;
      2355: goto B2355;
    else D.Trap('invalid continuation') end;
  B2335:
    D.Reserve(2);
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 2341;
    D.Enter(28,D.Frame^);
    Exit;
  B2341:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2355); goto B2355 end else begin D.Step(2346); goto B2346 end;
  B2346:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 2350;
    D.Enter(24,D.Frame^);
    Exit;
  B2350:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2341); goto B2341 end;
  B2355:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B2356, B2366, B2375, B2386, B2390, B2405, B2409, B2413, B2416, B2425;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2356: goto B2356;
      2366: goto B2366;
      2375: goto B2375;
      2386: goto B2386;
      2390: goto B2390;
      2405: goto B2405;
      2409: goto B2409;
      2413: goto B2413;
      2416: goto B2416;
      2425: goto B2425;
    else D.Trap('invalid continuation') end;
  B2356:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    PC := 2366;
    D.Enter(28,D.Frame^);
    Exit;
  B2366:
    v1 := D.Global(5);
    v2 := D.Global(6);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 2375;
    D.Invoke(D.Target(6),10);
    Exit;
  B2375:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2405); goto B2405 end else begin D.Step(2386); goto B2386 end;
  B2386:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 2390;
    D.Enter(24,D.Frame^);
    Exit;
  B2390:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(2386); goto B2386 end else begin D.Step(2405); goto B2405 end;
  B2405:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(2413); goto B2413 end else begin D.Step(2409); goto B2409 end;
  B2409:
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    begin D.Step(2416); goto B2416 end;
  B2413:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(2416); goto B2416 end;
  B2416:
    v1 := D.ExternalWord(D.Target(2),6);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2425;
    D.IndirectCall();
    Exit;
  B2425:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B2426, B2452, B2461, B2478;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2426: goto B2426;
      2452: goto B2452;
      2461: goto B2461;
      2478: goto B2478;
    else D.Trap('invalid continuation') end;
  B2426:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 79;
    v5 := D.Pool()+38;
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 2452;
    D.Invoke(D.Target(6),3);
    Exit;
  B2452:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    PC := 2461;
    D.Invoke(D.Target(6),4);
    Exit;
  B2461:
    v1 := D.Pool()+43;
    v2 := D.Reserve(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 2478;
    D.Invoke(D.Target(7),9);
    Exit;
  B2478:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B2481, B2488, B2493, B2495, B2503, B2510, B2516, B2517, B2523, B2532, B2551, B2554, B2558, B2563, B2567, B2570, B2571, B2578, B2585, B2594, B2613, B2616, B2624, B2627, B2639, B2644, B2651, B2653, B2665, B2672, B2688;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2481: goto B2481;
      2488: goto B2488;
      2493: goto B2493;
      2495: goto B2495;
      2503: goto B2503;
      2510: goto B2510;
      2516: goto B2516;
      2517: goto B2517;
      2523: goto B2523;
      2532: goto B2532;
      2551: goto B2551;
      2554: goto B2554;
      2558: goto B2558;
      2563: goto B2563;
      2567: goto B2567;
      2570: goto B2570;
      2571: goto B2571;
      2578: goto B2578;
      2585: goto B2585;
      2594: goto B2594;
      2613: goto B2613;
      2616: goto B2616;
      2624: goto B2624;
      2627: goto B2627;
      2639: goto B2639;
      2644: goto B2644;
      2651: goto B2651;
      2653: goto B2653;
      2665: goto B2665;
      2672: goto B2672;
      2688: goto B2688;
    else D.Trap('invalid continuation') end;
  B2481:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2488;
    D.Enter(35,v1);
    Exit;
  B2488:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 2493;
    D.Invoke(D.Target(1),17);
    Exit;
  B2493:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2510); goto B2510 end else begin D.Step(2495); goto B2495 end;
  B2495:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    D.ResultWord(68);
    PC := 2503;
    D.Invoke(D.Target(8),1);
    Exit;
  B2503:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    begin D.Step(2517); goto B2517 end;
  B2510:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 7);
    if v3=0 then begin D.Step(2517); goto B2517 end else begin D.Step(2516); goto B2516 end;
  B2516:
    D.ReturnFrame();
    Exit;
  B2517:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 2523;
    D.Enter(29,D.Frame^);
    Exit;
  B2523:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Pool()+2;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2554); goto B2554 end else begin D.Step(2532); goto B2532 end;
  B2532:
    v1 := D.Pool()+44;
    v2 := D.Reserve(1);
    D.ResultWord(34);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 2551;
    D.Invoke(D.Target(7),9);
    Exit;
  B2551:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B2554:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 2558;
    D.Enter(28,D.Frame^);
    Exit;
  B2558:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2563;
    D.Invoke(D.Target(6),6);
    Exit;
  B2563:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 > v2);
    if v4=0 then begin D.Step(2571); goto B2571 end else begin D.Step(2567); goto B2567 end;
  B2567:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2570;
    D.Enter(44,D.Frame^);
    Exit;
  B2570:
    D.ReturnFrame();
    Exit;
  B2571:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2616); goto B2616 end else begin D.Step(2578); goto B2578 end;
  B2578:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(2616); goto B2616 end else begin D.Step(2585); goto B2585 end;
  B2585:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 2594;
    D.Invoke(D.Target(7),2);
    Exit;
  B2594:
    v1 := D.Pool()+46;
    v2 := D.Reserve(1);
    D.ResultWord(35);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 2613;
    D.Invoke(D.Target(7),9);
    Exit;
  B2613:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B2616:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    PC := 2624;
    D.Enter(24,D.Frame^);
    Exit;
  B2624:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2639); goto B2639 end else begin D.Step(2627); goto B2627 end;
  B2627:
    v1 := D.Pool()+47;
    v2 := -(1);
    D.ResultWord(33);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2639;
    D.Invoke(D.Target(7),9);
    Exit;
  B2639:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2653); goto B2653 end else begin D.Step(2644); goto B2644 end;
  B2644:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2651;
    D.Enter(42,v5);
    Exit;
  B2651:
    begin D.Step(2665); goto B2665 end;
  B2653:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if (0<0) or (0>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(0))];
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v7);
    PC := 2665;
    D.Enter(42,v8);
    Exit;
  B2665:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(2688); goto B2688 end else begin D.Step(2672); goto B2672 end;
  B2672:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Check(Int64(v7)+32);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 2688;
    D.Invoke(D.Target(6),10);
    Exit;
  B2688:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+(v4))] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (9));
    Inc(D.Words[D.Check(v9)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B2702, B2716, B2719, B2724, B2727, B2732, B2735;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2702: goto B2702;
      2716: goto B2716;
      2719: goto B2719;
      2724: goto B2724;
      2727: goto B2727;
      2732: goto B2732;
      2735: goto B2735;
    else D.Trap('invalid continuation') end;
  B2702:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord((Cardinal(0)<32) and Odd(Cardinal(v5) shr (0 and 31)));
    if v6=0 then begin D.Step(2719); goto B2719 end else begin D.Step(2716); goto B2716 end;
  B2716:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 0);
    begin D.Step(2719); goto B2719 end;
  B2719:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    if v2=0 then begin D.Step(2727); goto B2727 end else begin D.Step(2724); goto B2724 end;
  B2724:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 1);
    begin D.Step(2727); goto B2727 end;
  B2727:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(2)<32) and Odd(Cardinal(v1) shr (2 and 31)));
    if v2=0 then begin D.Step(2735); goto B2735 end else begin D.Step(2732); goto B2732 end;
  B2732:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 2);
    begin D.Step(2735); goto B2735 end;
  B2735:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2736, B2785, B2800, B2820, B2824, B2827, B2832, B2843, B2853, B2855, B2859, B2865, B2869, B2876, B2891, B2893, B2897, B2903, B2907, B2914, B2929, B2931, B2935, B2939, B2946, B2950, B2954, B2962, B2967, B2975, B2996, B2998, B3002, B3007, B3011, B3015, B3023, B3028, B3036, B3044, B3048, B3052, B3059, B3063, B3067, B3075, B3080, B3088, B3097, B3101, B3105, B3113, B3116, B3120, B3125, B3129, B3136, B3151, B3154, B3160, B3163, B3173, B3177, B3186, B3190, B3197, B3200, B3204, B3210, B3216, B3219, B3229, B3231, B3239, B3244, B3248, B3254, B3260, B3263, B3273, B3275, B3283, B3287, B3294, B3305, B3311, B3315, B3319, B3328, B3332, B3336, B3343, B3347, B3350, B3353, B3368;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2736: goto B2736;
      2785: goto B2785;
      2800: goto B2800;
      2820: goto B2820;
      2824: goto B2824;
      2827: goto B2827;
      2832: goto B2832;
      2843: goto B2843;
      2853: goto B2853;
      2855: goto B2855;
      2859: goto B2859;
      2865: goto B2865;
      2869: goto B2869;
      2876: goto B2876;
      2891: goto B2891;
      2893: goto B2893;
      2897: goto B2897;
      2903: goto B2903;
      2907: goto B2907;
      2914: goto B2914;
      2929: goto B2929;
      2931: goto B2931;
      2935: goto B2935;
      2939: goto B2939;
      2946: goto B2946;
      2950: goto B2950;
      2954: goto B2954;
      2962: goto B2962;
      2967: goto B2967;
      2975: goto B2975;
      2996: goto B2996;
      2998: goto B2998;
      3002: goto B3002;
      3007: goto B3007;
      3011: goto B3011;
      3015: goto B3015;
      3023: goto B3023;
      3028: goto B3028;
      3036: goto B3036;
      3044: goto B3044;
      3048: goto B3048;
      3052: goto B3052;
      3059: goto B3059;
      3063: goto B3063;
      3067: goto B3067;
      3075: goto B3075;
      3080: goto B3080;
      3088: goto B3088;
      3097: goto B3097;
      3101: goto B3101;
      3105: goto B3105;
      3113: goto B3113;
      3116: goto B3116;
      3120: goto B3120;
      3125: goto B3125;
      3129: goto B3129;
      3136: goto B3136;
      3151: goto B3151;
      3154: goto B3154;
      3160: goto B3160;
      3163: goto B3163;
      3173: goto B3173;
      3177: goto B3177;
      3186: goto B3186;
      3190: goto B3190;
      3197: goto B3197;
      3200: goto B3200;
      3204: goto B3204;
      3210: goto B3210;
      3216: goto B3216;
      3219: goto B3219;
      3229: goto B3229;
      3231: goto B3231;
      3239: goto B3239;
      3244: goto B3244;
      3248: goto B3248;
      3254: goto B3254;
      3260: goto B3260;
      3263: goto B3263;
      3273: goto B3273;
      3275: goto B3275;
      3283: goto B3283;
      3287: goto B3287;
      3294: goto B3294;
      3305: goto B3305;
      3311: goto B3311;
      3315: goto B3315;
      3319: goto B3319;
      3328: goto B3328;
      3332: goto B3332;
      3336: goto B3336;
      3343: goto B3343;
      3347: goto B3347;
      3350: goto B3350;
      3353: goto B3353;
      3368: goto B3368;
    else D.Trap('invalid continuation') end;
  B2736:
    D.Reserve(26);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+50;
    D.Words[D.Check(D.Frame^+29)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v5;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v6 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+13)] := v7;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    D.Words[D.Check(D.Frame^+17)] := 2147483520;
    D.Words[D.Check(D.Frame^+19)] := 2147483520;
    D.Words[D.Check(D.Frame^+24)] := 2147483520;
    D.Words[D.Check(D.Frame^+25)] := 2147483520;
    D.Words[D.Check(D.Frame^+26)] := 2147483520;
    D.Words[D.Check(D.Frame^+27)] := 2147483520;
    PC := 2785;
    D.Enter(34,D.Frame^);
    Exit;
  B2785:
    D.Words[D.Check(D.Frame^+24)] := 2147483520;
    D.Words[D.Check(D.Frame^+25)] := 2147483520;
    D.Words[D.Check(D.Frame^+26)] := 2147483520;
    D.Words[D.Check(D.Frame^+27)] := 2147483520;
    D.Words[D.Check(D.Frame^+28)] := 0;
    begin D.Step(2800); goto B2800 end;
  B2800:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Global(7);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := LongInt(Int64(v6) - (32));
    v8 := Ord((v7>=0) and (v7<=55));
    D.ResultWord(v7);
    if v8=0 then begin PC := 4026; Exit end else begin D.Step(2820); goto B2820 end;
  B2820:
    v1 := D.Words[D.Check(D.Frame^+29)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2824:
    PC := 2827;
    D.Invoke(D.Target(1),29);
    Exit;
  B2827:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+24)] := v1;
    D.ResultWord(v1);
    PC := 2832;
    D.Enter(32,D.Frame^);
    Exit;
  B2832:
    D.Words[D.Check(D.Frame^+27)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 2843;
    D.Invoke(D.Target(8),1);
    Exit;
  B2843:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(0))];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 2853;
    D.Enter(42,D.Frame^);
    Exit;
  B2853:
    begin D.Step(2800); goto B2800 end;
  B2855:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 2859;
    D.Enter(33,D.Frame^);
    Exit;
  B2859:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 2865;
    D.Invoke(D.Target(1),27);
    Exit;
  B2865:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.ResultWord(v1);
    PC := 2869;
    D.Enter(32,D.Frame^);
    Exit;
  B2869:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 2876;
    D.Invoke(D.Target(8),1);
    Exit;
  B2876:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v8) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(0))];
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 2891;
    D.Enter(42,D.Frame^);
    Exit;
  B2891:
    begin D.Step(2800); goto B2800 end;
  B2893:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 2897;
    D.Enter(33,D.Frame^);
    Exit;
  B2897:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 2903;
    D.Invoke(D.Target(1),27);
    Exit;
  B2903:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.ResultWord(v1);
    PC := 2907;
    D.Enter(32,D.Frame^);
    Exit;
  B2907:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(11);
    PC := 2914;
    D.Invoke(D.Target(8),1);
    Exit;
  B2914:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v8) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(0))];
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 2929;
    D.Enter(42,D.Frame^);
    Exit;
  B2929:
    begin D.Step(2800); goto B2800 end;
  B2931:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 2935;
    D.Enter(33,D.Frame^);
    Exit;
  B2935:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 2939;
    D.Enter(33,D.Frame^);
    Exit;
  B2939:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2946;
    D.Invoke(D.Target(1),21);
    Exit;
  B2946:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.ResultWord(v1);
    PC := 2950;
    D.Enter(32,D.Frame^);
    Exit;
  B2950:
    v1 := D.Words[D.Check(D.Frame^+28)];
    if v1=0 then begin D.Step(2967); goto B2967 end else begin D.Step(2954); goto B2954 end;
  B2954:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(21);
    PC := 2962;
    D.Invoke(D.Target(8),1);
    Exit;
  B2962:
    D.Words[D.Check(D.Frame^+28)] := 0;
    begin D.Step(2975); goto B2975 end;
  B2967:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(16);
    PC := 2975;
    D.Invoke(D.Target(8),1);
    Exit;
  B2975:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v7)+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+15)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v14) then D.Trap('range');
    v15 := D.Words[D.Check(Int64(v13)+(0))];
    D.ResultWord(v12);
    D.ResultWord(v15);
    PC := 2996;
    D.Enter(42,D.Frame^);
    Exit;
  B2996:
    begin D.Step(2800); goto B2800 end;
  B2998:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 3002;
    D.Enter(33,D.Frame^);
    Exit;
  B3002:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 3007;
    D.Invoke(D.Target(1),24);
    Exit;
  B3007:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.ResultWord(v1);
    PC := 3011;
    D.Enter(32,D.Frame^);
    Exit;
  B3011:
    v1 := D.Words[D.Check(D.Frame^+28)];
    if v1=0 then begin D.Step(3028); goto B3028 end else begin D.Step(3015); goto B3015 end;
  B3015:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(23);
    PC := 3023;
    D.Invoke(D.Target(8),1);
    Exit;
  B3023:
    D.Words[D.Check(D.Frame^+28)] := 0;
    begin D.Step(3036); goto B3036 end;
  B3028:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 3036;
    D.Invoke(D.Target(8),1);
    Exit;
  B3036:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    begin D.Step(2800); goto B2800 end;
  B3044:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 3048;
    D.Enter(33,D.Frame^);
    Exit;
  B3048:
    v1 := D.Check(D.Frame^+20);
    D.ResultWord(v1);
    PC := 3052;
    D.Enter(28,D.Frame^);
    Exit;
  B3052:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3059;
    D.Invoke(D.Target(1),22);
    Exit;
  B3059:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.ResultWord(v1);
    PC := 3063;
    D.Enter(32,D.Frame^);
    Exit;
  B3063:
    v1 := D.Words[D.Check(D.Frame^+28)];
    if v1=0 then begin D.Step(3080); goto B3080 end else begin D.Step(3067); goto B3067 end;
  B3067:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(22);
    PC := 3075;
    D.Invoke(D.Target(8),1);
    Exit;
  B3075:
    D.Words[D.Check(D.Frame^+28)] := 0;
    begin D.Step(3088); goto B3088 end;
  B3080:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(17);
    PC := 3088;
    D.Invoke(D.Target(8),1);
    Exit;
  B3088:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    begin D.Step(2800); goto B2800 end;
  B3097:
    D.ResultWord(0);
    PC := 3101;
    D.Invoke(D.Target(1),26);
    Exit;
  B3101:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.ResultWord(v1);
    PC := 3105;
    D.Enter(32,D.Frame^);
    Exit;
  B3105:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(25);
    PC := 3113;
    D.Invoke(D.Target(8),1);
    Exit;
  B3113:
    begin D.Step(2800); goto B2800 end;
  B3116:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 3120;
    D.Enter(33,D.Frame^);
    Exit;
  B3120:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 3125;
    D.Invoke(D.Target(1),23);
    Exit;
  B3125:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.ResultWord(v1);
    PC := 3129;
    D.Enter(32,D.Frame^);
    Exit;
  B3129:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 3136;
    D.Invoke(D.Target(8),1);
    Exit;
  B3136:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v8) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(0))];
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 3151;
    D.Enter(42,D.Frame^);
    Exit;
  B3151:
    begin D.Step(2800); goto B2800 end;
  B3154:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3173); goto B3173 end else begin D.Step(3160); goto B3160 end;
  B3160:
    PC := 3163;
    D.Invoke(D.Target(1),31);
    Exit;
  B3163:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+25)] := v1;
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(20);
    PC := 3173;
    D.Invoke(D.Target(8),1);
    Exit;
  B3173:
    v1 := D.Words[D.Check(D.Frame^+28)];
    if v1=0 then begin D.Step(3186); goto B3186 end else begin D.Step(3177); goto B3177 end;
  B3177:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+1)] := 24;
    D.Words[D.Check(D.Frame^+28)] := 0;
    begin D.Step(3186); goto B3186 end;
  B3186:
    v1 := D.Check(D.Frame^+22);
    D.ResultWord(v1);
    PC := 3190;
    D.Enter(28,D.Frame^);
    Exit;
  B3190:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 <> 31);
    if v2=0 then begin D.Step(3200); goto B3200 end else begin D.Step(3197); goto B3197 end;
  B3197:
    D.Trap('TRAP 72');
    Exit;
  B3200:
    v1 := D.Words[D.Check(D.Frame^+25)];
    D.ResultWord(v1);
    PC := 3204;
    D.Enter(32,D.Frame^);
    Exit;
  B3204:
    D.Words[D.Check(D.Frame^+25)] := 2147483520;
    begin D.Step(2800); goto B2800 end;
  B3210:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3231); goto B3231 end else begin D.Step(3216); goto B3216 end;
  B3216:
    PC := 3219;
    D.Invoke(D.Target(1),33);
    Exit;
  B3219:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+26)] := v1;
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(26);
    PC := 3229;
    D.Invoke(D.Target(8),1);
    Exit;
  B3229:
    begin D.Step(3239); goto B3239 end;
  B3231:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 3239;
    D.Invoke(D.Target(8),18);
    Exit;
  B3239:
    v1 := D.Words[D.Check(D.Frame^+26)];
    D.ResultWord(v1);
    PC := 3244;
    D.Invoke(D.Target(1),35);
    Exit;
  B3244:
    v1 := D.Words[D.Check(D.Frame^+26)];
    D.ResultWord(v1);
    PC := 3248;
    D.Enter(32,D.Frame^);
    Exit;
  B3248:
    D.Words[D.Check(D.Frame^+26)] := 2147483520;
    begin D.Step(2800); goto B2800 end;
  B3254:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3275); goto B3275 end else begin D.Step(3260); goto B3260 end;
  B3260:
    PC := 3263;
    D.Invoke(D.Target(1),33);
    Exit;
  B3263:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+26)] := v1;
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(26);
    PC := 3273;
    D.Invoke(D.Target(8),1);
    Exit;
  B3273:
    begin D.Step(3283); goto B3283 end;
  B3275:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 3283;
    D.Invoke(D.Target(8),18);
    Exit;
  B3283:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 3287;
    D.Enter(33,D.Frame^);
    Exit;
  B3287:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3294;
    D.Invoke(D.Target(1),36);
    Exit;
  B3294:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+26)];
    D.ResultWord(v5);
    PC := 3305;
    D.Enter(32,D.Frame^);
    Exit;
  B3305:
    D.Words[D.Check(D.Frame^+26)] := 2147483520;
    begin D.Step(2800); goto B2800 end;
  B3311:
    D.ResultWord(1);
    PC := 3315;
    D.Invoke(D.Target(1),28);
    Exit;
  B3315:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.ResultWord(v1);
    PC := 3319;
    D.Enter(32,D.Frame^);
    Exit;
  B3319:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.ExternalWord(D.Target(1),15);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    begin D.Step(2800); goto B2800 end;
  B3328:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 3332;
    D.Enter(33,D.Frame^);
    Exit;
  B3332:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3336;
    D.Enter(33,D.Frame^);
    Exit;
  B3336:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.ResultWord(0); begin D.Step(3347); goto B3347 end end else begin D.Step(3343); goto B3343 end;
  B3343:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(3347); goto B3347 end;
  B3347:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3353); goto B3353 end else begin D.Step(3350); goto B3350 end;
  B3350:
    D.Trap('TRAP 72');
    Exit;
  B3353:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    begin D.Step(2800); goto B2800 end;
  B3368:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin PC := 3387; Exit end else begin PC := 3374; Exit end;
  end;
  procedure Routine30_1;
  label B3374, B3377, B3387, B3391, B3395, B3398, B3402, B3411, B3417, B3425, B3435, B3445, B3448, B3454, B3457, B3467, B3469, B3475, B3484, B3496, B3506, B3509, B3511, B3517, B3521, B3528, B3533, B3541, B3548, B3553, B3564, B3566, B3574, B3580, B3589, B3596, B3621, B3623, B3625, B3632, B3634, B3637, B3639, B3645, B3651, B3655, B3680, B3682, B3690, B3714, B3717, B3719, B3722, B3724, B3730, B3736, B3750, B3758, B3767, B3773, B3778, B3780, B3788, B3812, B3815, B3817, B3820, B3822, B3828, B3834, B3850, B3859, B3865, B3870, B3872, B3880, B3904, B3907, B3909, B3912, B3914, B3920, B3926, B3940, B3956, B3959, B3967, B3973, B3982, B3984, B3987, B3990, B3993, B3997, B4000, B4013;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      3374: goto B3374;
      3377: goto B3377;
      3387: goto B3387;
      3391: goto B3391;
      3395: goto B3395;
      3398: goto B3398;
      3402: goto B3402;
      3411: goto B3411;
      3417: goto B3417;
      3425: goto B3425;
      3435: goto B3435;
      3445: goto B3445;
      3448: goto B3448;
      3454: goto B3454;
      3457: goto B3457;
      3467: goto B3467;
      3469: goto B3469;
      3475: goto B3475;
      3484: goto B3484;
      3496: goto B3496;
      3506: goto B3506;
      3509: goto B3509;
      3511: goto B3511;
      3517: goto B3517;
      3521: goto B3521;
      3528: goto B3528;
      3533: goto B3533;
      3541: goto B3541;
      3548: goto B3548;
      3553: goto B3553;
      3564: goto B3564;
      3566: goto B3566;
      3574: goto B3574;
      3580: goto B3580;
      3589: goto B3589;
      3596: goto B3596;
      3621: goto B3621;
      3623: goto B3623;
      3625: goto B3625;
      3632: goto B3632;
      3634: goto B3634;
      3637: goto B3637;
      3639: goto B3639;
      3645: goto B3645;
      3651: goto B3651;
      3655: goto B3655;
      3680: goto B3680;
      3682: goto B3682;
      3690: goto B3690;
      3714: goto B3714;
      3717: goto B3717;
      3719: goto B3719;
      3722: goto B3722;
      3724: goto B3724;
      3730: goto B3730;
      3736: goto B3736;
      3750: goto B3750;
      3758: goto B3758;
      3767: goto B3767;
      3773: goto B3773;
      3778: goto B3778;
      3780: goto B3780;
      3788: goto B3788;
      3812: goto B3812;
      3815: goto B3815;
      3817: goto B3817;
      3820: goto B3820;
      3822: goto B3822;
      3828: goto B3828;
      3834: goto B3834;
      3850: goto B3850;
      3859: goto B3859;
      3865: goto B3865;
      3870: goto B3870;
      3872: goto B3872;
      3880: goto B3880;
      3904: goto B3904;
      3907: goto B3907;
      3909: goto B3909;
      3912: goto B3912;
      3914: goto B3914;
      3920: goto B3920;
      3926: goto B3926;
      3940: goto B3940;
      3956: goto B3956;
      3959: goto B3959;
      3967: goto B3967;
      3973: goto B3973;
      3982: goto B3982;
      3984: goto B3984;
      3987: goto B3987;
      3990: goto B3990;
      3993: goto B3993;
      3997: goto B3997;
      4000: goto B4000;
      4013: goto B4013;
    else D.Trap('invalid continuation') end;
  B3374:
    PC := 3377;
    D.Invoke(D.Target(1),33);
    Exit;
  B3377:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+26)] := v1;
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(26);
    PC := 3387;
    D.Invoke(D.Target(8),1);
    Exit;
  B3387:
    v1 := D.Check(D.Frame^+20);
    D.ResultWord(v1);
    PC := 3391;
    D.Enter(24,D.Frame^);
    Exit;
  B3391:
    v1 := D.Words[D.Check(D.Frame^+20)];
    if v1=0 then begin D.Step(3398); goto B3398 end else begin D.Step(3395); goto B3395 end;
  B3395:
    D.Trap('TRAP 72');
    Exit;
  B3398:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 3402;
    D.Enter(33,D.Frame^);
    Exit;
  B3402:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3411;
    D.Invoke(D.Target(1),34);
    Exit;
  B3411:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Check(D.Frame^+20);
    D.ResultWord(v2);
    PC := 3417;
    D.Enter(28,D.Frame^);
    Exit;
  B3417:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3425;
    D.Enter(45,D.Frame^);
    Exit;
  B3425:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3435;
    D.Invoke(D.Target(8),6);
    Exit;
  B3435:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(0))];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 3445;
    D.Enter(42,D.Frame^);
    Exit;
  B3445:
    begin PC := 2800; Exit end;
  B3448:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3467); goto B3467 end else begin D.Step(3454); goto B3454 end;
  B3454:
    PC := 3457;
    D.Invoke(D.Target(1),31);
    Exit;
  B3457:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+25)] := v1;
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(20);
    PC := 3467;
    D.Invoke(D.Target(8),1);
    Exit;
  B3467:
    PC := 3469;
    D.Enter(35,D.Frame^);
    Exit;
  B3469:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v2);
    PC := 3475;
    D.Enter(33,D.Frame^);
    Exit;
  B3475:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3484;
    D.Invoke(D.Target(1),32);
    Exit;
  B3484:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Words[D.Check(D.Frame^+25)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3496;
    D.Invoke(D.Target(8),4);
    Exit;
  B3496:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(0))];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 3506;
    D.Enter(42,D.Frame^);
    Exit;
  B3506:
    begin PC := 2800; Exit end;
  B3509:
    PC := 3511;
    D.Enter(35,D.Frame^);
    Exit;
  B3511:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v2);
    PC := 3517;
    D.Enter(33,D.Frame^);
    Exit;
  B3517:
    v1 := D.Check(D.Frame^+23);
    D.ResultWord(v1);
    PC := 3521;
    D.Enter(28,D.Frame^);
    Exit;
  B3521:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3632); goto B3632 end else begin D.Step(3528); goto B3528 end;
  B3528:
    v1 := D.Words[D.Check(D.Frame^+24)];
    D.ResultWord(v1);
    PC := 3533;
    D.Invoke(D.Target(1),30);
    Exit;
  B3533:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Words[D.Check(D.Frame^+27)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3548); goto B3548 end else begin D.Step(3541); goto B3541 end;
  B3541:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    begin D.Step(3553); goto B3553 end;
  B3548:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(3553); goto B3553 end;
  B3553:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Check(D.Frame^+19);
    v4 := D.Words[D.Check(D.Frame^+23)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3564;
    D.Enter(39,D.Frame^);
    Exit;
  B3564:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3623); goto B3623 end else begin D.Step(3566); goto B3566 end;
  B3566:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 3574;
    D.Invoke(D.Target(8),1);
    Exit;
  B3574:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3589); goto B3589 end else begin D.Step(3580); goto B3580 end;
  B3580:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(3596); goto B3596 end;
  B3589:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(3596); goto B3596 end;
  B3596:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+23)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v11)+(v12))];
    D.ResultWord(v10);
    D.ResultWord(v14);
    PC := 3621;
    D.Enter(42,D.Frame^);
    Exit;
  B3621:
    begin D.Step(3625); goto B3625 end;
  B3623:
    PC := 3625;
    D.Enter(41,D.Frame^);
    Exit;
  B3625:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(D.Frame^+27)] := v1;
    begin PC := 2800; Exit end;
  B3632:
    PC := 3634;
    D.Enter(41,D.Frame^);
    Exit;
  B3634:
    begin PC := 2800; Exit end;
  B3637:
    PC := 3639;
    D.Enter(35,D.Frame^);
    Exit;
  B3639:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v2);
    PC := 3645;
    D.Enter(33,D.Frame^);
    Exit;
  B3645:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3651;
    D.Invoke(D.Target(1),1);
    Exit;
  B3651:
    v1 := D.Check(D.Frame^+23);
    D.ResultWord(v1);
    PC := 3655;
    D.Enter(28,D.Frame^);
    Exit;
  B3655:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(Int64(v1)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v9)+5)] := v10;
    v11 := D.Check(D.Frame^+19);
    D.ResultWord(v11);
    D.ResultWord(0);
    PC := 3680;
    D.Enter(39,D.Frame^);
    Exit;
  B3680:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3717); goto B3717 end else begin D.Step(3682); goto B3682 end;
  B3682:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 3690;
    D.Invoke(D.Target(8),1);
    Exit;
  B3690:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v12) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v11)+(0))];
    D.ResultWord(v10);
    D.ResultWord(v13);
    PC := 3714;
    D.Enter(42,D.Frame^);
    Exit;
  B3714:
    begin PC := 2800; Exit end;
  B3717:
    PC := 3719;
    D.Enter(41,D.Frame^);
    Exit;
  B3719:
    begin PC := 2800; Exit end;
  B3722:
    PC := 3724;
    D.Enter(35,D.Frame^);
    Exit;
  B3724:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v2);
    PC := 3730;
    D.Enter(33,D.Frame^);
    Exit;
  B3730:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3736;
    D.Invoke(D.Target(1),1);
    Exit;
  B3736:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Check(D.Frame^+20);
    D.ResultWord(v5);
    PC := 3750;
    D.Enter(28,D.Frame^);
    Exit;
  B3750:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3758;
    D.Enter(45,D.Frame^);
    Exit;
  B3758:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3773); goto B3773 end else begin D.Step(3767); goto B3767 end;
  B3767:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 2);
    begin D.Step(3773); goto B3773 end;
  B3773:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3778;
    D.Enter(39,D.Frame^);
    Exit;
  B3778:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3815); goto B3815 end else begin D.Step(3780); goto B3780 end;
  B3780:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 3788;
    D.Invoke(D.Target(8),1);
    Exit;
  B3788:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v12) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v11)+(0))];
    D.ResultWord(v10);
    D.ResultWord(v13);
    PC := 3812;
    D.Enter(42,D.Frame^);
    Exit;
  B3812:
    begin PC := 2800; Exit end;
  B3815:
    PC := 3817;
    D.Enter(41,D.Frame^);
    Exit;
  B3817:
    begin PC := 2800; Exit end;
  B3820:
    PC := 3822;
    D.Enter(35,D.Frame^);
    Exit;
  B3822:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v2);
    PC := 3828;
    D.Enter(33,D.Frame^);
    Exit;
  B3828:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 3834;
    D.Invoke(D.Target(1),1);
    Exit;
  B3834:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := LongInt(Int64(v5) + (6));
    D.ResultWord(v6);
    PC := 3850;
    D.Enter(28,D.Frame^);
    Exit;
  B3850:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3865); goto B3865 end else begin D.Step(3859); goto B3859 end;
  B3859:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 3);
    begin D.Step(3865); goto B3865 end;
  B3865:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3870;
    D.Enter(39,D.Frame^);
    Exit;
  B3870:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3907); goto B3907 end else begin D.Step(3872); goto B3872 end;
  B3872:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 3880;
    D.Invoke(D.Target(8),1);
    Exit;
  B3880:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v12) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v11)+(0))];
    D.ResultWord(v10);
    D.ResultWord(v13);
    PC := 3904;
    D.Enter(42,D.Frame^);
    Exit;
  B3904:
    begin PC := 2800; Exit end;
  B3907:
    PC := 3909;
    D.Enter(41,D.Frame^);
    Exit;
  B3909:
    begin PC := 2800; Exit end;
  B3912:
    PC := 3914;
    D.Enter(35,D.Frame^);
    Exit;
  B3914:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v2);
    PC := 3920;
    D.Enter(33,D.Frame^);
    Exit;
  B3920:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 3926;
    D.Invoke(D.Target(1),1);
    Exit;
  B3926:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Check(D.Frame^+23);
    D.ResultWord(v5);
    PC := 3940;
    D.Enter(28,D.Frame^);
    Exit;
  B3940:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(Int64(v1)+6)] := v6;
    v7 := D.Check(D.Frame^+19);
    v8 := D.Words[D.Check(D.Frame^+23)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3956;
    D.Enter(39,D.Frame^);
    Exit;
  B3956:
    v1 := D.Argument();
    if v1=0 then begin PC := 2800; Exit end else begin D.Step(3959); goto B3959 end;
  B3959:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(3973); goto B3973 end else begin D.Step(3967); goto B3967 end;
  B3967:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(3973); goto B3973 end;
  B3973:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin PC := 2800; Exit end;
  B3982:
    PC := 3984;
    D.Enter(43,D.Frame^);
    Exit;
  B3984:
    begin PC := 2800; Exit end;
  B3987:
    D.Trap('TRAP 81');
    Exit;
  B3990:
    begin PC := 2800; Exit end;
  B3993:
    v1 := D.Check(D.Frame^+23);
    D.ResultWord(v1);
    PC := 3997;
    D.Enter(28,D.Frame^);
    Exit;
  B3997:
    begin PC := 2800; Exit end;
  B4000:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(0))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v7=0);
    if v8=0 then begin PC := 4017; Exit end else begin D.Step(4013); goto B4013 end;
  B4013:
    D.ResultWord(2147483520);
    D.ResultWord(2147483520);
    PC := 4017;
    D.Enter(42,D.Frame^);
    Exit;
  end;
  procedure Routine30_2;
  label B4017, B4019, B4020, B4026, B4027, B4045;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4017: goto B4017;
      4019: goto B4019;
      4020: goto B4020;
      4026: goto B4026;
      4027: goto B4027;
      4045: goto B4045;
    else D.Trap('invalid continuation') end;
  B4017:
    PC := 4019;
    D.Enter(40,D.Frame^);
    Exit;
  B4019:
    D.ReturnFrame();
    Exit;
  B4020:
    D.Words[D.Check(D.Frame^+28)] := 1;
    begin PC := 2800; Exit end;
  B4026:
    v1 := D.Argument();
    begin D.Step(4027); goto B4027 end;
  B4027:
    v1 := D.Pool()+48;
    v2 := D.Reserve(1);
    D.ResultWord(33);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 4045;
    D.Invoke(D.Target(7),9);
    Exit;
  B4045:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B4048, B4069, B4083, B4088, B4093, B4112, B4130, B4134, B4140, B4158, B4162, B4174, B4181, B4197, B4202, B4206, B4208, B4226, B4229;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4048: goto B4048;
      4069: goto B4069;
      4083: goto B4083;
      4088: goto B4088;
      4093: goto B4093;
      4112: goto B4112;
      4130: goto B4130;
      4134: goto B4134;
      4140: goto B4140;
      4158: goto B4158;
      4162: goto B4162;
      4174: goto B4174;
      4181: goto B4181;
      4197: goto B4197;
      4202: goto B4202;
      4206: goto B4206;
      4208: goto B4208;
      4226: goto B4226;
      4229: goto B4229;
    else D.Trap('invalid continuation') end;
  B4048:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(255);
    PC := 4069;
    D.Invoke(D.Target(7),2);
    Exit;
  B4069:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Store(v1);
    v2 := D.Global(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Token(7,10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(4);
    D.ResultWord(v4);
    PC := 4083;
    D.IndirectCall();
    Exit;
  B4083:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4093); goto B4093 end else begin D.Step(4088); goto B4088 end;
  B4088:
    D.Words[D.ExternalAddress(D.Target(7),4)] := 1;
    D.ReturnFrame();
    Exit;
  B4093:
    v1 := D.Global(3);
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v2) + (4));
    D.ForwardWords(v1,v3,2);
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 <> 1297699839);
    if v6=0 then begin D.Step(4134); goto B4134 end else begin D.Step(4112); goto B4112 end;
  B4112:
    v1 := D.Pool()+106;
    v2 := D.Reserve(1);
    D.ResultWord(31);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 4130;
    D.Invoke(D.Target(7),9);
    Exit;
  B4130:
    D.Release(1);
    begin D.Step(4174); goto B4174 end;
  B4134:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(4162); goto B4162 end else begin D.Step(4140); goto B4140 end;
  B4140:
    v1 := D.Pool()+108;
    v2 := D.Reserve(1);
    D.ResultWord(32);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 4158;
    D.Invoke(D.Target(7),9);
    Exit;
  B4158:
    D.Release(1);
    begin D.Step(4174); goto B4174 end;
  B4162:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 = v5);
    v7 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4174;
    D.Enter(30,D.Frame^);
    Exit;
  B4174:
    v1 := D.ExternalWord(D.Target(6),3);
    D.Store(v1);
    v2 := D.Global(2);
    D.ResultWord(v2);
    PC := 4181;
    D.IndirectCall();
    Exit;
  B4181:
    v1 := D.Global(3);
    v2 := D.Global(4);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4206); goto B4206 end end else begin D.Step(4197); goto B4197 end;
  B4197:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4206); goto B4206 end end else begin D.Step(4202); goto B4202 end;
  B4202:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(4206); goto B4206 end;
  B4206:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4229); goto B4229 end else begin D.Step(4208); goto B4208 end;
  B4208:
    v1 := D.Pool()+110;
    v2 := D.Reserve(1);
    D.ResultWord(33);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 4226;
    D.Invoke(D.Target(7),9);
    Exit;
  B4226:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B4229:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B4235;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      4235: goto B4235;
    else D.Trap('invalid continuation') end;
  B4235:
    v1 := D.ExternalWord(D.Target(1),15);
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.ExternalWord(D.Target(1),16);
    D.Words[D.Check(Int64(v2)+0)] := 2;
    v3 := D.ExternalWord(D.Target(1),7);
    D.Words[D.Check(Int64(v3)+0)] := 3;
    v4 := D.ExternalWord(D.Target(1),8);
    D.Words[D.Check(Int64(v4)+0)] := 9;
    v5 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Check(Int64(v5)+0)] := 4;
    v6 := D.ExternalWord(D.Target(1),12);
    D.Words[D.Check(Int64(v6)+0)] := 5;
    v7 := D.ExternalWord(D.Target(1),10);
    D.Words[D.Check(Int64(v7)+0)] := 6;
    v8 := D.ExternalWord(D.Target(1),13);
    D.Words[D.Check(Int64(v8)+0)] := 7;
    v9 := D.ExternalWord(D.Target(1),14);
    D.Words[D.Check(Int64(v9)+0)] := 8;
    v10 := D.Global(3);
    v11 := D.Global(4);
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.Words[D.Check(Int64(v10)+0)] := 2147483520;
    v13 := D.Global(5);
    v14 := D.Global(6);
    v15 := -(1);
    D.Words[D.Check(Int64(v14)+0)] := v15;
    D.Words[D.Check(Int64(v13)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B4303;
  begin
    case PC of
      4303: goto B4303;
    else D.Trap('invalid continuation') end;
  B4303:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4304;
  var v1, v2: LongInt;
  begin
    case PC of
      4304: goto B4304;
    else D.Trap('invalid continuation') end;
  B4304:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(5)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(6)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    184..222: Routine5;
    223..232: Routine6;
    242..252: Routine7;
    253..269: Routine8;
    270..344: Routine9;
    345..376: Routine10;
    377..420: Routine11;
    421..460: Routine12;
    461..506: Routine13;
    507..643: Routine14;
    644..689: Routine15;
    690..704: Routine17;
    705..737: Routine18;
    739..797: Routine20;
    798..850: Routine21;
    851..882: Routine22;
    883..1176: Routine19;
    1180..1296: Routine23;
    1297..1497: Routine16;
    1498..1537: Routine2;
    1538..1538: Routine24;
    1550..1550: Routine25;
    1561..1561: Routine26;
    1584..1595: Routine27;
    1604..1676: Routine28;
    1677..1726: Routine29;
    1733..1763: Routine31;
    1764..1804: Routine32;
    1822..1847: Routine33;
    1848..1944: Routine34;
    2035..2048: Routine35;
    2049..2072: Routine37;
    2073..2100: Routine38;
    2101..2193: Routine36;
    2194..2275: Routine39;
    2277..2334: Routine40;
    2335..2355: Routine41;
    2356..2425: Routine42;
    2426..2478: Routine44;
    2481..2688: Routine43;
    2702..2735: Routine45;
    2736..3368: Routine30;
    3374..4013: Routine30_1;
    4017..4045: Routine30_2;
    4048..4229: Routine1;
    4235..4235: Routine3;
    4303..4303: Routine4;
    4304..4304: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
