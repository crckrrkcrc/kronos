unit ExAot89_SIOqqBUS;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv2/SIOqqBUS.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init89(var Image: TCodeModule);
procedure Run89(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init89(var Image: TCodeModule);
  const DataBytes: array[0..191] of Byte = (
    83,73,79,113,113,66,85,83,0,0,0,0,219,1,0,0,215,1,0,0,215,1,0,0,199,1,0,0,208,1,0,0,
    202,1,0,0,205,1,0,0,215,1,0,0,211,1,0,0,215,1,0,0,219,1,0,0,10,4,0,0,203,3,0,0,
    178,1,0,0,204,2,0,0,178,2,0,0,43,3,0,0,184,3,0,0,214,3,0,0,232,3,0,0,72,0,0,0,
    151,0,0,0,187,0,0,0,77,1,0,0,122,1,0,0,145,1,0,0,220,1,0,0,88,2,0,0,240,2,0,0,
    33,0,0,0,48,0,0,0,32,0,0,0,201,0,0,0,18,0,0,0,4,0,0,0,15,0,0,0,0,1,0,0,
    14,0,0,0,4,0,0,0,9,0,0,0,64,0,0,0,8,0,0,0,16,0,0,0,2,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'SIOqqBUS'; Path := Name+'.pas';
    Pool := 14; Procs := 18; Code := Procs;
    Multi := 8; Extra := 657;
    Globals := 39; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 55;
    Imports[2].Target := 56;
    Imports[3].Target := 58;
  end end;

procedure Run89(var PC: Integer; const D: TDirectContext);
  procedure Routine9;
  label B72, B88, B93, B98, B105, B111, B116, B121, B150;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      72: goto B72;
      88: goto B88;
      93: goto B93;
      98: goto B98;
      105: goto B105;
      111: goto B111;
      116: goto B116;
      121: goto B121;
      150: goto B150;
    else D.Trap('invalid continuation') end;
  B72:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+6)] := 0;
    begin D.Step(88); goto B88 end;
  B88:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(150); goto B150 end else begin D.Step(93); goto B93 end;
  B93:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 98;
    D.Invoke(D.Target(4),16);
    Exit;
  B98:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(3) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(111); goto B111 end else begin D.Step(105); goto B105 end;
  B105:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (256));
    if v2=71 then D.Finished^ := True
    else if v2=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v2));
    Exit;
  B111:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(121); goto B121 end else begin D.Step(116); goto B116 end;
  B116:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    D.ReturnFrame();
    Exit;
  B121:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Global(9)];
    v6 := D.Words[D.Global(12)];
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    v8 := D.Bytes[D.ByteIndex(v4,v7)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v8);
    v9 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := LongInt(Int64(v10) + (6));
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := LongInt(Int64(v12) + (5));
    Inc(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Global(12)];
    v15 := LongInt(Int64(v14) + (1));
    v16 := v15 and (255);
    D.Words[D.Global(12)] := v16;
    begin D.Step(88); goto B88 end;
  B150:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B151, B165, B173, B179;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      151: goto B151;
      165: goto B165;
      173: goto B173;
      179: goto B179;
    else D.Trap('invalid continuation') end;
  B151:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (4095);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord((Cardinal(0)<32) and Odd(Cardinal(v4) shr (0 and 31)));
    if v5=0 then begin D.Step(173); goto B173 end else begin D.Step(165); goto B165 end;
  B165:
    D.Words[D.Check(D.Frame^+6)] := 7878656;
    begin D.Step(179); goto B179 end;
  B173:
    D.Words[D.Check(D.Frame^+6)] := 6830080;
    begin D.Step(179); goto B179 end;
  B179:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v2 or (v3);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B187, B206, B211, B242, B249, B251, B264, B290, B305, B311, B315, B325, B329;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      187: goto B187;
      206: goto B206;
      211: goto B211;
      242: goto B242;
      249: goto B249;
      251: goto B251;
      264: goto B264;
      290: goto B290;
      305: goto B305;
      311: goto B311;
      315: goto B315;
      325: goto B325;
      329: goto B329;
    else D.Trap('invalid continuation') end;
  B187:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v4)+6)] := 0;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(D.Frame^+5)] := v8;
    begin D.Step(206); goto B206 end;
  B206:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(329); goto B329 end else begin D.Step(211); goto B211 end;
  B211:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v3 := D.Words[D.Global(17)];
    v4 := LongInt(Int64(1024) + (v3));
    v5 := D.Words[D.Global(16)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := v6 and (1023);
    v8 := LongInt(Int64(1024) - (v7));
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := Ord(v9 > 0);
    if v10=0 then begin D.Step(305); goto B305 end else begin D.Step(242); goto B242 end;
  B242:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(251); goto B251 end else begin D.Step(249); goto B249 end;
  B249:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(251); goto B251 end;
  B251:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    begin D.Step(264); goto B264 end;
  B264:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Words[D.Global(17)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := v7 and (1023);
    D.Words[D.Global(17)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(264); goto B264 end else begin D.Step(290); goto B290 end;
  B290:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v3 := D.Words[D.Global(21)];
    v4 := D.Words[D.Global(23)];
    D.Ports[Word(v3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v5;
    begin D.Step(206); goto B206 end;
  B305:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 311;
    D.Invoke(D.Target(4),16);
    Exit;
  B311:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(325); goto B325 end else begin D.Step(315); goto B315 end;
  B315:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v4;
    D.ReturnFrame();
    Exit;
  B325:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v1;
    begin D.Step(206); goto B206 end;
  B329:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B333, B349, B355, B360, B365, B373, B377;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      333: goto B333;
      349: goto B349;
      355: goto B355;
      360: goto B360;
      365: goto B365;
      373: goto B373;
      377: goto B377;
    else D.Trap('invalid continuation') end;
  B333:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(Int64(v3)+19);
    v5 := KronosDivide(v4,20,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Global(14)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 349;
    D.Invoke(D.Target(4),16);
    Exit;
  B349:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(360); goto B360 end else begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    D.ReturnFrame();
    Exit;
  B360:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(373); goto B373 end else begin D.Step(365); goto B365 end;
  B365:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2147483135;
    D.ReturnFrame();
    Exit;
  B373:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 377;
    D.Invoke(D.Target(4),12);
    Exit;
  B377:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B378;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      378: goto B378;
    else D.Trap('invalid continuation') end;
  B378:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+3)] := 34;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 1920;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v4)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v6)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+9)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+10)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B401, B415, B422, B431;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      401: goto B401;
      415: goto B415;
      422: goto B422;
      431: goto B431;
    else D.Trap('invalid continuation') end;
  B401:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Global(13)];
    v6 := Ord(v4 <= v5);
    if v6=0 then begin D.Step(422); goto B422 end else begin D.Step(415); goto B415 end;
  B415:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Global(12)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+6)] := v4;
    begin D.Step(431); goto B431 end;
  B422:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Global(13)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(256) - (v4));
    D.Words[D.Check(Int64(v1)+6)] := v5;
    begin D.Step(431); goto B431 end;
  B431:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B434, B451, B454, B455, B457, B458, B460, B461, B463, B464, B466, B467, B469, B470, B471, B475;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      434: goto B434;
      451: goto B451;
      454: goto B454;
      455: goto B455;
      457: goto B457;
      458: goto B458;
      460: goto B460;
      461: goto B461;
      463: goto B463;
      464: goto B464;
      466: goto B466;
      467: goto B467;
      469: goto B469;
      470: goto B470;
      471: goto B471;
      475: goto B475;
    else D.Trap('invalid continuation') end;
  B434:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+3;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord((v5>=0) and (v5<=10));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(470); goto B470 end else begin D.Step(451); goto B451 end;
  B451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B454:
    D.ReturnFrame();
    Exit;
  B455:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 457;
    D.Enter(9,D.Frame^);
    Exit;
  B457:
    D.ReturnFrame();
    Exit;
  B458:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 460;
    D.Enter(12,D.Frame^);
    Exit;
  B460:
    D.ReturnFrame();
    Exit;
  B461:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 463;
    D.Enter(14,D.Frame^);
    Exit;
  B463:
    D.ReturnFrame();
    Exit;
  B464:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 466;
    D.Enter(11,D.Frame^);
    Exit;
  B466:
    D.ReturnFrame();
    Exit;
  B467:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 469;
    D.Enter(13,D.Frame^);
    Exit;
  B469:
    D.ReturnFrame();
    Exit;
  B470:
    v1 := D.Argument();
    begin D.Step(471); goto B471 end;
  B471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    begin D.Step(475); goto B475 end;
  B475:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B476, B478, B483, B490, B506, B526, B529, B534, B554, B587, B592, B594;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      476: goto B476;
      478: goto B478;
      483: goto B483;
      490: goto B490;
      506: goto B506;
      526: goto B526;
      529: goto B529;
      534: goto B534;
      554: goto B554;
      587: goto B587;
      592: goto B592;
      594: goto B594;
    else D.Trap('invalid continuation') end;
  B476:
    D.Reserve(2);
    begin D.Step(478); goto B478 end;
  B478:
    v1 := D.Global(26);
    v2 := D.Global(27);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 483;
    D.TransferProcess();
    Exit;
  B483:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(17)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(594); goto B594 end else begin D.Step(490); goto B490 end;
  B490:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := Ord(v3 >= 128);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(31)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(529); goto B529 end else begin D.Step(506); goto B506 end;
  B506:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(15) - (v2));
    D.Ports[Word(v1)] := v3;
    v4 := D.Words[D.Global(21)];
    D.Ports[Word(v4)] := 0;
    v5 := D.Words[D.Global(21)];
    D.Ports[Word(v5)] := 64;
    v6 := D.Global(26);
    v7 := D.Global(27);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 526;
    D.TransferProcess();
    Exit;
  B526:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(31)] := v1;
    begin D.Step(529); goto B529 end;
  B529:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(554); goto B554 end else begin D.Step(534); goto B534 end;
  B534:
    v1 := D.Words[D.Global(22)];
    D.Ports[Word(v1)] := 13;
    v2 := D.Words[D.Global(21)];
    D.Ports[Word(v2)] := 0;
    v3 := D.Words[D.Global(21)];
    D.Ports[Word(v3)] := 64;
    D.Words[D.Check(D.Frame^+4)] := 10;
    v4 := D.Global(26);
    v5 := D.Global(27);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 554;
    D.TransferProcess();
    Exit;
  B554:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (127);
    D.Ports[Word(v1)] := v3;
    v4 := D.Words[D.Global(21)];
    D.Ports[Word(v4)] := 0;
    v5 := D.Words[D.Global(16)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := v6 and (1023);
    D.Words[D.Global(16)] := v7;
    v8 := D.Words[D.Global(21)];
    D.Ports[Word(v8)] := 64;
    v9 := D.Words[D.Global(16)];
    v10 := D.Words[D.Global(17)];
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(478); goto B478 end else begin D.Step(587); goto B587 end;
  B587:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 592;
    D.Invoke(D.Target(4),12);
    Exit;
  B592:
    begin D.Step(478); goto B478 end;
  B594:
    v1 := D.Words[D.Global(21)];
    D.Ports[Word(v1)] := 0;
    begin D.Step(478); goto B478 end;
  end;
  procedure Routine16;
  label B600, B602, B614, B619, B626, B631, B639, B650, B662, B672, B683, B688;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      600: goto B600;
      602: goto B602;
      614: goto B614;
      619: goto B619;
      626: goto B626;
      631: goto B631;
      639: goto B639;
      650: goto B650;
      662: goto B662;
      672: goto B672;
      683: goto B683;
      688: goto B688;
    else D.Trap('invalid continuation') end;
  B600:
    D.Reserve(2);
    begin D.Step(602); goto B602 end;
  B602:
    v1 := D.Words[D.Global(20)];
    v2 := D.Ports[Word(v1)];
    v3 := v2 and (255);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(650); goto B650 end else begin D.Step(614); goto B614 end;
  B614:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(639); goto B639 end else begin D.Step(619); goto B619 end;
  B619:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(17)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(631); goto B631 end else begin D.Step(626); goto B626 end;
  B626:
    v1 := D.Words[D.Global(21)];
    D.Ports[Word(v1)] := 64;
    begin D.Step(631); goto B631 end;
  B631:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Global(7)] := v1;
    D.Words[D.Global(23)] := 64;
    begin D.Step(683); goto B683 end;
  B639:
    v1 := D.Words[D.Global(21)];
    D.Ports[Word(v1)] := 0;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Global(7)] := v2;
    D.Words[D.Global(23)] := 0;
    begin D.Step(683); goto B683 end;
  B650:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (63);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(10)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(683); goto B683 end else begin D.Step(662); goto B662 end;
  B662:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(11)] := v4;
    v5 := D.Words[D.Global(30)];
    if v5=0 then begin D.Step(683); goto B683 end else begin D.Step(672); goto B672 end;
  B672:
    v1 := D.Words[D.Global(25)];
    D.Words[D.Global(29)] := v1;
    v2 := D.Words[D.Global(28)];
    D.Words[D.Global(25)] := v2;
    D.Words[D.Global(30)] := 0;
    begin D.Step(683); goto B683 end;
  B683:
    v1 := D.Global(24);
    v2 := D.Global(25);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 688;
    D.TransferProcess();
    Exit;
  B688:
    begin D.Step(602); goto B602 end;
  end;
  procedure Routine4;
  label B690, B705, B715;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      690: goto B690;
      705: goto B705;
      715: goto B715;
    else D.Trap('invalid continuation') end;
  B690:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(13)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(12)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(715); goto B715 end else begin D.Step(705); goto B705 end;
  B705:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(13)] := v4;
    v5 := D.Words[D.Global(14)];
    D.ResultWord(v5);
    PC := 715;
    D.Invoke(D.Target(4),12);
    Exit;
  B715:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B716, B729, B737;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      716: goto B716;
      729: goto B729;
      737: goto B737;
    else D.Trap('invalid continuation') end;
  B716:
    D.Reserve(2);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Global(11)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(737); goto B737 end else begin D.Step(729); goto B729 end;
  B729:
    D.Words[D.Global(30)] := 1;
    v1 := D.Global(28);
    v2 := D.Global(29);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 737;
    D.TransferProcess();
    Exit;
  B737:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Global(10)];
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := v6 and (63);
    D.Words[D.Global(10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B752, B797, B810;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      752: goto B752;
      797: goto B797;
      810: goto B810;
    else D.Trap('invalid continuation') end;
  B752:
    D.Reserve(2);
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(30)] := 1;
    D.Words[D.Global(6)] := 19;
    D.Words[D.Global(11)] := 0;
    v2 := D.Words[D.Global(6)];
    D.Words[D.Global(7)] := v2;
    D.Words[D.Global(5)] := 17;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(31)] := 0;
    D.Words[D.Global(23)] := 64;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(3)] := 30;
    D.Words[D.Global(17)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 255;
    begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(797); goto B797 end else begin D.Step(810); goto B810 end;
  B810:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B811, B863, B871, B877, B884, B896, B908, B944;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      811: goto B811;
      863: goto B863;
      871: goto B871;
      877: goto B877;
      884: goto B884;
      896: goto B896;
      908: goto B908;
      944: goto B944;
    else D.Trap('invalid continuation') end;
  B811:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Global(19)] := v4;
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Global(20)] := v5;
    v6 := D.Words[D.Global(19)];
    v7 := LongInt(Int64(v6) + (2));
    D.Words[D.Global(21)] := v7;
    v8 := D.Words[D.Global(19)];
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Global(22)] := v9;
    v10 := D.Mask^;
    v11 := v10 and not (3);
    D.Mask^ := v11;
    D.Words[D.Check(D.Frame^+6)] := v10;
    v12 := D.Words[D.Global(19)];
    D.Ports[Word(v12)] := 64;
    v13 := D.Words[D.Global(19)];
    v14 := D.Ports[Word(v13)];
    D.Words[D.Check(D.Frame^+7)] := v14;
    v15 := D.Words[D.Global(19)];
    D.Ports[Word(v15)] := 0;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := v16 and (64);
    v18 := Ord(v17=0);
    if v18=0 then begin D.Step(871); goto B871 end else begin D.Step(863); goto B863 end;
  B863:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    D.ResultWord(-2147483391);
    D.ReturnFrame();
    Exit;
  B871:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 877;
    D.Invoke(D.Target(4),11);
    Exit;
  B877:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 884;
    D.Invoke(D.Target(4),11);
    Exit;
  B884:
    v1 := D.Token(0,16);
    v2 := D.Words[D.Global(33)];
    v3 := D.Global(24);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(48);
    D.ResultWord(v3);
    PC := 896;
    D.Invoke(D.Target(4),24);
    Exit;
  B896:
    v1 := D.Token(0,15);
    v2 := D.Words[D.Global(32)];
    v3 := D.Global(26);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(201);
    D.ResultWord(v3);
    PC := 908;
    D.Invoke(D.Target(4),24);
    Exit;
  B908:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,2 and 31);
    v3 := LongInt(Int64(v2) + (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Global(25);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Global(26)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Global(27);
    D.Words[D.Check(Int64(v12)+0)] := v13;
    v14 := D.Global(27);
    v15 := D.Global(26);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 944;
    D.TransferProcess();
    Exit;
  B944:
    v1 := D.Words[D.Global(21)];
    D.Ports[Word(v1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B952;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      952: goto B952;
    else D.Trap('invalid continuation') end;
  B952:
    D.Reserve(1);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Words[D.Global(21)];
    D.Ports[Word(v3)] := 0;
    v4 := D.Words[D.Global(19)];
    D.Ports[Word(v4)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B971, B975, B978;
  var v1, v2: LongInt;
  begin
    case PC of
      971: goto B971;
      975: goto B975;
      978: goto B978;
    else D.Trap('invalid continuation') end;
  B971:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(978); goto B978 end else begin D.Step(975); goto B975 end;
  B975:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B978:
    D.Words[D.Global(3)] := 30;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B982, B990, B991, B994, B997;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      982: goto B982;
      990: goto B990;
      991: goto B991;
      994: goto B994;
      997: goto B997;
    else D.Trap('invalid continuation') end;
  B982:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v3 <> v4);
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(991); goto B991 end else begin D.Step(990); goto B990 end;
  B990:
    D.ReturnFrame();
    Exit;
  B991:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(997); goto B997 end else begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  B997:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1000, B1024, B1029, B1032;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1000: goto B1000;
      1024: goto B1024;
      1029: goto B1029;
      1032: goto B1032;
    else D.Trap('invalid continuation') end;
  B1000:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ProcessBase^;
    D.Words[D.Global(28)] := v2;
    v3 := D.Mask^;
    v4 := v3 and not (3);
    D.Mask^ := v4;
    D.Words[D.Check(D.Frame^+5)] := v3;
    v5 := D.Words[D.Global(19)];
    D.Ports[Word(v5)] := 64;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := v6 and not (2);
    D.Mask^ := v7;
    PC := 1024;
    D.Invoke(D.Target(4),1);
    Exit;
  B1024:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1029;
    D.Invoke(D.Target(4),9);
    Exit;
  B1029:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    PC := 1032;
    D.IndirectCall();
    Exit;
  B1032:
    begin D.Step(1029); goto B1029 end;
  end;
  procedure Routine0;
  label B1034, B1036;
  begin
    case PC of
      1034: goto B1034;
      1036: goto B1036;
    else D.Trap('invalid continuation') end;
  B1034:
    PC := 1036;
    D.Enter(17,D.Frame^);
    Exit;
  B1036:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    72..150: Routine9;
    151..179: Routine10;
    187..329: Routine11;
    333..377: Routine12;
    378..378: Routine13;
    401..431: Routine14;
    434..475: Routine2;
    476..594: Routine15;
    600..688: Routine16;
    690..715: Routine4;
    716..737: Routine3;
    752..810: Routine17;
    811..944: Routine5;
    952..952: Routine6;
    971..978: Routine1;
    982..997: Routine7;
    1000..1032: Routine8;
    1034..1036: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
