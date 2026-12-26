unit ExAot525_sioqqbusr;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv2/sioqqbusr.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init525(var Image: TCodeModule);
procedure Run525(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init525(var Image: TCodeModule);
  const DataBytes: array[0..163] of Byte = (
    83,73,79,113,113,66,85,83,0,0,0,0,182,1,0,0,178,1,0,0,178,1,0,0,162,1,0,0,171,1,0,0,
    165,1,0,0,168,1,0,0,178,1,0,0,174,1,0,0,178,1,0,0,182,1,0,0,35,3,0,0,229,2,0,0,
    141,1,0,0,26,2,0,0,0,2,0,0,114,2,0,0,211,2,0,0,240,2,0,0,2,3,0,0,68,0,0,0,
    147,0,0,0,183,0,0,0,40,1,0,0,85,1,0,0,108,1,0,0,183,1,0,0,62,2,0,0,26,0,0,0,
    64,0,0,0,14,0,0,0,4,0,0,0,9,0,0,0,64,0,0,0,8,0,0,0,16,0,0,0,2,0,0,0,
    64,0,0,0);

  begin with Image do begin
    Name := 'SIOqqBUS'; Path := Name+'.pas';
    Pool := 14; Procs := 17; Code := Procs;
    Multi := 5; Extra := 212;
    Globals := 32; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 55;
    Imports[2].Target := 56;
    Imports[3].Target := 58;
  end end;

procedure Run525(var PC: Integer; const D: TDirectContext);
  procedure Routine9;
  label B68, B84, B89, B94, B101, B107, B112, B117, B146;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      68: goto B68;
      84: goto B84;
      89: goto B89;
      94: goto B94;
      101: goto B101;
      107: goto B107;
      112: goto B112;
      117: goto B117;
      146: goto B146;
    else D.Trap('invalid continuation') end;
  B68:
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
    begin D.Step(84); goto B84 end;
  B84:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(146); goto B146 end else begin D.Step(89); goto B89 end;
  B89:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 94;
    D.Invoke(D.Target(4),16);
    Exit;
  B94:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(3) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(107); goto B107 end else begin D.Step(101); goto B101 end;
  B101:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (256));
    if v2=71 then D.Finished^ := True
    else if v2=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v2));
    Exit;
  B107:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(117); goto B117 end else begin D.Step(112); goto B112 end;
  B112:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    D.ReturnFrame();
    Exit;
  B117:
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
    begin D.Step(84); goto B84 end;
  B146:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B147, B161, B169, B175;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      147: goto B147;
      161: goto B161;
      169: goto B169;
      175: goto B175;
    else D.Trap('invalid continuation') end;
  B147:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (4095);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord((Cardinal(0)<32) and Odd(Cardinal(v4) shr (0 and 31)));
    if v5=0 then begin D.Step(169); goto B169 end else begin D.Step(161); goto B161 end;
  B161:
    D.Words[D.Check(D.Frame^+6)] := 7878656;
    begin D.Step(175); goto B175 end;
  B169:
    D.Words[D.Check(D.Frame^+6)] := 6830080;
    begin D.Step(175); goto B175 end;
  B175:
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
  label B183, B202, B203, B207, B215, B219, B223, B228, B234, B242, B244, B255, B264, B272, B286, B290;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      183: goto B183;
      202: goto B202;
      203: goto B203;
      207: goto B207;
      215: goto B215;
      219: goto B219;
      223: goto B223;
      228: goto B228;
      234: goto B234;
      242: goto B242;
      244: goto B244;
      255: goto B255;
      264: goto B264;
      272: goto B272;
      286: goto B286;
      290: goto B290;
    else D.Trap('invalid continuation') end;
  B183:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := Ord(v8 <= 0);
    if v9=0 then begin D.Step(203); goto B203 end else begin D.Step(202); goto B202 end;
  B202:
    D.ReturnFrame();
    Exit;
  B203:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(207); goto B207 end;
  B207:
    v1 := D.Words[D.Global(17)];
    v2 := D.Ports[Word(v1)];
    v3 := v2 and (128);
    if v3=0 then begin D.Step(207); goto B207 end else begin D.Step(215); goto B215 end;
  B215:
    v1 := D.Words[D.Global(20)];
    if v1=0 then begin D.Step(223); goto B223 end else begin D.Step(219); goto B219 end;
  B219:
    D.ResultWord(1);
    PC := 223;
    D.Invoke(D.Target(4),8);
    Exit;
  B223:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(244); goto B244 end else begin D.Step(228); goto B228 end;
  B228:
    v1 := D.Words[D.Global(18)];
    D.Ports[Word(v1)] := 13;
    D.Words[D.Check(D.Frame^+6)] := 10;
    begin D.Step(234); goto B234 end;
  B234:
    v1 := D.Words[D.Global(17)];
    v2 := D.Ports[Word(v1)];
    v3 := v2 and (128);
    if v3=0 then begin D.Step(234); goto B234 end else begin D.Step(242); goto B242 end;
  B242:
    begin D.Step(272); goto B272 end;
  B244:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 128);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Global(19)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(272); goto B272 end else begin D.Step(255); goto B255 end;
  B255:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(15) - (v2));
    D.Ports[Word(v1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Global(19)] := v4;
    begin D.Step(264); goto B264 end;
  B264:
    v1 := D.Words[D.Global(17)];
    v2 := D.Ports[Word(v1)];
    v3 := v2 and (128);
    if v3=0 then begin D.Step(264); goto B264 end else begin D.Step(272); goto B272 end;
  B272:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Ports[Word(v1)] := v2;
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(290); goto B290 end else begin D.Step(286); goto B286 end;
  B286:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    D.ReturnFrame();
    Exit;
  B290:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(207); goto B207 end;
  end;
  procedure Routine12;
  label B296, B312, B318, B323, B328, B336, B340;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      296: goto B296;
      312: goto B312;
      318: goto B318;
      323: goto B323;
      328: goto B328;
      336: goto B336;
      340: goto B340;
    else D.Trap('invalid continuation') end;
  B296:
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
    PC := 312;
    D.Invoke(D.Target(4),16);
    Exit;
  B312:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(323); goto B323 end else begin D.Step(318); goto B318 end;
  B318:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    D.ReturnFrame();
    Exit;
  B323:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(336); goto B336 end else begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2147483135;
    D.ReturnFrame();
    Exit;
  B336:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 340;
    D.Invoke(D.Target(4),12);
    Exit;
  B340:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B341;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      341: goto B341;
    else D.Trap('invalid continuation') end;
  B341:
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
  label B364, B378, B385, B394;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      364: goto B364;
      378: goto B378;
      385: goto B385;
      394: goto B394;
    else D.Trap('invalid continuation') end;
  B364:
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
    if v6=0 then begin D.Step(385); goto B385 end else begin D.Step(378); goto B378 end;
  B378:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Global(12)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+6)] := v4;
    begin D.Step(394); goto B394 end;
  B385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Global(13)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(256) - (v4));
    D.Words[D.Check(Int64(v1)+6)] := v5;
    begin D.Step(394); goto B394 end;
  B394:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B397, B414, B417, B418, B420, B421, B423, B424, B426, B427, B429, B430, B432, B433, B434, B438;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      397: goto B397;
      414: goto B414;
      417: goto B417;
      418: goto B418;
      420: goto B420;
      421: goto B421;
      423: goto B423;
      424: goto B424;
      426: goto B426;
      427: goto B427;
      429: goto B429;
      430: goto B430;
      432: goto B432;
      433: goto B433;
      434: goto B434;
      438: goto B438;
    else D.Trap('invalid continuation') end;
  B397:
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
    if v6=0 then begin D.Step(433); goto B433 end else begin D.Step(414); goto B414 end;
  B414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B417:
    D.ReturnFrame();
    Exit;
  B418:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 420;
    D.Enter(9,D.Frame^);
    Exit;
  B420:
    D.ReturnFrame();
    Exit;
  B421:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 423;
    D.Enter(12,D.Frame^);
    Exit;
  B423:
    D.ReturnFrame();
    Exit;
  B424:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 426;
    D.Enter(14,D.Frame^);
    Exit;
  B426:
    D.ReturnFrame();
    Exit;
  B427:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 429;
    D.Enter(11,D.Frame^);
    Exit;
  B429:
    D.ReturnFrame();
    Exit;
  B430:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 432;
    D.Enter(13,D.Frame^);
    Exit;
  B432:
    D.ReturnFrame();
    Exit;
  B433:
    v1 := D.Argument();
    begin D.Step(434); goto B434 end;
  B434:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    begin D.Step(438); goto B438 end;
  B438:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B439, B441, B453, B458, B465, B472, B484, B494, B505, B510;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      439: goto B439;
      441: goto B441;
      453: goto B453;
      458: goto B458;
      465: goto B465;
      472: goto B472;
      484: goto B484;
      494: goto B494;
      505: goto B505;
      510: goto B510;
    else D.Trap('invalid continuation') end;
  B439:
    D.Reserve(2);
    begin D.Step(441); goto B441 end;
  B441:
    v1 := D.Words[D.Global(16)];
    v2 := D.Ports[Word(v1)];
    v3 := v2 and (255);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(472); goto B472 end else begin D.Step(453); goto B453 end;
  B453:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(465); goto B465 end else begin D.Step(458); goto B458 end;
  B458:
    D.Words[D.Global(20)] := 0;
    v1 := D.Words[D.Global(6)];
    D.Words[D.Global(7)] := v1;
    begin D.Step(505); goto B505 end;
  B465:
    D.Words[D.Global(20)] := 1;
    v1 := D.Words[D.Global(5)];
    D.Words[D.Global(7)] := v1;
    begin D.Step(505); goto B505 end;
  B472:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (63);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(10)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(505); goto B505 end else begin D.Step(484); goto B484 end;
  B484:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(11)] := v4;
    v5 := D.Words[D.Global(25)];
    if v5=0 then begin D.Step(505); goto B505 end else begin D.Step(494); goto B494 end;
  B494:
    v1 := D.Words[D.Global(22)];
    D.Words[D.Global(24)] := v1;
    v2 := D.Words[D.Global(23)];
    D.Words[D.Global(22)] := v2;
    D.Words[D.Global(25)] := 0;
    begin D.Step(505); goto B505 end;
  B505:
    v1 := D.Global(21);
    v2 := D.Global(22);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 510;
    D.TransferProcess();
    Exit;
  B510:
    begin D.Step(441); goto B441 end;
  end;
  procedure Routine4;
  label B512, B527, B537;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      512: goto B512;
      527: goto B527;
      537: goto B537;
    else D.Trap('invalid continuation') end;
  B512:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(13)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(12)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(537); goto B537 end else begin D.Step(527); goto B527 end;
  B527:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(13)] := v4;
    v5 := D.Words[D.Global(14)];
    D.ResultWord(v5);
    PC := 537;
    D.Invoke(D.Target(4),12);
    Exit;
  B537:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B538, B551, B559;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      538: goto B538;
      551: goto B551;
      559: goto B559;
    else D.Trap('invalid continuation') end;
  B538:
    D.Reserve(2);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Global(11)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(559); goto B559 end else begin D.Step(551); goto B551 end;
  B551:
    D.Words[D.Global(25)] := 1;
    v1 := D.Global(23);
    v2 := D.Global(24);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 559;
    D.TransferProcess();
    Exit;
  B559:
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
  procedure Routine16;
  label B574, B612, B625;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      574: goto B574;
      612: goto B612;
      625: goto B625;
    else D.Trap('invalid continuation') end;
  B574:
    D.Reserve(2);
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(25)] := 1;
    D.Words[D.Global(6)] := 19;
    D.Words[D.Global(11)] := 0;
    v2 := D.Words[D.Global(6)];
    D.Words[D.Global(7)] := v2;
    D.Words[D.Global(5)] := 17;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(19)] := 0;
    D.Words[D.Global(3)] := 30;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(20)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 255;
    begin D.Step(612); goto B612 end;
  B612:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(612); goto B612 end else begin D.Step(625); goto B625 end;
  B625:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B626, B672, B680, B686, B698;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      626: goto B626;
      672: goto B672;
      680: goto B680;
      686: goto B686;
      698: goto B698;
    else D.Trap('invalid continuation') end;
  B626:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Global(15)] := v4;
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Global(16)] := v5;
    v6 := D.Words[D.Global(15)];
    v7 := LongInt(Int64(v6) + (2));
    D.Words[D.Global(17)] := v7;
    v8 := D.Words[D.Global(15)];
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Global(18)] := v9;
    v10 := D.Mask^;
    v11 := v10 and not (3);
    D.Mask^ := v11;
    D.Words[D.Check(D.Frame^+6)] := v10;
    v12 := D.Words[D.Global(15)];
    D.Ports[Word(v12)] := 64;
    v13 := D.Words[D.Global(15)];
    v14 := D.Ports[Word(v13)];
    D.Words[D.Check(D.Frame^+7)] := v14;
    v15 := D.Words[D.Global(15)];
    D.Ports[Word(v15)] := 0;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := v16 and (64);
    v18 := Ord(v17=0);
    if v18=0 then begin D.Step(680); goto B680 end else begin D.Step(672); goto B672 end;
  B672:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    D.ResultWord(-2147483391);
    D.ReturnFrame();
    Exit;
  B680:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 686;
    D.Invoke(D.Target(4),11);
    Exit;
  B686:
    v1 := D.Token(0,15);
    v2 := D.Words[D.Global(26)];
    v3 := D.Global(21);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(64);
    D.ResultWord(v3);
    PC := 698;
    D.Invoke(D.Target(4),24);
    Exit;
  B698:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,2 and 31);
    v3 := LongInt(Int64(v2) + (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Global(22);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Global(17)];
    D.Ports[Word(v8)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v9;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B723;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      723: goto B723;
    else D.Trap('invalid continuation') end;
  B723:
    D.Reserve(1);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Words[D.Global(17)];
    D.Ports[Word(v3)] := 0;
    v4 := D.Words[D.Global(15)];
    D.Ports[Word(v4)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B741, B745, B748;
  var v1, v2: LongInt;
  begin
    case PC of
      741: goto B741;
      745: goto B745;
      748: goto B748;
    else D.Trap('invalid continuation') end;
  B741:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(748); goto B748 end else begin D.Step(745); goto B745 end;
  B745:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B748:
    D.Words[D.Global(3)] := 30;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B752, B760, B761, B764, B767;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      752: goto B752;
      760: goto B760;
      761: goto B761;
      764: goto B764;
      767: goto B767;
    else D.Trap('invalid continuation') end;
  B752:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v3 <> v4);
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(761); goto B761 end else begin D.Step(760); goto B760 end;
  B760:
    D.ReturnFrame();
    Exit;
  B761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(767); goto B767 end else begin D.Step(764); goto B764 end;
  B764:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  B767:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B770, B793, B798, B801;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      770: goto B770;
      793: goto B793;
      798: goto B798;
      801: goto B801;
    else D.Trap('invalid continuation') end;
  B770:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ProcessBase^;
    D.Words[D.Global(23)] := v2;
    v3 := D.Mask^;
    v4 := v3 and not (3);
    D.Mask^ := v4;
    D.Words[D.Check(D.Frame^+5)] := v3;
    v5 := D.Words[D.Global(15)];
    D.Ports[Word(v5)] := 64;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := v6 and not (2);
    D.Mask^ := v7;
    PC := 793;
    D.Invoke(D.Target(4),1);
    Exit;
  B793:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 798;
    D.Invoke(D.Target(4),9);
    Exit;
  B798:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    PC := 801;
    D.IndirectCall();
    Exit;
  B801:
    begin D.Step(798); goto B798 end;
  end;
  procedure Routine0;
  label B803, B805;
  begin
    case PC of
      803: goto B803;
      805: goto B805;
    else D.Trap('invalid continuation') end;
  B803:
    PC := 805;
    D.Enter(16,D.Frame^);
    Exit;
  B805:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    68..146: Routine9;
    147..175: Routine10;
    183..290: Routine11;
    296..340: Routine12;
    341..341: Routine13;
    364..394: Routine14;
    397..438: Routine2;
    439..510: Routine15;
    512..537: Routine4;
    538..559: Routine3;
    574..625: Routine16;
    626..698: Routine5;
    723..723: Routine6;
    741..748: Routine1;
    752..767: Routine7;
    770..801: Routine8;
    803..805: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
