unit ExAot214_inNum;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/inNum.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init214(var Image: TCodeModule);
procedure Run214(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init214(var Image: TCodeModule);
  const DataBytes: array[0..299] of Byte = (
    105,110,78,117,109,0,0,0,100,105,118,105,115,105,111,110,32,98,121,32,122,101,114,111,0,0,0,0,114,101,97,108,
    32,117,110,100,101,114,102,108,111,119,0,0,114,101,97,108,32,111,118,101,114,102,108,111,119,0,0,0,105,110,116,101,
    103,101,114,32,111,118,101,114,102,108,111,119,0,0,0,0,105,110,116,101,103,101,114,32,111,118,101,114,102,108,111,119,
    0,0,0,0,105,110,116,101,103,101,114,32,111,118,101,114,102,108,111,119,0,0,0,0,17,4,0,0,12,4,0,0,
    48,4,0,0,43,4,0,0,79,4,0,0,74,4,0,0,110,4,0,0,105,4,0,0,176,4,0,0,183,4,0,0,
    197,4,0,0,190,4,0,0,216,4,0,0,238,4,0,0,4,5,0,0,28,5,0,0,28,5,0,0,28,5,0,0,
    28,5,0,0,28,5,0,0,204,4,0,0,210,4,0,0,32,5,0,0,92,0,0,0,112,0,0,0,165,0,0,0,
    12,1,0,0,84,1,0,0,160,1,0,0,222,1,0,0,28,2,0,0,159,2,0,0,1,3,0,0,25,3,0,0,
    54,3,0,0,133,3,0,0,213,3,0,0,224,3,0,0,252,3,0,0,27,4,0,0,58,4,0,0,89,4,0,0,
    120,4,0,0,137,4,0,0,156,4,0,0);

  begin with Image do begin
    Name := 'inNum'; Path := Name+'.pas';
    Pool := 52; Procs := 23; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 5; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 227;
  end end;

procedure Run214(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B92, B109;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      92: goto B92;
      109: goto B109;
    else D.Trap('invalid continuation') end;
  B92:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Global(2)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.ExternalWord(D.Target(1),10);
    D.Store(v10);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 109;
    D.IndirectCall();
    Exit;
  B109:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B112, B120, B130;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      112: goto B112;
      120: goto B120;
      130: goto B130;
    else D.Trap('invalid continuation') end;
  B112:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(130); goto B130 end else begin D.Step(120); goto B120 end;
  B120:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B130:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord((Cardinal(31)<32) and Odd(Cardinal(v2) shr (31 and 31)));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(RorDWord(Cardinal(v5),23 and 31));
    v7 := v6 and (255);
    D.Words[D.Check(Int64(v4)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := v9 and (8388607);
    v11 := v10 or (8388608);
    v12 := LongInt(Cardinal(v11) shl (2 and 31));
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(Int64(v8)+2)] := v13;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B165, B175, B181, B192, B196, B202, B210, B214, B221, B229, B233, B259, B267;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      165: goto B165;
      175: goto B175;
      181: goto B181;
      192: goto B192;
      196: goto B196;
      202: goto B202;
      210: goto B210;
      214: goto B214;
      221: goto B221;
      229: goto B229;
      233: goto B233;
      259: goto B259;
      267: goto B267;
    else D.Trap('invalid continuation') end;
  B165:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord((Cardinal(1)<32) and Odd(Cardinal(v4) shr (1 and 31)));
    if v5=0 then begin D.Step(181); goto B181 end else begin D.Step(175); goto B175 end;
  B175:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (4));
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(181); goto B181 end;
  B181:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(196); goto B196 end else begin D.Step(192); goto B192 end;
  B192:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B196:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(214); goto B214 end else begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Pool()+7;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 210;
    D.Enter(1,D.Frame^);
    Exit;
  B210:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B214:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(233); goto B233 end else begin D.Step(221); goto B221 end;
  B221:
    v1 := D.Pool()+11;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 229;
    D.Enter(1,D.Frame^);
    Exit;
  B229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B233:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := v3 and (8388607);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(RolDWord(Cardinal(v6),23 and 31));
    v8 := v7 and (2139095040);
    v9 := v4 or (v8);
    D.Words[D.Check(Int64(v1)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    if v11=0 then begin D.Step(267); goto B267 end else begin D.Step(259); goto B259 end;
  B259:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v4 := v2 or (v3);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(267); goto B267 end;
  B267:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B268, B278, B288, B298, B310, B314, B324, B336, B339;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      268: goto B268;
      278: goto B278;
      288: goto B288;
      298: goto B298;
      310: goto B310;
      314: goto B314;
      324: goto B324;
      336: goto B336;
      339: goto B339;
    else D.Trap('invalid continuation') end;
  B268:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(288); goto B288 end else begin D.Step(278); goto B278 end;
  B278:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := -(v5);
    D.Words[D.Check(Int64(v4)+2)] := v6;
    begin D.Step(288); goto B288 end;
  B288:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 > 67108863);
    if v3=0 then begin D.Step(310); goto B310 end else begin D.Step(298); goto B298 end;
  B298:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := SarLongInt(v4,1 and 31);
    D.Words[D.Check(Int64(v3)+2)] := v5;
    begin D.Step(288); goto B288 end;
  B310:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(336); goto B336 end else begin D.Step(314); goto B314 end;
  B314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 33554432);
    if v3=0 then begin D.Step(336); goto B336 end else begin D.Step(324); goto B324 end;
  B324:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) + (v4));
    D.Words[D.Check(Int64(v3)+2)] := v5;
    begin D.Step(310); goto B310 end;
  B336:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 339;
    D.Enter(3,D.Frame^);
    Exit;
  B339:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B340, B344, B349, B353, B359, B371, B377, B390, B399, B403, B415;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      340: goto B340;
      344: goto B344;
      349: goto B349;
      353: goto B353;
      359: goto B359;
      371: goto B371;
      377: goto B377;
      390: goto B390;
      399: goto B399;
      403: goto B403;
      415: goto B415;
    else D.Trap('invalid continuation') end;
  B340:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(344); goto B344 end;
  B344:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(353); goto B353 end else begin D.Step(349); goto B349 end;
  B349:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  B353:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(371); goto B371 end else begin D.Step(359); goto B359 end;
  B359:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := SarLongInt(v4,1 and 31);
    D.Words[D.Check(Int64(v3)+2)] := v5;
    begin D.Step(344); goto B344 end;
  B371:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(415); goto B415 end else begin D.Step(377); goto B377 end;
  B377:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(30)<32) and Odd(Cardinal(v2) shr (30 and 31)));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord((Cardinal(31)<32) and Odd(Cardinal(v5) shr (31 and 31)));
    v7 := Ord(v3 <> v6);
    if v7=0 then begin D.Step(403); goto B403 end else begin D.Step(390); goto B390 end;
  B390:
    v1 := D.Pool()+15;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 399;
    D.Enter(1,D.Frame^);
    Exit;
  B399:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  B403:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) + (v4));
    D.Words[D.Check(Int64(v3)+2)] := v5;
    begin D.Step(344); goto B344 end;
  B415:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B416, B430, B433, B440, B444, B451, B455, B462, B467, B477;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      416: goto B416;
      430: goto B430;
      433: goto B433;
      440: goto B440;
      444: goto B444;
      451: goto B451;
      455: goto B455;
      462: goto B462;
      467: goto B467;
      477: goto B477;
    else D.Trap('invalid continuation') end;
  B416:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 430;
    D.Enter(2,D.Frame^);
    Exit;
  B430:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 433;
    D.Enter(2,D.Frame^);
    Exit;
  B433:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(444); goto B444 end else begin D.Step(440); goto B440 end;
  B440:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 444;
    D.Enter(5,D.Frame^);
    Exit;
  B444:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(455); goto B455 end else begin D.Step(451); goto B451 end;
  B451:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 455;
    D.Enter(5,D.Frame^);
    Exit;
  B455:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(467); goto B467 end else begin D.Step(462); goto B462 end;
  B462:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(467); goto B467 end;
  B467:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 477;
    D.Enter(4,D.Frame^);
    Exit;
  B477:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B478, B492, B495, B502, B506, B513, B517, B524, B529, B539;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      478: goto B478;
      492: goto B492;
      495: goto B495;
      502: goto B502;
      506: goto B506;
      513: goto B513;
      517: goto B517;
      524: goto B524;
      529: goto B529;
      539: goto B539;
    else D.Trap('invalid continuation') end;
  B478:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 492;
    D.Enter(2,D.Frame^);
    Exit;
  B492:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 495;
    D.Enter(2,D.Frame^);
    Exit;
  B495:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(506); goto B506 end else begin D.Step(502); goto B502 end;
  B502:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 506;
    D.Enter(5,D.Frame^);
    Exit;
  B506:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(517); goto B517 end else begin D.Step(513); goto B513 end;
  B513:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 517;
    D.Enter(5,D.Frame^);
    Exit;
  B517:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(529); goto B529 end else begin D.Step(524); goto B524 end;
  B524:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(529); goto B529 end;
  B529:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 539;
    D.Enter(4,D.Frame^);
    Exit;
  B539:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B540, B554, B557, B634, B637, B642, B650, B664, B670;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45: LongInt;
  begin
    case PC of
      540: goto B540;
      554: goto B554;
      557: goto B557;
      634: goto B634;
      637: goto B637;
      642: goto B642;
      650: goto B650;
      664: goto B664;
      670: goto B670;
    else D.Trap('invalid continuation') end;
  B540:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 554;
    D.Enter(2,D.Frame^);
    Exit;
  B554:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 557;
    D.Enter(2,D.Frame^);
    Exit;
  B557:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <> v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) - (152));
    D.Words[D.Check(Int64(v6)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := v13 and (16383);
    D.Words[D.Check(D.Frame^+9)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := LongInt(RorDWord(Cardinal(v16),14 and 31));
    v18 := v17 and (16383);
    D.Words[D.Check(D.Frame^+11)] := v18;
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(Int64(v19)+2)];
    v21 := v20 and (16383);
    D.Words[D.Check(D.Frame^+10)] := v21;
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(Int64(v22)+2)];
    v24 := LongInt(RorDWord(Cardinal(v23),14 and 31));
    v25 := v24 and (16383);
    D.Words[D.Check(D.Frame^+12)] := v25;
    v26 := D.Words[D.Check(D.Frame^+9)];
    v27 := D.Words[D.Check(D.Frame^+12)];
    v28 := LongInt(Int64(v26) * (v27));
    v29 := D.Words[D.Check(D.Frame^+10)];
    v30 := D.Words[D.Check(D.Frame^+11)];
    v31 := LongInt(Int64(v29) * (v30));
    v32 := LongInt(Int64(v28) + (v31));
    D.Words[D.Check(D.Frame^+14)] := v32;
    v33 := D.Words[D.Check(D.Frame^+9)];
    v34 := D.Words[D.Check(D.Frame^+10)];
    v35 := LongInt(Int64(v33) * (v34));
    v36 := D.Words[D.Check(D.Frame^+14)];
    v37 := v36 and (16383);
    v38 := LongInt(RolDWord(Cardinal(v37),14 and 31));
    v39 := LongInt(Int64(v35) + (v38));
    D.Words[D.Check(D.Frame^+13)] := v39;
    v40 := D.Words[D.Check(D.Frame^+11)];
    v41 := D.Words[D.Check(D.Frame^+12)];
    v42 := LongInt(Int64(v40) * (v41));
    v43 := D.Words[D.Check(D.Frame^+14)];
    v44 := SarLongInt(v43,14 and 31);
    v45 := LongInt(Int64(v42) + (v44));
    D.Words[D.Check(D.Frame^+15)] := v45;
    begin D.Step(634); goto B634 end;
  B634:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(664); goto B664 end else begin D.Step(637); goto B637 end;
  B637:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(650); goto B650 end else begin D.Step(642); goto B642 end;
  B642:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (268435456));
    D.Words[D.Check(D.Frame^+14)] := v2;
    begin D.Step(650); goto B650 end;
  B650:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(634); goto B634 end;
  B664:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 670;
    D.Enter(4,D.Frame^);
    Exit;
  B670:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B671, B686, B695, B699, B702, B705, B728, B735, B747, B762, B768;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      671: goto B671;
      686: goto B686;
      695: goto B695;
      699: goto B699;
      702: goto B702;
      705: goto B705;
      728: goto B728;
      735: goto B735;
      747: goto B747;
      762: goto B762;
      768: goto B768;
    else D.Trap('invalid continuation') end;
  B671:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(699); goto B699 end else begin D.Step(686); goto B686 end;
  B686:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 695;
    D.Enter(1,D.Frame^);
    Exit;
  B695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B699:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 702;
    D.Enter(2,D.Frame^);
    Exit;
  B702:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 705;
    D.Enter(2,D.Frame^);
    Exit;
  B705:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <> v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) - (v9));
    v11 := D.Check(Int64(v10)+126);
    D.Words[D.Check(Int64(v6)+1)] := v11;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 26;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(728); goto B728 end;
  B728:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(747); goto B747 end else begin D.Step(735); goto B735 end;
  B735:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    if Cardinal(v7)>31 then D.Trap('set element');
    v8 := LongInt(Cardinal(1) shl v7);
    v9 := v6 or (v8);
    D.Words[D.Check(D.Frame^+7)] := v9;
    begin D.Step(747); goto B747 end;
  B747:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(RolDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(728); goto B728 end else begin D.Step(762); goto B762 end;
  B762:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 768;
    D.Enter(4,D.Frame^);
    Exit;
  B768:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B769, B792;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      769: goto B769;
      792: goto B792;
    else D.Trap('invalid continuation') end;
  B769:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(Int64(v3)+1)] := 152;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 < 0);
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Abs(v8);
    D.Words[D.Check(Int64(v7)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 792;
    D.Enter(4,D.Frame^);
    Exit;
  B792:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B793, B803, B807, B811, B817;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      793: goto B793;
      803: goto B803;
      807: goto B807;
      811: goto B811;
      817: goto B817;
    else D.Trap('invalid continuation') end;
  B793:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 803;
    D.Enter(2,D.Frame^);
    Exit;
  B803:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(152);
    PC := 807;
    D.Enter(5,D.Frame^);
    Exit;
  B807:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(817); goto B817 end else begin D.Step(811); goto B811 end;
  B811:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := -(v3);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B817:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B822, B837, B856, B863, B872, B888, B900;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      822: goto B822;
      837: goto B837;
      856: goto B856;
      863: goto B863;
      872: goto B872;
      888: goto B888;
      900: goto B900;
    else D.Trap('invalid continuation') end;
  B822:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 31;
    begin D.Step(837); goto B837 end;
  B837:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord((Cardinal(v4)<32) and Odd(Cardinal(v5) shr (v4 and 31)));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := Ord(v9 > 1);
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := v11 and (1);
    if v12=0 then begin D.Step(863); goto B863 end else begin D.Step(856); goto B856 end;
  B856:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := v2 or (v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    begin D.Step(863); goto B863 end;
  B863:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(837); goto B837 end else begin D.Step(872); goto B872 end;
  B872:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 < 0);
    v4 := Ord(v1 <> v3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 < 0);
    v7 := Ord(v4 <> v6);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v9 < 0);
    v11 := Ord(v7 <> v10);
    if v11=0 then begin D.Step(900); goto B900 end else begin D.Step(888); goto B888 end;
  B888:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Pool()+20;
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 900;
    D.Enter(1,D.Frame^);
    Exit;
  B900:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B901, B916, B936, B943, B952, B968, B980;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      901: goto B901;
      916: goto B916;
      936: goto B936;
      943: goto B943;
      952: goto B952;
      968: goto B968;
      980: goto B980;
    else D.Trap('invalid continuation') end;
  B901:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 1;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 31;
    begin D.Step(916); goto B916 end;
  B916:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord((Cardinal(v4)<32) and Odd(Cardinal(v5) shr (v4 and 31)));
    v7 := Ord(v6=0);
    v8 := LongInt(Int64(v3) + (v7));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := Ord(v10 > 1);
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := v12 and (1);
    if v13=0 then begin D.Step(943); goto B943 end else begin D.Step(936); goto B936 end;
  B936:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := v2 or (v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    begin D.Step(943); goto B943 end;
  B943:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(916); goto B916 end else begin D.Step(952); goto B952 end;
  B952:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 < 0);
    v4 := Ord(v1 <> v3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 >= 0);
    v7 := Ord(v4 <> v6);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v9 < 0);
    v11 := Ord(v7 <> v10);
    if v11=0 then begin D.Step(980); goto B980 end else begin D.Step(968); goto B968 end;
  B968:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Pool()+25;
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 980;
    D.Enter(1,D.Frame^);
    Exit;
  B980:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B981;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      981: goto B981;
    else D.Trap('invalid continuation') end;
  B981:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) * (v6));
    D.Words[D.Check(Int64(v4)+0)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B992, B1000, B1007, B1019;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      992: goto B992;
      1000: goto B1000;
      1007: goto B1007;
      1019: goto B1019;
    else D.Trap('invalid continuation') end;
  B992:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=0 then begin D.Step(1007); goto B1007 end else begin D.Step(1000); goto B1000 end;
  B1000:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdQuot);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B1007:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1019;
    D.Enter(1,D.Frame^);
    Exit;
  B1019:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1020, B1033, B1036, B1040, B1041, B1045, B1046, B1050;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1020: goto B1020;
      1033: goto B1033;
      1036: goto B1036;
      1040: goto B1040;
      1041: goto B1041;
      1045: goto B1045;
      1046: goto B1046;
      1050: goto B1050;
    else D.Trap('invalid continuation') end;
  B1020:
    D.SaveValues();
    v1 := D.Pool()+30;
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (13));
    v4 := Ord((v3>=0) and (v3<=1));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1046); goto B1046 end else begin D.Step(1033); goto B1033 end;
  B1033:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1036:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1040;
    D.Enter(6,D.Frame^);
    Exit;
  B1040:
    D.ReturnFrame();
    Exit;
  B1041:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1045;
    D.Enter(12,D.Frame^);
    Exit;
  B1045:
    D.ReturnFrame();
    Exit;
  B1046:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1050:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1051, B1064, B1067, B1071, B1072, B1076, B1077, B1081;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1051: goto B1051;
      1064: goto B1064;
      1067: goto B1067;
      1071: goto B1071;
      1072: goto B1072;
      1076: goto B1076;
      1077: goto B1077;
      1081: goto B1081;
    else D.Trap('invalid continuation') end;
  B1051:
    D.SaveValues();
    v1 := D.Pool()+32;
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (13));
    v4 := Ord((v3>=0) and (v3<=1));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1077); goto B1077 end else begin D.Step(1064); goto B1064 end;
  B1064:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1067:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1071;
    D.Enter(7,D.Frame^);
    Exit;
  B1071:
    D.ReturnFrame();
    Exit;
  B1072:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1076;
    D.Enter(13,D.Frame^);
    Exit;
  B1076:
    D.ReturnFrame();
    Exit;
  B1077:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1081:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1082, B1095, B1098, B1102, B1103, B1107, B1108, B1112;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1082: goto B1082;
      1095: goto B1095;
      1098: goto B1098;
      1102: goto B1102;
      1103: goto B1103;
      1107: goto B1107;
      1108: goto B1108;
      1112: goto B1112;
    else D.Trap('invalid continuation') end;
  B1082:
    D.SaveValues();
    v1 := D.Pool()+34;
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (13));
    v4 := Ord((v3>=0) and (v3<=1));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1108); goto B1108 end else begin D.Step(1095); goto B1095 end;
  B1095:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1098:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1102;
    D.Enter(8,D.Frame^);
    Exit;
  B1102:
    D.ReturnFrame();
    Exit;
  B1103:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1107;
    D.Enter(14,D.Frame^);
    Exit;
  B1107:
    D.ReturnFrame();
    Exit;
  B1108:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1112:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1113, B1126, B1129, B1133, B1134, B1138, B1139, B1143;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1113: goto B1113;
      1126: goto B1126;
      1129: goto B1129;
      1133: goto B1133;
      1134: goto B1134;
      1138: goto B1138;
      1139: goto B1139;
      1143: goto B1143;
    else D.Trap('invalid continuation') end;
  B1113:
    D.SaveValues();
    v1 := D.Pool()+36;
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (13));
    v4 := Ord((v3>=0) and (v3<=1));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1139); goto B1139 end else begin D.Step(1126); goto B1126 end;
  B1126:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1129:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1133;
    D.Enter(9,D.Frame^);
    Exit;
  B1133:
    D.ReturnFrame();
    Exit;
  B1134:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1138;
    D.Enter(15,D.Frame^);
    Exit;
  B1138:
    D.ReturnFrame();
    Exit;
  B1139:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1143:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1144, B1154, B1157, B1160;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1144: goto B1144;
      1154: goto B1154;
      1157: goto B1157;
      1160: goto B1160;
    else D.Trap('invalid continuation') end;
  B1144:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 <> 14);
    if v5=0 then begin D.Step(1157); goto B1157 end else begin D.Step(1154); goto B1154 end;
  B1154:
    D.Trap('TRAP 72');
    Exit;
  B1157:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1160;
    D.Enter(10,D.Frame^);
    Exit;
  B1160:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1161, B1171, B1174, B1179;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1161: goto B1161;
      1171: goto B1171;
      1174: goto B1174;
      1179: goto B1179;
    else D.Trap('invalid continuation') end;
  B1161:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 <> 14);
    if v5=0 then begin D.Step(1174); goto B1174 end else begin D.Step(1171); goto B1171 end;
  B1171:
    D.Trap('TRAP 72');
    Exit;
  B1174:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1179;
    D.Enter(11,D.Frame^);
    Exit;
  B1179:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1180, B1197, B1200, B1206, B1207, B1213, B1214, B1220, B1221, B1227, B1228, B1233, B1234, B1239, B1240, B1243, B1249, B1261, B1262, B1265, B1271, B1283, B1284, B1287, B1294, B1306, B1307, B1308, B1311;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1180: goto B1180;
      1197: goto B1197;
      1200: goto B1200;
      1206: goto B1206;
      1207: goto B1207;
      1213: goto B1213;
      1214: goto B1214;
      1220: goto B1220;
      1221: goto B1221;
      1227: goto B1227;
      1228: goto B1228;
      1233: goto B1233;
      1234: goto B1234;
      1239: goto B1239;
      1240: goto B1240;
      1243: goto B1243;
      1249: goto B1249;
      1261: goto B1261;
      1262: goto B1262;
      1265: goto B1265;
      1271: goto B1271;
      1283: goto B1283;
      1284: goto B1284;
      1287: goto B1287;
      1294: goto B1294;
      1306: goto B1306;
      1307: goto B1307;
      1308: goto B1308;
      1311: goto B1311;
    else D.Trap('invalid continuation') end;
  B1180:
    D.SaveValues();
    v1 := D.Pool()+38;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Global(2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) - (52));
    v5 := Ord((v4>=0) and (v4<=13));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1307); goto B1307 end else begin D.Step(1197); goto B1197 end;
  B1197:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1200:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1206;
    D.Enter(16,D.Frame^);
    Exit;
  B1206:
    D.ReturnFrame();
    Exit;
  B1207:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1213;
    D.Enter(17,D.Frame^);
    Exit;
  B1213:
    D.ReturnFrame();
    Exit;
  B1214:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1220;
    D.Enter(19,D.Frame^);
    Exit;
  B1220:
    D.ReturnFrame();
    Exit;
  B1221:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1227;
    D.Enter(18,D.Frame^);
    Exit;
  B1227:
    D.ReturnFrame();
    Exit;
  B1228:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1233;
    D.Enter(21,D.Frame^);
    Exit;
  B1233:
    D.ReturnFrame();
    Exit;
  B1234:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1239;
    D.Enter(20,D.Frame^);
    Exit;
  B1239:
    D.ReturnFrame();
    Exit;
  B1240:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1249); goto B1249 end else begin D.Step(1243); goto B1243 end;
  B1243:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B1249:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1261;
    D.Enter(1,D.Frame^);
    Exit;
  B1261:
    D.ReturnFrame();
    Exit;
  B1262:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1271); goto B1271 end else begin D.Step(1265); goto B1265 end;
  B1265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdMod);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B1271:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1283;
    D.Enter(1,D.Frame^);
    Exit;
  B1283:
    D.ReturnFrame();
    Exit;
  B1284:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1294); goto B1294 end else begin D.Step(1287); goto B1287 end;
  B1287:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdRem);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B1294:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1306;
    D.Enter(1,D.Frame^);
    Exit;
  B1306:
    D.ReturnFrame();
    Exit;
  B1307:
    v1 := D.Argument();
    begin D.Step(1308); goto B1308 end;
  B1308:
    D.Trap('TRAP 69');
    Exit;
  B1311:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1312;
  var v1: LongInt;
  begin
    case PC of
      1312: goto B1312;
    else D.Trap('invalid continuation') end;
  B1312:
    D.Words[D.Global(2)] := 0;
    v1 := D.Token(0,22);
    D.Words[D.ExternalAddress(D.Target(1),7)] := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    92..109: Routine1;
    112..130: Routine2;
    165..267: Routine3;
    268..339: Routine4;
    340..415: Routine5;
    416..477: Routine6;
    478..539: Routine7;
    540..670: Routine8;
    671..768: Routine9;
    769..792: Routine10;
    793..817: Routine11;
    822..900: Routine12;
    901..980: Routine13;
    981..981: Routine14;
    992..1019: Routine15;
    1020..1050: Routine16;
    1051..1081: Routine17;
    1082..1112: Routine18;
    1113..1143: Routine19;
    1144..1160: Routine20;
    1161..1179: Routine21;
    1180..1311: Routine22;
    1312..1312: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
