unit ExAot817_csh;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from int/csh.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init817(var Image: TCodeModule);
procedure Run817(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init817(var Image: TCodeModule);
  const DataBytes: array[0..139] of Byte = (
    99,115,104,0,65,68,82,46,83,84,0,0,114,0,0,0,77,105,115,115,105,110,103,32,65,68,82,46,83,84,0,0,
    83,104,111,114,116,32,65,68,82,46,83,84,0,0,0,0,37,52,100,92,114,0,0,0,119,105,100,116,104,61,37,50,
    100,32,100,101,112,116,104,61,37,51,100,32,119,114,61,37,54,100,32,114,100,61,37,54,100,32,109,101,109,61,37,54,
    100,92,110,0,230,0,0,0,8,0,0,0,15,0,0,0,0,32,0,0,14,0,0,0,0,32,0,0,5,0,0,0,
    0,4,0,0,3,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'csh'; Path := Name+'.pas';
    Pool := 25; Procs := 2; Code := Procs;
    Multi := 4; Extra := 17416;
    Globals := 28; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 35;
    Imports[1].Target := 41;
    Imports[2].Target := 7;
    Imports[3].Target := 36;
  end end;

procedure Run817(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B8, B23, B67, B77, B86, B101, B103, B112, B128, B166, B176, B185, B200, B202, B211;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      8: goto B8;
      23: goto B23;
      67: goto B67;
      77: goto B77;
      86: goto B86;
      101: goto B101;
      103: goto B103;
      112: goto B112;
      128: goto B128;
      166: goto B166;
      176: goto B176;
      185: goto B185;
      200: goto B200;
      202: goto B202;
      211: goto B211;
    else D.Trap('invalid continuation') end;
  B8:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Global(16);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(8)];
    v3 := Ord((Cardinal(31)<32) and Odd(Cardinal(v2) shr (31 and 31)));
    if v3=0 then begin D.Step(128); goto B128 end else begin D.Step(23); goto B23 end;
  B23:
    v1 := D.Global(12);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v4 := v2 and not (v3);
    D.Words[D.Global(8)] := v4;
    v5 := D.Words[D.Global(14)];
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Global(10)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v6,v7,kdMod);
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := LongInt(Cardinal(v8) shl (5 and 31));
    v10 := LongInt(Int64(v5) + (v9));
    D.Words[D.Check(D.Frame^+4)] := v10;
    v11 := D.Words[D.Global(15)];
    v12 := D.Words[D.Global(8)];
    v13 := D.Words[D.Global(10)];
    if v13=0 then D.Trap('division by zero');
    v14 := KronosDivide(v12,v13,kdMod);
    if (v14<0) or (v14>255) then D.Trap('range');
    v15 := LongInt(Cardinal(v14) shl (5 and 31));
    v16 := LongInt(Int64(v11) + (v15));
    D.Words[D.Check(D.Frame^+5)] := v16;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v17 := D.Words[D.Global(9)];
    v18 := LongInt(Int64(v17) - (1));
    D.Words[D.Check(D.Frame^+8)] := v18;
    v19 := Ord(v18 >= 0);
    if v19=0 then begin D.Step(112); goto B112 end else begin D.Step(67); goto B67 end;
  B67:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(8)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(86); goto B86 end else begin D.Step(77); goto B77 end;
  B77:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    D.ReturnFrame();
    Exit;
  B86:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v3 < v6);
    if v7=0 then begin D.Step(103); goto B103 end else begin D.Step(101); goto B101 end;
  B101:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(103); goto B103 end;
  B103:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(67); goto B67 end else begin D.Step(112); goto B112 end;
  B112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v4)+(v5))] := v6;
    D.ReturnFrame();
    Exit;
  B128:
    v1 := D.Global(11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Global(10)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdMod);
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (5 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Global(15)];
    v9 := D.Words[D.Global(8)];
    v10 := D.Words[D.Global(10)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v9,v10,kdMod);
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := LongInt(Cardinal(v11) shl (5 and 31));
    v13 := LongInt(Int64(v8) + (v12));
    D.Words[D.Check(D.Frame^+5)] := v13;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v14 := D.Words[D.Global(9)];
    v15 := LongInt(Int64(v14) - (1));
    D.Words[D.Check(D.Frame^+8)] := v15;
    v16 := Ord(v15 >= 0);
    if v16=0 then begin D.Step(211); goto B211 end else begin D.Step(166); goto B166 end;
  B166:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(8)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(185); goto B185 end else begin D.Step(176); goto B176 end;
  B176:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    D.ReturnFrame();
    Exit;
  B185:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v3 < v6);
    if v7=0 then begin D.Step(202); goto B202 end else begin D.Step(200); goto B200 end;
  B200:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(166); goto B166 end else begin D.Step(211); goto B211 end;
  B211:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v4)+(v5))] := v6;
    v7 := D.Global(13);
    Inc(D.Words[D.Check(v7)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B230, B250, B256, B266, B270, B274, B282, B292, B296, B302, B324, B352, B366, B380, B384, B396, B400, B406, B412, B416, B427, B438, B445, B458, B462, B474, B478, B484, B490, B494, B500, B512, B514, B526, B538, B559, B573, B586, B591;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      230: goto B230;
      250: goto B250;
      256: goto B256;
      266: goto B266;
      270: goto B270;
      274: goto B274;
      282: goto B282;
      292: goto B292;
      296: goto B296;
      302: goto B302;
      324: goto B324;
      352: goto B352;
      366: goto B366;
      380: goto B380;
      384: goto B384;
      396: goto B396;
      400: goto B400;
      406: goto B406;
      412: goto B412;
      416: goto B416;
      427: goto B427;
      438: goto B438;
      445: goto B445;
      458: goto B458;
      462: goto B462;
      474: goto B474;
      478: goto B478;
      484: goto B484;
      490: goto B490;
      494: goto B494;
      500: goto B500;
      512: goto B512;
      514: goto B514;
      526: goto B526;
      538: goto B538;
      559: goto B559;
      573: goto B573;
      586: goto B586;
      591: goto B591;
    else D.Trap('invalid continuation') end;
  B230:
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+1;
    D.ForwardWords(v1,v2,2);
    v3 := D.Global(4);
    v4 := D.Words[D.Global(3)];
    v5 := D.Pool()+3;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(31);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 250;
    D.Invoke(D.Target(1),1);
    Exit;
  B250:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(270); goto B270 end else begin D.Step(256); goto B256 end;
  B256:
    v1 := D.Pool()+4;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 266;
    D.Invoke(D.Target(3),12);
    Exit;
  B266:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B270:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 274;
    D.Invoke(D.Target(1),18);
    Exit;
  B274:
    v1 := D.Argument();
    v2 := Ord(v1 < 2457604);
    if v2=0 then begin D.Step(296); goto B296 end else begin D.Step(282); goto B282 end;
  B282:
    v1 := D.Pool()+8;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 292;
    D.Invoke(D.Target(3),12);
    Exit;
  B292:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B296:
    D.Words[D.Global(17)] := 2;
    D.Words[D.Global(20)] := 5;
    begin D.Step(302); goto B302 end;
  B302:
    v1 := D.Words[D.Global(17)];
    v2 := LongInt(RolDWord(Cardinal(1),v1 and 31));
    D.Words[D.Global(9)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := LongInt(Int64(7) - (v3));
    D.Words[D.Global(18)] := v4;
    v5 := D.Words[D.Global(17)];
    v6 := LongInt(Int64(7) - (v5));
    D.Words[D.Global(21)] := v6;
    v7 := Ord(v4 <= v6);
    if v7=0 then begin D.Step(573); goto B573 end else begin D.Step(324); goto B324 end;
  B324:
    v1 := D.Words[D.Global(18)];
    v2 := LongInt(RolDWord(Cardinal(1),v1 and 31));
    D.Words[D.Global(10)] := v2;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(16)] := 0;
    v3 := D.Words[D.Global(14)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(14)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Global(14)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(8191);
    PC := 352;
    D.Invoke(D.Target(4),1);
    Exit;
  B352:
    v1 := D.Words[D.Global(15)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(15)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Global(15)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(8191);
    PC := 366;
    D.Invoke(D.Target(4),1);
    Exit;
  B366:
    D.Words[D.Global(6)] := 600;
    D.Words[D.Global(7)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Cardinal(v2) shl (12 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 380;
    D.Invoke(D.Target(1),16);
    Exit;
  B380:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 384;
    D.Invoke(D.Target(1),18);
    Exit;
  B384:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Cardinal(v1) shl (12 and 31));
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Global(2)] := v4;
    v5 := Ord(v4 > 4096);
    if v5=0 then begin D.Step(400); goto B400 end else begin D.Step(396); goto B396 end;
  B396:
    D.Words[D.Global(2)] := 4096;
    begin D.Step(400); goto B400 end;
  B400:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 406;
    D.Invoke(D.Target(1),30);
    Exit;
  B406:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(416); goto B416 end else begin D.Step(412); goto B412 end;
  B412:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B416:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Cardinal(v1) shl (10 and 31));
    D.Words[D.Global(19)] := v2;
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v3);
    PC := 427;
    D.Invoke(D.Target(1),18);
    Exit;
  B427:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Global(22)] := v4;
    v5 := D.Argument();
    v6 := Ord(v5 <= v4);
    if v6=0 then begin D.Step(538); goto B538 end else begin D.Step(438); goto B438 end;
  B438:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 >= 1024);
    if v2=0 then begin D.Step(514); goto B514 end else begin D.Step(445); goto B445 end;
  B445:
    D.Words[D.Global(7)] := 0;
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Cardinal(v3) shl (12 and 31));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 458;
    D.Invoke(D.Target(1),16);
    Exit;
  B458:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 462;
    D.Invoke(D.Target(1),18);
    Exit;
  B462:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Cardinal(v1) shl (12 and 31));
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Global(2)] := v4;
    v5 := Ord(v4 > 4096);
    if v5=0 then begin D.Step(478); goto B478 end else begin D.Step(474); goto B474 end;
  B474:
    D.Words[D.Global(2)] := 4096;
    begin D.Step(478); goto B478 end;
  B478:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 484;
    D.Invoke(D.Target(1),30);
    Exit;
  B484:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(494); goto B494 end else begin D.Step(490); goto B490 end;
  B490:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B494:
    v1 := D.Words[D.Global(6)];
    v2 := KronosDivide(v1,10,kdMod);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(514); goto B514 end else begin D.Step(500); goto B500 end;
  B500:
    v1 := D.Pool()+12;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 512;
    D.Invoke(D.Target(2),5);
    Exit;
  B512:
    D.Release(1);
    begin D.Step(514); goto B514 end;
  B514:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(7)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Global(8)] := v3;
    v4 := D.Global(7);
    Inc(D.Words[D.Check(v4)],1);
    PC := 526;
    D.Enter(1,D.Frame^);
    Exit;
  B526:
    v1 := D.Words[D.Global(19)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(19)] := v2;
    v3 := D.Words[D.Global(22)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(438); goto B438 end else begin D.Step(538); goto B538 end;
  B538:
    v1 := D.Pool()+14;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(9)];
    D.Store(v3);
    v4 := D.Words[D.Global(10)];
    D.Store(v4);
    v5 := D.Words[D.Global(12)];
    D.Store(v5);
    v6 := D.Words[D.Global(11)];
    D.Store(v6);
    v7 := D.Words[D.Global(13)];
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(43);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 559;
    D.Invoke(D.Target(3),12);
    Exit;
  B559:
    D.Release(5);
    v1 := D.Words[D.Global(18)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(18)] := v2;
    v3 := D.Words[D.Global(21)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(324); goto B324 end else begin D.Step(573); goto B573 end;
  B573:
    v1 := D.Words[D.Global(17)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(17)] := v2;
    v3 := D.Words[D.Global(20)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(302); goto B302 end else begin D.Step(586); goto B586 end;
  B586:
    v1 := D.Global(4);
    D.ResultWord(v1);
    PC := 591;
    D.Invoke(D.Target(1),3);
    Exit;
  B591:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    8..211: Routine1;
    230..591: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
