unit ExAot215_inStat;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/inStat.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init215(var Image: TCodeModule);
procedure Run215(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init215(var Image: TCodeModule);
  const DataBytes: array[0..887] of Byte = (
    105,110,83,116,97,116,0,0,101,114,114,111,114,32,105,110,32,99,111,109,112,105,108,101,114,0,0,0,105,108,108,101,
    103,97,108,32,116,121,112,101,0,0,0,0,114,97,110,103,101,32,99,104,101,99,107,32,101,114,114,111,114,0,0,0,
    18,1,0,0,24,1,0,0,30,1,0,0,36,1,0,0,108,101,102,116,32,115,105,122,101,32,108,101,115,115,32,116,
    104,101,110,32,114,105,103,104,116,32,111,110,101,0,0,0,99,97,108,108,94,46,108,61,78,73,76,0,109,117,115,116,
    32,98,101,32,112,114,111,99,101,100,117,114,101,32,111,114,32,105,110,108,105,110,101,0,99,97,115,101,32,119,105,116,
    104,111,117,116,32,101,108,115,101,0,0,0,108,97,98,101,108,32,97,108,114,101,97,100,121,32,101,120,105,115,116,0,
    73,15,0,0,84,15,0,0,117,15,0,0,95,15,0,0,3,15,0,0,14,15,0,0,47,15,0,0,25,15,0,0,
    122,16,0,0,122,16,0,0,16,17,0,0,16,17,0,0,16,17,0,0,16,17,0,0,16,17,0,0,213,16,0,0,
    109,117,115,116,32,98,101,32,112,114,111,99,101,100,117,114,101,0,0,0,109,117,115,116,32,98,101,32,100,121,110,97,
    114,114,32,111,114,32,112,111,105,110,116,101,114,0,0,0,103,101,110,32,114,101,115,105,122,101,58,32,109,117,115,116,
    32,98,101,32,100,121,110,97,114,114,0,0,109,117,115,116,32,98,101,32,100,121,110,97,114,114,32,111,114,32,112,111,
    105,110,116,101,114,0,0,0,247,19,0,0,160,20,0,0,216,19,0,0,160,20,0,0,160,20,0,0,160,20,0,0,
    160,20,0,0,160,20,0,0,160,20,0,0,160,20,0,0,160,20,0,0,160,20,0,0,160,20,0,0,160,20,0,0,
    150,20,0,0,160,20,0,0,160,20,0,0,160,20,0,0,160,20,0,0,160,20,0,0,160,20,0,0,160,20,0,0,
    160,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,
    150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,
    150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,
    150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,
    150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,150,20,0,0,
    150,20,0,0,150,20,0,0,150,20,0,0,6,20,0,0,220,19,0,0,160,20,0,0,232,19,0,0,31,20,0,0,
    21,20,0,0,150,20,0,0,40,20,0,0,82,20,0,0,50,20,0,0,55,20,0,0,253,19,0,0,92,20,0,0,
    103,20,0,0,150,20,0,0,160,20,0,0,60,20,0,0,71,20,0,0,160,20,0,0,124,20,0,0,114,20,0,0,
    134,20,0,0,144,20,0,0,139,20,0,0,37,115,0,0,146,24,0,0,50,24,0,0,160,0,0,0,200,0,0,0,
    193,19,0,0,224,0,0,0,53,1,0,0,158,1,0,0,180,1,0,0,208,1,0,0,48,2,0,0,172,3,0,0,
    216,3,0,0,79,4,0,0,127,4,0,0,216,4,0,0,78,6,0,0,92,7,0,0,181,8,0,0,8,9,0,0,
    168,10,0,0,92,11,0,0,76,13,0,0,137,11,0,0,225,12,0,0,207,14,0,0,121,15,0,0,91,16,0,0,
    27,17,0,0,90,17,0,0,187,17,0,0,37,18,0,0,173,18,0,0,62,19,0,0,106,19,0,0,191,20,0,0,
    78,22,0,0,207,21,0,0,135,23,0,0,200,23,0,0,6,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'inStat'; Path := Name+'.pas';
    Pool := 180; Procs := 40; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 23; SetLength(Imports,15);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 205;
    Imports[1].Target := 208;
    Imports[2].Target := 210;
    Imports[3].Target := 211;
    Imports[4].Target := 206;
    Imports[5].Target := 216;
    Imports[6].Target := 232;
    Imports[7].Target := 212;
    Imports[8].Target := 233;
    Imports[9].Target := 234;
    Imports[10].Target := 231;
    Imports[11].Target := 226;
    Imports[12].Target := 7;
    Imports[13].Target := 35;
    Imports[14].Target := 227;
  end end;

procedure Run215(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B160, B170, B176, B182, B185, B197;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      160: goto B160;
      170: goto B170;
      176: goto B176;
      182: goto B182;
      185: goto B185;
      197: goto B197;
    else D.Trap('invalid continuation') end;
  B160:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(185); goto B185 end else begin D.Step(170); goto B170 end;
  B170:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(185); goto B185 end else begin D.Step(176); goto B176 end;
  B176:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(185); goto B185 end else begin D.Step(182); goto B182 end;
  B182:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(2)] := v2;
    begin D.Step(185); goto B185 end;
  B185:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.ExternalWord(D.Target(1),10);
    D.Store(v6);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 197;
    D.IndirectCall();
    Exit;
  B197:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B200, B212, B213, B223;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      200: goto B200;
      212: goto B212;
      213: goto B213;
      223: goto B223;
    else D.Trap('invalid continuation') end;
  B200:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(776) shr (v4 and 31)));
    if v5=0 then begin D.Step(213); goto B213 end else begin D.Step(212); goto B212 end;
  B212:
    D.ReturnFrame();
    Exit;
  B213:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 223;
    D.Enter(2,D.Frame^);
    Exit;
  B223:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B224, B240, B245, B251, B271, B274, B280, B286, B292, B298, B302, B307;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      224: goto B224;
      240: goto B240;
      245: goto B245;
      251: goto B251;
      271: goto B271;
      274: goto B274;
      280: goto B280;
      286: goto B286;
      292: goto B292;
      298: goto B298;
      302: goto B302;
      307: goto B307;
    else D.Trap('invalid continuation') end;
  B224:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+16;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(240); goto B240 end;
  B240:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(307); goto B307 end else begin D.Step(245); goto B245 end;
  B245:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(302); goto B302 end else begin D.Step(251); goto B251 end;
  B251:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) - (12));
    v9 := Ord((v8>=0) and (v8<=3));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(298); goto B298 end else begin D.Step(271); goto B271 end;
  B271:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B274:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(302); goto B302 end;
  B280:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],4);
    begin D.Step(302); goto B302 end;
  B286:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],8);
    begin D.Step(302); goto B302 end;
  B292:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],4);
    begin D.Step(302); goto B302 end;
  B298:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B302:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(240); goto B240 end;
  B307:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B309, B318, B321, B324, B340, B343, B347, B362, B375, B412;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      309: goto B309;
      318: goto B318;
      321: goto B321;
      324: goto B324;
      340: goto B340;
      343: goto B343;
      347: goto B347;
      362: goto B362;
      375: goto B375;
      412: goto B412;
    else D.Trap('invalid continuation') end;
  B309:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(321); goto B321 end else begin D.Step(318); goto B318 end;
  B318:
    D.Trap('TRAP 72');
    Exit;
  B321:
    PC := 324;
    D.Invoke(D.Target(10),1);
    Exit;
  B324:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(10),9);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 340;
    D.Invoke(D.Target(14),2);
    Exit;
  B340:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(412); goto B412 end else begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(362); goto B362 end else begin D.Step(347); goto B347 end;
  B347:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(10),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(Int64(v5)+0)] := 10;
    begin D.Step(375); goto B375 end;
  B362:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(10),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(Int64(v5)+0)] := 11;
    begin D.Step(375); goto B375 end;
  B375:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(10),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.ExternalWord(D.Target(10),9);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.ExternalWord(D.Target(10),10);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := LongInt(Cardinal(v7) shl (2 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+2)];
    D.Words[D.Check(Int64(v5)+1)] := v11;
    v12 := D.ExternalWord(D.Target(10),9);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.ExternalWord(D.Target(10),10);
    if (v13<0) or (v13>v14) then D.Trap('range');
    v15 := LongInt(Cardinal(v13) shl (2 and 31));
    v16 := LongInt(Int64(v12) + (v15));
    D.Words[D.Check(Int64(v16)+2)] := 0;
    begin D.Step(412); goto B412 end;
  B412:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B414, B420, B425, B426, B431, B435;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      414: goto B414;
      420: goto B420;
      425: goto B425;
      426: goto B426;
      431: goto B431;
      435: goto B435;
    else D.Trap('invalid continuation') end;
  B414:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(426); goto B426 end else begin D.Step(420); goto B420 end;
  B420:
    D.ResultWord(204);
    PC := 425;
    D.Invoke(D.Target(9),1);
    Exit;
  B425:
    D.ReturnFrame();
    Exit;
  B426:
    D.ResultWord(205);
    PC := 431;
    D.Invoke(D.Target(9),1);
    Exit;
  B431:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 435;
    D.Invoke(D.Target(9),1);
    Exit;
  B435:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B436, B442, B453, B458, B463;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      436: goto B436;
      442: goto B442;
      453: goto B453;
      458: goto B458;
      463: goto B463;
    else D.Trap('invalid continuation') end;
  B436:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(184);
    PC := 442;
    D.Invoke(D.Target(9),1);
    Exit;
  B442:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (255);
    v3 := LongInt(Int64(19456) + (v2));
    D.ResultWord(v3);
    PC := 453;
    D.Invoke(D.Target(9),2);
    Exit;
  B453:
    D.ResultWord(205);
    PC := 458;
    D.Invoke(D.Target(9),1);
    Exit;
  B458:
    D.ResultWord(33);
    PC := 463;
    D.Invoke(D.Target(9),1);
    Exit;
  B463:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B464, B475, B483, B503, B504, B512, B518, B520, B544, B553, B559;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      464: goto B464;
      475: goto B475;
      483: goto B483;
      503: goto B503;
      504: goto B504;
      512: goto B512;
      518: goto B518;
      520: goto B520;
      544: goto B544;
      553: goto B553;
      559: goto B559;
    else D.Trap('invalid continuation') end;
  B464:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(1),12);
    if v3=0 then begin D.Step(559); goto B559 end else begin D.Step(475); goto B475 end;
  B475:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 25);
    if v4=0 then begin D.Step(504); goto B504 end else begin D.Step(483); goto B483 end;
  B483:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.ExternalWord(D.Target(10),9);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Global(6)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 503;
    D.Invoke(D.Target(11),20);
    Exit;
  B503:
    D.ReturnFrame();
    Exit;
  B504:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 22);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(518); goto B518 end end else begin D.Step(512); goto B512 end;
  B512:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 17);
    D.ResultWord(v4);
    begin D.Step(518); goto B518 end;
  B518:
    v1 := D.Argument();
    if v1=0 then begin D.Step(559); goto B559 end else begin D.Step(520); goto B520 end;
  B520:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(10),9);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.ExternalWord(D.Target(10),10);
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := LongInt(Cardinal(v5) shl (2 and 31));
    v8 := LongInt(Int64(v3) + (v7));
    D.ForwardWords(v2,v8,4);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Global(6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 544;
    D.Invoke(D.Target(11),20);
    Exit;
  B544:
    v1 := D.Words[D.Global(6)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 553;
    D.Invoke(D.Target(14),1);
    Exit;
  B553:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 559;
    D.Invoke(D.Target(11),20);
    Exit;
  B559:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B560, B576, B584, B590, B596, B599, B602, B607, B613, B619, B626, B627, B634, B640, B641, B647, B653, B658, B661, B664, B669, B676, B677, B685, B690, B698, B705, B715, B719, B724, B728, B733, B734, B739, B744, B747, B754, B761, B770, B774, B779, B783, B789, B792, B796, B801, B805, B808, B809, B814, B819, B827, B832, B841, B845, B850, B854, B858, B863, B867, B872, B873, B878, B885, B892, B901, B905, B910, B914, B920, B923, B927, B932, B936, B939;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      560: goto B560;
      576: goto B576;
      584: goto B584;
      590: goto B590;
      596: goto B596;
      599: goto B599;
      602: goto B602;
      607: goto B607;
      613: goto B613;
      619: goto B619;
      626: goto B626;
      627: goto B627;
      634: goto B634;
      640: goto B640;
      641: goto B641;
      647: goto B647;
      653: goto B653;
      658: goto B658;
      661: goto B661;
      664: goto B664;
      669: goto B669;
      676: goto B676;
      677: goto B677;
      685: goto B685;
      690: goto B690;
      698: goto B698;
      705: goto B705;
      715: goto B715;
      719: goto B719;
      724: goto B724;
      728: goto B728;
      733: goto B733;
      734: goto B734;
      739: goto B739;
      744: goto B744;
      747: goto B747;
      754: goto B754;
      761: goto B761;
      770: goto B770;
      774: goto B774;
      779: goto B779;
      783: goto B783;
      789: goto B789;
      792: goto B792;
      796: goto B796;
      801: goto B801;
      805: goto B805;
      808: goto B808;
      809: goto B809;
      814: goto B814;
      819: goto B819;
      827: goto B827;
      832: goto B832;
      841: goto B841;
      845: goto B845;
      850: goto B850;
      854: goto B854;
      858: goto B858;
      863: goto B863;
      867: goto B867;
      872: goto B872;
      873: goto B873;
      878: goto B878;
      885: goto B885;
      892: goto B892;
      901: goto B901;
      905: goto B905;
      910: goto B910;
      914: goto B914;
      920: goto B920;
      923: goto B923;
      927: goto B927;
      932: goto B932;
      936: goto B936;
      939: goto B939;
    else D.Trap('invalid continuation') end;
  B560:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v7);
    PC := 576;
    D.Invoke(D.Target(10),15);
    Exit;
  B576:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(641); goto B641 end else begin D.Step(584); goto B584 end;
  B584:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.ResultWord(0); begin D.Step(596); goto B596 end end else begin D.Step(590); goto B590 end;
  B590:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(272) shr (v2 and 31)));
    D.ResultWord(v3);
    begin D.Step(596); goto B596 end;
  B596:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(602); goto B602 end else begin D.Step(599); goto B599 end;
  B599:
    D.Trap('TRAP 72');
    Exit;
  B602:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 607;
    D.Invoke(D.Target(13),2);
    Exit;
  B607:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(627); goto B627 end else begin D.Step(613); goto B613 end;
  B613:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(627); goto B627 end else begin D.Step(619); goto B619 end;
  B619:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 626;
    D.Invoke(D.Target(11),20);
    Exit;
  B626:
    D.ReturnFrame();
    Exit;
  B627:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 634;
    D.Invoke(D.Target(12),1);
    Exit;
  B634:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 640;
    D.Invoke(D.Target(12),4);
    Exit;
  B640:
    D.ReturnFrame();
    Exit;
  B641:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(159) shr (v1 and 31)));
    if v2=0 then begin D.Step(677); goto B677 end else begin D.Step(647); goto B647 end;
  B647:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.ResultWord(0); begin D.Step(658); goto B658 end end else begin D.Step(653); goto B653 end;
  B653:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    D.ResultWord(v3);
    begin D.Step(658); goto B658 end;
  B658:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(664); goto B664 end else begin D.Step(661); goto B661 end;
  B661:
    D.Trap('TRAP 72');
    Exit;
  B664:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 669;
    D.Invoke(D.Target(13),2);
    Exit;
  B669:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 676;
    D.Invoke(D.Target(11),20);
    Exit;
  B676:
    D.ReturnFrame();
    Exit;
  B677:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(809); goto B809 end else begin D.Step(685); goto B685 end;
  B685:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 690;
    D.Invoke(D.Target(14),11);
    Exit;
  B690:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(734); goto B734 end else begin D.Step(698); goto B698 end;
  B698:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(715); goto B715 end else begin D.Step(705); goto B705 end;
  B705:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+20;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 715;
    D.Enter(2,D.Frame^);
    Exit;
  B715:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 719;
    D.Invoke(D.Target(11),21);
    Exit;
  B719:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 724;
    D.Invoke(D.Target(14),19);
    Exit;
  B724:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 728;
    D.Invoke(D.Target(11),21);
    Exit;
  B728:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 733;
    D.Invoke(D.Target(11),27);
    Exit;
  B733:
    D.ReturnFrame();
    Exit;
  B734:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 739;
    D.Invoke(D.Target(11),18);
    Exit;
  B739:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 744;
    D.Invoke(D.Target(11),18);
    Exit;
  B744:
    PC := 747;
    D.Invoke(D.Target(11),10);
    Exit;
  B747:
    v1 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 754;
    D.Invoke(D.Target(11),6);
    Exit;
  B754:
    v1 := D.ExternalAddress(D.Target(11),4);
    Inc(D.Words[D.Check(v1)],1);
    PC := 761;
    D.Invoke(D.Target(11),10);
    Exit;
  B761:
    v1 := D.ExternalAddress(D.Target(11),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ResultWord(115);
    PC := 770;
    D.Invoke(D.Target(9),1);
    Exit;
  B770:
    D.ResultWord(2);
    PC := 774;
    D.Invoke(D.Target(9),1);
    Exit;
  B774:
    D.ResultWord(205);
    PC := 779;
    D.Invoke(D.Target(9),1);
    Exit;
  B779:
    D.ResultWord(4);
    PC := 783;
    D.Invoke(D.Target(9),1);
    Exit;
  B783:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(792); goto B792 end else begin D.Step(789); goto B789 end;
  B789:
    PC := 792;
    D.Invoke(D.Target(11),10);
    Exit;
  B792:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 796;
    D.Invoke(D.Target(11),21);
    Exit;
  B796:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 801;
    D.Invoke(D.Target(14),19);
    Exit;
  B801:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 805;
    D.Invoke(D.Target(11),21);
    Exit;
  B805:
    PC := 808;
    D.Invoke(D.Target(11),28);
    Exit;
  B808:
    D.ReturnFrame();
    Exit;
  B809:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 814;
    D.Invoke(D.Target(11),18);
    Exit;
  B814:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 819;
    D.Invoke(D.Target(14),11);
    Exit;
  B819:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(873); goto B873 end else begin D.Step(827); goto B827 end;
  B827:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 832;
    D.Invoke(D.Target(11),6);
    Exit;
  B832:
    v1 := D.ExternalAddress(D.Target(11),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ResultWord(115);
    PC := 841;
    D.Invoke(D.Target(9),1);
    Exit;
  B841:
    D.ResultWord(2);
    PC := 845;
    D.Invoke(D.Target(9),1);
    Exit;
  B845:
    D.ResultWord(205);
    PC := 850;
    D.Invoke(D.Target(9),1);
    Exit;
  B850:
    D.ResultWord(4);
    PC := 854;
    D.Invoke(D.Target(9),1);
    Exit;
  B854:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 858;
    D.Invoke(D.Target(11),21);
    Exit;
  B858:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 863;
    D.Invoke(D.Target(14),19);
    Exit;
  B863:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 867;
    D.Invoke(D.Target(11),21);
    Exit;
  B867:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 872;
    D.Invoke(D.Target(11),27);
    Exit;
  B872:
    D.ReturnFrame();
    Exit;
  B873:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 878;
    D.Invoke(D.Target(11),18);
    Exit;
  B878:
    v1 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 885;
    D.Invoke(D.Target(11),6);
    Exit;
  B885:
    v1 := D.ExternalAddress(D.Target(11),4);
    Inc(D.Words[D.Check(v1)],1);
    PC := 892;
    D.Invoke(D.Target(11),10);
    Exit;
  B892:
    v1 := D.ExternalAddress(D.Target(11),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ResultWord(115);
    PC := 901;
    D.Invoke(D.Target(9),1);
    Exit;
  B901:
    D.ResultWord(2);
    PC := 905;
    D.Invoke(D.Target(9),1);
    Exit;
  B905:
    D.ResultWord(205);
    PC := 910;
    D.Invoke(D.Target(9),1);
    Exit;
  B910:
    D.ResultWord(4);
    PC := 914;
    D.Invoke(D.Target(9),1);
    Exit;
  B914:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(923); goto B923 end else begin D.Step(920); goto B920 end;
  B920:
    PC := 923;
    D.Invoke(D.Target(11),10);
    Exit;
  B923:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 927;
    D.Invoke(D.Target(11),21);
    Exit;
  B927:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 932;
    D.Invoke(D.Target(14),19);
    Exit;
  B932:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 936;
    D.Invoke(D.Target(11),21);
    Exit;
  B936:
    PC := 939;
    D.Invoke(D.Target(11),28);
    Exit;
  B939:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B940, B955, B961, B967, B978, B983;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      940: goto B940;
      955: goto B955;
      961: goto B961;
      967: goto B967;
      978: goto B978;
      983: goto B983;
    else D.Trap('invalid continuation') end;
  B940:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 955;
    D.Invoke(D.Target(14),19);
    Exit;
  B955:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 961;
    D.Invoke(D.Target(14),11);
    Exit;
  B961:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(11) shr (v2 and 31)));
    if v3=0 then begin D.Step(978); goto B978 end else begin D.Step(967); goto B967 end;
  B967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 978;
    D.Enter(2,D.Frame^);
    Exit;
  B978:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 983;
    D.Enter(10,D.Frame^);
    Exit;
  B983:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B984, B990, B996, B1001, B1016, B1021, B1026, B1030, B1035, B1036, B1041, B1045, B1046, B1061, B1066, B1071, B1077, B1078, B1083, B1087, B1092, B1093, B1098, B1102;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      984: goto B984;
      990: goto B990;
      996: goto B996;
      1001: goto B1001;
      1016: goto B1016;
      1021: goto B1021;
      1026: goto B1026;
      1030: goto B1030;
      1035: goto B1035;
      1036: goto B1036;
      1041: goto B1041;
      1045: goto B1045;
      1046: goto B1046;
      1061: goto B1061;
      1066: goto B1066;
      1071: goto B1071;
      1077: goto B1077;
      1078: goto B1078;
      1083: goto B1083;
      1087: goto B1087;
      1092: goto B1092;
      1093: goto B1093;
      1098: goto B1098;
      1102: goto B1102;
    else D.Trap('invalid continuation') end;
  B984:
    D.Reserve(1);
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    PC := 990;
    D.Enter(5,D.Frame^);
    Exit;
  B990:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(139);
    PC := 996;
    D.Invoke(D.Target(9),1);
    Exit;
  B996:
    D.ResultWord(229);
    PC := 1001;
    D.Invoke(D.Target(9),1);
    Exit;
  B1001:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v1)+Int64(v4)*7);
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if v7=0 then begin D.Step(1046); goto B1046 end else begin D.Step(1016); goto B1016 end;
  B1016:
    D.ResultWord(93);
    PC := 1021;
    D.Invoke(D.Target(9),1);
    Exit;
  B1021:
    D.ResultWord(31);
    PC := 1026;
    D.Invoke(D.Target(9),1);
    Exit;
  B1026:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1036); goto B1036 end else begin D.Step(1030); goto B1030 end;
  B1030:
    D.ResultWord(203);
    PC := 1035;
    D.Invoke(D.Target(9),1);
    Exit;
  B1035:
    D.ReturnFrame();
    Exit;
  B1036:
    D.ResultWord(202);
    PC := 1041;
    D.Invoke(D.Target(9),1);
    Exit;
  B1041:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1045;
    D.Invoke(D.Target(9),2);
    Exit;
  B1045:
    D.ReturnFrame();
    Exit;
  B1046:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v1)+Int64(v4)*7);
    v7 := D.Words[D.Check(Int64(v6)+6)];
    if v7=0 then begin D.Step(1078); goto B1078 end else begin D.Step(1061); goto B1061 end;
  B1061:
    D.ResultWord(93);
    PC := 1066;
    D.Invoke(D.Target(9),1);
    Exit;
  B1066:
    D.ResultWord(194);
    PC := 1071;
    D.Invoke(D.Target(9),1);
    Exit;
  B1071:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1077;
    D.Invoke(D.Target(9),2);
    Exit;
  B1077:
    D.ReturnFrame();
    Exit;
  B1078:
    D.ResultWord(93);
    PC := 1083;
    D.Invoke(D.Target(9),1);
    Exit;
  B1083:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1093); goto B1093 end else begin D.Step(1087); goto B1087 end;
  B1087:
    D.ResultWord(195);
    PC := 1092;
    D.Invoke(D.Target(9),1);
    Exit;
  B1092:
    D.ReturnFrame();
    Exit;
  B1093:
    D.ResultWord(194);
    PC := 1098;
    D.Invoke(D.Target(9),1);
    Exit;
  B1098:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1102;
    D.Invoke(D.Target(9),2);
    Exit;
  B1102:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1103, B1120, B1128, B1134, B1140, B1143, B1144, B1147, B1150;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1103: goto B1103;
      1120: goto B1120;
      1128: goto B1128;
      1134: goto B1134;
      1140: goto B1140;
      1143: goto B1143;
      1144: goto B1144;
      1147: goto B1147;
      1150: goto B1150;
    else D.Trap('invalid continuation') end;
  B1103:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v7 <> 2147483520);
    if v8=0 then begin D.Step(1143); goto B1143 end else begin D.Step(1120); goto B1120 end;
  B1120:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1128;
    D.Invoke(D.Target(14),10);
    Exit;
  B1128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1134;
    D.Invoke(D.Target(13),2);
    Exit;
  B1134:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1140;
    D.Invoke(D.Target(11),18);
    Exit;
  B1140:
    PC := 1143;
    D.Invoke(D.Target(11),14);
    Exit;
  B1143:
    PC := 1144;
    D.Enter(12,D.Frame^);
    Exit;
  B1144:
    PC := 1147;
    D.Invoke(D.Target(8),1);
    Exit;
  B1147:
    PC := 1150;
    D.Invoke(D.Target(8),3);
    Exit;
  B1150:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1151, B1169, B1171, B1178, B1185, B1192, B1199, B1206, B1211, B1213, B1219, B1222, B1229, B1231, B1236, B1238;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1151: goto B1151;
      1169: goto B1169;
      1171: goto B1171;
      1178: goto B1178;
      1185: goto B1185;
      1192: goto B1192;
      1199: goto B1199;
      1206: goto B1206;
      1211: goto B1211;
      1213: goto B1213;
      1219: goto B1219;
      1222: goto B1222;
      1229: goto B1229;
      1231: goto B1231;
      1236: goto B1236;
      1238: goto B1238;
    else D.Trap('invalid continuation') end;
  B1151:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(1171); goto B1171 end else begin D.Step(1169); goto B1169 end;
  B1169:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1171:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 16);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1211); goto B1211 end end else begin D.Step(1178); goto B1178 end;
  B1178:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 21);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1211); goto B1211 end end else begin D.Step(1185); goto B1185 end;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 19);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1211); goto B1211 end end else begin D.Step(1192); goto B1192 end;
  B1192:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 23);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1211); goto B1211 end end else begin D.Step(1199); goto B1199 end;
  B1199:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 17);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1211); goto B1211 end end else begin D.Step(1206); goto B1206 end;
  B1206:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 22);
    D.ResultWord(v3);
    begin D.Step(1211); goto B1211 end;
  B1211:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1238); goto B1238 end else begin D.Step(1213); goto B1213 end;
  B1213:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1219;
    D.Invoke(D.Target(14),10);
    Exit;
  B1219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1222;
    D.Enter(3,D.Frame^);
    Exit;
  B1222:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1231); goto B1231 end else begin D.Step(1229); goto B1229 end;
  B1229:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1231:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1236;
    D.Invoke(D.Target(14),8);
    Exit;
  B1236:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1238:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1240, B1267, B1270, B1272, B1278, B1286, B1298, B1308, B1311, B1316, B1326, B1328, B1335, B1340, B1347, B1352, B1356, B1358, B1375, B1378, B1384, B1387, B1391, B1394, B1399, B1405, B1416, B1421, B1430, B1438, B1443, B1448, B1453, B1455, B1472, B1477, B1480, B1486, B1496, B1501, B1507, B1509, B1526, B1531, B1537, B1542, B1547, B1552, B1554, B1571, B1576, B1578, B1583, B1585, B1590, B1595, B1597, B1607, B1613;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1240: goto B1240;
      1267: goto B1267;
      1270: goto B1270;
      1272: goto B1272;
      1278: goto B1278;
      1286: goto B1286;
      1298: goto B1298;
      1308: goto B1308;
      1311: goto B1311;
      1316: goto B1316;
      1326: goto B1326;
      1328: goto B1328;
      1335: goto B1335;
      1340: goto B1340;
      1347: goto B1347;
      1352: goto B1352;
      1356: goto B1356;
      1358: goto B1358;
      1375: goto B1375;
      1378: goto B1378;
      1384: goto B1384;
      1387: goto B1387;
      1391: goto B1391;
      1394: goto B1394;
      1399: goto B1399;
      1405: goto B1405;
      1416: goto B1416;
      1421: goto B1421;
      1430: goto B1430;
      1438: goto B1438;
      1443: goto B1443;
      1448: goto B1448;
      1453: goto B1453;
      1455: goto B1455;
      1472: goto B1472;
      1477: goto B1477;
      1480: goto B1480;
      1486: goto B1486;
      1496: goto B1496;
      1501: goto B1501;
      1507: goto B1507;
      1509: goto B1509;
      1526: goto B1526;
      1531: goto B1531;
      1537: goto B1537;
      1542: goto B1542;
      1547: goto B1547;
      1552: goto B1552;
      1554: goto B1554;
      1571: goto B1571;
      1576: goto B1576;
      1578: goto B1578;
      1583: goto B1583;
      1585: goto B1585;
      1590: goto B1590;
      1595: goto B1595;
      1597: goto B1597;
      1607: goto B1607;
      1613: goto B1613;
    else D.Trap('invalid continuation') end;
  B1240:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 <> 26);
    if v7=0 then begin D.Step(1270); goto B1270 end else begin D.Step(1267); goto B1267 end;
  B1267:
    D.Trap('TRAP 72');
    Exit;
  B1270:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1272); goto B1272 end;
  B1272:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1613); goto B1613 end else begin D.Step(1278); goto B1278 end;
  B1278:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 73);
    if v3=0 then begin D.Step(1607); goto B1607 end else begin D.Step(1286); goto B1286 end;
  B1286:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 <> 6);
    if v7=0 then begin D.Step(1308); goto B1308 end else begin D.Step(1298); goto B1298 end;
  B1298:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1308;
    D.Enter(2,D.Frame^);
    Exit;
  B1308:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1311); goto B1311 end;
  B1311:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1328); goto B1328 end else begin D.Step(1316); goto B1316 end;
  B1316:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1326;
    D.Enter(2,D.Frame^);
    Exit;
  B1326:
    begin D.Step(1311); goto B1311 end;
  B1328:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 28);
    if v3=0 then begin D.Step(1340); goto B1340 end else begin D.Step(1335); goto B1335 end;
  B1335:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1311); goto B1311 end;
  B1340:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 27);
    if v3=0 then begin D.Step(1352); goto B1352 end else begin D.Step(1347); goto B1347 end;
  B1347:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1311); goto B1311 end;
  B1352:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1356;
    D.Invoke(D.Target(10),11);
    Exit;
  B1356:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1455); goto B1455 end else begin D.Step(1358); goto B1358 end;
  B1358:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 <> 14);
    if v8=0 then begin D.Step(1378); goto B1378 end else begin D.Step(1375); goto B1375 end;
  B1375:
    D.Trap('TRAP 72');
    Exit;
  B1378:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1384;
    D.Invoke(D.Target(14),10);
    Exit;
  B1384:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1387;
    D.Enter(3,D.Frame^);
    Exit;
  B1387:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1391;
    D.Enter(14,D.Frame^);
    Exit;
  B1391:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1438); goto B1438 end else begin D.Step(1394); goto B1394 end;
  B1394:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1399;
    D.Invoke(D.Target(14),11);
    Exit;
  B1399:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1416); goto B1416 end else begin D.Step(1405); goto B1405 end;
  B1405:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v2,v4,kdDiv);
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(Int64(v1)+1)] := v6;
    begin D.Step(1438); goto B1438 end;
  B1416:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1421;
    D.Invoke(D.Target(11),18);
    Exit;
  B1421:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1430;
    D.Invoke(D.Target(11),26);
    Exit;
  B1430:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(6)];
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 1438;
    D.Invoke(D.Target(11),6);
    Exit;
  B1438:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1443;
    D.Invoke(D.Target(11),24);
    Exit;
  B1443:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1448;
    D.Invoke(D.Target(14),13);
    Exit;
  B1448:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1453;
    D.Invoke(D.Target(11),24);
    Exit;
  B1453:
    begin D.Step(1607); goto B1607 end;
  B1455:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 12);
    if v8=0 then begin D.Step(1509); goto B1509 end else begin D.Step(1472); goto B1472 end;
  B1472:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1477;
    D.Invoke(D.Target(14),10);
    Exit;
  B1477:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1480;
    D.Enter(3,D.Frame^);
    Exit;
  B1480:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 2);
    if v3=0 then begin D.Step(1496); goto B1496 end else begin D.Step(1486); goto B1486 end;
  B1486:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1496;
    D.Enter(2,D.Frame^);
    Exit;
  B1496:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1501;
    D.Invoke(D.Target(13),2);
    Exit;
  B1501:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1507;
    D.Invoke(D.Target(11),24);
    Exit;
  B1507:
    begin D.Step(1607); goto B1607 end;
  B1509:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 13);
    if v8=0 then begin D.Step(1554); goto B1554 end else begin D.Step(1526); goto B1526 end;
  B1526:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1531;
    D.Invoke(D.Target(13),2);
    Exit;
  B1531:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1547); goto B1547 end else begin D.Step(1537); goto B1537 end;
  B1537:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1542;
    D.Invoke(D.Target(14),2);
    Exit;
  B1542:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1547;
    D.Invoke(D.Target(12),4);
    Exit;
  B1547:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1552;
    D.Invoke(D.Target(11),24);
    Exit;
  B1552:
    begin D.Step(1607); goto B1607 end;
  B1554:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 15);
    if v8=0 then begin D.Step(1597); goto B1597 end else begin D.Step(1571); goto B1571 end;
  B1571:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1576;
    D.Invoke(D.Target(10),11);
    Exit;
  B1576:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1585); goto B1585 end else begin D.Step(1578); goto B1578 end;
  B1578:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1583;
    D.Invoke(D.Target(14),18);
    Exit;
  B1583:
    begin D.Step(1590); goto B1590 end;
  B1585:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1590;
    D.Invoke(D.Target(14),12);
    Exit;
  B1590:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1595;
    D.Invoke(D.Target(11),24);
    Exit;
  B1595:
    begin D.Step(1607); goto B1607 end;
  B1597:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1607;
    D.Enter(2,D.Frame^);
    Exit;
  B1607:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1272); goto B1272 end;
  B1613:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1614, B1625, B1628, B1642, B1660, B1663, B1668, B1671, B1679, B1682, B1687, B1692, B1697, B1698, B1712, B1726, B1729, B1749, B1752, B1759, B1764, B1766, B1771, B1776, B1781, B1785, B1787, B1792, B1797, B1801, B1812, B1817, B1822, B1827, B1831, B1840, B1845, B1850, B1855, B1859, B1862, B1883;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1614: goto B1614;
      1625: goto B1625;
      1628: goto B1628;
      1642: goto B1642;
      1660: goto B1660;
      1663: goto B1663;
      1668: goto B1668;
      1671: goto B1671;
      1679: goto B1679;
      1682: goto B1682;
      1687: goto B1687;
      1692: goto B1692;
      1697: goto B1697;
      1698: goto B1698;
      1712: goto B1712;
      1726: goto B1726;
      1729: goto B1729;
      1749: goto B1749;
      1752: goto B1752;
      1759: goto B1759;
      1764: goto B1764;
      1766: goto B1766;
      1771: goto B1771;
      1776: goto B1776;
      1781: goto B1781;
      1785: goto B1785;
      1787: goto B1787;
      1792: goto B1792;
      1797: goto B1797;
      1801: goto B1801;
      1812: goto B1812;
      1817: goto B1817;
      1822: goto B1822;
      1827: goto B1827;
      1831: goto B1831;
      1840: goto B1840;
      1845: goto B1845;
      1850: goto B1850;
      1855: goto B1855;
      1859: goto B1859;
      1862: goto B1862;
      1883: goto B1883;
    else D.Trap('invalid continuation') end;
  B1614:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(1628); goto B1628 end else begin D.Step(1625); goto B1625 end;
  B1625:
    D.Trap('TRAP 72');
    Exit;
  B1628:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(1698); goto B1698 end else begin D.Step(1642); goto B1642 end;
  B1642:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v7 < 0);
    if v8=0 then begin D.Step(1663); goto B1663 end else begin D.Step(1660); goto B1660 end;
  B1660:
    D.Trap('TRAP 72');
    Exit;
  B1663:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1671); goto B1671 end else begin D.Step(1668); goto B1668 end;
  B1668:
    D.Trap('TRAP 72');
    Exit;
  B1671:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 65532);
    if v3=0 then begin D.Step(1682); goto B1682 end else begin D.Step(1679); goto B1679 end;
  B1679:
    D.Trap('TRAP 72');
    Exit;
  B1682:
    D.ResultWord(255);
    PC := 1687;
    D.Invoke(D.Target(9),1);
    Exit;
  B1687:
    D.ResultWord(30);
    PC := 1692;
    D.Invoke(D.Target(9),1);
    Exit;
  B1692:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1697;
    D.Invoke(D.Target(9),2);
    Exit;
  B1697:
    D.ReturnFrame();
    Exit;
  B1698:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if v6=0 then begin D.Step(1859); goto B1859 end else begin D.Step(1712); goto B1712 end;
  B1712:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(1729); goto B1729 end else begin D.Step(1726); goto B1726 end;
  B1726:
    D.Trap('TRAP 72');
    Exit;
  B1729:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(5)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := Ord(v7 > v9);
    if v10=0 then begin D.Step(1752); goto B1752 end else begin D.Step(1749); goto B1749 end;
  B1749:
    D.Trap('TRAP 72');
    Exit;
  B1752:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(1766); goto B1766 end else begin D.Step(1759); goto B1759 end;
  B1759:
    D.ResultWord(85);
    PC := 1764;
    D.Invoke(D.Target(9),1);
    Exit;
  B1764:
    begin D.Step(1859); goto B1859 end;
  B1766:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1787); goto B1787 end else begin D.Step(1771); goto B1771 end;
  B1771:
    D.ResultWord(255);
    PC := 1776;
    D.Invoke(D.Target(9),1);
    Exit;
  B1776:
    D.ResultWord(118);
    PC := 1781;
    D.Invoke(D.Target(9),1);
    Exit;
  B1781:
    D.ResultWord(4);
    PC := 1785;
    D.Invoke(D.Target(9),1);
    Exit;
  B1785:
    begin D.Step(1859); goto B1859 end;
  B1787:
    D.ResultWord(139);
    PC := 1792;
    D.Invoke(D.Target(9),1);
    Exit;
  B1792:
    D.ResultWord(118);
    PC := 1797;
    D.Invoke(D.Target(9),1);
    Exit;
  B1797:
    D.ResultWord(4);
    PC := 1801;
    D.Invoke(D.Target(9),1);
    Exit;
  B1801:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) - (2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(1840); goto B1840 end else begin D.Step(1812); goto B1812 end;
  B1812:
    D.ResultWord(54);
    PC := 1817;
    D.Invoke(D.Target(9),1);
    Exit;
  B1817:
    D.ResultWord(139);
    PC := 1822;
    D.Invoke(D.Target(9),1);
    Exit;
  B1822:
    D.ResultWord(116);
    PC := 1827;
    D.Invoke(D.Target(9),1);
    Exit;
  B1827:
    D.ResultWord(4);
    PC := 1831;
    D.Invoke(D.Target(9),1);
    Exit;
  B1831:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1812); goto B1812 end else begin D.Step(1840); goto B1840 end;
  B1840:
    D.ResultWord(54);
    PC := 1845;
    D.Invoke(D.Target(9),1);
    Exit;
  B1845:
    D.ResultWord(255);
    PC := 1850;
    D.Invoke(D.Target(9),1);
    Exit;
  B1850:
    D.ResultWord(116);
    PC := 1855;
    D.Invoke(D.Target(9),1);
    Exit;
  B1855:
    D.ResultWord(4);
    PC := 1859;
    D.Invoke(D.Target(9),1);
    Exit;
  B1859:
    PC := 1862;
    D.Invoke(D.Target(8),1);
    Exit;
  B1862:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.ExternalWord(D.Target(8),2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v3)+3)] := v5;
    v6 := D.ExternalWord(D.Target(8),2);
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    PC := 1883;
    D.Invoke(D.Target(8),3);
    Exit;
  B1883:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1884, B1907, B1913, B1924, B1948, B1950, B1953, B1960, B1963, B1969, B1978, B1980, B1987, B1994, B2002, B2008, B2010, B2020, B2025, B2028, B2030, B2036, B2044, B2047, B2055, B2058, B2063, B2076, B2078, B2088, B2090, B2096, B2102, B2107, B2113, B2115, B2119, B2125, B2136, B2156, B2158, B2166, B2174, B2180, B2183, B2188, B2191, B2202, B2226, B2228;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1884: goto B1884;
      1907: goto B1907;
      1913: goto B1913;
      1924: goto B1924;
      1948: goto B1948;
      1950: goto B1950;
      1953: goto B1953;
      1960: goto B1960;
      1963: goto B1963;
      1969: goto B1969;
      1978: goto B1978;
      1980: goto B1980;
      1987: goto B1987;
      1994: goto B1994;
      2002: goto B2002;
      2008: goto B2008;
      2010: goto B2010;
      2020: goto B2020;
      2025: goto B2025;
      2028: goto B2028;
      2030: goto B2030;
      2036: goto B2036;
      2044: goto B2044;
      2047: goto B2047;
      2055: goto B2055;
      2058: goto B2058;
      2063: goto B2063;
      2076: goto B2076;
      2078: goto B2078;
      2088: goto B2088;
      2090: goto B2090;
      2096: goto B2096;
      2102: goto B2102;
      2107: goto B2107;
      2113: goto B2113;
      2115: goto B2115;
      2119: goto B2119;
      2125: goto B2125;
      2136: goto B2136;
      2156: goto B2156;
      2158: goto B2158;
      2166: goto B2166;
      2174: goto B2174;
      2180: goto B2180;
      2183: goto B2183;
      2188: goto B2188;
      2191: goto B2191;
      2202: goto B2202;
      2226: goto B2226;
      2228: goto B2228;
    else D.Trap('invalid continuation') end;
  B1884:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.ExternalWord(D.Target(12),2);
    v6 := Ord(v5 > 0);
    D.Words[D.Check(D.Frame^+9)] := v6;
    if v6=0 then begin D.Step(1950); goto B1950 end else begin D.Step(1907); goto B1907 end;
  B1907:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(94);
    PC := 1913;
    D.Invoke(D.Target(14),2);
    Exit;
  B1913:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1924;
    D.Invoke(D.Target(11),3);
    Exit;
  B1924:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(48);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v5)+0)] := 155;
    D.Words[D.Check(Int64(v5)+1)] := 221;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 1948;
    D.Invoke(D.Target(11),4);
    Exit;
  B1948:
    D.Release(3);
    begin D.Step(1950); goto B1950 end;
  B1950:
    PC := 1953;
    D.Invoke(D.Target(11),13);
    Exit;
  B1953:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 74);
    if v3=0 then begin D.Step(1963); goto B1963 end else begin D.Step(1960); goto B1960 end;
  B1960:
    D.Trap('TRAP 72');
    Exit;
  B1963:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1980); goto B1980 end else begin D.Step(1969); goto B1969 end;
  B1969:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+28;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1978;
    D.Enter(2,D.Frame^);
    Exit;
  B1978:
    begin D.Step(2158); goto B2158 end;
  B1980:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 3);
    if v4=0 then begin D.Step(2090); goto B2090 end else begin D.Step(1987); goto B1987 end;
  B1987:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(2090); goto B2090 end else begin D.Step(1994); goto B1994 end;
  B1994:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2008); goto B2008 end end else begin D.Step(2002); goto B2002 end;
  B2002:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 5);
    D.ResultWord(v5);
    begin D.Step(2008); goto B2008 end;
  B2008:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2090); goto B2090 end else begin D.Step(2010); goto B2010 end;
  B2010:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(2030); goto B2030 end else begin D.Step(2020); goto B2020 end;
  B2020:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2025;
    D.Enter(15,D.Frame^);
    Exit;
  B2025:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2028;
    D.Enter(16,D.Frame^);
    Exit;
  B2028:
    begin D.Step(2158); goto B2158 end;
  B2030:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(2078); goto B2078 end else begin D.Step(2036); goto B2036 end;
  B2036:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 71);
    if v4=0 then begin D.Step(2047); goto B2047 end else begin D.Step(2044); goto B2044 end;
  B2044:
    D.Trap('TRAP 72');
    Exit;
  B2047:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 2);
    if v5=0 then begin D.Step(2058); goto B2058 end else begin D.Step(2055); goto B2055 end;
  B2055:
    D.Trap('TRAP 72');
    Exit;
  B2058:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2063;
    D.Enter(15,D.Frame^);
    Exit;
  B2063:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2076;
    D.Invoke(D.Target(15),1);
    Exit;
  B2076:
    begin D.Step(2158); goto B2158 end;
  B2078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+31;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2088;
    D.Enter(2,D.Frame^);
    Exit;
  B2088:
    begin D.Step(2158); goto B2158 end;
  B2090:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2096;
    D.Invoke(D.Target(13),2);
    Exit;
  B2096:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(2115); goto B2115 end else begin D.Step(2102); goto B2102 end;
  B2102:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2107;
    D.Invoke(D.Target(14),2);
    Exit;
  B2107:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2113;
    D.Invoke(D.Target(11),20);
    Exit;
  B2113:
    begin D.Step(2119); goto B2119 end;
  B2115:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,4);
    begin D.Step(2119); goto B2119 end;
  B2119:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2125;
    D.Enter(15,D.Frame^);
    Exit;
  B2125:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2136;
    D.Invoke(D.Target(11),3);
    Exit;
  B2136:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(24);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v5)+0)] := 255;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 2156;
    D.Invoke(D.Target(11),4);
    Exit;
  B2156:
    D.Release(2);
    begin D.Step(2158); goto B2158 end;
  B2158:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(2188); goto B2188 end else begin D.Step(2166); goto B2166 end;
  B2166:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2174;
    D.Invoke(D.Target(14),10);
    Exit;
  B2174:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(2183); goto B2183 end else begin D.Step(2180); goto B2180 end;
  B2180:
    D.Trap('TRAP 72');
    Exit;
  B2183:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 2188;
    D.Invoke(D.Target(11),16);
    Exit;
  B2188:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(2228); goto B2228 end else begin D.Step(2191); goto B2191 end;
  B2191:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2202;
    D.Invoke(D.Target(11),3);
    Exit;
  B2202:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(32);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v5)+0)] := 155;
    D.Words[D.Check(Int64(v5)+1)] := 221;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 2226;
    D.Invoke(D.Target(11),4);
    Exit;
  B2226:
    D.Release(3);
    begin D.Step(2228); goto B2228 end;
  B2228:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2229, B2243, B2247, B2251, B2259, B2263, B2266, B2271, B2273, B2278, B2287, B2290, B2295, B2297, B2302, B2311;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2229: goto B2229;
      2243: goto B2243;
      2247: goto B2247;
      2251: goto B2251;
      2259: goto B2259;
      2263: goto B2263;
      2266: goto B2266;
      2271: goto B2271;
      2273: goto B2273;
      2278: goto B2278;
      2287: goto B2287;
      2290: goto B2290;
      2295: goto B2295;
      2297: goto B2297;
      2302: goto B2302;
      2311: goto B2311;
    else D.Trap('invalid continuation') end;
  B2229:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 2243;
    D.Invoke(D.Target(8),1);
    Exit;
  B2243:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 2247;
    D.Invoke(D.Target(8),1);
    Exit;
  B2247:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 2251;
    D.Invoke(D.Target(8),1);
    Exit;
  B2251:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2259;
    D.Invoke(D.Target(13),1);
    Exit;
  B2259:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2263;
    D.Invoke(D.Target(8),3);
    Exit;
  B2263:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2266); goto B2266 end;
  B2266:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2278); goto B2278 end else begin D.Step(2271); goto B2271 end;
  B2271:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2273;
    D.Enter(4,D.Frame^);
    Exit;
  B2273:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2266); goto B2266 end;
  B2278:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    PC := 2287;
    D.Invoke(D.Target(8),3);
    Exit;
  B2287:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2290); goto B2290 end;
  B2290:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2302); goto B2302 end else begin D.Step(2295); goto B2295 end;
  B2295:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2297;
    D.Enter(4,D.Frame^);
    Exit;
  B2297:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2290); goto B2290 end;
  B2302:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 2311;
    D.Invoke(D.Target(8),3);
    Exit;
  B2311:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2312, B2347, B2353, B2358, B2367, B2374, B2383, B2389, B2399, B2406, B2413, B2421, B2426, B2433, B2437, B2444, B2448, B2458, B2463, B2468, B2474, B2480, B2484, B2502, B2516, B2521, B2527, B2533, B2543, B2545, B2552, B2557, B2563, B2569, B2575, B2581, B2588, B2589, B2596, B2597, B2600, B2610, B2615, B2621, B2627, B2632, B2635, B2637, B2643, B2648, B2651, B2663, B2675, B2682, B2687, B2694, B2697, B2702, B2704, B2709, B2718, B2727;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2312: goto B2312;
      2347: goto B2347;
      2353: goto B2353;
      2358: goto B2358;
      2367: goto B2367;
      2374: goto B2374;
      2383: goto B2383;
      2389: goto B2389;
      2399: goto B2399;
      2406: goto B2406;
      2413: goto B2413;
      2421: goto B2421;
      2426: goto B2426;
      2433: goto B2433;
      2437: goto B2437;
      2444: goto B2444;
      2448: goto B2448;
      2458: goto B2458;
      2463: goto B2463;
      2468: goto B2468;
      2474: goto B2474;
      2480: goto B2480;
      2484: goto B2484;
      2502: goto B2502;
      2516: goto B2516;
      2521: goto B2521;
      2527: goto B2527;
      2533: goto B2533;
      2543: goto B2543;
      2545: goto B2545;
      2552: goto B2552;
      2557: goto B2557;
      2563: goto B2563;
      2569: goto B2569;
      2575: goto B2575;
      2581: goto B2581;
      2588: goto B2588;
      2589: goto B2589;
      2596: goto B2596;
      2597: goto B2597;
      2600: goto B2600;
      2610: goto B2610;
      2615: goto B2615;
      2621: goto B2621;
      2627: goto B2627;
      2632: goto B2632;
      2635: goto B2635;
      2637: goto B2637;
      2643: goto B2643;
      2648: goto B2648;
      2651: goto B2651;
      2663: goto B2663;
      2675: goto B2675;
      2682: goto B2682;
      2687: goto B2687;
      2694: goto B2694;
      2697: goto B2697;
      2702: goto B2702;
      2704: goto B2704;
      2709: goto B2709;
      2718: goto B2718;
      2727: goto B2727;
    else D.Trap('invalid continuation') end;
  B2312:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+14)] := v6;
    v7 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+17)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.ResultWord(v11);
    PC := 2347;
    D.Invoke(D.Target(10),15);
    Exit;
  B2347:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(2367); goto B2367 end else begin D.Step(2353); goto B2353 end;
  B2353:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(2367); goto B2367 end else begin D.Step(2358); goto B2358 end;
  B2358:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2367;
    D.Enter(2,D.Frame^);
    Exit;
  B2367:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 2374;
    D.Invoke(D.Target(13),3);
    Exit;
  B2374:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2383;
    D.Invoke(D.Target(14),18);
    Exit;
  B2383:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2399); goto B2399 end else begin D.Step(2389); goto B2389 end;
  B2389:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2399;
    D.Enter(2,D.Frame^);
    Exit;
  B2399:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2406;
    D.Invoke(D.Target(13),2);
    Exit;
  B2406:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2413;
    D.Invoke(D.Target(11),20);
    Exit;
  B2413:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    begin D.Step(2421); goto B2421 end;
  B2421:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2463); goto B2463 end else begin D.Step(2426); goto B2426 end;
  B2426:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 79);
    if v3=0 then begin D.Step(2437); goto B2437 end else begin D.Step(2433); goto B2433 end;
  B2433:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(2458); goto B2458 end;
  B2437:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 52);
    if v3=0 then begin D.Step(2448); goto B2448 end else begin D.Step(2444); goto B2444 end;
  B2444:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(2458); goto B2458 end;
  B2448:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2458;
    D.Enter(2,D.Frame^);
    Exit;
  B2458:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2421); goto B2421 end;
  B2463:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2516); goto B2516 end else begin D.Step(2468); goto B2468 end;
  B2468:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2474;
    D.Invoke(D.Target(13),2);
    Exit;
  B2474:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(2516); goto B2516 end else begin D.Step(2480); goto B2480 end;
  B2480:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2484;
    D.Enter(6,D.Frame^);
    Exit;
  B2484:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.ExternalWord(D.Target(10),9);
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2502;
    D.Invoke(D.Target(11),20);
    Exit;
  B2502:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.ExternalWord(D.Target(10),9);
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    D.ForwardWords(v1,v6,4);
    begin D.Step(2516); goto B2516 end;
  B2516:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2545); goto B2545 end else begin D.Step(2521); goto B2521 end;
  B2521:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2527;
    D.Invoke(D.Target(13),2);
    Exit;
  B2527:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(2552); goto B2552 end else begin D.Step(2533); goto B2533 end;
  B2533:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2543;
    D.Enter(2,D.Frame^);
    Exit;
  B2543:
    begin D.Step(2552); goto B2552 end;
  B2545:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v3)+1)] := 1;
    begin D.Step(2552); goto B2552 end;
  B2552:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2597); goto B2597 end else begin D.Step(2557); goto B2557 end;
  B2557:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2597); goto B2597 end else begin D.Step(2563); goto B2563 end;
  B2563:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2597); goto B2597 end else begin D.Step(2569); goto B2569 end;
  B2569:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2597); goto B2597 end else begin D.Step(2575); goto B2575 end;
  B2575:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2589); goto B2589 end else begin D.Step(2581); goto B2581 end;
  B2581:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(2597); goto B2597 end else begin D.Step(2588); goto B2588 end;
  B2588:
    D.ReturnFrame();
    Exit;
  B2589:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(2597); goto B2597 end else begin D.Step(2596); goto B2596 end;
  B2596:
    D.ReturnFrame();
    Exit;
  B2597:
    PC := 2600;
    D.Invoke(D.Target(8),1);
    Exit;
  B2600:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 2610;
    D.Invoke(D.Target(8),3);
    Exit;
  B2610:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2694); goto B2694 end else begin D.Step(2615); goto B2615 end;
  B2615:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2637); goto B2637 end else begin D.Step(2621); goto B2621 end;
  B2621:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2627;
    D.Invoke(D.Target(11),18);
    Exit;
  B2627:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2632;
    D.Invoke(D.Target(11),6);
    Exit;
  B2632:
    PC := 2635;
    D.Invoke(D.Target(11),11);
    Exit;
  B2635:
    begin D.Step(2651); goto B2651 end;
  B2637:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2643;
    D.Invoke(D.Target(11),18);
    Exit;
  B2643:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2648;
    D.Invoke(D.Target(11),6);
    Exit;
  B2648:
    PC := 2651;
    D.Invoke(D.Target(11),11);
    Exit;
  B2651:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.ExternalWord(D.Target(8),2);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 2663;
    D.Invoke(D.Target(8),1);
    Exit;
  B2663:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.ExternalWord(D.Target(8),2);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v6 = 1);
    if v7=0 then begin D.Step(2682); goto B2682 end else begin D.Step(2675); goto B2675 end;
  B2675:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v1)+8)] := 3;
    begin D.Step(2687); goto B2687 end;
  B2682:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v1)+8)] := 13;
    begin D.Step(2687); goto B2687 end;
  B2687:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 2694;
    D.Invoke(D.Target(8),3);
    Exit;
  B2694:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2697); goto B2697 end;
  B2697:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2709); goto B2709 end else begin D.Step(2702); goto B2702 end;
  B2702:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2704;
    D.Enter(4,D.Frame^);
    Exit;
  B2704:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2697); goto B2697 end;
  B2709:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2718;
    D.Invoke(D.Target(11),8);
    Exit;
  B2718:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 2727;
    D.Invoke(D.Target(8),3);
    Exit;
  B2727:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2728, B2742, B2752, B2760, B2764, B2766, B2769, B2773, B2783, B2790, B2794, B2797, B2802, B2804, B2809, B2818, B2820, B2826, B2829, B2839, B2842, B2847, B2849, B2854, B2861, B2865, B2867, B2870, B2880, B2883, B2888, B2890, B2895, B2904;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2728: goto B2728;
      2742: goto B2742;
      2752: goto B2752;
      2760: goto B2760;
      2764: goto B2764;
      2766: goto B2766;
      2769: goto B2769;
      2773: goto B2773;
      2783: goto B2783;
      2790: goto B2790;
      2794: goto B2794;
      2797: goto B2797;
      2802: goto B2802;
      2804: goto B2804;
      2809: goto B2809;
      2818: goto B2818;
      2820: goto B2820;
      2826: goto B2826;
      2829: goto B2829;
      2839: goto B2839;
      2842: goto B2842;
      2847: goto B2847;
      2849: goto B2849;
      2854: goto B2854;
      2861: goto B2861;
      2865: goto B2865;
      2867: goto B2867;
      2870: goto B2870;
      2880: goto B2880;
      2883: goto B2883;
      2888: goto B2888;
      2890: goto B2890;
      2895: goto B2895;
      2904: goto B2904;
    else D.Trap('invalid continuation') end;
  B2728:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 2742;
    D.Invoke(D.Target(8),1);
    Exit;
  B2742:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(2820); goto B2820 end else begin D.Step(2752); goto B2752 end;
  B2752:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 73);
    if v4=0 then begin D.Step(2766); goto B2766 end else begin D.Step(2760); goto B2760 end;
  B2760:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2764;
    D.Enter(19,D.Frame^);
    Exit;
  B2764:
    begin D.Step(2904); goto B2904 end;
  B2766:
    PC := 2769;
    D.Invoke(D.Target(8),1);
    Exit;
  B2769:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 2773;
    D.Invoke(D.Target(8),1);
    Exit;
  B2773:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 2783;
    D.Invoke(D.Target(8),3);
    Exit;
  B2783:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2790;
    D.Invoke(D.Target(13),1);
    Exit;
  B2790:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2794;
    D.Invoke(D.Target(8),3);
    Exit;
  B2794:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2797); goto B2797 end;
  B2797:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2809); goto B2809 end else begin D.Step(2802); goto B2802 end;
  B2802:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2804;
    D.Enter(4,D.Frame^);
    Exit;
  B2804:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2797); goto B2797 end;
  B2809:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 2818;
    D.Invoke(D.Target(8),3);
    Exit;
  B2818:
    begin D.Step(2904); goto B2904 end;
  B2820:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2867); goto B2867 end else begin D.Step(2826); goto B2826 end;
  B2826:
    PC := 2829;
    D.Invoke(D.Target(8),1);
    Exit;
  B2829:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 2839;
    D.Invoke(D.Target(8),3);
    Exit;
  B2839:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2842); goto B2842 end;
  B2842:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2854); goto B2854 end else begin D.Step(2847); goto B2847 end;
  B2847:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2849;
    D.Enter(4,D.Frame^);
    Exit;
  B2849:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2842); goto B2842 end;
  B2854:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2861;
    D.Invoke(D.Target(13),1);
    Exit;
  B2861:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2865;
    D.Invoke(D.Target(8),3);
    Exit;
  B2865:
    begin D.Step(2904); goto B2904 end;
  B2867:
    PC := 2870;
    D.Invoke(D.Target(8),1);
    Exit;
  B2870:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 2880;
    D.Invoke(D.Target(8),3);
    Exit;
  B2880:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2883); goto B2883 end;
  B2883:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2895); goto B2895 end else begin D.Step(2888); goto B2888 end;
  B2888:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2890;
    D.Enter(4,D.Frame^);
    Exit;
  B2890:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2883); goto B2883 end;
  B2895:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 2904;
    D.Invoke(D.Target(8),3);
    Exit;
  B2904:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2908, B2915, B2923, B2927, B2929, B2939, B2949, B2952;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2908: goto B2908;
      2915: goto B2915;
      2923: goto B2923;
      2927: goto B2927;
      2929: goto B2929;
      2939: goto B2939;
      2949: goto B2949;
      2952: goto B2952;
    else D.Trap('invalid continuation') end;
  B2908:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2927); goto B2927 end end else begin D.Step(2915); goto B2915 end;
  B2915:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 78);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2927); goto B2927 end end else begin D.Step(2923); goto B2923 end;
  B2923:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(2927); goto B2927 end;
  B2927:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2939); goto B2939 end else begin D.Step(2929); goto B2929 end;
  B2929:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2939;
    D.Enter(2,D.Frame^);
    Exit;
  B2939:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    PC := 2949;
    D.Invoke(D.Target(8),1);
    Exit;
  B2949:
    PC := 2952;
    D.Invoke(D.Target(8),3);
    Exit;
  B2952:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2953, B2968, B2972, B2982, B2986, B2993, B2998, B3010, B3024, B3030, B3035, B3038, B3054, B3059, B3064, B3066, B3071, B3076, B3090, B3093, B3110, B3124, B3155, B3178, B3194, B3201, B3206, B3216, B3228, B3235, B3240, B3242, B3247, B3257, B3261, B3270, B3273, B3275, B3280, B3282, B3287, B3296;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      2953: goto B2953;
      2968: goto B2968;
      2972: goto B2972;
      2982: goto B2982;
      2986: goto B2986;
      2993: goto B2993;
      2998: goto B2998;
      3010: goto B3010;
      3024: goto B3024;
      3030: goto B3030;
      3035: goto B3035;
      3038: goto B3038;
      3054: goto B3054;
      3059: goto B3059;
      3064: goto B3064;
      3066: goto B3066;
      3071: goto B3071;
      3076: goto B3076;
      3090: goto B3090;
      3093: goto B3093;
      3110: goto B3110;
      3124: goto B3124;
      3155: goto B3155;
      3178: goto B3178;
      3194: goto B3194;
      3201: goto B3201;
      3206: goto B3206;
      3216: goto B3216;
      3228: goto B3228;
      3235: goto B3235;
      3240: goto B3240;
      3242: goto B3242;
      3247: goto B3247;
      3257: goto B3257;
      3261: goto B3261;
      3270: goto B3270;
      3273: goto B3273;
      3275: goto B3275;
      3280: goto B3280;
      3282: goto B3282;
      3287: goto B3287;
      3296: goto B3296;
    else D.Trap('invalid continuation') end;
  B2953:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 2968;
    D.Invoke(D.Target(8),1);
    Exit;
  B2968:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2972;
    D.Invoke(D.Target(8),1);
    Exit;
  B2972:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Global(6)];
    D.ResultWord(2);
    D.ResultWord(v5);
    PC := 2982;
    D.Invoke(D.Target(11),6);
    Exit;
  B2982:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    if v2=0 then begin D.Step(2993); goto B2993 end else begin D.Step(2986); goto B2986 end;
  B2986:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v1)+8)] := 13;
    begin D.Step(2998); goto B2998 end;
  B2993:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v1)+8)] := 3;
    begin D.Step(2998); goto B2998 end;
  B2998:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.ExternalWord(D.Target(8),2);
    D.ResultWord(v3);
    D.SaveValues();
    PC := 3010;
    D.Invoke(D.Target(8),1);
    Exit;
  B3010:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v4)+0)] := 2;
    v5 := D.ExternalWord(D.Target(8),2);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v6);
    PC := 3024;
    D.Invoke(D.Target(8),3);
    Exit;
  B3024:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3038); goto B3038 end else begin D.Step(3030); goto B3030 end;
  B3030:
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 3035;
    D.Invoke(D.Target(11),17);
    Exit;
  B3035:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+12)] := 2;
    begin D.Step(3038); goto B3038 end;
  B3038:
    v1 := D.ExternalWord(D.Target(11),5);
    v2 := D.ExternalWord(D.Target(11),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(3066); goto B3066 end else begin D.Step(3054); goto B3054 end;
  B3054:
    D.ResultWord(137);
    PC := 3059;
    D.Invoke(D.Target(9),1);
    Exit;
  B3059:
    D.ResultWord(198);
    PC := 3064;
    D.Invoke(D.Target(9),1);
    Exit;
  B3064:
    begin D.Step(3076); goto B3076 end;
  B3066:
    D.ResultWord(137);
    PC := 3071;
    D.Invoke(D.Target(9),1);
    Exit;
  B3071:
    D.ResultWord(206);
    PC := 3076;
    D.Invoke(D.Target(9),1);
    Exit;
  B3076:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v1)+1)] := v7;
    v8 := D.Words[D.Global(6)];
    D.ResultWord(2);
    D.ResultWord(v8);
    PC := 3090;
    D.Invoke(D.Target(11),6);
    Exit;
  B3090:
    PC := 3093;
    D.Invoke(D.Target(11),11);
    Exit;
  B3093:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v1)+8)] := 2;
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.ExternalWord(D.Target(8),2);
    D.ResultWord(v4);
    D.SaveValues();
    PC := 3110;
    D.Invoke(D.Target(8),1);
    Exit;
  B3110:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v4)+0)] := 2;
    v5 := D.ExternalWord(D.Target(8),2);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v6);
    PC := 3124;
    D.Invoke(D.Target(8),3);
    Exit;
  B3124:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (6));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := LongInt(Int64(v9) - (v11));
    v13 := LongInt(Int64(v12) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v13);
    D.ResultWord(4);
    PC := 3155;
    D.Invoke(D.Target(4),10);
    Exit;
  B3155:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    if (v9<0) or (v9>v11) then D.Trap('range');
    v12 := LongInt(Int64(v4) + (v9));
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+9)];
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+8)];
    v17 := LongInt(Int64(v14) - (v16));
    v18 := LongInt(Int64(v17) + (1));
    D.ResultWord(v2);
    D.ResultWord(v12);
    D.ResultWord(v18);
    PC := 3178;
    D.Invoke(D.Target(2),1);
    Exit;
  B3178:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 3194;
    D.Invoke(D.Target(4),10);
    Exit;
  B3194:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+10)] := 0;
    begin D.Step(3201); goto B3201 end;
  B3201:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3257); goto B3257 end else begin D.Step(3206); goto B3206 end;
  B3206:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    D.ResultWord(v6);
    D.ResultWord(v4);
    D.SaveValues();
    PC := 3216;
    D.Invoke(D.Target(8),1);
    Exit;
  B3216:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := D.Check(v6);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := D.Words[D.Check(Int64(v10)+(v8))];
    D.ResultWord(v11);
    PC := 3228;
    D.Invoke(D.Target(8),3);
    Exit;
  B3228:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(3235); goto B3235 end;
  B3235:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3247); goto B3247 end else begin D.Step(3240); goto B3240 end;
  B3240:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3242;
    D.Enter(4,D.Frame^);
    Exit;
  B3242:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3235); goto B3235 end;
  B3247:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(3201); goto B3201 end;
  B3257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3261;
    D.Invoke(D.Target(8),3);
    Exit;
  B3261:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(3275); goto B3275 end else begin D.Step(3270); goto B3270 end;
  B3270:
    D.ResultWord(69);
    PC := 3273;
    D.Enter(8,D.Frame^);
    Exit;
  B3273:
    begin D.Step(3287); goto B3287 end;
  B3275:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3287); goto B3287 end else begin D.Step(3280); goto B3280 end;
  B3280:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3282;
    D.Enter(4,D.Frame^);
    Exit;
  B3282:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3275); goto B3275 end;
  B3287:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 3296;
    D.Invoke(D.Target(8),3);
    Exit;
  B3296:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B3297, B3308, B3312, B3314, B3319, B3330, B3335, B3341, B3344, B3351, B3357, B3366, B3371, B3380, B3391, B3396, B3398, B3403;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3297: goto B3297;
      3308: goto B3308;
      3312: goto B3312;
      3314: goto B3314;
      3319: goto B3319;
      3330: goto B3330;
      3335: goto B3335;
      3341: goto B3341;
      3344: goto B3344;
      3351: goto B3351;
      3357: goto B3357;
      3366: goto B3366;
      3371: goto B3371;
      3380: goto B3380;
      3391: goto B3391;
      3396: goto B3396;
      3398: goto B3398;
      3403: goto B3403;
    else D.Trap('invalid continuation') end;
  B3297:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 < v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(3312); goto B3312 end end else begin D.Step(3308); goto B3308 end;
  B3308:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(3312); goto B3312 end;
  B3312:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3319); goto B3319 end else begin D.Step(3314); goto B3314 end;
  B3314:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3330); goto B3330 end;
  B3319:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    if (v6<0) or (v6>v8) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v2)+(v6))];
    D.Words[D.Check(D.Frame^+4)] := v9;
    begin D.Step(3330); goto B3330 end;
  B3330:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(3371); goto B3371 end else begin D.Step(3335); goto B3335 end;
  B3335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(3344); goto B3344 end else begin D.Step(3341); goto B3341 end;
  B3341:
    D.Trap('TRAP 72');
    Exit;
  B3344:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+10)] := 0;
    begin D.Step(3351); goto B3351 end;
  B3351:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(3366); goto B3366 end else begin D.Step(3357); goto B3357 end;
  B3357:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (10));
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(3351); goto B3351 end;
  B3366:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3391); goto B3391 end;
  B3371:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(3391); goto B3391 end else begin D.Step(3380); goto B3380 end;
  B3380:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Pool()+38;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3391;
    D.Enter(2,D.Frame^);
    Exit;
  B3391:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3403); goto B3403 end else begin D.Step(3396); goto B3396 end;
  B3396:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3398;
    D.Enter(4,D.Frame^);
    Exit;
  B3398:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3391); goto B3391 end;
  B3403:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B3404, B3433, B3441, B3449, B3455, B3458, B3461, B3481, B3501, B3511, B3517, B3520, B3529, B3530, B3535, B3542, B3545, B3550, B3556, B3562, B3568, B3571, B3585, B3591, B3597, B3600, B3604, B3611, B3617, B3620, B3626, B3629, B3635, B3643, B3650, B3662, B3672, B3686, B3688, B3693, B3698, B3700, B3705, B3710, B3718, B3725, B3734, B3751, B3756, B3762, B3768, B3772, B3774, B3779, B3781, B3790;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3404: goto B3404;
      3433: goto B3433;
      3441: goto B3441;
      3449: goto B3449;
      3455: goto B3455;
      3458: goto B3458;
      3461: goto B3461;
      3481: goto B3481;
      3501: goto B3501;
      3511: goto B3511;
      3517: goto B3517;
      3520: goto B3520;
      3529: goto B3529;
      3530: goto B3530;
      3535: goto B3535;
      3542: goto B3542;
      3545: goto B3545;
      3550: goto B3550;
      3556: goto B3556;
      3562: goto B3562;
      3568: goto B3568;
      3571: goto B3571;
      3585: goto B3585;
      3591: goto B3591;
      3597: goto B3597;
      3600: goto B3600;
      3604: goto B3604;
      3611: goto B3611;
      3617: goto B3617;
      3620: goto B3620;
      3626: goto B3626;
      3629: goto B3629;
      3635: goto B3635;
      3643: goto B3643;
      3650: goto B3650;
      3662: goto B3662;
      3672: goto B3672;
      3686: goto B3686;
      3688: goto B3688;
      3693: goto B3693;
      3698: goto B3698;
      3700: goto B3700;
      3705: goto B3705;
      3710: goto B3710;
      3718: goto B3718;
      3725: goto B3725;
      3734: goto B3734;
      3751: goto B3751;
      3756: goto B3756;
      3762: goto B3762;
      3768: goto B3768;
      3772: goto B3772;
      3774: goto B3774;
      3779: goto B3779;
      3781: goto B3781;
      3790: goto B3790;
    else D.Trap('invalid continuation') end;
  B3404:
    D.Reserve(16);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Check(D.Frame^+5);
    v5 := D.Check(D.Frame^+6);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(200);
    D.ResultWord(4);
    PC := 3433;
    D.Invoke(D.Target(4),10);
    Exit;
  B3433:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 3441;
    D.Invoke(D.Target(10),14);
    Exit;
  B3441:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3449;
    D.Invoke(D.Target(14),10);
    Exit;
  B3449:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(3458); goto B3458 end else begin D.Step(3455); goto B3455 end;
  B3455:
    D.Trap('TRAP 72');
    Exit;
  B3458:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(3461); goto B3461 end;
  B3461:
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+18)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+19)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(3501); goto B3501 end else begin D.Step(3481); goto B3481 end;
  B3481:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := -(1);
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+18)] := v6;
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(3481); goto B3481 end else begin D.Step(3501); goto B3501 end;
  B3501:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3530); goto B3530 end else begin D.Step(3511); goto B3511 end;
  B3511:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3517;
    D.Invoke(D.Target(13),2);
    Exit;
  B3517:
    D.ResultWord(0);
    PC := 3520;
    D.Enter(24,D.Frame^);
    Exit;
  B3520:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3529;
    D.Invoke(D.Target(4),10);
    Exit;
  B3529:
    D.ReturnFrame();
    Exit;
  B3530:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3705); goto B3705 end else begin D.Step(3535); goto B3535 end;
  B3535:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 75);
    if v3=0 then begin D.Step(3698); goto B3698 end else begin D.Step(3542); goto B3542 end;
  B3542:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    begin D.Step(3545); goto B3545 end;
  B3545:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3693); goto B3693 end else begin D.Step(3550); goto B3550 end;
  B3550:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(3686); goto B3686 end else begin D.Step(3556); goto B3556 end;
  B3556:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3562;
    D.Invoke(D.Target(13),2);
    Exit;
  B3562:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(3571); goto B3571 end else begin D.Step(3568); goto B3568 end;
  B3568:
    D.Trap('TRAP 72');
    Exit;
  B3571:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+17)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6 <> 2147483520);
    if v7=0 then begin D.Step(3604); goto B3604 end else begin D.Step(3585); goto B3585 end;
  B3585:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3591;
    D.Invoke(D.Target(13),2);
    Exit;
  B3591:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(3600); goto B3600 end else begin D.Step(3597); goto B3597 end;
  B3597:
    D.Trap('TRAP 72');
    Exit;
  B3600:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+16)] := v2;
    begin D.Step(3604); goto B3604 end;
  B3604:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3688); goto B3688 end else begin D.Step(3611); goto B3611 end;
  B3611:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3620); goto B3620 end else begin D.Step(3617); goto B3617 end;
  B3617:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(3620); goto B3620 end;
  B3620:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(3629); goto B3629 end else begin D.Step(3626); goto B3626 end;
  B3626:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(3629); goto B3629 end;
  B3629:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3688); goto B3688 end else begin D.Step(3635); goto B3635 end;
  B3635:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(3688); goto B3688 end else begin D.Step(3643); goto B3643 end;
  B3643:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3688); goto B3688 end else begin D.Step(3650); goto B3650 end;
  B3650:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v4))];
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(3672); goto B3672 end else begin D.Step(3662); goto B3662 end;
  B3662:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Pool()+43;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3672;
    D.Enter(2,D.Frame^);
    Exit;
  B3672:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+(v4))] := v6;
    v7 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(3643); goto B3643 end;
  B3686:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3688;
    D.Enter(4,D.Frame^);
    Exit;
  B3688:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    begin D.Step(3545); goto B3545 end;
  B3693:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3700); goto B3700 end;
  B3698:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3700;
    D.Enter(4,D.Frame^);
    Exit;
  B3700:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(3530); goto B3530 end;
  B3705:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3718); goto B3718 end else begin D.Step(3710); goto B3710 end;
  B3710:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v1 <= v4);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(3756); goto B3756 end else begin D.Step(3718); goto B3718 end;
  B3718:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(3751); goto B3751 end else begin D.Step(3725); goto B3725 end;
  B3725:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3734;
    D.Invoke(D.Target(4),10);
    Exit;
  B3734:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 3751;
    D.Invoke(D.Target(4),10);
    Exit;
  B3751:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(3461); goto B3461 end;
  B3756:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3762;
    D.Invoke(D.Target(13),2);
    Exit;
  B3762:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(3774); goto B3774 end else begin D.Step(3768); goto B3768 end;
  B3768:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 3772;
    D.Enter(24,D.Frame^);
    Exit;
  B3772:
    begin D.Step(3781); goto B3781 end;
  B3774:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3779;
    D.Invoke(D.Target(11),18);
    Exit;
  B3779:
    PC := 3781;
    D.Enter(23,D.Frame^);
    Exit;
  B3781:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3790;
    D.Invoke(D.Target(4),10);
    Exit;
  B3790:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B3791, B3805, B3821, B3840, B3843, B3848, B3853, B3854, B3859, B3864, B3865, B3870, B3875, B3880, B3885, B3886, B3887, B3890, B3891, B3910, B3913, B3918, B3923, B3924, B3929, B3934, B3935, B3940, B3945, B3950, B3955, B3956, B3957, B3960;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3791: goto B3791;
      3805: goto B3805;
      3821: goto B3821;
      3840: goto B3840;
      3843: goto B3843;
      3848: goto B3848;
      3853: goto B3853;
      3854: goto B3854;
      3859: goto B3859;
      3864: goto B3864;
      3865: goto B3865;
      3870: goto B3870;
      3875: goto B3875;
      3880: goto B3880;
      3885: goto B3885;
      3886: goto B3886;
      3887: goto B3887;
      3890: goto B3890;
      3891: goto B3891;
      3910: goto B3910;
      3913: goto B3913;
      3918: goto B3918;
      3923: goto B3923;
      3924: goto B3924;
      3929: goto B3929;
      3934: goto B3934;
      3935: goto B3935;
      3940: goto B3940;
      3945: goto B3945;
      3950: goto B3950;
      3955: goto B3955;
      3956: goto B3956;
      3957: goto B3957;
      3960: goto B3960;
    else D.Trap('invalid continuation') end;
  B3791:
    D.Reserve(2);
    v1 := D.Pool()+48;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+52;
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.ResultWord(1);
    PC := 3805;
    D.Invoke(D.Target(11),1);
    Exit;
  B3805:
    v1 := D.ExternalWord(D.Target(11),5);
    v2 := D.ExternalWord(D.Target(11),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(3891); goto B3891 end else begin D.Step(3821); goto B3821 end;
  B3821:
    v1 := D.ExternalWord(D.Target(11),6);
    v2 := D.ExternalWord(D.Target(11),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(3886); goto B3886 end else begin D.Step(3840); goto B3840 end;
  B3840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3843:
    D.ResultWord(246);
    PC := 3848;
    D.Invoke(D.Target(9),1);
    Exit;
  B3848:
    D.ResultWord(208);
    PC := 3853;
    D.Invoke(D.Target(9),1);
    Exit;
  B3853:
    D.ReturnFrame();
    Exit;
  B3854:
    D.ResultWord(247);
    PC := 3859;
    D.Invoke(D.Target(9),1);
    Exit;
  B3859:
    D.ResultWord(208);
    PC := 3864;
    D.Invoke(D.Target(9),1);
    Exit;
  B3864:
    D.ReturnFrame();
    Exit;
  B3865:
    D.ResultWord(247);
    PC := 3870;
    D.Invoke(D.Target(9),1);
    Exit;
  B3870:
    D.ResultWord(208);
    PC := 3875;
    D.Invoke(D.Target(9),1);
    Exit;
  B3875:
    D.ResultWord(247);
    PC := 3880;
    D.Invoke(D.Target(9),1);
    Exit;
  B3880:
    D.ResultWord(210);
    PC := 3885;
    D.Invoke(D.Target(9),1);
    Exit;
  B3885:
    D.ReturnFrame();
    Exit;
  B3886:
    v1 := D.Argument();
    begin D.Step(3887); goto B3887 end;
  B3887:
    D.Trap('TRAP 69');
    Exit;
  B3890:
    D.ReturnFrame();
    Exit;
  B3891:
    v1 := D.ExternalWord(D.Target(11),6);
    v2 := D.ExternalWord(D.Target(11),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(3956); goto B3956 end else begin D.Step(3910); goto B3910 end;
  B3910:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3913:
    D.ResultWord(246);
    PC := 3918;
    D.Invoke(D.Target(9),1);
    Exit;
  B3918:
    D.ResultWord(209);
    PC := 3923;
    D.Invoke(D.Target(9),1);
    Exit;
  B3923:
    D.ReturnFrame();
    Exit;
  B3924:
    D.ResultWord(247);
    PC := 3929;
    D.Invoke(D.Target(9),1);
    Exit;
  B3929:
    D.ResultWord(209);
    PC := 3934;
    D.Invoke(D.Target(9),1);
    Exit;
  B3934:
    D.ReturnFrame();
    Exit;
  B3935:
    D.ResultWord(247);
    PC := 3940;
    D.Invoke(D.Target(9),1);
    Exit;
  B3940:
    D.ResultWord(209);
    PC := 3945;
    D.Invoke(D.Target(9),1);
    Exit;
  B3945:
    D.ResultWord(247);
    PC := 3950;
    D.Invoke(D.Target(9),1);
    Exit;
  B3950:
    D.ResultWord(211);
    PC := 3955;
    D.Invoke(D.Target(9),1);
    Exit;
  B3955:
    D.ReturnFrame();
    Exit;
  B3956:
    v1 := D.Argument();
    begin D.Step(3957); goto B3957 end;
  B3957:
    D.Trap('TRAP 69');
    Exit;
  B3960:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B3961, B3983, B3994, B4000, B4010, B4017, B4019, B4025, B4029, B4045, B4050, B4058, B4065, B4070, B4072, B4083, B4085, B4095, B4101, B4107, B4111, B4113, B4117, B4122, B4126, B4129, B4137, B4149, B4150, B4152, B4157, B4160, B4161, B4169, B4177, B4178, B4183, B4186;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3961: goto B3961;
      3983: goto B3983;
      3994: goto B3994;
      4000: goto B4000;
      4010: goto B4010;
      4017: goto B4017;
      4019: goto B4019;
      4025: goto B4025;
      4029: goto B4029;
      4045: goto B4045;
      4050: goto B4050;
      4058: goto B4058;
      4065: goto B4065;
      4070: goto B4070;
      4072: goto B4072;
      4083: goto B4083;
      4085: goto B4085;
      4095: goto B4095;
      4101: goto B4101;
      4107: goto B4107;
      4111: goto B4111;
      4113: goto B4113;
      4117: goto B4117;
      4122: goto B4122;
      4126: goto B4126;
      4129: goto B4129;
      4137: goto B4137;
      4149: goto B4149;
      4150: goto B4150;
      4152: goto B4152;
      4157: goto B4157;
      4160: goto B4160;
      4161: goto B4161;
      4169: goto B4169;
      4177: goto B4177;
      4178: goto B4178;
      4183: goto B4183;
      4186: goto B4186;
    else D.Trap('invalid continuation') end;
  B3961:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := Ord(v8 <> 15);
    if v9=0 then begin D.Step(3994); goto B3994 end else begin D.Step(3983); goto B3983 end;
  B3983:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3994;
    D.Enter(2,D.Frame^);
    Exit;
  B3994:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4000;
    D.Invoke(D.Target(14),19);
    Exit;
  B4000:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 31);
    D.Words[D.Check(D.Frame^+10)] := v4;
    if v4=0 then begin D.Step(4019); goto B4019 end else begin D.Step(4010); goto B4010 end;
  B4010:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4017;
    D.Invoke(D.Target(13),2);
    Exit;
  B4017:
    begin D.Step(4025); goto B4025 end;
  B4019:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4025;
    D.Invoke(D.Target(13),2);
    Exit;
  B4025:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4029;
    D.Invoke(D.Target(13),3);
    Exit;
  B4029:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(10),19);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),20);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4045;
    D.Enter(3,D.Frame^);
    Exit;
  B4045:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4050;
    D.Enter(3,D.Frame^);
    Exit;
  B4050:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(4095); goto B4095 end else begin D.Step(4058); goto B4058 end;
  B4058:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 < v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4070); goto B4070 end end else begin D.Step(4065); goto B4065 end;
  B4065:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(4070); goto B4070 end;
  B4070:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4085); goto B4085 end else begin D.Step(4072); goto B4072 end;
  B4072:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+11;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4083;
    D.Enter(2,D.Frame^);
    Exit;
  B4083:
    begin D.Step(4126); goto B4126 end;
  B4085:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    if Cardinal(v5)>31 then D.Trap('set element');
    v6 := LongInt(Cardinal(1) shl v5);
    D.Words[D.Check(Int64(v1)+1)] := v6;
    begin D.Step(4126); goto B4126 end;
  B4095:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4101;
    D.Invoke(D.Target(11),18);
    Exit;
  B4101:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if v2=0 then begin D.Step(4113); goto B4113 end else begin D.Step(4107); goto B4107 end;
  B4107:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4111;
    D.Invoke(D.Target(14),16);
    Exit;
  B4111:
    begin D.Step(4122); goto B4122 end;
  B4113:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(4122); goto B4122 end else begin D.Step(4117); goto B4117 end;
  B4117:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 4122;
    D.Invoke(D.Target(11),6);
    Exit;
  B4122:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4126;
    D.Invoke(D.Target(14),17);
    Exit;
  B4126:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4161); goto B4161 end else begin D.Step(4129); goto B4129 end;
  B4129:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(4150); goto B4150 end else begin D.Step(4137); goto B4137 end;
  B4137:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := -(1);
    v5 := v4 and not (v3);
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(5);
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4149;
    D.Invoke(D.Target(11),8);
    Exit;
  B4149:
    D.ReturnFrame();
    Exit;
  B4150:
    PC := 4152;
    D.Enter(25,D.Frame^);
    Exit;
  B4152:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(5);
    D.ResultWord(v1);
    PC := 4157;
    D.Invoke(D.Target(11),7);
    Exit;
  B4157:
    PC := 4160;
    D.Invoke(D.Target(11),11);
    Exit;
  B4160:
    D.ReturnFrame();
    Exit;
  B4161:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(4178); goto B4178 end else begin D.Step(4169); goto B4169 end;
  B4169:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4177;
    D.Invoke(D.Target(11),8);
    Exit;
  B4177:
    D.ReturnFrame();
    Exit;
  B4178:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(3);
    D.ResultWord(v1);
    PC := 4183;
    D.Invoke(D.Target(11),7);
    Exit;
  B4183:
    PC := 4186;
    D.Invoke(D.Target(11),11);
    Exit;
  B4186:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B4187, B4210, B4215, B4218, B4224, B4231, B4235, B4241, B4249, B4255, B4261, B4264, B4273, B4274, B4283, B4284, B4290, B4293, B4298, B4300, B4305, B4308, B4309, B4315, B4321, B4324, B4329, B4335, B4343, B4349, B4352, B4356, B4358, B4362, B4366, B4367, B4368, B4378;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4187: goto B4187;
      4210: goto B4210;
      4215: goto B4215;
      4218: goto B4218;
      4224: goto B4224;
      4231: goto B4231;
      4235: goto B4235;
      4241: goto B4241;
      4249: goto B4249;
      4255: goto B4255;
      4261: goto B4261;
      4264: goto B4264;
      4273: goto B4273;
      4274: goto B4274;
      4283: goto B4283;
      4284: goto B4284;
      4290: goto B4290;
      4293: goto B4293;
      4298: goto B4298;
      4300: goto B4300;
      4305: goto B4305;
      4308: goto B4308;
      4309: goto B4309;
      4315: goto B4315;
      4321: goto B4321;
      4324: goto B4324;
      4329: goto B4329;
      4335: goto B4335;
      4343: goto B4343;
      4349: goto B4349;
      4352: goto B4352;
      4356: goto B4356;
      4358: goto B4358;
      4362: goto B4362;
      4366: goto B4366;
      4367: goto B4367;
      4368: goto B4368;
      4378: goto B4378;
    else D.Trap('invalid continuation') end;
  B4187:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+56;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.ResultWord(v9);
    PC := 4210;
    D.Invoke(D.Target(10),15);
    Exit;
  B4210:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4367); goto B4367 end else begin D.Step(4215); goto B4215 end;
  B4215:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4224;
    D.Invoke(D.Target(14),19);
    Exit;
  B4224:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4231;
    D.Invoke(D.Target(14),10);
    Exit;
  B4231:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4235;
    D.Enter(3,D.Frame^);
    Exit;
  B4235:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(4249); goto B4249 end else begin D.Step(4241); goto B4241 end;
  B4241:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := 1;
    begin D.Step(4255); goto B4255 end;
  B4249:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4255;
    D.Invoke(D.Target(13),2);
    Exit;
  B4255:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(4284); goto B4284 end else begin D.Step(4261); goto B4261 end;
  B4261:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4274); goto B4274 end else begin D.Step(4264); goto B4264 end;
  B4264:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4273;
    D.Invoke(D.Target(11),8);
    Exit;
  B4273:
    D.ReturnFrame();
    Exit;
  B4274:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4283;
    D.Invoke(D.Target(11),8);
    Exit;
  B4283:
    D.ReturnFrame();
    Exit;
  B4284:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4290;
    D.Invoke(D.Target(11),18);
    Exit;
  B4290:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4300); goto B4300 end else begin D.Step(4293); goto B4293 end;
  B4293:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 4298;
    D.Invoke(D.Target(11),7);
    Exit;
  B4298:
    begin D.Step(4305); goto B4305 end;
  B4300:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 4305;
    D.Invoke(D.Target(11),7);
    Exit;
  B4305:
    PC := 4308;
    D.Invoke(D.Target(11),11);
    Exit;
  B4308:
    D.ReturnFrame();
    Exit;
  B4309:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4315;
    D.Invoke(D.Target(14),19);
    Exit;
  B4315:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(4324); goto B4324 end else begin D.Step(4321); goto B4321 end;
  B4321:
    PC := 4324;
    D.Invoke(D.Target(11),12);
    Exit;
  B4324:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4329;
    D.Invoke(D.Target(11),18);
    Exit;
  B4329:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(4343); goto B4343 end else begin D.Step(4335); goto B4335 end;
  B4335:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := 1;
    begin D.Step(4349); goto B4349 end;
  B4343:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4349;
    D.Invoke(D.Target(13),2);
    Exit;
  B4349:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4358); goto B4358 end else begin D.Step(4352); goto B4352 end;
  B4352:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4356;
    D.Invoke(D.Target(11),23);
    Exit;
  B4356:
    begin D.Step(4362); goto B4362 end;
  B4358:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4362;
    D.Invoke(D.Target(11),22);
    Exit;
  B4362:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4366;
    D.Invoke(D.Target(11),19);
    Exit;
  B4366:
    D.ReturnFrame();
    Exit;
  B4367:
    v1 := D.Argument();
    begin D.Step(4368); goto B4368 end;
  B4368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4378;
    D.Enter(2,D.Frame^);
    Exit;
  B4378:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B4379, B4391, B4394, B4395, B4402, B4406, B4407, B4413, B4418, B4421, B4426, B4431, B4436, B4441;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4379: goto B4379;
      4391: goto B4391;
      4394: goto B4394;
      4395: goto B4395;
      4402: goto B4402;
      4406: goto B4406;
      4407: goto B4407;
      4413: goto B4413;
      4418: goto B4418;
      4421: goto B4421;
      4426: goto B4426;
      4431: goto B4431;
      4436: goto B4436;
      4441: goto B4441;
    else D.Trap('invalid continuation') end;
  B4379:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(4395); goto B4395 end else begin D.Step(4391); goto B4391 end;
  B4391:
    D.ResultWord(71);
    PC := 4394;
    D.Enter(8,D.Frame^);
    Exit;
  B4394:
    D.ReturnFrame();
    Exit;
  B4395:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(4407); goto B4407 end else begin D.Step(4402); goto B4402 end;
  B4402:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.ResultWord(v3);
    PC := 4406;
    D.Enter(8,D.Frame^);
    Exit;
  B4406:
    D.ReturnFrame();
    Exit;
  B4407:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4413;
    D.Invoke(D.Target(13),2);
    Exit;
  B4413:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4418;
    D.Invoke(D.Target(11),18);
    Exit;
  B4418:
    PC := 4421;
    D.Invoke(D.Target(11),14);
    Exit;
  B4421:
    D.ResultWord(180);
    PC := 4426;
    D.Invoke(D.Target(9),1);
    Exit;
  B4426:
    D.ResultWord(76);
    PC := 4431;
    D.Invoke(D.Target(9),1);
    Exit;
  B4431:
    D.ResultWord(205);
    PC := 4436;
    D.Invoke(D.Target(9),1);
    Exit;
  B4436:
    D.ResultWord(33);
    PC := 4441;
    D.Invoke(D.Target(9),1);
    Exit;
  B4441:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B4442, B4455, B4459, B4467, B4471, B4477, B4480, B4482, B4489, B4493, B4495, B4501, B4506, B4509, B4514, B4519, B4524, B4529, B4538;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4442: goto B4442;
      4455: goto B4455;
      4459: goto B4459;
      4467: goto B4467;
      4471: goto B4471;
      4477: goto B4477;
      4480: goto B4480;
      4482: goto B4482;
      4489: goto B4489;
      4493: goto B4493;
      4495: goto B4495;
      4501: goto B4501;
      4506: goto B4506;
      4509: goto B4509;
      4514: goto B4514;
      4519: goto B4519;
      4524: goto B4524;
      4529: goto B4529;
      4538: goto B4538;
    else D.Trap('invalid continuation') end;
  B4442:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v2;
    PC := 4455;
    D.Invoke(D.Target(8),1);
    Exit;
  B4455:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 4459;
    D.Invoke(D.Target(8),1);
    Exit;
  B4459:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4467;
    D.Invoke(D.Target(13),1);
    Exit;
  B4467:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4471;
    D.Invoke(D.Target(8),3);
    Exit;
  B4471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(4482); goto B4482 end else begin D.Step(4477); goto B4477 end;
  B4477:
    D.ResultWord(72);
    PC := 4480;
    D.Enter(8,D.Frame^);
    Exit;
  B4480:
    begin D.Step(4529); goto B4529 end;
  B4482:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(4495); goto B4495 end else begin D.Step(4489); goto B4489 end;
  B4489:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.ResultWord(v3);
    PC := 4493;
    D.Enter(8,D.Frame^);
    Exit;
  B4493:
    begin D.Step(4529); goto B4529 end;
  B4495:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4501;
    D.Invoke(D.Target(13),2);
    Exit;
  B4501:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4506;
    D.Invoke(D.Target(11),18);
    Exit;
  B4506:
    PC := 4509;
    D.Invoke(D.Target(11),14);
    Exit;
  B4509:
    D.ResultWord(180);
    PC := 4514;
    D.Invoke(D.Target(9),1);
    Exit;
  B4514:
    D.ResultWord(76);
    PC := 4519;
    D.Invoke(D.Target(9),1);
    Exit;
  B4519:
    D.ResultWord(205);
    PC := 4524;
    D.Invoke(D.Target(9),1);
    Exit;
  B4524:
    D.ResultWord(33);
    PC := 4529;
    D.Invoke(D.Target(9),1);
    Exit;
  B4529:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 4538;
    D.Invoke(D.Target(8),3);
    Exit;
  B4538:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B4539, B4554, B4560, B4567, B4571, B4572, B4582, B4583, B4588, B4594, B4599, B4605, B4607, B4611, B4622, B4642;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4539: goto B4539;
      4554: goto B4554;
      4560: goto B4560;
      4567: goto B4567;
      4571: goto B4571;
      4572: goto B4572;
      4582: goto B4582;
      4583: goto B4583;
      4588: goto B4588;
      4594: goto B4594;
      4599: goto B4599;
      4605: goto B4605;
      4607: goto B4607;
      4611: goto B4611;
      4622: goto B4622;
      4642: goto B4642;
    else D.Trap('invalid continuation') end;
  B4539:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 = 3);
    if v6=0 then begin D.Step(4583); goto B4583 end else begin D.Step(4554); goto B4554 end;
  B4554:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(4583); goto B4583 end else begin D.Step(4560); goto B4560 end;
  B4560:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(4572); goto B4572 end else begin D.Step(4567); goto B4567 end;
  B4567:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 4571;
    D.Enter(16,D.Frame^);
    Exit;
  B4571:
    D.ReturnFrame();
    Exit;
  B4572:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+64;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4582;
    D.Enter(2,D.Frame^);
    Exit;
  B4582:
    D.ReturnFrame();
    Exit;
  B4583:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4588;
    D.Invoke(D.Target(13),2);
    Exit;
  B4588:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(4607); goto B4607 end else begin D.Step(4594); goto B4594 end;
  B4594:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4599;
    D.Invoke(D.Target(14),2);
    Exit;
  B4599:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 4605;
    D.Invoke(D.Target(11),20);
    Exit;
  B4605:
    begin D.Step(4611); goto B4611 end;
  B4607:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,4);
    begin D.Step(4611); goto B4611 end;
  B4611:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4622;
    D.Invoke(D.Target(11),3);
    Exit;
  B4622:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(24);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+0)] := 255;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 4642;
    D.Invoke(D.Target(11),4);
    Exit;
  B4642:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B4645, B4656, B4665, B4675, B4681, B4685, B4689, B4707, B4729, B4732, B4742, B4748, B4753, B4755, B4763, B4771, B4776, B4780;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4645: goto B4645;
      4656: goto B4656;
      4665: goto B4665;
      4675: goto B4675;
      4681: goto B4681;
      4685: goto B4685;
      4689: goto B4689;
      4707: goto B4707;
      4729: goto B4729;
      4732: goto B4732;
      4742: goto B4742;
      4748: goto B4748;
      4753: goto B4753;
      4755: goto B4755;
      4763: goto B4763;
      4771: goto B4771;
      4776: goto B4776;
      4780: goto B4780;
    else D.Trap('invalid continuation') end;
  B4645:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=0 then begin D.Step(4685); goto B4685 end else begin D.Step(4656); goto B4656 end;
  B4656:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 4665;
    D.Invoke(D.Target(14),1);
    Exit;
  B4665:
    v1 := D.Words[D.Global(6)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4675;
    D.Invoke(D.Target(11),20);
    Exit;
  B4675:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4685); goto B4685 end else begin D.Step(4681); goto B4681 end;
  B4681:
    v1 := D.ExternalAddress(D.Target(11),4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4685); goto B4685 end;
  B4685:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4689;
    D.Invoke(D.Target(11),21);
    Exit;
  B4689:
    v1 := D.ExternalWord(D.Target(11),5);
    v2 := D.ExternalWord(D.Target(11),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    if (v4<0) or (v4>2) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v4;
    PC := 4707;
    D.Invoke(D.Target(11),13);
    Exit;
  B4707:
    v1 := D.ExternalWord(D.Target(11),5);
    v2 := D.ExternalWord(D.Target(11),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    v5 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v5)+1)] := 4;
    v6 := D.Words[D.Global(6)];
    D.ResultWord(v6);
    PC := 4729;
    D.Invoke(D.Target(11),22);
    Exit;
  B4729:
    PC := 4732;
    D.Invoke(D.Target(11),13);
    Exit;
  B4732:
    v1 := D.ExternalAddress(D.Target(11),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(4755); goto B4755 end else begin D.Step(4742); goto B4742 end;
  B4742:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4748;
    D.Invoke(D.Target(13),2);
    Exit;
  B4748:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4753;
    D.Invoke(D.Target(11),24);
    Exit;
  B4753:
    begin D.Step(4763); goto B4763 end;
  B4755:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 4763;
    D.Invoke(D.Target(11),24);
    Exit;
  B4763:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4771;
    D.Invoke(D.Target(14),10);
    Exit;
  B4771:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4776;
    D.Invoke(D.Target(11),24);
    Exit;
  B4776:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4780;
    D.Enter(30,D.Frame^);
    Exit;
  B4780:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B4781, B4796, B4802, B4804, B4810, B4815, B4823, B4828, B4832, B4833, B4839, B4845, B4847, B4853, B4859, B4866, B4871, B4873, B4882, B4888, B4892, B4897, B4907, B4908, B4913, B4914, B4925;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4781: goto B4781;
      4796: goto B4796;
      4802: goto B4802;
      4804: goto B4804;
      4810: goto B4810;
      4815: goto B4815;
      4823: goto B4823;
      4828: goto B4828;
      4832: goto B4832;
      4833: goto B4833;
      4839: goto B4839;
      4845: goto B4845;
      4847: goto B4847;
      4853: goto B4853;
      4859: goto B4859;
      4866: goto B4866;
      4871: goto B4871;
      4873: goto B4873;
      4882: goto B4882;
      4888: goto B4888;
      4892: goto B4892;
      4897: goto B4897;
      4907: goto B4907;
      4908: goto B4908;
      4913: goto B4913;
      4914: goto B4914;
      4925: goto B4925;
    else D.Trap('invalid continuation') end;
  B4781:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(4833); goto B4833 end else begin D.Step(4796); goto B4796 end;
  B4796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4802;
    D.Invoke(D.Target(10),10);
    Exit;
  B4802:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4833); goto B4833 end else begin D.Step(4804); goto B4804 end;
  B4804:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4810;
    D.Invoke(D.Target(14),12);
    Exit;
  B4810:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4815;
    D.Invoke(D.Target(11),24);
    Exit;
  B4815:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4823;
    D.Invoke(D.Target(14),10);
    Exit;
  B4823:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4828;
    D.Invoke(D.Target(11),24);
    Exit;
  B4828:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4832;
    D.Enter(30,D.Frame^);
    Exit;
  B4832:
    D.ReturnFrame();
    Exit;
  B4833:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(4914); goto B4914 end else begin D.Step(4839); goto B4839 end;
  B4839:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4845;
    D.Invoke(D.Target(10),8);
    Exit;
  B4845:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4914); goto B4914 end else begin D.Step(4847); goto B4847 end;
  B4847:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4853;
    D.Invoke(D.Target(14),18);
    Exit;
  B4853:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4871); goto B4871 end end else begin D.Step(4859); goto B4859 end;
  B4859:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(4908); goto B4908 end else begin D.Step(4866); goto B4866 end;
  B4866:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3 <= 0);
    D.ResultWord(v4);
    begin D.Step(4871); goto B4871 end;
  B4871:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4908); goto B4908 end else begin D.Step(4873); goto B4873 end;
  B4873:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 4882;
    D.Invoke(D.Target(11),20);
    Exit;
  B4882:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4892); goto B4892 end else begin D.Step(4888); goto B4888 end;
  B4888:
    v1 := D.ExternalAddress(D.Target(11),4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4892); goto B4892 end;
  B4892:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4897;
    D.Invoke(D.Target(14),1);
    Exit;
  B4897:
    v1 := D.Words[D.Global(6)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4907;
    D.Invoke(D.Target(11),20);
    Exit;
  B4907:
    D.ReturnFrame();
    Exit;
  B4908:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4913;
    D.Enter(31,D.Frame^);
    Exit;
  B4913:
    D.ReturnFrame();
    Exit;
  B4914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+69;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4925;
    D.Enter(2,D.Frame^);
    Exit;
  B4925:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B4926, B4938, B4944, B4946, B4952, B4957, B4958, B4969;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4926: goto B4926;
      4938: goto B4938;
      4944: goto B4944;
      4946: goto B4946;
      4952: goto B4952;
      4957: goto B4957;
      4958: goto B4958;
      4969: goto B4969;
    else D.Trap('invalid continuation') end;
  B4926:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(4958); goto B4958 end else begin D.Step(4938); goto B4938 end;
  B4938:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4944;
    D.Invoke(D.Target(10),8);
    Exit;
  B4944:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4958); goto B4958 end else begin D.Step(4946); goto B4946 end;
  B4946:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4952;
    D.Invoke(D.Target(14),18);
    Exit;
  B4952:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4957;
    D.Enter(31,D.Frame^);
    Exit;
  B4957:
    D.ReturnFrame();
    Exit;
  B4958:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+76;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4969;
    D.Enter(2,D.Frame^);
    Exit;
  B4969:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B4970, B4982, B4988, B4990, B4996, B5001, B5009, B5014, B5018, B5019, B5025, B5031, B5033, B5039, B5044, B5045, B5056;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4970: goto B4970;
      4982: goto B4982;
      4988: goto B4988;
      4990: goto B4990;
      4996: goto B4996;
      5001: goto B5001;
      5009: goto B5009;
      5014: goto B5014;
      5018: goto B5018;
      5019: goto B5019;
      5025: goto B5025;
      5031: goto B5031;
      5033: goto B5033;
      5039: goto B5039;
      5044: goto B5044;
      5045: goto B5045;
      5056: goto B5056;
    else D.Trap('invalid continuation') end;
  B4970:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(5019); goto B5019 end else begin D.Step(4982); goto B4982 end;
  B4982:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4988;
    D.Invoke(D.Target(10),10);
    Exit;
  B4988:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5019); goto B5019 end else begin D.Step(4990); goto B4990 end;
  B4990:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4996;
    D.Invoke(D.Target(14),12);
    Exit;
  B4996:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5001;
    D.Invoke(D.Target(11),24);
    Exit;
  B5001:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5009;
    D.Invoke(D.Target(14),10);
    Exit;
  B5009:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5014;
    D.Invoke(D.Target(11),24);
    Exit;
  B5014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5018;
    D.Enter(30,D.Frame^);
    Exit;
  B5018:
    D.ReturnFrame();
    Exit;
  B5019:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(5045); goto B5045 end else begin D.Step(5025); goto B5025 end;
  B5025:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 5031;
    D.Invoke(D.Target(10),8);
    Exit;
  B5031:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5045); goto B5045 end else begin D.Step(5033); goto B5033 end;
  B5033:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5039;
    D.Invoke(D.Target(14),18);
    Exit;
  B5039:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5044;
    D.Enter(31,D.Frame^);
    Exit;
  B5044:
    D.ReturnFrame();
    Exit;
  B5045:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+83;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5056;
    D.Enter(2,D.Frame^);
    Exit;
  B5056:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B5057, B5077, B5080, B5082, B5084, B5096, B5099, B5104, B5106, B5111, B5117, B5122, B5124, B5126, B5129, B5134, B5136, B5141, B5146, B5149, B5151, B5156, B5158, B5160, B5165, B5168, B5170, B5173, B5175, B5178, B5180, B5185, B5189, B5191, B5196, B5200, B5202, B5207, B5210, B5212, B5217, B5221, B5223, B5228, B5232, B5234, B5239, B5242, B5244, B5249, B5252, B5254, B5257, B5259, B5262, B5264, B5267, B5269, B5270, B5280, B5285, B5295, B5300, B5310;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5057: goto B5057;
      5077: goto B5077;
      5080: goto B5080;
      5082: goto B5082;
      5084: goto B5084;
      5096: goto B5096;
      5099: goto B5099;
      5104: goto B5104;
      5106: goto B5106;
      5111: goto B5111;
      5117: goto B5117;
      5122: goto B5122;
      5124: goto B5124;
      5126: goto B5126;
      5129: goto B5129;
      5134: goto B5134;
      5136: goto B5136;
      5141: goto B5141;
      5146: goto B5146;
      5149: goto B5149;
      5151: goto B5151;
      5156: goto B5156;
      5158: goto B5158;
      5160: goto B5160;
      5165: goto B5165;
      5168: goto B5168;
      5170: goto B5170;
      5173: goto B5173;
      5175: goto B5175;
      5178: goto B5178;
      5180: goto B5180;
      5185: goto B5185;
      5189: goto B5189;
      5191: goto B5191;
      5196: goto B5196;
      5200: goto B5200;
      5202: goto B5202;
      5207: goto B5207;
      5210: goto B5210;
      5212: goto B5212;
      5217: goto B5217;
      5221: goto B5221;
      5223: goto B5223;
      5228: goto B5228;
      5232: goto B5232;
      5234: goto B5234;
      5239: goto B5239;
      5242: goto B5242;
      5244: goto B5244;
      5249: goto B5249;
      5252: goto B5252;
      5254: goto B5254;
      5257: goto B5257;
      5259: goto B5259;
      5262: goto B5262;
      5264: goto B5264;
      5267: goto B5267;
      5269: goto B5269;
      5270: goto B5270;
      5280: goto B5280;
      5285: goto B5285;
      5295: goto B5295;
      5300: goto B5300;
      5310: goto B5310;
    else D.Trap('invalid continuation') end;
  B5057:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+90;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Global(2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (4));
    v8 := Ord((v7>=0) and (v7<=88));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(5269); goto B5269 end else begin D.Step(5077); goto B5077 end;
  B5077:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5080:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5082;
    D.Enter(9,D.Frame^);
    Exit;
  B5082:
    begin D.Step(5280); goto B5280 end;
  B5084:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (6));
    D.Words[D.Global(4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+6)] := 2147483520;
    begin D.Step(5280); goto B5280 end;
  B5096:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5099); goto B5099 end;
  B5099:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5280); goto B5280 end else begin D.Step(5104); goto B5104 end;
  B5104:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5106;
    D.Enter(4,D.Frame^);
    Exit;
  B5106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5099); goto B5099 end;
  B5111:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+6)] := v3;
    begin D.Step(5280); goto B5280 end;
  B5117:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5122;
    D.Invoke(D.Target(8),5);
    Exit;
  B5122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5124;
    D.Enter(13,D.Frame^);
    Exit;
  B5124:
    begin D.Step(5280); goto B5280 end;
  B5126:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5129); goto B5129 end;
  B5129:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5280); goto B5280 end else begin D.Step(5134); goto B5134 end;
  B5134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5136;
    D.Enter(4,D.Frame^);
    Exit;
  B5136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5129); goto B5129 end;
  B5141:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5146;
    D.Invoke(D.Target(8),5);
    Exit;
  B5146:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5149;
    D.Enter(17,D.Frame^);
    Exit;
  B5149:
    begin D.Step(5280); goto B5280 end;
  B5151:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5156;
    D.Invoke(D.Target(8),5);
    Exit;
  B5156:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5158;
    D.Enter(11,D.Frame^);
    Exit;
  B5158:
    begin D.Step(5280); goto B5280 end;
  B5160:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5165;
    D.Invoke(D.Target(8),5);
    Exit;
  B5165:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5168;
    D.Enter(18,D.Frame^);
    Exit;
  B5168:
    begin D.Step(5280); goto B5280 end;
  B5170:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5173;
    D.Enter(20,D.Frame^);
    Exit;
  B5173:
    begin D.Step(5280); goto B5280 end;
  B5175:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5178;
    D.Enter(21,D.Frame^);
    Exit;
  B5178:
    begin D.Step(5280); goto B5280 end;
  B5180:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5185;
    D.Invoke(D.Target(8),5);
    Exit;
  B5185:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 5189;
    D.Enter(27,D.Frame^);
    Exit;
  B5189:
    begin D.Step(5280); goto B5280 end;
  B5191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5196;
    D.Invoke(D.Target(8),5);
    Exit;
  B5196:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 5200;
    D.Enter(27,D.Frame^);
    Exit;
  B5200:
    begin D.Step(5280); goto B5280 end;
  B5202:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5207;
    D.Invoke(D.Target(8),5);
    Exit;
  B5207:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5210;
    D.Enter(22,D.Frame^);
    Exit;
  B5210:
    begin D.Step(5280); goto B5280 end;
  B5212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5217;
    D.Invoke(D.Target(8),5);
    Exit;
  B5217:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 5221;
    D.Enter(26,D.Frame^);
    Exit;
  B5221:
    begin D.Step(5280); goto B5280 end;
  B5223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5228;
    D.Invoke(D.Target(8),5);
    Exit;
  B5228:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 5232;
    D.Enter(26,D.Frame^);
    Exit;
  B5232:
    begin D.Step(5280); goto B5280 end;
  B5234:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5239;
    D.Invoke(D.Target(8),5);
    Exit;
  B5239:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5242;
    D.Enter(28,D.Frame^);
    Exit;
  B5242:
    begin D.Step(5280); goto B5280 end;
  B5244:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5249;
    D.Invoke(D.Target(8),5);
    Exit;
  B5249:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5252;
    D.Enter(29,D.Frame^);
    Exit;
  B5252:
    begin D.Step(5280); goto B5280 end;
  B5254:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5257;
    D.Enter(32,D.Frame^);
    Exit;
  B5257:
    begin D.Step(5280); goto B5280 end;
  B5259:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5262;
    D.Enter(33,D.Frame^);
    Exit;
  B5262:
    begin D.Step(5280); goto B5280 end;
  B5264:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5267;
    D.Enter(34,D.Frame^);
    Exit;
  B5267:
    begin D.Step(5280); goto B5280 end;
  B5269:
    v1 := D.Argument();
    begin D.Step(5270); goto B5270 end;
  B5270:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5280;
    D.Enter(2,D.Frame^);
    Exit;
  B5280:
    v1 := D.ExternalWord(D.Target(11),4);
    if v1=0 then begin D.Step(5295); goto B5295 end else begin D.Step(5285); goto B5285 end;
  B5285:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5295;
    D.Enter(2,D.Frame^);
    Exit;
  B5295:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=0 then begin D.Step(5310); goto B5310 end else begin D.Step(5300); goto B5300 end;
  B5300:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5310;
    D.Enter(2,D.Frame^);
    Exit;
  B5310:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B5311, B5317, B5322, B5327, B5332, B5337, B5341, B5345, B5351, B5355, B5359, B5364, B5369, B5373, B5378, B5383, B5388, B5392, B5396, B5401, B5414, B5417, B5459, B5469, B5472, B5477, B5482, B5487, B5496, B5497, B5514, B5519, B5524, B5529, B5534, B5538, B5543, B5548, B5553, B5557, B5563, B5567, B5572, B5577, B5582;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      5311: goto B5311;
      5317: goto B5317;
      5322: goto B5322;
      5327: goto B5327;
      5332: goto B5332;
      5337: goto B5337;
      5341: goto B5341;
      5345: goto B5345;
      5351: goto B5351;
      5355: goto B5355;
      5359: goto B5359;
      5364: goto B5364;
      5369: goto B5369;
      5373: goto B5373;
      5378: goto B5378;
      5383: goto B5383;
      5388: goto B5388;
      5392: goto B5392;
      5396: goto B5396;
      5401: goto B5401;
      5414: goto B5414;
      5417: goto B5417;
      5459: goto B5459;
      5469: goto B5469;
      5472: goto B5472;
      5477: goto B5477;
      5482: goto B5482;
      5487: goto B5487;
      5496: goto B5496;
      5497: goto B5497;
      5514: goto B5514;
      5519: goto B5519;
      5524: goto B5524;
      5529: goto B5529;
      5534: goto B5534;
      5538: goto B5538;
      5543: goto B5543;
      5548: goto B5548;
      5553: goto B5553;
      5557: goto B5557;
      5563: goto B5563;
      5567: goto B5567;
      5572: goto B5572;
      5577: goto B5577;
      5582: goto B5582;
    else D.Trap('invalid continuation') end;
  B5311:
    D.Reserve(5);
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5497); goto B5497 end else begin D.Step(5317); goto B5317 end;
  B5317:
    D.ResultWord(30);
    PC := 5322;
    D.Invoke(D.Target(9),1);
    Exit;
  B5322:
    D.ResultWord(46);
    PC := 5327;
    D.Invoke(D.Target(9),1);
    Exit;
  B5327:
    D.ResultWord(142);
    PC := 5332;
    D.Invoke(D.Target(9),1);
    Exit;
  B5332:
    D.ResultWord(30);
    PC := 5337;
    D.Invoke(D.Target(9),1);
    Exit;
  B5337:
    D.ResultWord(0);
    PC := 5341;
    D.Invoke(D.Target(9),2);
    Exit;
  B5341:
    D.ResultWord(1);
    PC := 5345;
    D.Invoke(D.Target(10),4);
    Exit;
  B5345:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(246);
    PC := 5351;
    D.Invoke(D.Target(9),1);
    Exit;
  B5351:
    D.ResultWord(6);
    PC := 5355;
    D.Invoke(D.Target(9),1);
    Exit;
  B5355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5359;
    D.Invoke(D.Target(9),2);
    Exit;
  B5359:
    D.ResultWord(255);
    PC := 5364;
    D.Invoke(D.Target(9),1);
    Exit;
  B5364:
    D.ResultWord(116);
    PC := 5369;
    D.Invoke(D.Target(9),1);
    Exit;
  B5369:
    D.ResultWord(2);
    PC := 5373;
    D.Invoke(D.Target(9),1);
    Exit;
  B5373:
    D.ResultWord(31);
    PC := 5378;
    D.Invoke(D.Target(9),1);
    Exit;
  B5378:
    D.ResultWord(203);
    PC := 5383;
    D.Invoke(D.Target(9),1);
    Exit;
  B5383:
    D.ResultWord(198);
    PC := 5388;
    D.Invoke(D.Target(9),1);
    Exit;
  B5388:
    D.ResultWord(6);
    PC := 5392;
    D.Invoke(D.Target(9),1);
    Exit;
  B5392:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5396;
    D.Invoke(D.Target(9),2);
    Exit;
  B5396:
    D.ResultWord(255);
    PC := 5401;
    D.Invoke(D.Target(9),1);
    Exit;
  B5401:
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.ExternalWord(D.Target(10),23);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(5582); goto B5582 end else begin D.Step(5414); goto B5414 end;
  B5414:
    PC := 5417;
    D.Invoke(D.Target(10),2);
    Exit;
  B5417:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(10),13);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(10),14);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.ExternalWord(D.Target(10),17);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.ExternalWord(D.Target(10),18);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(Int64(v2)+(v3))] := v8;
    v9 := D.ExternalWord(D.Target(10),11);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.ExternalWord(D.Target(10),12);
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := D.Check(Int64(v9)+Int64(v10)*7);
    D.Words[D.Check(D.Frame^+8)] := v12;
    D.Words[D.Check(Int64(v12)+5)] := 1;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v13)+0)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v15);
    D.SaveValues();
    D.ResultWord(4);
    PC := 5459;
    D.Invoke(D.Target(10),4);
    Exit;
  B5459:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 > 65532);
    if v6=0 then begin D.Step(5472); goto B5472 end else begin D.Step(5469); goto B5469 end;
  B5469:
    D.Trap('TRAP 72');
    Exit;
  B5472:
    D.ResultWord(255);
    PC := 5477;
    D.Invoke(D.Target(9),1);
    Exit;
  B5477:
    D.ResultWord(30);
    PC := 5482;
    D.Invoke(D.Target(9),1);
    Exit;
  B5482:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5487;
    D.Invoke(D.Target(9),2);
    Exit;
  B5487:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5414); goto B5414 end else begin D.Step(5496); goto B5496 end;
  B5496:
    D.ReturnFrame();
    Exit;
  B5497:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v1)+Int64(v4)*7);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if v7=0 then begin D.Step(5538); goto B5538 end else begin D.Step(5514); goto B5514 end;
  B5514:
    D.ResultWord(30);
    PC := 5519;
    D.Invoke(D.Target(9),1);
    Exit;
  B5519:
    D.ResultWord(46);
    PC := 5524;
    D.Invoke(D.Target(9),1);
    Exit;
  B5524:
    D.ResultWord(142);
    PC := 5529;
    D.Invoke(D.Target(9),1);
    Exit;
  B5529:
    D.ResultWord(30);
    PC := 5534;
    D.Invoke(D.Target(9),1);
    Exit;
  B5534:
    D.ResultWord(0);
    PC := 5538;
    D.Invoke(D.Target(9),2);
    Exit;
  B5538:
    D.ResultWord(85);
    PC := 5543;
    D.Invoke(D.Target(9),1);
    Exit;
  B5543:
    D.ResultWord(139);
    PC := 5548;
    D.Invoke(D.Target(9),1);
    Exit;
  B5548:
    D.ResultWord(236);
    PC := 5553;
    D.Invoke(D.Target(9),1);
    Exit;
  B5553:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(5582); goto B5582 end else begin D.Step(5557); goto B5557 end;
  B5557:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(5567); goto B5567 end else begin D.Step(5563); goto B5563 end;
  B5563:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(5567); goto B5567 end;
  B5567:
    D.ResultWord(129);
    PC := 5572;
    D.Invoke(D.Target(9),1);
    Exit;
  B5572:
    D.ResultWord(236);
    PC := 5577;
    D.Invoke(D.Target(9),1);
    Exit;
  B5577:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5582;
    D.Invoke(D.Target(9),2);
    Exit;
  B5582:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B5583, B5589, B5594, B5599, B5604, B5608, B5613, B5618, B5622, B5627, B5632, B5637, B5642, B5647, B5653, B5658, B5663, B5669, B5674, B5679, B5684, B5689, B5694, B5699, B5704, B5709;
  var v1, v2: LongInt;
  begin
    case PC of
      5583: goto B5583;
      5589: goto B5589;
      5594: goto B5594;
      5599: goto B5599;
      5604: goto B5604;
      5608: goto B5608;
      5613: goto B5613;
      5618: goto B5618;
      5622: goto B5622;
      5627: goto B5627;
      5632: goto B5632;
      5637: goto B5637;
      5642: goto B5642;
      5647: goto B5647;
      5653: goto B5653;
      5658: goto B5658;
      5663: goto B5663;
      5669: goto B5669;
      5674: goto B5674;
      5679: goto B5679;
      5684: goto B5684;
      5689: goto B5689;
      5694: goto B5694;
      5699: goto B5699;
      5704: goto B5704;
      5709: goto B5709;
    else D.Trap('invalid continuation') end;
  B5583:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(43);
    PC := 5589;
    D.Invoke(D.Target(9),1);
    Exit;
  B5589:
    D.ResultWord(225);
    PC := 5594;
    D.Invoke(D.Target(9),1);
    Exit;
  B5594:
    D.ResultWord(139);
    PC := 5599;
    D.Invoke(D.Target(9),1);
    Exit;
  B5599:
    D.ResultWord(182);
    PC := 5604;
    D.Invoke(D.Target(9),1);
    Exit;
  B5604:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5608;
    D.Invoke(D.Target(9),2);
    Exit;
  B5608:
    D.ResultWord(137);
    PC := 5613;
    D.Invoke(D.Target(9),1);
    Exit;
  B5613:
    D.ResultWord(166);
    PC := 5618;
    D.Invoke(D.Target(9),1);
    Exit;
  B5618:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5622;
    D.Invoke(D.Target(9),2);
    Exit;
  B5622:
    D.ResultWord(139);
    PC := 5627;
    D.Invoke(D.Target(9),1);
    Exit;
  B5627:
    D.ResultWord(252);
    PC := 5632;
    D.Invoke(D.Target(9),1);
    Exit;
  B5632:
    D.ResultWord(30);
    PC := 5637;
    D.Invoke(D.Target(9),1);
    Exit;
  B5637:
    D.ResultWord(142);
    PC := 5642;
    D.Invoke(D.Target(9),1);
    Exit;
  B5642:
    D.ResultWord(158);
    PC := 5647;
    D.Invoke(D.Target(9),1);
    Exit;
  B5647:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 5653;
    D.Invoke(D.Target(9),2);
    Exit;
  B5653:
    D.ResultWord(140);
    PC := 5658;
    D.Invoke(D.Target(9),1);
    Exit;
  B5658:
    D.ResultWord(150);
    PC := 5663;
    D.Invoke(D.Target(9),1);
    Exit;
  B5663:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 5669;
    D.Invoke(D.Target(9),2);
    Exit;
  B5669:
    D.ResultWord(140);
    PC := 5674;
    D.Invoke(D.Target(9),1);
    Exit;
  B5674:
    D.ResultWord(211);
    PC := 5679;
    D.Invoke(D.Target(9),1);
    Exit;
  B5679:
    D.ResultWord(142);
    PC := 5684;
    D.Invoke(D.Target(9),1);
    Exit;
  B5684:
    D.ResultWord(195);
    PC := 5689;
    D.Invoke(D.Target(9),1);
    Exit;
  B5689:
    D.ResultWord(252);
    PC := 5694;
    D.Invoke(D.Target(9),1);
    Exit;
  B5694:
    D.ResultWord(243);
    PC := 5699;
    D.Invoke(D.Target(9),1);
    Exit;
  B5699:
    D.ResultWord(164);
    PC := 5704;
    D.Invoke(D.Target(9),1);
    Exit;
  B5704:
    D.ResultWord(31);
    PC := 5709;
    D.Invoke(D.Target(9),1);
    Exit;
  B5709:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B5710, B5723, B5724, B5729, B5735, B5741, B5743, B5746, B5754, B5764, B5766, B5774, B5782, B5786, B5788, B5805, B5808, B5828, B5834, B5840, B5843, B5849, B5854, B5858, B5862, B5867, B5873, B5878, B5883, B5888, B5893, B5898, B5903, B5905, B5910, B5914, B5918, B5923, B5929, B5932, B5934, B5951, B5966, B5969, B5989, B5994, B6000, B6003, B6008, B6013, B6016, B6022;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5710: goto B5710;
      5723: goto B5723;
      5724: goto B5724;
      5729: goto B5729;
      5735: goto B5735;
      5741: goto B5741;
      5743: goto B5743;
      5746: goto B5746;
      5754: goto B5754;
      5764: goto B5764;
      5766: goto B5766;
      5774: goto B5774;
      5782: goto B5782;
      5786: goto B5786;
      5788: goto B5788;
      5805: goto B5805;
      5808: goto B5808;
      5828: goto B5828;
      5834: goto B5834;
      5840: goto B5840;
      5843: goto B5843;
      5849: goto B5849;
      5854: goto B5854;
      5858: goto B5858;
      5862: goto B5862;
      5867: goto B5867;
      5873: goto B5873;
      5878: goto B5878;
      5883: goto B5883;
      5888: goto B5888;
      5893: goto B5893;
      5898: goto B5898;
      5903: goto B5903;
      5905: goto B5905;
      5910: goto B5910;
      5914: goto B5914;
      5918: goto B5918;
      5923: goto B5923;
      5929: goto B5929;
      5932: goto B5932;
      5934: goto B5934;
      5951: goto B5951;
      5966: goto B5966;
      5969: goto B5969;
      5989: goto B5989;
      5994: goto B5994;
      6000: goto B6000;
      6003: goto B6003;
      6008: goto B6008;
      6013: goto B6013;
      6016: goto B6016;
      6022: goto B6022;
    else D.Trap('invalid continuation') end;
  B5710:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5724); goto B5724 end else begin D.Step(5723); goto B5723 end;
  B5723:
    D.ReturnFrame();
    Exit;
  B5724:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(5729); goto B5729 end;
  B5729:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6022); goto B6022 end else begin D.Step(5735); goto B5735 end;
  B5735:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 6);
    if v3=0 then begin D.Step(5746); goto B5746 end else begin D.Step(5741); goto B5741 end;
  B5741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5743;
    D.Enter(4,D.Frame^);
    Exit;
  B5743:
    begin D.Step(6016); goto B6016 end;
  B5746:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(5766); goto B5766 end else begin D.Step(5754); goto B5754 end;
  B5754:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5764;
    D.Enter(2,D.Frame^);
    Exit;
  B5764:
    begin D.Step(6016); goto B6016 end;
  B5766:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 27);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6016); goto B6016 end else begin D.Step(5774); goto B5774 end;
  B5774:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 28);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6016); goto B6016 end else begin D.Step(5782); goto B5782 end;
  B5782:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5786;
    D.Invoke(D.Target(10),11);
    Exit;
  B5786:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5934); goto B5934 end else begin D.Step(5788); goto B5788 end;
  B5788:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 <> 14);
    if v8=0 then begin D.Step(5808); goto B5808 end else begin D.Step(5805); goto B5805 end;
  B5805:
    D.Trap('TRAP 72');
    Exit;
  B5808:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Check(D.Frame^+6);
    v9 := D.Words[D.Global(5)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5828;
    D.Invoke(D.Target(11),9);
    Exit;
  B5828:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5834;
    D.Invoke(D.Target(14),10);
    Exit;
  B5834:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(5843); goto B5843 end else begin D.Step(5840); goto B5840 end;
  B5840:
    D.Trap('TRAP 72');
    Exit;
  B5843:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(5905); goto B5905 end else begin D.Step(5849); goto B5849 end;
  B5849:
    D.ResultWord(184);
    PC := 5854;
    D.Invoke(D.Target(9),1);
    Exit;
  B5854:
    D.ResultWord(1);
    PC := 5858;
    D.Invoke(D.Target(9),2);
    Exit;
  B5858:
    D.ResultWord(3);
    PC := 5862;
    D.Invoke(D.Target(9),1);
    Exit;
  B5862:
    D.ResultWord(134);
    PC := 5867;
    D.Invoke(D.Target(9),1);
    Exit;
  B5867:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 5873;
    D.Invoke(D.Target(9),2);
    Exit;
  B5873:
    D.ResultWord(185);
    PC := 5878;
    D.Invoke(D.Target(9),1);
    Exit;
  B5878:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5883;
    D.Invoke(D.Target(9),2);
    Exit;
  B5883:
    D.ResultWord(247);
    PC := 5888;
    D.Invoke(D.Target(9),1);
    Exit;
  B5888:
    D.ResultWord(225);
    PC := 5893;
    D.Invoke(D.Target(9),1);
    Exit;
  B5893:
    D.ResultWord(139);
    PC := 5898;
    D.Invoke(D.Target(9),1);
    Exit;
  B5898:
    D.ResultWord(200);
    PC := 5903;
    D.Invoke(D.Target(9),1);
    Exit;
  B5903:
    begin D.Step(5929); goto B5929 end;
  B5905:
    D.ResultWord(185);
    PC := 5910;
    D.Invoke(D.Target(9),1);
    Exit;
  B5910:
    D.ResultWord(1);
    PC := 5914;
    D.Invoke(D.Target(9),2);
    Exit;
  B5914:
    D.ResultWord(3);
    PC := 5918;
    D.Invoke(D.Target(9),1);
    Exit;
  B5918:
    D.ResultWord(142);
    PC := 5923;
    D.Invoke(D.Target(9),1);
    Exit;
  B5923:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 5929;
    D.Invoke(D.Target(9),2);
    Exit;
  B5929:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5932;
    D.Enter(37,D.Frame^);
    Exit;
  B5932:
    begin D.Step(6016); goto B6016 end;
  B5934:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 15);
    if v8=0 then begin D.Step(6016); goto B6016 end else begin D.Step(5951); goto B5951 end;
  B5951:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+2)];
    if v7=0 then begin D.Step(5969); goto B5969 end else begin D.Step(5966); goto B5966 end;
  B5966:
    D.Trap('TRAP 72');
    Exit;
  B5969:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Check(D.Frame^+6);
    v9 := D.Words[D.Global(5)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5989;
    D.Invoke(D.Target(11),9);
    Exit;
  B5989:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5994;
    D.Invoke(D.Target(14),10);
    Exit;
  B5994:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(6003); goto B6003 end else begin D.Step(6000); goto B6000 end;
  B6000:
    D.Trap('TRAP 72');
    Exit;
  B6003:
    D.ResultWord(185);
    PC := 6008;
    D.Invoke(D.Target(9),1);
    Exit;
  B6008:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 6013;
    D.Invoke(D.Target(9),2);
    Exit;
  B6013:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 6016;
    D.Enter(37,D.Frame^);
    Exit;
  B6016:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5729); goto B5729 end;
  B6022:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B6023, B6035, B6038, B6041, B6046, B6048, B6053, B6057, B6062, B6065, B6067, B6068, B6073, B6074, B6082, B6085, B6086, B6087;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6023: goto B6023;
      6035: goto B6035;
      6038: goto B6038;
      6041: goto B6041;
      6046: goto B6046;
      6048: goto B6048;
      6053: goto B6053;
      6057: goto B6057;
      6062: goto B6062;
      6065: goto B6065;
      6067: goto B6067;
      6068: goto B6068;
      6073: goto B6073;
      6074: goto B6074;
      6082: goto B6082;
      6085: goto B6085;
      6086: goto B6086;
      6087: goto B6087;
    else D.Trap('invalid continuation') end;
  B6023:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 70);
    if v4=0 then begin D.Step(6038); goto B6038 end else begin D.Step(6035); goto B6035 end;
  B6035:
    D.Trap('TRAP 72');
    Exit;
  B6038:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6041); goto B6041 end;
  B6041:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6053); goto B6053 end else begin D.Step(6046); goto B6046 end;
  B6046:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6048;
    D.Enter(4,D.Frame^);
    Exit;
  B6048:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6041); goto B6041 end;
  B6053:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6074); goto B6074 end else begin D.Step(6057); goto B6057 end;
  B6057:
    D.ResultWord(31);
    PC := 6062;
    D.Invoke(D.Target(9),1);
    Exit;
  B6062:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(6068); goto B6068 end else begin D.Step(6065); goto B6065 end;
  B6065:
    D.ResultWord(0);
    PC := 6067;
    D.Enter(8,D.Frame^);
    Exit;
  B6067:
    D.ReturnFrame();
    Exit;
  B6068:
    D.ResultWord(203);
    PC := 6073;
    D.Invoke(D.Target(9),1);
    Exit;
  B6073:
    D.ReturnFrame();
    Exit;
  B6074:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(6086); goto B6086 end else begin D.Step(6082); goto B6082 end;
  B6082:
    D.ResultWord(70);
    PC := 6085;
    D.Enter(8,D.Frame^);
    Exit;
  B6085:
    D.ReturnFrame();
    Exit;
  B6086:
    PC := 6087;
    D.Enter(12,D.Frame^);
    Exit;
  B6087:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B6088, B6100, B6103, B6110, B6113, B6120, B6123, B6138, B6141, B6164, B6169, B6172, B6175, B6180, B6182, B6184, B6192;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6088: goto B6088;
      6100: goto B6100;
      6103: goto B6103;
      6110: goto B6110;
      6113: goto B6113;
      6120: goto B6120;
      6123: goto B6123;
      6138: goto B6138;
      6141: goto B6141;
      6164: goto B6164;
      6169: goto B6169;
      6172: goto B6172;
      6175: goto B6175;
      6180: goto B6180;
      6182: goto B6182;
      6184: goto B6184;
      6192: goto B6192;
    else D.Trap('invalid continuation') end;
  B6088:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(6103); goto B6103 end else begin D.Step(6100); goto B6100 end;
  B6100:
    D.Trap('TRAP 72');
    Exit;
  B6103:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 70);
    if v3=0 then begin D.Step(6113); goto B6113 end else begin D.Step(6110); goto B6110 end;
  B6110:
    D.Trap('TRAP 72');
    Exit;
  B6113:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(6123); goto B6123 end else begin D.Step(6120); goto B6120 end;
  B6120:
    D.Trap('TRAP 72');
    Exit;
  B6123:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v1)+Int64(v4)*7);
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=0 then begin D.Step(6141); goto B6141 end else begin D.Step(6138); goto B6138 end;
  B6138:
    D.Trap('TRAP 72');
    Exit;
  B6141:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v1)+Int64(v4)*7);
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Global(5)] := v7;
    D.Words[D.Global(2)] := 0;
    D.Words[D.ExternalAddress(D.Target(8),2)] := 2147483520;
    PC := 6164;
    D.Invoke(D.Target(8),1);
    Exit;
  B6164:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(v1);
    PC := 6169;
    D.Invoke(D.Target(8),3);
    Exit;
  B6169:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6172;
    D.Enter(38,D.Frame^);
    Exit;
  B6172:
    PC := 6175;
    D.Invoke(D.Target(8),1);
    Exit;
  B6175:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    PC := 6180;
    D.Invoke(D.Target(8),3);
    Exit;
  B6180:
    PC := 6182;
    D.Enter(35,D.Frame^);
    Exit;
  B6182:
    PC := 6184;
    D.Enter(36,D.Frame^);
    Exit;
  B6184:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    PC := 6192;
    D.Invoke(D.Target(8),2);
    Exit;
  B6192:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B6194, B6213, B6218, B6229, B6241, B6247, B6251, B6273, B6289;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6194: goto B6194;
      6213: goto B6213;
      6218: goto B6218;
      6229: goto B6229;
      6241: goto B6241;
      6247: goto B6247;
      6251: goto B6251;
      6273: goto B6273;
      6289: goto B6289;
    else D.Trap('invalid continuation') end;
  B6194:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(3)] := v4;
    D.Words[D.Check(Int64(v4)+6)] := 2147483520;
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v5) + (6));
    D.Words[D.Global(4)] := v6;
    begin D.Step(6213); goto B6213 end;
  B6213:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6289); goto B6289 end else begin D.Step(6218); goto B6218 end;
  B6218:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(79);
    PC := 6229;
    D.IndirectCall();
    Exit;
  B6229:
    v1 := D.Pool()+179;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6241;
    D.Invoke(D.Target(3),5);
    Exit;
  B6241:
    D.Release(1);
    D.ResultWord(0);
    PC := 6247;
    D.Invoke(D.Target(3),13);
    Exit;
  B6247:
    D.ResultWord(13);
    PC := 6251;
    D.Invoke(D.Target(3),1);
    Exit;
  B6251:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.ExternalAddress(D.Target(11),3)] := v2;
    v3 := D.ExternalWord(D.Target(10),11);
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(10),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v3)+Int64(v6)*7);
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    PC := 6273;
    D.Enter(39,D.Frame^);
    Exit;
  B6273:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalWord(D.Target(8),3);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(8),4);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+(v3))] := v5;
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Global(3)] := v7;
    begin D.Step(6213); goto B6213 end;
  B6289:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B6290;
  var v1, v2: LongInt;
  begin
    case PC of
      6290: goto B6290;
    else D.Trap('invalid continuation') end;
  B6290:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Token(0,17);
    D.Words[D.ExternalAddress(D.Target(13),2)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    160..197: Routine2;
    200..223: Routine3;
    224..307: Routine5;
    309..412: Routine6;
    414..435: Routine7;
    436..463: Routine8;
    464..559: Routine9;
    560..939: Routine10;
    940..983: Routine11;
    984..1102: Routine12;
    1103..1150: Routine13;
    1151..1238: Routine14;
    1240..1613: Routine15;
    1614..1883: Routine16;
    1884..2228: Routine17;
    2229..2311: Routine18;
    2312..2727: Routine19;
    2728..2904: Routine20;
    2908..2952: Routine21;
    2953..3296: Routine23;
    3297..3403: Routine24;
    3404..3790: Routine22;
    3791..3960: Routine25;
    3961..4186: Routine26;
    4187..4378: Routine27;
    4379..4441: Routine28;
    4442..4538: Routine29;
    4539..4642: Routine30;
    4645..4780: Routine31;
    4781..4925: Routine32;
    4926..4969: Routine33;
    4970..5056: Routine34;
    5057..5310: Routine4;
    5311..5582: Routine35;
    5583..5709: Routine37;
    5710..6022: Routine36;
    6023..6087: Routine38;
    6088..6192: Routine39;
    6194..6289: Routine1;
    6290..6290: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
