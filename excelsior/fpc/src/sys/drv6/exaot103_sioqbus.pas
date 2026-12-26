unit ExAot103_SIOqBUS;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv6/SIOqBUS.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init103(var Image: TCodeModule);
procedure Run103(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init103(var Image: TCodeModule);
  const DataBytes: array[0..187] of Byte = (
    83,73,79,113,66,85,83,0,223,1,0,0,219,1,0,0,219,1,0,0,203,1,0,0,212,1,0,0,206,1,0,0,
    209,1,0,0,219,1,0,0,215,1,0,0,219,1,0,0,223,1,0,0,1,4,0,0,194,3,0,0,182,1,0,0,
    174,2,0,0,148,2,0,0,14,3,0,0,175,3,0,0,205,3,0,0,223,3,0,0,72,0,0,0,151,0,0,0,
    187,0,0,0,81,1,0,0,126,1,0,0,149,1,0,0,224,1,0,0,58,2,0,0,210,2,0,0,33,0,0,0,
    48,0,0,0,32,0,0,0,201,0,0,0,18,0,0,0,4,0,0,0,15,0,0,0,0,1,0,0,14,0,0,0,
    4,0,0,0,9,0,0,0,64,0,0,0,8,0,0,0,16,0,0,0,2,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'SIOqBUS'; Path := Name+'.pas';
    Pool := 13; Procs := 18; Code := Procs;
    Multi := 8; Extra := 657;
    Globals := 39; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 55;
    Imports[2].Target := 56;
    Imports[3].Target := 58;
  end end;

procedure Run103(var PC: Integer; const D: TDirectContext);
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
  label B187, B206, B211, B242, B249, B251, B264, B290, B305, B315, B319, B329, B333;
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
      315: goto B315;
      319: goto B319;
      329: goto B329;
      333: goto B333;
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
    if v2=0 then begin D.Step(333); goto B333 end else begin D.Step(211); goto B211 end;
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
    v4 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v5;
    begin D.Step(206); goto B206 end;
  B305:
    D.Words[D.Global(23)] := 153;
    v1 := D.Words[D.Global(18)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 315;
    D.Invoke(D.Target(4),16);
    Exit;
  B315:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(329); goto B329 end else begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v4;
    D.ReturnFrame();
    Exit;
  B329:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v1;
    begin D.Step(206); goto B206 end;
  B333:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B337, B353, B359, B364, B369, B377, B381;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      337: goto B337;
      353: goto B353;
      359: goto B359;
      364: goto B364;
      369: goto B369;
      377: goto B377;
      381: goto B381;
    else D.Trap('invalid continuation') end;
  B337:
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
    PC := 353;
    D.Invoke(D.Target(4),16);
    Exit;
  B353:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(364); goto B364 end else begin D.Step(359); goto B359 end;
  B359:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    D.ReturnFrame();
    Exit;
  B364:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(377); goto B377 end else begin D.Step(369); goto B369 end;
  B369:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2147483135;
    D.ReturnFrame();
    Exit;
  B377:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 381;
    D.Invoke(D.Target(4),12);
    Exit;
  B381:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B382;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      382: goto B382;
    else D.Trap('invalid continuation') end;
  B382:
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
  label B405, B419, B426, B435;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      405: goto B405;
      419: goto B419;
      426: goto B426;
      435: goto B435;
    else D.Trap('invalid continuation') end;
  B405:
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
    if v6=0 then begin D.Step(426); goto B426 end else begin D.Step(419); goto B419 end;
  B419:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Global(12)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+6)] := v4;
    begin D.Step(435); goto B435 end;
  B426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Global(13)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(256) - (v4));
    D.Words[D.Check(Int64(v1)+6)] := v5;
    begin D.Step(435); goto B435 end;
  B435:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B438, B455, B458, B459, B461, B462, B464, B465, B467, B468, B470, B471, B473, B474, B475, B479;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      438: goto B438;
      455: goto B455;
      458: goto B458;
      459: goto B459;
      461: goto B461;
      462: goto B462;
      464: goto B464;
      465: goto B465;
      467: goto B467;
      468: goto B468;
      470: goto B470;
      471: goto B471;
      473: goto B473;
      474: goto B474;
      475: goto B475;
      479: goto B479;
    else D.Trap('invalid continuation') end;
  B438:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord((v5>=0) and (v5<=10));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(474); goto B474 end else begin D.Step(455); goto B455 end;
  B455:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B458:
    D.ReturnFrame();
    Exit;
  B459:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 461;
    D.Enter(9,D.Frame^);
    Exit;
  B461:
    D.ReturnFrame();
    Exit;
  B462:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 464;
    D.Enter(12,D.Frame^);
    Exit;
  B464:
    D.ReturnFrame();
    Exit;
  B465:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 467;
    D.Enter(14,D.Frame^);
    Exit;
  B467:
    D.ReturnFrame();
    Exit;
  B468:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 470;
    D.Enter(11,D.Frame^);
    Exit;
  B470:
    D.ReturnFrame();
    Exit;
  B471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 473;
    D.Enter(13,D.Frame^);
    Exit;
  B473:
    D.ReturnFrame();
    Exit;
  B474:
    v1 := D.Argument();
    begin D.Step(475); goto B475 end;
  B475:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    begin D.Step(479); goto B479 end;
  B479:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B480, B482, B487, B494, B504, B524, B557, B562, B564;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      480: goto B480;
      482: goto B482;
      487: goto B487;
      494: goto B494;
      504: goto B504;
      524: goto B524;
      557: goto B557;
      562: goto B562;
      564: goto B564;
    else D.Trap('invalid continuation') end;
  B480:
    D.Reserve(1);
    begin D.Step(482); goto B482 end;
  B482:
    v1 := D.Global(27);
    v2 := D.Global(28);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 487;
    D.TransferProcess();
    Exit;
  B487:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(17)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(564); goto B564 end else begin D.Step(494); goto B494 end;
  B494:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(3)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(524); goto B524 end else begin D.Step(504); goto B504 end;
  B504:
    v1 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v1)+0)] := 13;
    v2 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v3)+0)] := 64;
    D.Words[D.Check(D.Frame^+4)] := 10;
    v4 := D.Global(27);
    v5 := D.Global(28);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 524;
    D.TransferProcess();
    Exit;
  B524:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Global(16)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := v5 and (1023);
    D.Words[D.Global(16)] := v6;
    v7 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v7)+0)] := 64;
    v8 := D.Words[D.Global(23)];
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Global(23)] := v9;
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(482); goto B482 end else begin D.Step(557); goto B557 end;
  B557:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 562;
    D.Invoke(D.Target(4),12);
    Exit;
  B562:
    begin D.Step(482); goto B482 end;
  B564:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(482); goto B482 end;
  end;
  procedure Routine16;
  label B570, B572, B584, B589, B596, B601, B609, B620, B632, B642, B653, B658;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      570: goto B570;
      572: goto B572;
      584: goto B584;
      589: goto B589;
      596: goto B596;
      601: goto B601;
      609: goto B609;
      620: goto B620;
      632: goto B632;
      642: goto B642;
      653: goto B653;
      658: goto B658;
    else D.Trap('invalid continuation') end;
  B570:
    D.Reserve(2);
    begin D.Step(572); goto B572 end;
  B572:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (255);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(620); goto B620 end else begin D.Step(584); goto B584 end;
  B584:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(609); goto B609 end else begin D.Step(589); goto B589 end;
  B589:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(17)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(601); goto B601 end else begin D.Step(596); goto B596 end;
  B596:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v1)+0)] := 64;
    begin D.Step(601); goto B601 end;
  B601:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Global(7)] := v1;
    D.Words[D.Global(24)] := 64;
    begin D.Step(653); goto B653 end;
  B609:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Global(7)] := v2;
    D.Words[D.Global(24)] := 0;
    begin D.Step(653); goto B653 end;
  B620:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (63);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(10)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(653); goto B653 end else begin D.Step(632); goto B632 end;
  B632:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(11)] := v4;
    v5 := D.Words[D.Global(31)];
    if v5=0 then begin D.Step(653); goto B653 end else begin D.Step(642); goto B642 end;
  B642:
    v1 := D.Words[D.Global(26)];
    D.Words[D.Global(30)] := v1;
    v2 := D.Words[D.Global(29)];
    D.Words[D.Global(26)] := v2;
    D.Words[D.Global(31)] := 0;
    begin D.Step(653); goto B653 end;
  B653:
    v1 := D.Global(25);
    v2 := D.Global(26);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 658;
    D.TransferProcess();
    Exit;
  B658:
    begin D.Step(572); goto B572 end;
  end;
  procedure Routine4;
  label B660, B675, B685;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      660: goto B660;
      675: goto B675;
      685: goto B685;
    else D.Trap('invalid continuation') end;
  B660:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(13)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(12)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(685); goto B685 end else begin D.Step(675); goto B675 end;
  B675:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(13)] := v4;
    v5 := D.Words[D.Global(14)];
    D.ResultWord(v5);
    PC := 685;
    D.Invoke(D.Target(4),12);
    Exit;
  B685:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B686, B699, B707;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      686: goto B686;
      699: goto B699;
      707: goto B707;
    else D.Trap('invalid continuation') end;
  B686:
    D.Reserve(2);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Global(11)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(707); goto B707 end else begin D.Step(699); goto B699 end;
  B699:
    D.Words[D.Global(31)] := 1;
    v1 := D.Global(29);
    v2 := D.Global(30);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 707;
    D.TransferProcess();
    Exit;
  B707:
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
  label B722, B768, B781;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      722: goto B722;
      768: goto B768;
      781: goto B781;
    else D.Trap('invalid continuation') end;
  B722:
    D.Reserve(2);
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(31)] := 1;
    D.Words[D.Global(6)] := 19;
    D.Words[D.Global(11)] := 0;
    v2 := D.Words[D.Global(6)];
    D.Words[D.Global(7)] := v2;
    D.Words[D.Global(5)] := 17;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(24)] := 64;
    D.Words[D.Global(13)] := 0;
    v3 := -(1);
    D.Words[D.Global(23)] := v3;
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(3)] := 30;
    D.Words[D.Global(17)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 255;
    begin D.Step(768); goto B768 end;
  B768:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(768); goto B768 end else begin D.Step(781); goto B781 end;
  B781:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B782, B811, B816, B821, B826, B854, B862, B868, B875, B887, B899, B935;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      782: goto B782;
      811: goto B811;
      816: goto B816;
      821: goto B821;
      826: goto B826;
      854: goto B854;
      862: goto B862;
      868: goto B868;
      875: goto B875;
      887: goto B887;
      899: goto B899;
      935: goto B935;
    else D.Trap('invalid continuation') end;
  B782:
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
    v10 := D.Words[D.Global(19)];
    D.ResultWord(v10);
    PC := 811;
    D.Enter(10,D.Frame^);
    Exit;
  B811:
    v1 := D.Argument();
    D.Words[D.Global(19)] := v1;
    v2 := D.Words[D.Global(20)];
    D.ResultWord(v2);
    PC := 816;
    D.Enter(10,D.Frame^);
    Exit;
  B816:
    v1 := D.Argument();
    D.Words[D.Global(20)] := v1;
    v2 := D.Words[D.Global(21)];
    D.ResultWord(v2);
    PC := 821;
    D.Enter(10,D.Frame^);
    Exit;
  B821:
    v1 := D.Argument();
    D.Words[D.Global(21)] := v1;
    v2 := D.Words[D.Global(22)];
    D.ResultWord(v2);
    PC := 826;
    D.Enter(10,D.Frame^);
    Exit;
  B826:
    v1 := D.Argument();
    D.Words[D.Global(22)] := v1;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v4 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v4)+0)] := 64;
    v5 := D.Words[D.Global(19)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v7)+0)] := 0;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := v8 and (64);
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(862); goto B862 end else begin D.Step(854); goto B854 end;
  B854:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    D.ResultWord(-2147483391);
    D.ReturnFrame();
    Exit;
  B862:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 868;
    D.Invoke(D.Target(4),11);
    Exit;
  B868:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 875;
    D.Invoke(D.Target(4),11);
    Exit;
  B875:
    v1 := D.Token(0,16);
    v2 := D.Words[D.Global(33)];
    v3 := D.Global(25);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(48);
    D.ResultWord(v3);
    PC := 887;
    D.Invoke(D.Target(4),24);
    Exit;
  B887:
    v1 := D.Token(0,15);
    v2 := D.Words[D.Global(32)];
    v3 := D.Global(27);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(201);
    D.ResultWord(v3);
    PC := 899;
    D.Invoke(D.Target(4),24);
    Exit;
  B899:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,2 and 31);
    v3 := LongInt(Int64(v2) + (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Global(26);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Global(27)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Global(28);
    D.Words[D.Check(Int64(v12)+0)] := v13;
    v14 := D.Global(28);
    v15 := D.Global(27);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 935;
    D.TransferProcess();
    Exit;
  B935:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B943;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      943: goto B943;
    else D.Trap('invalid continuation') end;
  B943:
    D.Reserve(1);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B962, B966, B969;
  var v1, v2: LongInt;
  begin
    case PC of
      962: goto B962;
      966: goto B966;
      969: goto B969;
    else D.Trap('invalid continuation') end;
  B962:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(969); goto B969 end else begin D.Step(966); goto B966 end;
  B966:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B969:
    D.Words[D.Global(3)] := 30;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B973, B981, B982, B985, B988;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      973: goto B973;
      981: goto B981;
      982: goto B982;
      985: goto B985;
      988: goto B988;
    else D.Trap('invalid continuation') end;
  B973:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v3 <> v4);
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(982); goto B982 end else begin D.Step(981); goto B981 end;
  B981:
    D.ReturnFrame();
    Exit;
  B982:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(988); goto B988 end else begin D.Step(985); goto B985 end;
  B985:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  B988:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B991, B1015, B1020, B1023;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      991: goto B991;
      1015: goto B1015;
      1020: goto B1020;
      1023: goto B1023;
    else D.Trap('invalid continuation') end;
  B991:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ProcessBase^;
    D.Words[D.Global(29)] := v2;
    v3 := D.Mask^;
    v4 := v3 and not (3);
    D.Mask^ := v4;
    D.Words[D.Check(D.Frame^+5)] := v3;
    v5 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v5)+0)] := 64;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := v6 and not (2);
    D.Mask^ := v7;
    PC := 1015;
    D.Invoke(D.Target(4),1);
    Exit;
  B1015:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1020;
    D.Invoke(D.Target(4),9);
    Exit;
  B1020:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    PC := 1023;
    D.IndirectCall();
    Exit;
  B1023:
    begin D.Step(1020); goto B1020 end;
  end;
  procedure Routine0;
  label B1025, B1027;
  begin
    case PC of
      1025: goto B1025;
      1027: goto B1027;
    else D.Trap('invalid continuation') end;
  B1025:
    PC := 1027;
    D.Enter(17,D.Frame^);
    Exit;
  B1027:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    72..150: Routine9;
    151..179: Routine10;
    187..333: Routine11;
    337..381: Routine12;
    382..382: Routine13;
    405..435: Routine14;
    438..479: Routine2;
    480..564: Routine15;
    570..658: Routine16;
    660..685: Routine4;
    686..707: Routine3;
    722..781: Routine17;
    782..935: Routine5;
    943..943: Routine6;
    962..969: Routine1;
    973..988: Routine7;
    991..1023: Routine8;
    1025..1027: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
