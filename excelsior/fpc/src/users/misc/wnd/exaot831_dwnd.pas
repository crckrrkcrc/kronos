unit ExAot831_dwnd;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from wnd/dwnd.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init831(var Image: TCodeModule);
procedure Run831(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init831(var Image: TCodeModule);
  const DataBytes: array[0..151] of Byte = (
    100,119,110,100,0,0,0,0,112,97,112,101,114,46,114,97,119,0,0,0,114,0,0,0,43,32,45,32,120,0,0,0,
    37,115,0,0,37,115,0,0,122,111,111,109,0,0,0,0,111,112,101,110,32,97,108,108,0,0,0,0,99,97,115,99,
    97,100,101,0,113,117,105,116,0,0,0,0,121,6,0,0,52,0,0,0,60,0,0,0,94,0,0,0,243,0,0,0,
    31,1,0,0,68,1,0,0,123,1,0,0,238,1,0,0,61,2,0,0,132,2,0,0,169,2,0,0,175,5,0,0,
    10,0,0,0,0,1,0,0,9,0,0,0,14,0,0,0,3,0,0,0,10,0,0,0);

  begin with Image do begin
    Name := 'dwnd'; Path := Name+'.pas';
    Pool := 19; Procs := 13; Code := Procs;
    Multi := 3; Extra := 280;
    Globals := 32; SetLength(Imports,16);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 35;
    Imports[2].Target := 128;
    Imports[3].Target := 72;
    Imports[4].Target := 130;
    Imports[5].Target := 129;
    Imports[6].Target := 6;
    Imports[7].Target := 55;
    Imports[8].Target := 36;
    Imports[9].Target := 521;
    Imports[10].Target := 520;
    Imports[11].Target := 523;
    Imports[12].Target := 66;
    Imports[13].Target := 67;
    Imports[14].Target := 68;
    Imports[15].Target := 524;
  end end;

procedure Run831(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B52, B59;
  var v1: LongInt;
  begin
    case PC of
      52: goto B52;
      59: goto B59;
    else D.Trap('invalid continuation') end;
  B52:
    D.Reserve(1);
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 59;
    D.Invoke(D.Target(10),1);
    Exit;
  B59:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B60, B91;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      60: goto B60;
      91: goto B91;
    else D.Trap('invalid continuation') end;
  B60:
    D.SaveValues();
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Reserve(2);
    v10 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v9)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Global(9)];
    v15 := D.Words[D.Global(3)];
    v16 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 91;
    D.Invoke(D.Target(14),2);
    Exit;
  B91:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B94, B111, B117, B118, B138, B155, B159, B172, B183, B187, B201, B207, B213, B222, B227, B236, B242;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      94: goto B94;
      111: goto B111;
      117: goto B117;
      118: goto B118;
      138: goto B138;
      155: goto B155;
      159: goto B159;
      172: goto B172;
      183: goto B183;
      187: goto B187;
      201: goto B201;
      207: goto B207;
      213: goto B213;
      222: goto B222;
      227: goto B227;
      236: goto B236;
      242: goto B242;
    else D.Trap('invalid continuation') end;
  B94:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+2;
    v3 := D.Pool()+5;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 111;
    D.Invoke(D.Target(8),1);
    Exit;
  B111:
    v1 := D.ExternalWord(D.Target(8),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(118); goto B118 end else begin D.Step(117); goto B117 end;
  B117:
    D.ReturnFrame();
    Exit;
  B118:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+0)] := 480;
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v2)+1)] := 360;
    v3 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v3)+2)] := 15;
    v4 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v4)+5)] := 15;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 7;
    begin D.Step(138); goto B138 end;
  B138:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>7) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(138); goto B138 end else begin D.Step(155); goto B155 end;
  B155:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 3;
    begin D.Step(159); goto B159 end;
  B159:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v4);
    D.ResultWord(5400);
    PC := 172;
    D.Invoke(D.Target(16),4);
    Exit;
  B172:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(187); goto B187 end else begin D.Step(183); goto B183 end;
  B183:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B187:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>7) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(21600);
    PC := 201;
    D.Invoke(D.Target(8),30);
    Exit;
  B201:
    v1 := D.ExternalWord(D.Target(8),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(213); goto B213 end else begin D.Step(207); goto B207 end;
  B207:
    v1 := D.ExternalWord(D.Target(8),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B213:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(159); goto B159 end else begin D.Step(222); goto B222 end;
  B222:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 227;
    D.Invoke(D.Target(8),3);
    Exit;
  B227:
    v1 := D.ExternalWord(D.Target(1),7);
    v2 := D.Token(0,2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 236;
    D.Invoke(D.Target(1),5);
    Exit;
  B236:
    v1 := D.ExternalWord(D.Target(1),7);
    D.ResultWord(v1);
    PC := 242;
    D.Invoke(D.Target(1),21);
    Exit;
  B242:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B243, B274, B282, B286;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      243: goto B243;
      274: goto B274;
      282: goto B282;
      286: goto B286;
    else D.Trap('invalid continuation') end;
  B243:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (13));
    D.ForwardWords(v2,v4,10);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 3;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := LongInt(Int64(v12) - (1));
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v10);
    D.ResultWord(v13);
    PC := 274;
    D.Invoke(D.Target(1),43);
    Exit;
  B274:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(286); goto B286 end else begin D.Step(282); goto B282 end;
  B282:
    v1 := D.ExternalWord(D.Target(1),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B286:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B287, B290, B321;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      287: goto B287;
      290: goto B290;
      321: goto B321;
    else D.Trap('invalid continuation') end;
  B287:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 290;
    D.Enter(4,D.Frame^);
    Exit;
  B290:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (13));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v6) - (13));
    D.Words[D.Check(Int64(v1)+3)] := v7;
    v8 := D.ExternalWord(D.Target(11),2);
    v9 := D.Pool()+6;
    v10 := -(1);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v10);
    PC := 321;
    D.Invoke(D.Target(1),52);
    Exit;
  B321:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B324, B331, B339, B351, B353, B357, B364, B376, B378;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      324: goto B324;
      331: goto B331;
      339: goto B339;
      351: goto B351;
      353: goto B353;
      357: goto B357;
      364: goto B364;
      376: goto B376;
      378: goto B378;
    else D.Trap('invalid continuation') end;
  B324:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then begin D.Step(353); goto B353 end else begin D.Step(331); goto B331 end;
  B331:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 360);
    if v3=0 then begin D.Step(353); goto B353 end else begin D.Step(339); goto B339 end;
  B339:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v5) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 351;
    D.Invoke(D.Target(1),9);
    Exit;
  B351:
    begin D.Step(376); goto B376 end;
  B353:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(376); goto B376 end else begin D.Step(357); goto B357 end;
  B357:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 > 45);
    if v3=0 then begin D.Step(376); goto B376 end else begin D.Step(364); goto B364 end;
  B364:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,1 and 31);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := SarLongInt(v5,1 and 31);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 376;
    D.Invoke(D.Target(1),9);
    Exit;
  B376:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 378;
    D.Enter(5,D.Frame^);
    Exit;
  B378:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B379, B394, B402, B405, B407, B408, B413, B416, B418, B419, B424, B427, B429, B430, B436, B454, B460, B464, B472, B483, B489, B493;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      379: goto B379;
      394: goto B394;
      402: goto B402;
      405: goto B405;
      407: goto B407;
      408: goto B408;
      413: goto B413;
      416: goto B416;
      418: goto B418;
      419: goto B419;
      424: goto B424;
      427: goto B427;
      429: goto B429;
      430: goto B430;
      436: goto B436;
      454: goto B454;
      460: goto B460;
      464: goto B464;
      472: goto B472;
      483: goto B483;
      489: goto B489;
      493: goto B493;
    else D.Trap('invalid continuation') end;
  B379:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 394;
    D.Invoke(D.Target(1),24);
    Exit;
  B394:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(1),7);
    v3 := Ord(v1 = v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(405); goto B405 end end else begin D.Step(402); goto B402 end;
  B402:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(405); goto B405 end;
  B405:
    v1 := D.Argument();
    if v1=0 then begin D.Step(408); goto B408 end else begin D.Step(407); goto B407 end;
  B407:
    D.ReturnFrame();
    Exit;
  B408:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 = v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(416); goto B416 end end else begin D.Step(413); goto B413 end;
  B413:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(416); goto B416 end;
  B416:
    v1 := D.Argument();
    if v1=0 then begin D.Step(419); goto B419 end else begin D.Step(418); goto B418 end;
  B418:
    D.ReturnFrame();
    Exit;
  B419:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(427); goto B427 end end else begin D.Step(424); goto B424 end;
  B424:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(427); goto B427 end;
  B427:
    v1 := D.Argument();
    if v1=0 then begin D.Step(430); goto B430 end else begin D.Step(429); goto B429 end;
  B429:
    D.ReturnFrame();
    Exit;
  B430:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(464); goto B464 end else begin D.Step(436); goto B436 end;
  B436:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (13));
    D.ForwardWords(v1,v4,10);
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := 3;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 454;
    D.Invoke(D.Target(1),38);
    Exit;
  B454:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(464); goto B464 end else begin D.Step(460); goto B460 end;
  B460:
    v1 := D.ExternalWord(D.Target(1),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B464:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v4);
    PC := 472;
    D.Invoke(D.Target(1),15);
    Exit;
  B472:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (13));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 483;
    D.Invoke(D.Target(1),38);
    Exit;
  B483:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(493); goto B493 end else begin D.Step(489); goto B489 end;
  B489:
    v1 := D.ExternalWord(D.Target(1),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B493:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B494, B532, B540, B544, B548, B554, B558, B560, B565, B568;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      494: goto B494;
      532: goto B532;
      540: goto B540;
      544: goto B544;
      548: goto B548;
      554: goto B554;
      558: goto B558;
      560: goto B560;
      565: goto B565;
      568: goto B568;
    else D.Trap('invalid continuation') end;
  B494:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Reserve(4);
    v4 := D.Check(D.Frame^+6);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.ExternalWord(D.Target(1),7);
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+3)] := v7;
    v8 := D.Words[D.Global(4)];
    if Cardinal(v8)>31 then D.Trap('set element');
    v9 := LongInt(Cardinal(1) shl v8);
    v10 := 15 and not (v9);
    v11 := D.Words[D.Global(4)];
    if Cardinal(v11)>31 then D.Trap('set element');
    v12 := LongInt(Cardinal(1) shl v11);
    v13 := D.Token(1,4);
    D.ResultWord(90);
    D.ResultWord(50);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 532;
    D.Invoke(D.Target(1),2);
    Exit;
  B532:
    D.Release(4);
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(544); goto B544 end else begin D.Step(540); goto B540 end;
  B540:
    v1 := D.ExternalWord(D.Target(1),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B544:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 548;
    D.Invoke(D.Target(1),6);
    Exit;
  B548:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(558); goto B558 end else begin D.Step(554); goto B554 end;
  B554:
    v1 := D.ExternalWord(D.Target(1),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B558:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 560;
    D.Enter(5,D.Frame^);
    Exit;
  B560:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(568); goto B568 end else begin D.Step(565); goto B565 end;
  B565:
    D.Words[D.Global(4)] := 0;
    D.ReturnFrame();
    Exit;
  B568:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(4)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B573, B589, B594, B599, B604, B609, B614, B619, B628, B636, B640, B643;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      573: goto B573;
      589: goto B589;
      594: goto B594;
      599: goto B599;
      604: goto B604;
      609: goto B609;
      614: goto B614;
      619: goto B619;
      628: goto B628;
      636: goto B636;
      640: goto B640;
      643: goto B643;
    else D.Trap('invalid continuation') end;
  B573:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 330;
    v1 := D.ExternalWord(D.Target(1),7);
    v2 := D.Words[D.Check(Int64(v1)+25)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(589); goto B589 end;
  B589:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(643); goto B643 end else begin D.Step(594); goto B594 end;
  B594:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(636); goto B636 end else begin D.Step(599); goto B599 end;
  B599:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(636); goto B636 end else begin D.Step(604); goto B604 end;
  B604:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(636); goto B636 end else begin D.Step(609); goto B609 end;
  B609:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(636); goto B636 end else begin D.Step(614); goto B614 end;
  B614:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(636); goto B636 end else begin D.Step(619); goto B619 end;
  B619:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) - (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 628;
    D.Invoke(D.Target(1),8);
    Exit;
  B628:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],10);
    v2 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v2)],3);
    begin D.Step(636); goto B636 end;
  B636:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 640;
    D.Invoke(D.Target(1),25);
    Exit;
  B640:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(589); goto B589 end;
  B643:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B644, B659, B661;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      644: goto B644;
      659: goto B659;
      661: goto B661;
    else D.Trap('invalid continuation') end;
  B644:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := Ord(v6 < 8);
    if v7=0 then begin D.Step(661); goto B661 end else begin D.Step(659); goto B659 end;
  B659:
    D.Words[D.Check(D.Frame^+6)] := 8;
    begin D.Step(661); goto B661 end;
  B661:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdMod);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Global(11)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := v9 and (255);
    D.Words[D.Global(11)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B681, B755, B759, B765, B775, B780, B784, B789, B796, B799, B801, B808, B815, B823, B830, B831, B833, B838, B845, B850, B854, B861, B871, B873, B880, B885, B887, B894, B906, B910, B936, B945, B952, B955, B960, B966, B971, B975, B978, B980, B986, B991, B995, B1001, B1006, B1010, B1014, B1017, B1023, B1028, B1032, B1033, B1036, B1042, B1047, B1051, B1054, B1057, B1064, B1070, B1087, B1094, B1102, B1110, B1117, B1121, B1138, B1150, B1206, B1213, B1237, B1319, B1333, B1356, B1366, B1373, B1378, B1384, B1389, B1394, B1406, B1414, B1417, B1420, B1429, B1432, B1435, B1445, B1450;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45: LongInt;
  begin
    case PC of
      681: goto B681;
      755: goto B755;
      759: goto B759;
      765: goto B765;
      775: goto B775;
      780: goto B780;
      784: goto B784;
      789: goto B789;
      796: goto B796;
      799: goto B799;
      801: goto B801;
      808: goto B808;
      815: goto B815;
      823: goto B823;
      830: goto B830;
      831: goto B831;
      833: goto B833;
      838: goto B838;
      845: goto B845;
      850: goto B850;
      854: goto B854;
      861: goto B861;
      871: goto B871;
      873: goto B873;
      880: goto B880;
      885: goto B885;
      887: goto B887;
      894: goto B894;
      906: goto B906;
      910: goto B910;
      936: goto B936;
      945: goto B945;
      952: goto B952;
      955: goto B955;
      960: goto B960;
      966: goto B966;
      971: goto B971;
      975: goto B975;
      978: goto B978;
      980: goto B980;
      986: goto B986;
      991: goto B991;
      995: goto B995;
      1001: goto B1001;
      1006: goto B1006;
      1010: goto B1010;
      1014: goto B1014;
      1017: goto B1017;
      1023: goto B1023;
      1028: goto B1028;
      1032: goto B1032;
      1033: goto B1033;
      1036: goto B1036;
      1042: goto B1042;
      1047: goto B1047;
      1051: goto B1051;
      1054: goto B1054;
      1057: goto B1057;
      1064: goto B1064;
      1070: goto B1070;
      1087: goto B1087;
      1094: goto B1094;
      1102: goto B1102;
      1110: goto B1110;
      1117: goto B1117;
      1121: goto B1121;
      1138: goto B1138;
      1150: goto B1150;
      1206: goto B1206;
      1213: goto B1213;
      1237: goto B1237;
      1319: goto B1319;
      1333: goto B1333;
      1356: goto B1356;
      1366: goto B1366;
      1373: goto B1373;
      1378: goto B1378;
      1384: goto B1384;
      1389: goto B1389;
      1394: goto B1394;
      1406: goto B1406;
      1414: goto B1414;
      1417: goto B1417;
      1420: goto B1420;
      1429: goto B1429;
      1432: goto B1432;
      1435: goto B1435;
      1445: goto B1445;
      1450: goto B1450;
    else D.Trap('invalid continuation') end;
  B681:
    D.Reserve(23);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+23)] := v1;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+24)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+25)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 240;
    D.Words[D.Check(D.Frame^+7)] := 180;
    v4 := D.Words[D.Check(D.Frame^+23)];
    D.Words[D.Check(Int64(v4)+8)] := 0;
    v5 := D.Words[D.Check(D.Frame^+23)];
    D.Words[D.Check(Int64(v5)+9)] := 0;
    v6 := D.Words[D.Check(D.Frame^+23)];
    D.Words[D.Check(Int64(v6)+1)] := 9;
    v7 := D.Words[D.Check(D.Frame^+23)];
    D.Words[D.Check(Int64(v7)+0)] := 2;
    v8 := D.Words[D.Check(D.Frame^+23)];
    D.Words[D.Check(Int64(v8)+4)] := 0;
    v9 := D.Words[D.Check(D.Frame^+23)];
    D.Words[D.Check(Int64(v9)+6)] := 480;
    v10 := D.Words[D.Check(D.Frame^+23)];
    D.Words[D.Check(Int64(v10)+5)] := 0;
    v11 := D.Words[D.Check(D.Frame^+23)];
    D.Words[D.Check(Int64(v11)+7)] := 360;
    v12 := D.Words[D.Check(D.Frame^+23)];
    D.Words[D.Check(Int64(v12)+2)] := 9;
    v13 := D.Words[D.Check(D.Frame^+23)];
    D.Words[D.Check(Int64(v13)+3)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+22)] := 32;
    begin D.Step(755); goto B755 end;
  B755:
    D.ResultWord(1);
    PC := 759;
    D.Invoke(D.Target(6),5);
    Exit;
  B759:
    v1 := D.ExternalWord(D.Target(13),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+21)] := v2;
    begin D.Step(765); goto B765 end;
  B765:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 20;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 775;
    D.Invoke(D.Target(6),2);
    Exit;
  B775:
    D.Release(1);
    PC := 780;
    D.Invoke(D.Target(10),5);
    Exit;
  B780:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(894); goto B894 end else begin D.Step(784); goto B784 end;
  B784:
    v1 := D.Check(D.Frame^+22);
    D.ResultWord(v1);
    PC := 789;
    D.Invoke(D.Target(10),1);
    Exit;
  B789:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(801); goto B801 end else begin D.Step(796); goto B796 end;
  B796:
    D.Finished^ := True;
    Exit;
  B799:
    begin D.Step(894); goto B894 end;
  B801:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 = 110);
    if v2=0 then begin D.Step(823); goto B823 end else begin D.Step(808); goto B808 end;
  B808:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 815;
    D.Enter(8,D.Frame^);
    Exit;
  B815:
    v1 := D.ExternalWord(D.Target(1),7);
    v2 := D.Words[D.Check(Int64(v1)+24)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(894); goto B894 end;
  B823:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 = 99);
    if v2=0 then begin D.Step(833); goto B833 end else begin D.Step(830); goto B830 end;
  B830:
    PC := 831;
    D.Enter(9,D.Frame^);
    Exit;
  B831:
    begin D.Step(894); goto B894 end;
  B833:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(894); goto B894 end else begin D.Step(838); goto B838 end;
  B838:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 = 120);
    if v2=0 then begin D.Step(854); goto B854 end else begin D.Step(845); goto B845 end;
  B845:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 850;
    D.Invoke(D.Target(1),3);
    Exit;
  B850:
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    begin D.Step(894); goto B894 end;
  B854:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 = 109);
    if v2=0 then begin D.Step(873); goto B873 end else begin D.Step(861); goto B861 end;
  B861:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 871;
    D.Invoke(D.Target(1),8);
    Exit;
  B871:
    begin D.Step(894); goto B894 end;
  B873:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 = 43);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(885); goto B885 end end else begin D.Step(880); goto B880 end;
  B880:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 = 45);
    D.ResultWord(v2);
    begin D.Step(885); goto B885 end;
  B885:
    v1 := D.Argument();
    if v1=0 then begin D.Step(894); goto B894 end else begin D.Step(887); goto B887 end;
  B887:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := Ord(v2 = 43);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 894;
    D.Enter(6,D.Frame^);
    Exit;
  B894:
    v1 := D.ExternalWord(D.Target(13),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(765); goto B765 end else begin D.Step(906); goto B906 end;
  B906:
    D.ResultWord(0);
    PC := 910;
    D.Invoke(D.Target(6),5);
    Exit;
  B910:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.ExternalWord(D.Target(6),7);
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.ExternalWord(D.Target(6),6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.ExternalWord(D.Target(6),7);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+20)];
    v10 := v9 and (2);
    if v10=0 then begin D.Step(960); goto B960 end else begin D.Step(936); goto B936 end;
  B936:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 945;
    D.Invoke(D.Target(13),1);
    Exit;
  B945:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := v1 and (2);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(936); goto B936 end else begin D.Step(952); goto B952 end;
  B952:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 955;
    D.Enter(8,D.Frame^);
    Exit;
  B955:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 960;
    D.Enter(7,D.Frame^);
    Exit;
  B960:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(980); goto B980 end else begin D.Step(966); goto B966 end;
  B966:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 971;
    D.Invoke(D.Target(1),24);
    Exit;
  B971:
    v1 := D.Words[D.Global(5)];
    v2 := D.Argument();
    v3 := Ord(v2 = v1);
    if v3=0 then begin D.Step(980); goto B980 end else begin D.Step(975); goto B975 end;
  B975:
    PC := 978;
    D.Invoke(D.Target(7),64);
    Exit;
  B978:
    begin D.Step(755); goto B755 end;
  B980:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(1017); goto B1017 end else begin D.Step(986); goto B986 end;
  B986:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 991;
    D.Invoke(D.Target(1),24);
    Exit;
  B991:
    v1 := D.Words[D.Global(6)];
    v2 := D.Argument();
    v3 := Ord(v2 = v1);
    if v3=0 then begin D.Step(1017); goto B1017 end else begin D.Step(995); goto B995 end;
  B995:
    v1 := D.ExternalWord(D.Target(1),7);
    v2 := D.Words[D.Check(Int64(v1)+24)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1001); goto B1001 end;
  B1001:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(755); goto B755 end else begin D.Step(1006); goto B1006 end;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1010;
    D.Invoke(D.Target(1),6);
    Exit;
  B1010:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1014;
    D.Invoke(D.Target(1),26);
    Exit;
  B1014:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1001); goto B1001 end;
  B1017:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(1036); goto B1036 end else begin D.Step(1023); goto B1023 end;
  B1023:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1028;
    D.Invoke(D.Target(1),24);
    Exit;
  B1028:
    v1 := D.Words[D.Global(7)];
    v2 := D.Argument();
    v3 := Ord(v2 = v1);
    if v3=0 then begin D.Step(1036); goto B1036 end else begin D.Step(1032); goto B1032 end;
  B1032:
    PC := 1033;
    D.Enter(9,D.Frame^);
    Exit;
  B1033:
    begin D.Step(755); goto B755 end;
  B1036:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(1057); goto B1057 end else begin D.Step(1042); goto B1042 end;
  B1042:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1047;
    D.Invoke(D.Target(1),24);
    Exit;
  B1047:
    v1 := D.Words[D.Global(8)];
    v2 := D.Argument();
    v3 := Ord(v2 = v1);
    if v3=0 then begin D.Step(1057); goto B1057 end else begin D.Step(1051); goto B1051 end;
  B1051:
    D.Finished^ := True;
    Exit;
  B1054:
    begin D.Step(755); goto B755 end;
  B1057:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(1366); goto B1366 end else begin D.Step(1064); goto B1064 end;
  B1064:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1366); goto B1366 end else begin D.Step(1070); goto B1070 end;
  B1070:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (13));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+24)];
    D.Words[D.Check(Int64(v4)+0)] := 2;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+26)] := 29;
    begin D.Step(1087); goto B1087 end;
  B1087:
    v1 := -(8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) + (8));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1094;
    D.Enter(10,D.Frame^);
    Exit;
  B1094:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := -(8);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (8));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1102;
    D.Enter(10,D.Frame^);
    Exit;
  B1102:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := SarLongInt(v3,3 and 31);
    D.ResultWord(4);
    D.ResultWord(v4);
    PC := 1110;
    D.Enter(10,D.Frame^);
    Exit;
  B1110:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := SarLongInt(v3,3 and 31);
    D.ResultWord(4);
    D.ResultWord(v4);
    PC := 1117;
    D.Enter(10,D.Frame^);
    Exit;
  B1117:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    D.ResultWord(1);
    D.ResultWord(15);
    PC := 1121;
    D.Enter(10,D.Frame^);
    Exit;
  B1121:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+24)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1138;
    D.Invoke(D.Target(1),49);
    Exit;
  B1138:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1087); goto B1087 end else begin D.Step(1150); goto B1150 end;
  B1150:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+24)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v1)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+24)];
    v10 := D.ExternalWord(D.Target(6),7);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) - (v12));
    v14 := D.Words[D.Check(D.Frame^+24)];
    v15 := D.Words[D.Check(Int64(v14)+9)];
    v16 := LongInt(Int64(v13) - (v15));
    D.Words[D.Check(Int64(v9)+5)] := v16;
    v17 := D.Words[D.Check(D.Frame^+24)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+2)];
    v20 := SarLongInt(v19,3 and 31);
    D.Words[D.Check(Int64(v17)+6)] := v20;
    v21 := D.Words[D.Check(D.Frame^+24)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(Int64(v22)+3)];
    v24 := SarLongInt(v23,3 and 31);
    D.Words[D.Check(Int64(v21)+7)] := v24;
    v25 := D.Words[D.Check(D.Frame^+25)];
    v26 := D.Words[D.Check(D.Frame^+24)];
    D.ForwardWords(v25,v26,10);
    v27 := D.Words[D.Check(D.Frame^+24)];
    v28 := D.Words[D.Check(D.Frame^+4)];
    v29 := D.Words[D.Check(Int64(v28)+7)];
    D.Words[D.Check(Int64(v27)+2)] := v29;
    v30 := D.Words[D.Check(D.Frame^+25)];
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := D.Words[D.Check(Int64(v31)+7)];
    D.Words[D.Check(Int64(v30)+2)] := v32;
    begin D.Step(1206); goto B1206 end;
  B1206:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(755); goto B755 end else begin D.Step(1213); goto B1213 end;
  B1213:
    v1 := D.Words[D.Check(D.Frame^+24)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+25)];
    D.Words[D.Check(Int64(v2)+2)] := 2;
    v3 := D.Words[D.Check(D.Frame^+25)];
    D.Words[D.Check(Int64(v3)+0)] := 2;
    v4 := D.Words[D.Check(D.Frame^+24)];
    D.Words[D.Check(Int64(v4)+0)] := 2;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 1237;
    D.Invoke(D.Target(6),2);
    Exit;
  B1237:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+25)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v1)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+25)];
    v10 := D.ExternalWord(D.Target(6),7);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) - (v12));
    v14 := D.Words[D.Check(D.Frame^+25)];
    v15 := D.Words[D.Check(Int64(v14)+9)];
    v16 := LongInt(Int64(v13) - (v15));
    D.Words[D.Check(Int64(v9)+5)] := v16;
    v17 := D.Words[D.Check(D.Frame^+25)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+2)];
    v20 := SarLongInt(v19,3 and 31);
    D.Words[D.Check(Int64(v17)+6)] := v20;
    v21 := D.Words[D.Check(D.Frame^+25)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(Int64(v22)+3)];
    v24 := SarLongInt(v23,3 and 31);
    D.Words[D.Check(Int64(v21)+7)] := v24;
    v25 := D.Words[D.Check(D.Frame^+25)];
    D.Words[D.Check(Int64(v25)+0)] := 0;
    v26 := D.Words[D.Check(D.Frame^+24)];
    v27 := D.Words[D.Check(D.Frame^+4)];
    v28 := D.Words[D.Check(Int64(v27)+7)];
    D.Words[D.Check(Int64(v26)+2)] := v28;
    v29 := D.Words[D.Check(D.Frame^+24)];
    v30 := D.Words[D.Check(D.Frame^+4)];
    v31 := D.Words[D.Check(Int64(v30)+2)];
    v32 := SarLongInt(v31,3 and 31);
    D.Words[D.Check(Int64(v29)+6)] := v32;
    v33 := D.Words[D.Check(D.Frame^+24)];
    v34 := D.Words[D.Check(D.Frame^+4)];
    v35 := D.Words[D.Check(Int64(v34)+3)];
    v36 := SarLongInt(v35,3 and 31);
    D.Words[D.Check(Int64(v33)+7)] := v36;
    v37 := D.Words[D.Check(D.Frame^+25)];
    v38 := D.Words[D.Check(D.Frame^+4)];
    v39 := D.Words[D.Check(Int64(v38)+7)];
    D.Words[D.Check(Int64(v37)+2)] := v39;
    v40 := D.Words[D.Check(D.Frame^+25)];
    v41 := LongInt(Int64(v40) + (4));
    v42 := D.Words[D.Check(D.Frame^+25)];
    v43 := LongInt(Int64(v42) + (4));
    v44 := D.Words[D.Check(D.Frame^+4)];
    v45 := D.Check(Int64(v44)+17);
    D.ResultWord(v41);
    D.ResultWord(v43);
    D.ResultWord(v45);
    PC := 1319;
    D.Invoke(D.Target(14),1);
    Exit;
  B1319:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+24)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(Int64(v5)+17);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1333;
    D.Invoke(D.Target(14),1);
    Exit;
  B1333:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+25)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+25)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+25)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+24)];
    v10 := LongInt(Int64(v9) + (4));
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1356;
    D.Invoke(D.Target(1),35);
    Exit;
  B1356:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(13),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+20)] := v2;
    begin D.Step(1206); goto B1206 end;
  B1366:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(755); goto B755 end else begin D.Step(1373); goto B1373 end;
  B1373:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1378;
    D.Enter(7,D.Frame^);
    Exit;
  B1378:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(755); goto B755 end else begin D.Step(1384); goto B1384 end;
  B1384:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1389;
    D.Invoke(D.Target(1),24);
    Exit;
  B1389:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 = v1);
    if v3=0 then begin D.Step(755); goto B755 end else begin D.Step(1394); goto B1394 end;
  B1394:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (15));
    v8 := Ord(v1 >= v7);
    if v8=0 then begin D.Step(755); goto B755 end else begin D.Step(1406); goto B1406 end;
  B1406:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := Ord(v4 < 14);
    if v5=0 then begin D.Step(1420); goto B1420 end else begin D.Step(1414); goto B1414 end;
  B1414:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1417;
    D.Enter(6,D.Frame^);
    Exit;
  B1417:
    begin D.Step(755); goto B755 end;
  B1420:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := Ord(v4 < 30);
    if v5=0 then begin D.Step(1435); goto B1435 end else begin D.Step(1429); goto B1429 end;
  B1429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1432;
    D.Enter(6,D.Frame^);
    Exit;
  B1432:
    begin D.Step(755); goto B755 end;
  B1435:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := Ord(v4 < 44);
    if v5=0 then begin D.Step(755); goto B755 end else begin D.Step(1445); goto B1445 end;
  B1445:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1450;
    D.Invoke(D.Target(1),3);
    Exit;
  B1450:
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    begin D.Step(755); goto B755 end;
  end;
  procedure Routine12;
  label B1455, B1487, B1495, B1499, B1506, B1512, B1516, B1538, B1552, B1558, B1562, B1569, B1575, B1579, B1585, B1589, B1592, B1629, B1637, B1641, B1646, B1652, B1656;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1455: goto B1455;
      1487: goto B1487;
      1495: goto B1495;
      1499: goto B1499;
      1506: goto B1506;
      1512: goto B1512;
      1516: goto B1516;
      1538: goto B1538;
      1552: goto B1552;
      1558: goto B1558;
      1562: goto B1562;
      1569: goto B1569;
      1575: goto B1575;
      1579: goto B1579;
      1585: goto B1585;
      1589: goto B1589;
      1592: goto B1592;
      1629: goto B1629;
      1637: goto B1637;
      1641: goto B1641;
      1646: goto B1646;
      1652: goto B1652;
      1656: goto B1656;
    else D.Trap('invalid continuation') end;
  B1455:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(4);
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.ExternalWord(D.Target(1),7);
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+3)] := v9;
    v10 := D.Token(1,4);
    D.ResultWord(48);
    D.ResultWord(16);
    D.ResultWord(7);
    D.ResultWord(8);
    D.ResultWord(v10);
    PC := 1487;
    D.Invoke(D.Target(1),2);
    Exit;
  B1487:
    D.Release(4);
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1499); goto B1499 end else begin D.Step(1495); goto B1495 end;
  B1495:
    v1 := D.ExternalWord(D.Target(1),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B1499:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1506;
    D.Invoke(D.Target(1),8);
    Exit;
  B1506:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1516); goto B1516 end else begin D.Step(1512); goto B1512 end;
  B1512:
    v1 := D.ExternalWord(D.Target(1),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B1516:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.ExternalWord(D.Target(11),2);
    v4 := D.Pool()+8;
    v5 := D.Reserve(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 1538;
    D.Invoke(D.Target(1),57);
    Exit;
  B1538:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.ExternalWord(D.Target(11),2);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1552;
    D.Invoke(D.Target(1),9);
    Exit;
  B1552:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1562); goto B1562 end else begin D.Step(1558); goto B1558 end;
  B1558:
    v1 := D.ExternalWord(D.Target(1),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B1562:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1569;
    D.Invoke(D.Target(1),8);
    Exit;
  B1569:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1579); goto B1579 end else begin D.Step(1575); goto B1575 end;
  B1575:
    v1 := D.ExternalWord(D.Target(1),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B1579:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1589); goto B1589 end else begin D.Step(1585); goto B1585 end;
  B1585:
    v1 := D.ExternalWord(D.Target(1),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B1589:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1592;
    D.Enter(4,D.Frame^);
    Exit;
  B1592:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (13));
    D.Words[D.Check(Int64(v2)+1)] := v7;
    D.Words[D.Check(Int64(v2)+2)] := 2;
    D.Words[D.Check(Int64(v2)+3)] := 1;
    v8 := D.ExternalWord(D.Target(11),2);
    v9 := D.Pool()+9;
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(2);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 1629;
    D.Invoke(D.Target(1),52);
    Exit;
  B1629:
    D.Release(5);
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1641); goto B1641 end else begin D.Step(1637); goto B1637 end;
  B1637:
    v1 := D.ExternalWord(D.Target(1),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B1641:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1646;
    D.Invoke(D.Target(1),6);
    Exit;
  B1646:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1656); goto B1656 end else begin D.Step(1652); goto B1652 end;
  B1652:
    v1 := D.ExternalWord(D.Target(1),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B1656:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1657, B1674, B1699, B1711, B1746, B1759, B1771, B1783, B1795, B1796;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1657: goto B1657;
      1674: goto B1674;
      1699: goto B1699;
      1711: goto B1711;
      1746: goto B1746;
      1759: goto B1759;
      1771: goto B1771;
      1783: goto B1783;
      1795: goto B1795;
      1796: goto B1796;
    else D.Trap('invalid continuation') end;
  B1657:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(14)] := 255;
    begin D.Step(1674); goto B1674 end;
  B1674:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(13)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(13)];
    v4 := LongInt(Int64(v3) * (113));
    v5 := D.Check(Int64(v4)+17);
    v6 := KronosDivide(v5,257,kdMod);
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Words[D.Global(13)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Global(13)] := v8;
    v9 := D.Words[D.Global(14)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(1674); goto B1674 end else begin D.Step(1699); goto B1699 end;
  B1699:
    D.Words[D.Global(11)] := 0;
    v1 := D.Global(2);
    D.ResultWord(1145913892);
    D.ResultWord(v1);
    PC := 1711;
    D.Invoke(D.Target(12),8);
    Exit;
  B1711:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := 15;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+2)] := 15;
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v5)+4)] := 0;
    v6 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v6)+5)] := 0;
    v7 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v7)+6)] := 480;
    v8 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v8)+7)] := 360;
    v9 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v9)+8)] := 0;
    v10 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v10)+9)] := 0;
    PC := 1746;
    D.Enter(3,D.Frame^);
    Exit;
  B1746:
    D.Words[D.Global(4)] := 3;
    v1 := D.Global(5);
    v2 := D.Pool()+10;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(0);
    D.ResultWord(340);
    PC := 1759;
    D.Enter(12,D.Frame^);
    Exit;
  B1759:
    v1 := D.Global(6);
    v2 := D.Pool()+12;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(80);
    D.ResultWord(340);
    PC := 1771;
    D.Enter(12,D.Frame^);
    Exit;
  B1771:
    v1 := D.Global(7);
    v2 := D.Pool()+15;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(160);
    D.ResultWord(340);
    PC := 1783;
    D.Enter(12,D.Frame^);
    Exit;
  B1783:
    v1 := D.Global(8);
    v2 := D.Pool()+17;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(240);
    D.ResultWord(340);
    PC := 1795;
    D.Enter(12,D.Frame^);
    Exit;
  B1795:
    PC := 1796;
    D.Enter(11,D.Frame^);
    Exit;
  B1796:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    52..59: Routine1;
    60..91: Routine2;
    94..242: Routine3;
    243..286: Routine4;
    287..321: Routine5;
    324..378: Routine6;
    379..493: Routine7;
    494..568: Routine8;
    573..643: Routine9;
    644..661: Routine10;
    681..1450: Routine11;
    1455..1656: Routine12;
    1657..1796: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
