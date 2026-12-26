unit ExAot704_xxx;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from math/xxx.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init704(var Image: TCodeModule);
procedure Run704(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init704(var Image: TCodeModule);
  const DataBytes: array[0..127] of Byte = (
    120,120,120,0,0,0,0,0,80,49,61,40,37,112,41,80,49,43,40,37,112,41,80,49,49,0,0,0,37,115,92,110,
    0,0,0,0,0,0,0,0,80,49,49,61,40,37,112,41,80,49,43,40,37,112,41,80,49,49,43,40,37,112,41,80,
    49,48,49,43,40,37,112,41,80,49,49,49,0,0,0,0,33,2,0,0,24,0,0,0,213,0,0,0,233,0,0,0,
    76,1,0,0,168,1,0,0,5,0,0,0,64,0,0,0,3,0,0,0,128,0,0,0,2,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'xxx'; Path := Name+'.pas';
    Pool := 20; Procs := 6; Code := Procs;
    Multi := 3; Extra := 200;
    Globals := 11; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 846;
    Imports[1].Target := 849;
    Imports[2].Target := 717;
  end end;

procedure Run704(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B24, B38, B52, B77, B100, B125, B148, B180, B210;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      24: goto B24;
      38: goto B38;
      52: goto B52;
      77: goto B77;
      100: goto B100;
      125: goto B125;
      148: goto B148;
      180: goto B180;
      210: goto B210;
    else D.Trap('invalid continuation') end;
  B24:
    v1 := D.Words[D.Global(2)];
    v2 := D.Reserve(1);
    D.Words[D.Check(Int64(v2)+0)] := 1065353216;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 38;
    D.Invoke(D.Target(1),1);
    Exit;
  B38:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Reserve(1);
    D.Words[D.Check(Int64(v3)+0)] := 0;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 52;
    D.Invoke(D.Target(1),1);
    Exit;
  B52:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Reserve(2);
    D.Words[D.Check(Int64(v3)+0)] := -1082130432;
    D.Words[D.Check(Int64(v3)+1)] := 1065353216;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 77;
    D.Invoke(D.Target(1),1);
    Exit;
  B77:
    D.Release(2);
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Reserve(2);
    D.Words[D.Check(Int64(v4)+0)] := 1065353216;
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 100;
    D.Invoke(D.Target(1),1);
    Exit;
  B100:
    D.Release(2);
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Reserve(2);
    D.Words[D.Check(Int64(v3)+0)] := -1082130432;
    D.Words[D.Check(Int64(v3)+1)] := 1065353216;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 125;
    D.Invoke(D.Target(1),1);
    Exit;
  B125:
    D.Release(2);
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Reserve(2);
    D.Words[D.Check(Int64(v4)+0)] := 1065353216;
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 148;
    D.Invoke(D.Target(1),1);
    Exit;
  B148:
    D.Release(2);
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Reserve(3);
    D.Words[D.Check(Int64(v3)+0)] := 1065353216;
    D.Words[D.Check(Int64(v3)+1)] := -1073741824;
    D.Words[D.Check(Int64(v3)+2)] := 1065353216;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 180;
    D.Invoke(D.Target(1),1);
    Exit;
  B180:
    D.Release(3);
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Reserve(3);
    D.Words[D.Check(Int64(v4)+0)] := -1082130432;
    D.Words[D.Check(Int64(v4)+1)] := 1073741824;
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 210;
    D.Invoke(D.Target(1),1);
    Exit;
  B210:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B213, B218, B224, B229;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      213: goto B213;
      218: goto B218;
      224: goto B224;
      229: goto B229;
    else D.Trap('invalid continuation') end;
  B213:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(218); goto B218 end;
  B218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(229); goto B229 end else begin D.Step(224); goto B224 end;
  B224:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(218); goto B218 end;
  B229:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B233, B245, B248, B250, B268, B283, B305, B309, B326, B330;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      233: goto B233;
      245: goto B245;
      248: goto B248;
      250: goto B250;
      268: goto B268;
      283: goto B283;
      305: goto B305;
      309: goto B309;
      326: goto B326;
      330: goto B330;
    else D.Trap('invalid continuation') end;
  B233:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and (1);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(248); goto B248 end else begin D.Step(245); goto B245 end;
  B245:
    D.Trap('TRAP 72');
    Exit;
  B248:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 250;
    D.Enter(2,D.Frame^);
    Exit;
  B250:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Check(D.Frame^+8);
    v4 := D.Reserve(1);
    D.Words[D.Check(Int64(v4)+0)] := 1065353216;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 268;
    D.Invoke(D.Target(1),1);
    Exit;
  B268:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(326); goto B326 end else begin D.Step(283); goto B283 end;
  B283:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := v4 and (3);
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := v8 and (1);
    if (v9<0) or (v9>1) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v7)+(v9))];
    D.ResultWord(v2);
    D.ResultWord(v10);
    PC := 305;
    D.Invoke(D.Target(1),9);
    Exit;
  B305:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 309;
    D.Invoke(D.Target(1),4);
    Exit;
  B309:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(283); goto B283 end else begin D.Step(326); goto B326 end;
  B326:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 330;
    D.Invoke(D.Target(1),3);
    Exit;
  B330:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B332, B340, B343, B345, B351, B357, B359, B360, B365, B374, B382, B387, B392, B397, B406, B414, B422;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      332: goto B332;
      340: goto B340;
      343: goto B343;
      345: goto B345;
      351: goto B351;
      357: goto B357;
      359: goto B359;
      360: goto B360;
      365: goto B365;
      374: goto B374;
      382: goto B382;
      387: goto B387;
      392: goto B392;
      397: goto B397;
      406: goto B406;
      414: goto B414;
      422: goto B422;
    else D.Trap('invalid continuation') end;
  B332:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 0);
    if v3=0 then begin D.Step(343); goto B343 end else begin D.Step(340); goto B340 end;
  B340:
    D.Trap('TRAP 72');
    Exit;
  B343:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(345); goto B345 end;
  B345:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(357); goto B357 end else begin D.Step(351); goto B351 end;
  B351:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(345); goto B345 end;
  B357:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 359;
    D.Enter(2,D.Frame^);
    Exit;
  B359:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(360); goto B360 end;
  B360:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(382); goto B382 end else begin D.Step(365); goto B365 end;
  B365:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord((Cardinal(v4)<32) and Odd(Cardinal(v5) shr (v4 and 31)));
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(382); goto B382 end else begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(360); goto B360 end;
  B382:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(422); goto B422 end else begin D.Step(387); goto B387 end;
  B387:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(422); goto B422 end else begin D.Step(392); goto B392 end;
  B392:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(422); goto B422 end else begin D.Step(397); goto B397 end;
  B397:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord((Cardinal(v4)<32) and Odd(Cardinal(v5) shr (v4 and 31)));
    v7 := Ord(v3 <> v6);
    if v7=0 then begin D.Step(414); goto B414 end else begin D.Step(406); goto B406 end;
  B406:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    if Cardinal(v4)>31 then D.Trap('set element');
    v5 := LongInt(Cardinal(1) shl v4);
    v6 := v3 or (v5);
    v7 := v1 xor (v6);
    D.Words[D.Check(D.Frame^+4)] := v7;
    begin D.Step(414); goto B414 end;
  B414:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(392); goto B392 end;
  B422:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B424, B430, B434, B451, B460, B469, B473, B477, B488, B490, B518, B522, B526, B535, B544;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      424: goto B424;
      430: goto B430;
      434: goto B434;
      451: goto B451;
      460: goto B460;
      469: goto B469;
      473: goto B473;
      477: goto B477;
      488: goto B488;
      490: goto B490;
      518: goto B518;
      522: goto B522;
      526: goto B526;
      535: goto B535;
      544: goto B544;
    else D.Trap('invalid continuation') end;
  B424:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 7;
    begin D.Step(430); goto B430 end;
  B430:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(434); goto B434 end;
  B434:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v5));
    v7 := -(1);
    D.ResultWord(v6);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 451;
    D.Invoke(D.Target(1),1);
    Exit;
  B451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(434); goto B434 end else begin D.Step(460); goto B460 end;
  B460:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(430); goto B430 end else begin D.Step(469); goto B469 end;
  B469:
    D.Words[D.Check(D.Frame^+4)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 7;
    begin D.Step(473); goto B473 end;
  B473:
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 477;
    D.Enter(2,D.Frame^);
    Exit;
  B477:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (2));
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 >= 1);
    if v5=0 then begin D.Step(535); goto B535 end else begin D.Step(488); goto B488 end;
  B488:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 490;
    D.Enter(4,D.Frame^);
    Exit;
  B490:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := LongInt(Int64(v5) + (v6));
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>7) then D.Trap('range');
    v10 := LongInt(Cardinal(v9) shl (4 and 31));
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Words[D.Check(D.Frame^+6)];
    if (v12<0) or (v12>15) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v11)+(v12))];
    D.ResultWord(v13);
    D.SaveValues();
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 518;
    D.Enter(3,D.Frame^);
    Exit;
  B518:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 522;
    D.Invoke(D.Target(1),7);
    Exit;
  B522:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 526;
    D.Invoke(D.Target(1),4);
    Exit;
  B526:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(488); goto B488 end else begin D.Step(535); goto B535 end;
  B535:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(473); goto B473 end else begin D.Step(544); goto B544 end;
  B544:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B545, B546, B547, B588, B602, B657, B668;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      545: goto B545;
      546: goto B546;
      547: goto B547;
      588: goto B588;
      602: goto B602;
      657: goto B657;
      668: goto B668;
    else D.Trap('invalid continuation') end;
  B545:
    PC := 546;
    D.Enter(1,D.Frame^);
    Exit;
  B546:
    PC := 547;
    D.Enter(5,D.Frame^);
    Exit;
  B547:
    v1 := D.Words[D.Global(5)];
    v2 := D.Pool()+1;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Reserve(2);
    D.Words[D.Global(6)] := v4;
    v5 := D.Reserve(2);
    v6 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.Words[D.Check(Int64(v5)+0)] := 255;
    v7 := D.Pool()+2;
    D.ResultWord(v7);
    D.ResultWord(17);
    D.SaveValues();
    v8 := D.Words[D.Global(6)];
    v9 := D.Words[D.Global(3)];
    v10 := D.Check(Int64(v9)+16);
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.Words[D.Check(Int64(v8)+0)] := v11;
    v12 := D.Words[D.Global(3)];
    v13 := D.Check(Int64(v12)+16);
    v14 := D.Words[D.Check(Int64(v13)+3)];
    D.Words[D.Check(Int64(v8)+1)] := v14;
    D.RestoreValues(v8);
    D.ResultWord(1);
    PC := 588;
    D.Invoke(D.Target(1),14);
    Exit;
  B588:
    D.Release(4);
    v1 := D.Pool()+7;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 602;
    D.Invoke(D.Target(2),12);
    Exit;
  B602:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    v2 := D.Pool()+9;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Global(6)] := v4;
    v5 := D.Reserve(2);
    v6 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.Words[D.Check(Int64(v5)+0)] := 255;
    v7 := D.Pool()+10;
    D.ResultWord(v7);
    D.ResultWord(36);
    D.SaveValues();
    v8 := D.Words[D.Global(6)];
    v9 := D.Words[D.Global(3)];
    v10 := D.Check(Int64(v9)+48);
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.Words[D.Check(Int64(v8)+0)] := v11;
    v12 := D.Words[D.Global(3)];
    v13 := D.Check(Int64(v12)+48);
    v14 := D.Words[D.Check(Int64(v13)+3)];
    D.Words[D.Check(Int64(v8)+1)] := v14;
    v15 := D.Words[D.Global(3)];
    v16 := D.Check(Int64(v15)+48);
    v17 := D.Words[D.Check(Int64(v16)+5)];
    D.Words[D.Check(Int64(v8)+2)] := v17;
    v18 := D.Words[D.Global(3)];
    v19 := D.Check(Int64(v18)+48);
    v20 := D.Words[D.Check(Int64(v19)+7)];
    D.Words[D.Check(Int64(v8)+3)] := v20;
    D.RestoreValues(v8);
    D.ResultWord(3);
    PC := 657;
    D.Invoke(D.Target(1),14);
    Exit;
  B657:
    D.Release(6);
    v1 := D.Words[D.Global(5)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 668;
    D.Invoke(D.Target(2),12);
    Exit;
  B668:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    24..210: Routine1;
    213..229: Routine2;
    233..330: Routine3;
    332..422: Routine4;
    424..544: Routine5;
    545..668: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
