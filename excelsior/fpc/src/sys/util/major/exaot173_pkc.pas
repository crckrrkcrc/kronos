unit ExAot173_pkc;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/pkc.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init173(var Image: TCodeModule);
procedure Run173(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init173(var Image: TCodeModule);
  const DataBytes: array[0..423] of Byte = (
    112,107,99,0,37,45,49,50,115,63,0,0,37,99,92,110,0,0,0,0,37,115,46,99,111,100,0,0,114,0,0,0,
    34,37,115,34,32,37,37,115,92,110,0,0,34,37,115,34,32,105,115,32,97,108,114,101,97,100,121,32,112,97,99,107,
    101,100,32,99,111,100,102,105,108,101,59,32,81,117,105,116,47,84,114,117,110,99,97,116,101,47,80,97,99,107,63,0,
    37,99,92,110,0,0,0,0,37,115,92,110,0,0,0,0,34,37,115,34,32,37,37,115,92,110,0,0,117,115,97,103,
    101,58,92,110,0,0,0,0,32,32,112,107,99,32,91,45,113,118,93,32,109,111,100,117,108,101,95,110,97,109,101,32,
    91,112,97,116,116,101,114,110,93,32,91,112,97,116,104,93,32,91,111,117,116,93,92,110,0,0,0,0,32,32,32,32,
    112,97,116,104,32,32,32,58,32,32,66,73,78,61,112,97,116,104,95,115,112,101,99,105,102,105,99,97,116,105,111,110,
    92,110,0,0,32,32,32,32,111,117,116,32,32,32,32,58,32,32,111,117,116,61,111,117,116,95,102,105,108,101,95,110,
    97,109,101,92,110,0,0,0,32,32,45,113,32,32,32,110,111,32,113,117,101,114,121,92,110,0,0,0,32,32,45,118,
    32,32,32,110,111,32,118,101,114,98,111,115,101,92,110,0,34,37,115,34,32,37,37,115,92,110,0,0,111,117,116,0,
    37,115,46,99,111,100,0,0,119,104,0,0,34,37,115,34,32,37,37,115,92,110,0,0,66,73,78,0,34,37,115,34,
    32,37,37,115,92,110,0,0,66,73,78,0,34,37,115,34,32,37,100,32,98,121,116,101,115,92,110,0,34,37,115,34,
    32,37,37,115,92,110,0,0,135,2,0,0,24,0,0,0,107,0,0,0,1,1,0,0,114,1,0,0,69,2,0,0,
    7,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'pkc'; Path := Name+'.pas';
    Pool := 98; Procs := 6; Code := Procs;
    Multi := 1; Extra := 64;
    Globals := 24; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 45;
    Imports[2].Target := 64;
    Imports[3].Target := 80;
    Imports[4].Target := 41;
    Imports[5].Target := 6;
    Imports[6].Target := 36;
    Imports[7].Target := 34;
    Imports[8].Target := 56;
    Imports[9].Target := 54;
  end end;

procedure Run173(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B24, B40, B42, B47, B58, B64, B68, B71, B75, B77, B89, B102, B106;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      24: goto B24;
      40: goto B40;
      42: goto B42;
      47: goto B47;
      58: goto B58;
      64: goto B64;
      68: goto B68;
      71: goto B71;
      75: goto B75;
      77: goto B77;
      89: goto B89;
      102: goto B102;
      106: goto B106;
    else D.Trap('invalid continuation') end;
  B24:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+1;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v5);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 40;
    D.Invoke(D.Target(6),12);
    Exit;
  B40:
    D.Release(1);
    begin D.Step(42); goto B42 end;
  B42:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 47;
    D.Invoke(D.Target(5),1);
    Exit;
  B47:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 = 89);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(68); goto B68 end end else begin D.Step(58); goto B58 end;
  B58:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 78);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(68); goto B68 end end else begin D.Step(64); goto B64 end;
  B64:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 65);
    D.ResultWord(v2);
    begin D.Step(68); goto B68 end;
  B68:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(77); goto B77 end else begin D.Step(71); goto B71 end;
  B71:
    D.ResultWord(1);
    PC := 75;
    D.Invoke(D.Target(5),7);
    Exit;
  B75:
    begin D.Step(42); goto B42 end;
  B77:
    v1 := D.Pool()+3;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 89;
    D.Invoke(D.Target(6),12);
    Exit;
  B89:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 65);
    D.Words[D.Global(9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3 = 89);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(106); goto B106 end end else begin D.Step(102); goto B102 end;
  B102:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 65);
    D.ResultWord(v2);
    begin D.Step(106); goto B106 end;
  B106:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B107, B143, B159, B167, B175, B194, B196, B198, B211, B216, B233, B237, B243, B248, B250, B255;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      107: goto B107;
      143: goto B143;
      159: goto B159;
      167: goto B167;
      175: goto B175;
      194: goto B194;
      196: goto B196;
      198: goto B198;
      211: goto B211;
      216: goto B216;
      233: goto B233;
      237: goto B237;
      243: goto B243;
      248: goto B248;
      250: goto B250;
      255: goto B255;
    else D.Trap('invalid continuation') end;
  B107:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 255;
    v8 := D.Pool()+5;
    D.ResultWord(v8);
    D.ResultWord(6);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    D.RestoreValues(v9);
    D.ResultWord(0);
    PC := 143;
    D.Invoke(D.Target(3),4);
    Exit;
  B143:
    D.Release(3);
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+7);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Pool()+7;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 159;
    D.Invoke(D.Target(4),63);
    Exit;
  B159:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(198); goto B198 end else begin D.Step(167); goto B167 end;
  B167:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := Ord(v1 <> 143);
    if v2=0 then begin D.Step(196); goto B196 end else begin D.Step(175); goto B175 end;
  B175:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Pool()+8;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 194;
    D.Invoke(D.Target(6),13);
    Exit;
  B194:
    D.Release(1);
    begin D.Step(196); goto B196 end;
  B196:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B198:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    PC := 211;
    D.Invoke(D.Target(4),18);
    Exit;
  B211:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(1);
    PC := 216;
    D.Invoke(D.Target(10),3);
    Exit;
  B216:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v2)+1)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := SarLongInt(v5,2 and 31);
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    PC := 233;
    D.Invoke(D.Target(4),18);
    Exit;
  B233:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 237;
    D.Invoke(D.Target(4),34);
    Exit;
  B237:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(250); goto B250 end else begin D.Step(243); goto B243 end;
  B243:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 248;
    D.Invoke(D.Target(4),3);
    Exit;
  B248:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B250:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 255;
    D.Invoke(D.Target(4),3);
    Exit;
  B255:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B257, B272, B281, B294, B296, B301, B312, B318, B322, B324, B336, B344, B347, B353, B361;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      257: goto B257;
      272: goto B272;
      281: goto B281;
      294: goto B294;
      296: goto B296;
      301: goto B301;
      312: goto B312;
      318: goto B318;
      322: goto B322;
      324: goto B324;
      336: goto B336;
      344: goto B344;
      347: goto B347;
      353: goto B353;
      361: goto B361;
    else D.Trap('invalid continuation') end;
  B257:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+11)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(281); goto B281 end else begin D.Step(272); goto B272 end;
  B272:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.Words[D.Check(Int64(v1)+11)] := v5;
    D.ReturnFrame();
    Exit;
  B281:
    v1 := D.Pool()+11;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(51);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 294;
    D.Invoke(D.Target(6),12);
    Exit;
  B294:
    D.Release(1);
    begin D.Step(296); goto B296 end;
  B296:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 301;
    D.Invoke(D.Target(5),1);
    Exit;
  B301:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 = 81);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(322); goto B322 end end else begin D.Step(312); goto B312 end;
  B312:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 84);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(322); goto B322 end end else begin D.Step(318); goto B318 end;
  B318:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 80);
    D.ResultWord(v2);
    begin D.Step(322); goto B322 end;
  B322:
    v1 := D.Argument();
    if v1=0 then begin D.Step(296); goto B296 end else begin D.Step(324); goto B324 end;
  B324:
    v1 := D.Pool()+24;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 336;
    D.Invoke(D.Target(6),12);
    Exit;
  B336:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 81);
    if v2=0 then begin D.Step(347); goto B347 end else begin D.Step(344); goto B344 end;
  B344:
    D.Finished^ := True;
    Exit;
  B347:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 84);
    if v2=0 then begin D.Step(361); goto B361 end else begin D.Step(353); goto B353 end;
  B353:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(Int64(v1)+1)] := v5;
    begin D.Step(361); goto B361 end;
  B361:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.Words[D.Check(Int64(v1)+11)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B370, B385, B390, B396, B397, B402, B407, B410, B411, B417, B425, B433, B440, B443, B444, B447, B450, B453, B454, B458, B461, B473, B475, B480, B495, B501, B520, B527, B531, B544, B555, B566, B575, B580;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      370: goto B370;
      385: goto B385;
      390: goto B390;
      396: goto B396;
      397: goto B397;
      402: goto B402;
      407: goto B407;
      410: goto B410;
      411: goto B411;
      417: goto B417;
      425: goto B425;
      433: goto B433;
      440: goto B440;
      443: goto B443;
      444: goto B444;
      447: goto B447;
      450: goto B450;
      453: goto B453;
      454: goto B454;
      458: goto B458;
      461: goto B461;
      473: goto B473;
      475: goto B475;
      480: goto B480;
      495: goto B495;
      501: goto B501;
      520: goto B520;
      527: goto B527;
      531: goto B531;
      544: goto B544;
      555: goto B555;
      566: goto B566;
      575: goto B575;
      580: goto B580;
    else D.Trap('invalid continuation') end;
  B370:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v4 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(385); goto B385 end;
  B385:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(402); goto B402 end else begin D.Step(390); goto B390 end;
  B390:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(397); goto B397 end else begin D.Step(396); goto B396 end;
  B396:
    D.ReturnFrame();
    Exit;
  B397:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(385); goto B385 end;
  B402:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 407;
    D.Enter(2,D.Frame^);
    Exit;
  B407:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(411); goto B411 end else begin D.Step(410); goto B410 end;
  B410:
    D.ReturnFrame();
    Exit;
  B411:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 417;
    D.Invoke(D.Target(10),1);
    Exit;
  B417:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 425;
    D.Invoke(D.Target(3),3);
    Exit;
  B425:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(5)] := v3;
    v4 := D.Words[D.Global(6)];
    if v4=0 then begin D.Step(444); goto B444 end else begin D.Step(433); goto B433 end;
  B433:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 440;
    D.Invoke(D.Target(8),3);
    Exit;
  B440:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(444); goto B444 end else begin D.Step(443); goto B443 end;
  B443:
    D.ReturnFrame();
    Exit;
  B444:
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.Step(454); goto B454 end else begin D.Step(447); goto B447 end;
  B447:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 450;
    D.Enter(1,D.Frame^);
    Exit;
  B450:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(454); goto B454 end else begin D.Step(453); goto B453 end;
  B453:
    D.ReturnFrame();
    Exit;
  B454:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(475); goto B475 end else begin D.Step(458); goto B458 end;
  B458:
    v1 := D.Words[D.Global(8)];
    if v1=0 then begin D.Step(475); goto B475 end else begin D.Step(461); goto B461 end;
  B461:
    v1 := D.Pool()+26;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 473;
    D.Invoke(D.Target(6),12);
    Exit;
  B473:
    D.Release(1);
    begin D.Step(475); goto B475 end;
  B475:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 480;
    D.Enter(3,D.Frame^);
    Exit;
  B480:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 495;
    D.Invoke(D.Target(4),35);
    Exit;
  B495:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(531); goto B531 end else begin D.Step(501); goto B501 end;
  B501:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Pool()+28;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 520;
    D.Invoke(D.Target(6),13);
    Exit;
  B520:
    D.Release(1);
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 527;
    D.Invoke(D.Target(4),4);
    Exit;
  B527:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B531:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 544;
    D.Invoke(D.Target(7),1);
    Exit;
  B544:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(575); goto B575 end else begin D.Step(555); goto B555 end;
  B555:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(Int64(v1)+21);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v7);
    D.ResultWord(31);
    PC := 566;
    D.Enter(4,D.Frame^);
    Exit;
  B566:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(555); goto B555 end else begin D.Step(575); goto B575 end;
  B575:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 580;
    D.Invoke(D.Target(7),2);
    Exit;
  B580:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B581, B591, B602, B613, B624, B635, B646;
  var v1, v2: LongInt;
  begin
    case PC of
      581: goto B581;
      591: goto B591;
      602: goto B602;
      613: goto B613;
      624: goto B624;
      635: goto B635;
      646: goto B646;
    else D.Trap('invalid continuation') end;
  B581:
    v1 := D.Pool()+31;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 591;
    D.Invoke(D.Target(6),12);
    Exit;
  B591:
    v1 := D.Pool()+34;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(48);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 602;
    D.Invoke(D.Target(6),12);
    Exit;
  B602:
    v1 := D.Pool()+47;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 613;
    D.Invoke(D.Target(6),12);
    Exit;
  B613:
    v1 := D.Pool()+57;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 624;
    D.Invoke(D.Target(6),12);
    Exit;
  B624:
    v1 := D.Pool()+66;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 635;
    D.Invoke(D.Target(6),12);
    Exit;
  B635:
    v1 := D.Pool()+71;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 646;
    D.Invoke(D.Target(6),12);
    Exit;
  B646:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B647, B667, B669, B674, B676, B677, B680, B687, B696, B707, B727, B733, B763, B768, B777, B779, B787, B789, B825, B827, B841, B849, B868, B873, B882, B884, B891, B897, B916, B921, B923, B932, B938, B942, B960, B964, B967, B972, B974, B977, B990, B996, B998, B1003, B1009, B1028, B1033;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      647: goto B647;
      667: goto B667;
      669: goto B669;
      674: goto B674;
      676: goto B676;
      677: goto B677;
      680: goto B680;
      687: goto B687;
      696: goto B696;
      707: goto B707;
      727: goto B727;
      733: goto B733;
      763: goto B763;
      768: goto B768;
      777: goto B777;
      779: goto B779;
      787: goto B787;
      789: goto B789;
      825: goto B825;
      827: goto B827;
      841: goto B841;
      849: goto B849;
      868: goto B868;
      873: goto B873;
      882: goto B882;
      884: goto B884;
      891: goto B891;
      897: goto B897;
      916: goto B916;
      921: goto B921;
      923: goto B923;
      932: goto B932;
      938: goto B938;
      942: goto B942;
      960: goto B960;
      964: goto B964;
      967: goto B967;
      972: goto B972;
      974: goto B974;
      977: goto B977;
      990: goto B990;
      996: goto B996;
      998: goto B998;
      1003: goto B1003;
      1009: goto B1009;
      1028: goto B1028;
      1033: goto B1033;
    else D.Trap('invalid continuation') end;
  B647:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(11)] := v1;
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 667;
    D.Invoke(D.Target(9),3);
    Exit;
  B667:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(674); goto B674 end end else begin D.Step(669); goto B669 end;
  B669:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(674); goto B674 end;
  B674:
    v1 := D.Argument();
    if v1=0 then begin D.Step(680); goto B680 end else begin D.Step(676); goto B676 end;
  B676:
    PC := 677;
    D.Enter(5,D.Frame^);
    Exit;
  B677:
    D.Finished^ := True;
    Exit;
  B680:
    D.ResultWord(45);
    D.ResultWord(113);
    PC := 687;
    D.Invoke(D.Target(9),3);
    Exit;
  B687:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(9)] := v2;
    D.ResultWord(45);
    D.ResultWord(118);
    PC := 696;
    D.Invoke(D.Target(9),3);
    Exit;
  B696:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(8)] := v2;
    v3 := D.ExternalWord(D.Target(9),3);
    v4 := Ord(v3 >= 1);
    D.Words[D.Global(6)] := v4;
    if v4=0 then begin D.Step(768); goto B768 end else begin D.Step(707); goto B707 end;
  B707:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.ExternalWord(D.Target(9),3);
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := LongInt(Int64(1) + (1));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    v7 := D.Global(3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 727;
    D.Invoke(D.Target(8),1);
    Exit;
  B727:
    v1 := D.ExternalWord(D.Target(8),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(768); goto B768 end else begin D.Step(733); goto B733 end;
  B733:
    v1 := D.ExternalWord(D.Target(8),5);
    v2 := D.Pool()+76;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.ExternalWord(D.Target(9),2);
    v6 := D.ExternalWord(D.Target(9),3);
    if (1<0) or (1>v6) then D.Trap('range');
    v7 := LongInt(Int64(1) + (1));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v9;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 763;
    D.Invoke(D.Target(6),13);
    Exit;
  B763:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B768:
    v1 := D.Pool()+79;
    v2 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 777;
    D.Invoke(D.Target(9),4);
    Exit;
  B777:
    v1 := D.Argument();
    if v1=0 then begin D.Step(789); goto B789 end else begin D.Step(779); goto B779 end;
  B779:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 787;
    D.Invoke(D.Target(3),3);
    Exit;
  B787:
    begin D.Step(827); goto B827 end;
  B789:
    v1 := D.Reserve(1);
    D.Words[D.Global(12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+80;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Global(12)];
    v6 := D.ExternalWord(D.Target(9),2);
    v7 := D.ExternalWord(D.Target(9),3);
    if (0<0) or (0>v7) then D.Trap('range');
    v8 := LongInt(Int64(0) + (0));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v10;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 825;
    D.Invoke(D.Target(3),4);
    Exit;
  B825:
    D.Release(3);
    begin D.Step(827); goto B827 end;
  B827:
    v1 := D.Global(2);
    D.Store(v1);
    v2 := D.Words[D.Global(7)];
    v3 := D.Pool()+82;
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 841;
    D.Invoke(D.Target(4),2);
    Exit;
  B841:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(873); goto B873 end else begin D.Step(849); goto B849 end;
  B849:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Pool()+83;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 868;
    D.Invoke(D.Target(6),13);
    Exit;
  B868:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B873:
    v1 := D.Pool()+86;
    v2 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 882;
    D.Invoke(D.Target(9),4);
    Exit;
  B882:
    v1 := D.Argument();
    if v1=0 then begin D.Step(923); goto B923 end else begin D.Step(884); goto B884 end;
  B884:
    v1 := D.Global(4);
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 891;
    D.Invoke(D.Target(4),60);
    Exit;
  B891:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(942); goto B942 end else begin D.Step(897); goto B897 end;
  B897:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Pool()+87;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 916;
    D.Invoke(D.Target(6),13);
    Exit;
  B916:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B921:
    begin D.Step(942); goto B942 end;
  B923:
    v1 := D.Global(4);
    v2 := D.Pool()+90;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 932;
    D.Invoke(D.Target(4),62);
    Exit;
  B932:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(942); goto B942 end else begin D.Step(938); goto B938 end;
  B938:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Global(4)] := v1;
    begin D.Step(942); goto B942 end;
  B942:
    D.Words[D.Global(5)] := 2147483520;
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.ExternalWord(D.Target(9),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 960;
    D.Enter(4,D.Frame^);
    Exit;
  B960:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 964;
    D.Invoke(D.Target(4),18);
    Exit;
  B964:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(974); goto B974 end else begin D.Step(967); goto B967 end;
  B967:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 972;
    D.Invoke(D.Target(4),4);
    Exit;
  B972:
    begin D.Step(1003); goto B1003 end;
  B974:
    v1 := D.Words[D.Global(8)];
    if v1=0 then begin D.Step(998); goto B998 end else begin D.Step(977); goto B977 end;
  B977:
    v1 := D.Pool()+91;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.SaveValues();
    v4 := D.Words[D.Global(2)];
    D.ResultWord(v4);
    PC := 990;
    D.Invoke(D.Target(4),18);
    Exit;
  B990:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(1);
    PC := 996;
    D.Invoke(D.Target(6),12);
    Exit;
  B996:
    D.Release(2);
    begin D.Step(998); goto B998 end;
  B998:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 1003;
    D.Invoke(D.Target(4),3);
    Exit;
  B1003:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1033); goto B1033 end else begin D.Step(1009); goto B1009 end;
  B1009:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Pool()+95;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 1028;
    D.Invoke(D.Target(6),13);
    Exit;
  B1028:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B1033:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    24..106: Routine1;
    107..255: Routine2;
    257..361: Routine3;
    370..580: Routine4;
    581..646: Routine5;
    647..1033: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
