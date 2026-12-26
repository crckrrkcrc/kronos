unit ExAot221_mcObj;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/mcObj.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init221(var Image: TCodeModule);
procedure Run221(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init221(var Image: TCodeModule);
  const DataBytes: array[0..251] of Byte = (
    109,99,79,98,106,0,0,0,0,0,0,0,215,5,0,0,227,5,0,0,170,5,0,0,152,5,0,0,215,5,0,0,
    179,5,0,0,215,5,0,0,199,5,0,0,215,5,0,0,162,7,0,0,188,0,0,0,210,0,0,0,82,3,0,0,
    121,3,0,0,217,3,0,0,154,2,0,0,216,2,0,0,10,3,0,0,51,1,0,0,5,2,0,0,34,2,0,0,
    86,2,0,0,118,2,0,0,47,4,0,0,102,4,0,0,134,4,0,0,192,4,0,0,31,5,0,0,53,5,0,0,
    233,5,0,0,249,5,0,0,213,6,0,0,16,6,0,0,35,6,0,0,50,6,0,0,68,6,0,0,85,6,0,0,
    127,6,0,0,146,6,0,0,159,6,0,0,176,6,0,0,192,6,0,0,245,6,0,0,5,7,0,0,80,7,0,0,
    88,7,0,0,102,7,0,0,151,7,0,0,242,0,0,0,10,1,0,0,43,1,0,0,182,1,0,0,179,3,0,0,
    73,5,0,0,122,5,0,0,33,7,0,0,19,0,0,0,7,0,0,0,18,0,0,0,10,0,0,0);

  begin with Image do begin
    Name := 'mcObj'; Path := Name+'.pas';
    Pool := 12; Procs := 47; Code := Procs;
    Multi := 2; Extra := 17;
    Globals := 31; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 223;
    Imports[1].Target := 231;
    Imports[2].Target := 226;
    Imports[3].Target := 234;
    Imports[4].Target := 227;
  end end;

procedure Run221(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B188, B197;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      188: goto B188;
      197: goto B197;
    else D.Trap('invalid continuation') end;
  B188:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(10);
    PC := 197;
    D.Invoke(D.Target(3),8);
    Exit;
  B197:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(18)];
    D.ForwardWords(v2,v3,10);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>10) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+8)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B210, B219;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      210: goto B210;
      219: goto B219;
    else D.Trap('invalid continuation') end;
  B210:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(7);
    PC := 219;
    D.Invoke(D.Target(3),8);
    Exit;
  B219:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(19)];
    D.ForwardWords(v2,v3,7);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>21) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v8)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Global(17)] := v11;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B242, B248;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      242: goto B242;
      248: goto B248;
    else D.Trap('invalid continuation') end;
  B242:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 248;
    D.Invoke(D.Target(3),8);
    Exit;
  B248:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+3)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v6)+1)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+2)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B266, B281, B298;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      266: goto B266;
      281: goto B281;
      298: goto B298;
    else D.Trap('invalid continuation') end;
  B266:
    D.Reserve(2);
    D.Words[D.Global(22)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(298); goto B298 end else begin D.Step(281); goto B281 end;
  B281:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(21)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(281); goto B281 end else begin D.Step(298); goto B298 end;
  B298:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B299;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      299: goto B299;
    else D.Trap('invalid continuation') end;
  B299:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+8)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B307, B318, B326, B331, B337, B343, B348, B351, B356, B361, B368, B379, B384, B390, B396, B402, B407, B410, B415, B420, B425, B433;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      307: goto B307;
      318: goto B318;
      326: goto B326;
      331: goto B331;
      337: goto B337;
      343: goto B343;
      348: goto B348;
      351: goto B351;
      356: goto B356;
      361: goto B361;
      368: goto B368;
      379: goto B379;
      384: goto B384;
      390: goto B390;
      396: goto B396;
      402: goto B402;
      407: goto B407;
      410: goto B410;
      415: goto B415;
      420: goto B420;
      425: goto B425;
      433: goto B433;
    else D.Trap('invalid continuation') end;
  B307:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Global(22)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(318); goto B318 end;
  B318:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(21)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(326); goto B326 end;
  B326:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(361); goto B361 end else begin D.Step(331); goto B331 end;
  B331:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(356); goto B356 end else begin D.Step(337); goto B337 end;
  B337:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(10)<32) and Odd(Cardinal(v2) shr (10 and 31)));
    if v3=0 then begin D.Step(351); goto B351 end else begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(15);
    D.ResultWord(v1);
    PC := 348;
    D.Invoke(D.Target(5),7);
    Exit;
  B348:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 351;
    D.Enter(41,D.Frame^);
    Exit;
  B351:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B356:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(326); goto B326 end;
  B361:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 = 7);
    if v4=0 then begin D.Step(425); goto B425 end else begin D.Step(368); goto B368 end;
  B368:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(21)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(379); goto B379 end;
  B379:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(420); goto B420 end else begin D.Step(384); goto B384 end;
  B384:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(415); goto B415 end else begin D.Step(390); goto B390 end;
  B390:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(6)<32) and Odd(Cardinal(v2) shr (6 and 31)));
    if v3=0 then begin D.Step(415); goto B415 end else begin D.Step(396); goto B396 end;
  B396:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(10)<32) and Odd(Cardinal(v2) shr (10 and 31)));
    if v3=0 then begin D.Step(410); goto B410 end else begin D.Step(402); goto B402 end;
  B402:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(15);
    D.ResultWord(v1);
    PC := 407;
    D.Invoke(D.Target(5),7);
    Exit;
  B407:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 410;
    D.Enter(41,D.Frame^);
    Exit;
  B410:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B415:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(379); goto B379 end;
  B420:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B425:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(318); goto B318 end else begin D.Step(433); goto B433 end;
  B433:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B438, B458, B464, B468, B470, B472, B480, B485, B491, B497, B499, B505, B508, B510, B515;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      438: goto B438;
      458: goto B458;
      464: goto B464;
      468: goto B468;
      470: goto B470;
      472: goto B472;
      480: goto B480;
      485: goto B485;
      491: goto B491;
      497: goto B497;
      499: goto B499;
      505: goto B505;
      508: goto B508;
      510: goto B510;
      515: goto B515;
    else D.Trap('invalid continuation') end;
  B438:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 div 4+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v3,v5);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 458;
    D.Invoke(D.Target(5),1);
    Exit;
  B458:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(468); goto B468 end end else begin D.Step(464); goto B464 end;
  B464:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(21)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(468); goto B468 end;
  B468:
    v1 := D.Argument();
    if v1=0 then begin D.Step(472); goto B472 end else begin D.Step(470); goto B470 end;
  B470:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B472:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(21)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(480); goto B480 end;
  B480:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(515); goto B515 end else begin D.Step(485); goto B485 end;
  B485:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(510); goto B510 end else begin D.Step(491); goto B491 end;
  B491:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(10)<32) and Odd(Cardinal(v2) shr (10 and 31)));
    if v3=0 then begin D.Step(499); goto B499 end else begin D.Step(497); goto B497 end;
  B497:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B499:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(14) shr (v2 and 31)));
    if v3=0 then begin D.Step(508); goto B508 end else begin D.Step(505); goto B505 end;
  B505:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B508:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B510:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(480); goto B480 end;
  B515:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B517, B526, B529, B533, B539, B544;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      517: goto B517;
      526: goto B526;
      529: goto B529;
      533: goto B533;
      539: goto B539;
      544: goto B544;
    else D.Trap('invalid continuation') end;
  B517:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 526;
    D.Enter(9,D.Frame^);
    Exit;
  B526:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(544); goto B544 end else begin D.Step(529); goto B529 end;
  B529:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 533;
    D.Enter(1,D.Frame^);
    Exit;
  B533:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 539;
    D.Enter(6,D.Frame^);
    Exit;
  B539:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    PC := 544;
    D.Invoke(D.Target(5),7);
    Exit;
  B544:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B546, B561, B566, B572, B578, B583, B586, B591, B596;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      546: goto B546;
      561: goto B561;
      566: goto B566;
      572: goto B572;
      578: goto B578;
      583: goto B583;
      586: goto B586;
      591: goto B591;
      596: goto B596;
    else D.Trap('invalid continuation') end;
  B546:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Global(20)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(21)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(561); goto B561 end;
  B561:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(596); goto B596 end else begin D.Step(566); goto B566 end;
  B566:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(591); goto B591 end else begin D.Step(572); goto B572 end;
  B572:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(10)<32) and Odd(Cardinal(v2) shr (10 and 31)));
    if v3=0 then begin D.Step(586); goto B586 end else begin D.Step(578); goto B578 end;
  B578:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(15);
    D.ResultWord(v1);
    PC := 583;
    D.Invoke(D.Target(5),7);
    Exit;
  B583:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 586;
    D.Enter(41,D.Frame^);
    Exit;
  B586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B591:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(561); goto B561 end;
  B596:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B598, B609, B612, B616, B623, B628;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      598: goto B598;
      609: goto B609;
      612: goto B612;
      616: goto B616;
      623: goto B623;
      628: goto B628;
    else D.Trap('invalid continuation') end;
  B598:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 609;
    D.Enter(11,D.Frame^);
    Exit;
  B609:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(628); goto B628 end else begin D.Step(612); goto B612 end;
  B612:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 616;
    D.Enter(1,D.Frame^);
    Exit;
  B616:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 623;
    D.Enter(7,D.Frame^);
    Exit;
  B623:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    PC := 628;
    D.Invoke(D.Target(5),7);
    Exit;
  B628:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B630, B649, B657, B662, B664;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      630: goto B630;
      649: goto B649;
      657: goto B657;
      662: goto B662;
      664: goto B664;
    else D.Trap('invalid continuation') end;
  B630:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(22)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Global(22)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 649;
    D.Enter(9,D.Frame^);
    Exit;
  B649:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(22)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(664); goto B664 end else begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    PC := 662;
    D.Invoke(D.Target(5),7);
    Exit;
  B662:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B664:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B666, B678, B680, B687, B693, B694;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      666: goto B666;
      678: goto B678;
      680: goto B680;
      687: goto B687;
      693: goto B693;
      694: goto B694;
    else D.Trap('invalid continuation') end;
  B666:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 678;
    D.Enter(9,D.Frame^);
    Exit;
  B678:
    v1 := D.Argument();
    if v1=0 then begin D.Step(694); goto B694 end else begin D.Step(680); goto B680 end;
  B680:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(22)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(694); goto B694 end else begin D.Step(687); goto B687 end;
  B687:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(16);
    D.ResultWord(v1);
    PC := 693;
    D.Invoke(D.Target(5),7);
    Exit;
  B693:
    D.ReturnFrame();
    Exit;
  B694:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(22)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v5)+2)] := v7;
    v8 := D.Words[D.Global(22)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Global(20)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Global(21)];
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v11)+(v12))];
    D.Words[D.Check(Int64(v10)+3)] := v14;
    v15 := D.Words[D.Global(20)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Global(21)];
    if (v16<0) or (v16>v17) then D.Trap('range');
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v15)+(v16))] := v18;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B728, B738, B740, B746, B747;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      728: goto B728;
      738: goto B738;
      740: goto B740;
      746: goto B746;
      747: goto B747;
    else D.Trap('invalid continuation') end;
  B728:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(D.Frame^+4);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 738;
    D.Enter(11,D.Frame^);
    Exit;
  B738:
    v1 := D.Argument();
    if v1=0 then begin D.Step(747); goto B747 end else begin D.Step(740); goto B740 end;
  B740:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(16);
    D.ResultWord(v1);
    PC := 746;
    D.Invoke(D.Target(5),7);
    Exit;
  B746:
    D.ReturnFrame();
    Exit;
  B747:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(20)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(21)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v3)+3)] := v7;
    v8 := D.Words[D.Global(20)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Global(21)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+(v9))] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    D.Words[D.Check(Int64(v14)+2)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v17)+1)] := v18;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B778, B795, B806, B820, B826, B832, B837, B842, B846, B849;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      778: goto B778;
      795: goto B795;
      806: goto B806;
      820: goto B820;
      826: goto B826;
      832: goto B832;
      837: goto B837;
      842: goto B842;
      846: goto B846;
      849: goto B849;
    else D.Trap('invalid continuation') end;
  B778:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(21)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v4))];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(806); goto B806 end else begin D.Step(795); goto B795 end;
  B795:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(21)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v1)+(v3))] := v6;
    D.ReturnFrame();
    Exit;
  B806:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(21)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(842); goto B842 end else begin D.Step(820); goto B820 end;
  B820:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(842); goto B842 end else begin D.Step(826); goto B826 end;
  B826:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(837); goto B837 end else begin D.Step(832); goto B832 end;
  B832:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.ReturnFrame();
    Exit;
  B837:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(820); goto B820 end;
  B842:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(849); goto B849 end else begin D.Step(846); goto B846 end;
  B846:
    D.Trap('TRAP 72');
    Exit;
  B849:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B850, B859, B862, B868, B873, B877;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      850: goto B850;
      859: goto B859;
      862: goto B862;
      868: goto B868;
      873: goto B873;
      877: goto B877;
    else D.Trap('invalid continuation') end;
  B850:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(161) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(862); goto B862 end else begin D.Step(859); goto B859 end;
  B859:
    D.Trap('TRAP 72');
    Exit;
  B862:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(877); goto B877 end else begin D.Step(868); goto B868 end;
  B868:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 873;
    D.Enter(39,D.Frame^);
    Exit;
  B873:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    begin D.Step(877); goto B877 end;
  B877:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.Words[D.Global(22)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(2)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B889, B903, B906, B923, B929, B931, B934, B939, B941, B946;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      889: goto B889;
      903: goto B903;
      906: goto B906;
      923: goto B923;
      929: goto B929;
      931: goto B931;
      934: goto B934;
      939: goto B939;
      941: goto B941;
      946: goto B946;
    else D.Trap('invalid continuation') end;
  B889:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(33) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(906); goto B906 end else begin D.Step(903); goto B903 end;
  B903:
    D.Trap('TRAP 72');
    Exit;
  B906:
    v1 := D.Words[D.Global(22)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Global(22)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := 2147483520;
    v5 := D.Words[D.Global(22)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(929); goto B929 end else begin D.Step(923); goto B923 end;
  B923:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(2)] := v2;
    begin D.Step(931); goto B931 end;
  B929:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(2)] := v1;
    begin D.Step(931); goto B931 end;
  B931:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(934); goto B934 end;
  B934:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(946); goto B946 end else begin D.Step(939); goto B939 end;
  B939:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 941;
    D.Enter(8,D.Frame^);
    Exit;
  B941:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(934); goto B934 end;
  B946:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B947, B957, B959, B965, B966, B971, B979;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      947: goto B947;
      957: goto B957;
      959: goto B959;
      965: goto B965;
      966: goto B966;
      971: goto B971;
      979: goto B979;
    else D.Trap('invalid continuation') end;
  B947:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 957;
    D.Enter(9,D.Frame^);
    Exit;
  B957:
    v1 := D.Argument();
    if v1=0 then begin D.Step(966); goto B966 end else begin D.Step(959); goto B959 end;
  B959:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 965;
    D.IndirectCall();
    Exit;
  B965:
    D.ReturnFrame();
    Exit;
  B966:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 971;
    D.Enter(1,D.Frame^);
    Exit;
  B971:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v2,10);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 979;
    D.Enter(6,D.Frame^);
    Exit;
  B979:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B985, B1000, B1003, B1017, B1020, B1037, B1042, B1048, B1058, B1061, B1063, B1065, B1070;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      985: goto B985;
      1000: goto B1000;
      1003: goto B1003;
      1017: goto B1017;
      1020: goto B1020;
      1037: goto B1037;
      1042: goto B1042;
      1048: goto B1048;
      1058: goto B1058;
      1061: goto B1061;
      1063: goto B1063;
      1065: goto B1065;
      1070: goto B1070;
    else D.Trap('invalid continuation') end;
  B985:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(129) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1003); goto B1003 end else begin D.Step(1000); goto B1000 end;
  B1000:
    D.Trap('TRAP 72');
    Exit;
  B1003:
    v1 := D.Words[D.Global(22)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Global(22)] := v3;
    v4 := D.Words[D.Global(22)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1020); goto B1020 end else begin D.Step(1017); goto B1017 end;
  B1017:
    D.Trap('TRAP 72');
    Exit;
  B1020:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := 2147483520;
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Global(2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord((Cardinal(4)<32) and Odd(Cardinal(v6) shr (4 and 31)));
    v8 := Ord(v7=0);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.Check(D.Frame^+5)] := v10;
    begin D.Step(1037); goto B1037 end;
  B1037:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1070); goto B1070 end else begin D.Step(1042); goto B1042 end;
  B1042:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(7)<32) and Odd(Cardinal(v2) shr (7 and 31)));
    if v3=0 then begin D.Step(1063); goto B1063 end else begin D.Step(1048); goto B1048 end;
  B1048:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := v2 and not (128);
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=0 then begin D.Step(1065); goto B1065 end else begin D.Step(1058); goto B1058 end;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1061;
    D.Enter(43,D.Frame^);
    Exit;
  B1061:
    begin D.Step(1065); goto B1065 end;
  B1063:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1065;
    D.Enter(8,D.Frame^);
    Exit;
  B1065:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1037); goto B1037 end;
  B1070:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1071, B1082, B1089, B1100, B1107, B1111, B1116, B1120, B1125;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1071: goto B1071;
      1082: goto B1082;
      1089: goto B1089;
      1100: goto B1100;
      1107: goto B1107;
      1111: goto B1111;
      1116: goto B1116;
      1120: goto B1120;
      1125: goto B1125;
    else D.Trap('invalid continuation') end;
  B1071:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1082;
    D.Enter(1,D.Frame^);
    Exit;
  B1082:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,10);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1089;
    D.Enter(6,D.Frame^);
    Exit;
  B1089:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v5 = 8);
    if v6=0 then begin D.Step(1125); goto B1125 end else begin D.Step(1100); goto B1100 end;
  B1100:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 9);
    if v4=0 then begin D.Step(1125); goto B1125 end else begin D.Step(1107); goto B1107 end;
  B1107:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1111); goto B1111 end;
  B1111:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1125); goto B1125 end else begin D.Step(1116); goto B1116 end;
  B1116:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1120;
    D.Enter(14,D.Frame^);
    Exit;
  B1120:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1111); goto B1111 end;
  B1125:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1126, B1138, B1140, B1144, B1145, B1149, B1157;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1126: goto B1126;
      1138: goto B1138;
      1140: goto B1140;
      1144: goto B1144;
      1145: goto B1145;
      1149: goto B1149;
      1157: goto B1157;
    else D.Trap('invalid continuation') end;
  B1126:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1138;
    D.Enter(11,D.Frame^);
    Exit;
  B1138:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1145); goto B1145 end else begin D.Step(1140); goto B1140 end;
  B1140:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1144;
    D.Enter(14,D.Frame^);
    Exit;
  B1144:
    D.ReturnFrame();
    Exit;
  B1145:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1149;
    D.Enter(1,D.Frame^);
    Exit;
  B1149:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v3);
    PC := 1157;
    D.Invoke(D.Target(5),7);
    Exit;
  B1157:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1158, B1169, B1172, B1177, B1178, B1189, B1196, B1200, B1205, B1215;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1158: goto B1158;
      1169: goto B1169;
      1172: goto B1172;
      1177: goto B1177;
      1178: goto B1178;
      1189: goto B1189;
      1196: goto B1196;
      1200: goto B1200;
      1205: goto B1205;
      1215: goto B1215;
    else D.Trap('invalid continuation') end;
  B1158:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1169;
    D.Enter(9,D.Frame^);
    Exit;
  B1169:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1178); goto B1178 end else begin D.Step(1172); goto B1172 end;
  B1172:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    PC := 1177;
    D.Invoke(D.Target(5),7);
    Exit;
  B1177:
    D.ReturnFrame();
    Exit;
  B1178:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 7);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v5 = 8);
    if v6=0 then begin D.Step(1215); goto B1215 end else begin D.Step(1189); goto B1189 end;
  B1189:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 9);
    if v4=0 then begin D.Step(1215); goto B1215 end else begin D.Step(1196); goto B1196 end;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1200); goto B1200 end;
  B1200:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1215); goto B1215 end else begin D.Step(1205); goto B1205 end;
  B1205:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 7);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(1200); goto B1200 end;
  B1215:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1216, B1229, B1231, B1238, B1250, B1253, B1255, B1259, B1262, B1285, B1289, B1295, B1300, B1303, B1309;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1216: goto B1216;
      1229: goto B1229;
      1231: goto B1231;
      1238: goto B1238;
      1250: goto B1250;
      1253: goto B1253;
      1255: goto B1255;
      1259: goto B1259;
      1262: goto B1262;
      1285: goto B1285;
      1289: goto B1289;
      1295: goto B1295;
      1300: goto B1300;
      1303: goto B1303;
      1309: goto B1309;
    else D.Trap('invalid continuation') end;
  B1216:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1229;
    D.Enter(11,D.Frame^);
    Exit;
  B1229:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1255); goto B1255 end else begin D.Step(1231); goto B1231 end;
  B1231:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 <> 7);
    if v4=0 then begin D.Step(1253); goto B1253 end else begin D.Step(1238); goto B1238 end;
  B1238:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(54);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1250;
    D.Invoke(D.Target(5),9);
    Exit;
  B1250:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1253); goto B1253 end;
  B1253:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1255:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 1259;
    D.Enter(39,D.Frame^);
    Exit;
  B1259:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1262;
    D.Enter(1,D.Frame^);
    Exit;
  B1262:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v5)+6)] := v6;
    v7 := D.Global(23);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    v11 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+6)] := v11;
    v12 := Ord(v11 = 2147483520);
    if v12=0 then begin D.Step(1289); goto B1289 end else begin D.Step(1285); goto B1285 end;
  B1285:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(6)] := v1;
    begin D.Step(1303); goto B1303 end;
  B1289:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1300); goto B1300 end else begin D.Step(1295); goto B1295 end;
  B1295:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1289); goto B1289 end;
  B1300:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(1303); goto B1303 end;
  B1303:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1309;
    D.Enter(7,D.Frame^);
    Exit;
  B1309:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1311, B1321, B1326, B1332;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1311: goto B1311;
      1321: goto B1321;
      1326: goto B1326;
      1332: goto B1332;
    else D.Trap('invalid continuation') end;
  B1311:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(257) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1332); goto B1332 end else begin D.Step(1321); goto B1321 end;
  B1321:
    D.ResultWord(20);
    PC := 1326;
    D.Invoke(D.Target(5),5);
    Exit;
  B1326:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+5)] := v3;
    begin D.Step(1332); goto B1332 end;
  B1332:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1333, B1344, B1349, B1352;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1333: goto B1333;
      1344: goto B1344;
      1349: goto B1349;
      1352: goto B1352;
    else D.Trap('invalid continuation') end;
  B1333:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(3743) shr (v4 and 31)));
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1352); goto B1352 end else begin D.Step(1344); goto B1344 end;
  B1344:
    D.ResultWord(21);
    PC := 1349;
    D.Invoke(D.Target(5),5);
    Exit;
  B1349:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1352); goto B1352 end;
  B1352:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B1353, B1358, B1363, B1369, B1377, B1379, B1387, B1393, B1396, B1401;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1353: goto B1353;
      1358: goto B1358;
      1363: goto B1363;
      1369: goto B1369;
      1377: goto B1377;
      1379: goto B1379;
      1387: goto B1387;
      1393: goto B1393;
      1396: goto B1396;
      1401: goto B1401;
    else D.Trap('invalid continuation') end;
  B1353:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1358); goto B1358 end;
  B1358:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1401); goto B1401 end else begin D.Step(1363); goto B1363 end;
  B1363:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(1379); goto B1379 end else begin D.Step(1369); goto B1369 end;
  B1369:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1377;
    D.Enter(44,v6);
    Exit;
  B1377:
    begin D.Step(1396); goto B1396 end;
  B1379:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(792) shr (v2 and 31)));
    if v3=0 then begin D.Step(1396); goto B1396 end else begin D.Step(1387); goto B1387 end;
  B1387:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1396); goto B1396 end else begin D.Step(1393); goto B1393 end;
  B1393:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    begin D.Step(1396); goto B1396 end;
  B1396:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1358); goto B1358 end;
  B1401:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B1402, B1415, B1420, B1429, B1432, B1439, B1445, B1450, B1457, B1459, B1465, B1468, B1474, B1479, B1485, B1493, B1495, B1501, B1506, B1507, B1512;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1402: goto B1402;
      1415: goto B1415;
      1420: goto B1420;
      1429: goto B1429;
      1432: goto B1432;
      1439: goto B1439;
      1445: goto B1445;
      1450: goto B1450;
      1457: goto B1457;
      1459: goto B1459;
      1465: goto B1465;
      1468: goto B1468;
      1474: goto B1474;
      1479: goto B1479;
      1485: goto B1485;
      1493: goto B1493;
      1495: goto B1495;
      1501: goto B1501;
      1506: goto B1506;
      1507: goto B1507;
      1512: goto B1512;
    else D.Trap('invalid continuation') end;
  B1402:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+3;
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v4 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(1415); goto B1415 end;
  B1415:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1512); goto B1512 end else begin D.Step(1420); goto B1420 end;
  B1420:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) - (12));
    v4 := Ord((v3>=0) and (v3<=8));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1506); goto B1506 end else begin D.Step(1429); goto B1429 end;
  B1429:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1432:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1439;
    D.Enter(44,v5);
    Exit;
  B1439:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1507); goto B1507 end else begin D.Step(1445); goto B1445 end;
  B1445:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(1507); goto B1507 end;
  B1450:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1457;
    D.Enter(44,v5);
    Exit;
  B1457:
    begin D.Step(1507); goto B1507 end;
  B1459:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1468); goto B1468 end else begin D.Step(1465); goto B1465 end;
  B1465:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(1468); goto B1468 end;
  B1468:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1507); goto B1507 end else begin D.Step(1474); goto B1474 end;
  B1474:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    begin D.Step(1507); goto B1507 end;
  B1479:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1507); goto B1507 end else begin D.Step(1485); goto B1485 end;
  B1485:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1493;
    D.Enter(44,v6);
    Exit;
  B1493:
    begin D.Step(1507); goto B1507 end;
  B1495:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1507); goto B1507 end else begin D.Step(1501); goto B1501 end;
  B1501:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(1507); goto B1507 end;
  B1506:
    v1 := D.Argument();
    begin D.Step(1507); goto B1507 end;
  B1507:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1415); goto B1415 end;
  B1512:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1513, B1521, B1528;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1513: goto B1513;
      1521: goto B1521;
      1528: goto B1528;
    else D.Trap('invalid continuation') end;
  B1513:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1521;
    D.Enter(45,D.Frame^);
    Exit;
  B1521:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1528;
    D.Enter(44,D.Frame^);
    Exit;
  B1528:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1529, B1539, B1544;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1529: goto B1529;
      1539: goto B1539;
      1544: goto B1544;
    else D.Trap('invalid continuation') end;
  B1529:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    PC := 1539;
    D.Enter(19,D.Frame^);
    Exit;
  B1539:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 1544;
    D.Enter(2,D.Frame^);
    Exit;
  B1544:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1552, B1561, B1566;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1552: goto B1552;
      1561: goto B1561;
      1566: goto B1566;
    else D.Trap('invalid continuation') end;
  B1552:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    PC := 1561;
    D.Enter(19,D.Frame^);
    Exit;
  B1561:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 1566;
    D.Enter(2,D.Frame^);
    Exit;
  B1566:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1571, B1581;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1571: goto B1571;
      1581: goto B1581;
    else D.Trap('invalid continuation') end;
  B1571:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(18);
    PC := 1581;
    D.Enter(2,D.Frame^);
    Exit;
  B1581:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1586, B1595;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1586: goto B1586;
      1595: goto B1595;
    else D.Trap('invalid continuation') end;
  B1586:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 1595;
    D.Enter(2,D.Frame^);
    Exit;
  B1595:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1604, B1613;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1604: goto B1604;
      1613: goto B1613;
    else D.Trap('invalid continuation') end;
  B1604:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 1613;
    D.Enter(2,D.Frame^);
    Exit;
  B1613:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1621, B1635, B1638, B1642, B1646, B1652, B1658, B1661;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1621: goto B1621;
      1635: goto B1635;
      1638: goto B1638;
      1642: goto B1642;
      1646: goto B1646;
      1652: goto B1652;
      1658: goto B1658;
      1661: goto B1661;
    else D.Trap('invalid continuation') end;
  B1621:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(3072) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1638); goto B1638 end else begin D.Step(1635); goto B1635 end;
  B1635:
    D.Trap('TRAP 72');
    Exit;
  B1638:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1642;
    D.Enter(19,D.Frame^);
    Exit;
  B1642:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1646;
    D.Enter(2,D.Frame^);
    Exit;
  B1646:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(1658); goto B1658 end else begin D.Step(1652); goto B1652 end;
  B1652:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(1661); goto B1661 end;
  B1658:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(1661); goto B1661 end;
  B1661:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1663, B1673, B1676, B1680;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1663: goto B1663;
      1673: goto B1673;
      1676: goto B1676;
      1680: goto B1680;
    else D.Trap('invalid continuation') end;
  B1663:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(1676); goto B1676 end else begin D.Step(1673); goto B1673 end;
  B1673:
    D.Trap('TRAP 72');
    Exit;
  B1676:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1680;
    D.Enter(2,D.Frame^);
    Exit;
  B1680:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1682, B1690;
  var v1, v2: LongInt;
  begin
    case PC of
      1682: goto B1682;
      1690: goto B1690;
    else D.Trap('invalid continuation') end;
  B1682:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 1690;
    D.Enter(2,D.Frame^);
    Exit;
  B1690:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1695, B1704;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1695: goto B1695;
      1704: goto B1704;
    else D.Trap('invalid continuation') end;
  B1695:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1704;
    D.Enter(1,D.Frame^);
    Exit;
  B1704:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+9)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1712, B1721, B1726;
  var v1, v2: LongInt;
  begin
    case PC of
      1712: goto B1712;
      1721: goto B1721;
      1726: goto B1726;
    else D.Trap('invalid continuation') end;
  B1712:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 1721;
    D.Enter(2,D.Frame^);
    Exit;
  B1721:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 1726;
    D.Enter(39,D.Frame^);
    Exit;
  B1726:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B1728, B1739, B1747;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1728: goto B1728;
      1739: goto B1739;
      1747: goto B1747;
    else D.Trap('invalid continuation') end;
  B1728:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1739;
    D.Enter(1,D.Frame^);
    Exit;
  B1739:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1747;
    D.Enter(7,D.Frame^);
    Exit;
  B1747:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1749, B1762, B1765, B1770, B1779;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1749: goto B1749;
      1762: goto B1762;
      1765: goto B1765;
      1770: goto B1770;
      1779: goto B1779;
    else D.Trap('invalid continuation') end;
  B1749:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(1765); goto B1765 end else begin D.Step(1762); goto B1762 end;
  B1762:
    D.Trap('TRAP 72');
    Exit;
  B1765:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 1770;
    D.Enter(2,D.Frame^);
    Exit;
  B1770:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (6));
    D.ResultWord(v4);
    D.ResultWord(21);
    PC := 1779;
    D.Enter(2,D.Frame^);
    Exit;
  B1779:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B1781, B1789;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1781: goto B1781;
      1789: goto B1789;
    else D.Trap('invalid continuation') end;
  B1781:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1789;
    D.Enter(2,D.Frame^);
    Exit;
  B1789:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B1797, B1804;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1797: goto B1797;
      1804: goto B1804;
    else D.Trap('invalid continuation') end;
  B1797:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 1804;
    D.Enter(1,D.Frame^);
    Exit;
  B1804:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+7)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.Words[D.Check(Int64(v8)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v11)+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v13);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B1825, B1842, B1843, B1848, B1853, B1865;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1825: goto B1825;
      1842: goto B1842;
      1843: goto B1843;
      1848: goto B1848;
      1853: goto B1853;
      1865: goto B1865;
    else D.Trap('invalid continuation') end;
  B1825:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1843); goto B1843 end else begin D.Step(1842); goto B1842 end;
  B1842:
    D.ReturnFrame();
    Exit;
  B1843:
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1848); goto B1848 end;
  B1848:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1865); goto B1865 end else begin D.Step(1853); goto B1853 end;
  B1853:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(1848); goto B1848 end;
  B1865:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+6)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B1872, B1876;
  var v1, v2: LongInt;
  begin
    case PC of
      1872: goto B1872;
      1876: goto B1876;
    else D.Trap('invalid continuation') end;
  B1872:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1876;
    D.Enter(46,D.Frame^);
    Exit;
  B1876:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := 14;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B1880, B1887;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1880: goto B1880;
      1887: goto B1887;
    else D.Trap('invalid continuation') end;
  B1880:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 1887;
    D.Enter(46,D.Frame^);
    Exit;
  B1887:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+5)] := 15;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B1894, B1909, B1914, B1923, B1928, B1932, B1939;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1894: goto B1894;
      1909: goto B1909;
      1914: goto B1914;
      1923: goto B1923;
      1928: goto B1928;
      1932: goto B1932;
      1939: goto B1939;
    else D.Trap('invalid continuation') end;
  B1894:
    v1 := D.Global(20);
    v2 := D.Global(21);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2048);
    D.ResultWord(4);
    PC := 1909;
    D.Invoke(D.Target(3),10);
    Exit;
  B1909:
    D.Words[D.Global(17)] := 2147483520;
    PC := 1914;
    D.Enter(40,D.Frame^);
    Exit;
  B1914:
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(23)] := 1;
    v1 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1923;
    D.Enter(1,D.Frame^);
    Exit;
  B1923:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+5)] := 2147483520;
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    PC := 1928;
    D.Enter(3,D.Frame^);
    Exit;
  B1928:
    v1 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1932;
    D.Enter(2,D.Frame^);
    Exit;
  B1932:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+2)] := v1;
    v2 := D.Global(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1939;
    D.Enter(1,D.Frame^);
    Exit;
  B1939:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B1943, B1944, B1953;
  var v1, v2: LongInt;
  begin
    case PC of
      1943: goto B1943;
      1944: goto B1944;
      1953: goto B1953;
    else D.Trap('invalid continuation') end;
  B1943:
    PC := 1944;
    D.Enter(4,D.Frame^);
    Exit;
  B1944:
    v1 := D.Global(20);
    v2 := D.Global(21);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1953;
    D.Invoke(D.Target(3),10);
    Exit;
  B1953:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1954;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1954: goto B1954;
    else D.Trap('invalid continuation') end;
  B1954:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(16)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(20)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(21)] := v1;
    D.Words[D.Global(22)] := 2147483520;
    v2 := D.Words[D.Global(18)];
    D.Words[D.Global(24)] := v2;
    D.Words[D.Check(Int64(v2)+8)] := 0;
    v3 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    v5 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v5)+3)] := 2147483520;
    v6 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v6)+2)] := 2147483520;
    v7 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v7)+1)] := 2147483520;
    v8 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v8)+6)] := 0;
    v9 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v9)+9)] := 2147483520;
    v10 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v10)+7)] := 2147483520;
    v11 := D.Words[D.Global(19)];
    D.Words[D.Global(24)] := v11;
    D.Words[D.Check(Int64(v11)+5)] := 0;
    v12 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v12)+1)] := 2147483520;
    v13 := D.Words[D.Global(24)];
    v14 := -(1);
    D.Words[D.Check(Int64(v13)+0)] := v14;
    v15 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v15)+2)] := 2147483520;
    v16 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v16)+6)] := 2147483520;
    v17 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v17)+3)] := 2147483520;
    v18 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v18)+4)] := 2147483520;
    v19 := D.Token(0,42);
    D.Words[D.ExternalAddress(D.Target(1),9)] := v19;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    188..197: Routine1;
    210..219: Routine2;
    242..248: Routine39;
    266..298: Routine40;
    299..299: Routine41;
    307..433: Routine9;
    438..515: Routine42;
    517..544: Routine10;
    546..596: Routine11;
    598..628: Routine12;
    630..664: Routine13;
    666..694: Routine6;
    728..747: Routine7;
    778..849: Routine8;
    850..877: Routine3;
    889..946: Routine4;
    947..979: Routine43;
    985..1070: Routine5;
    1071..1125: Routine14;
    1126..1157: Routine15;
    1158..1215: Routine16;
    1216..1309: Routine17;
    1311..1332: Routine18;
    1333..1352: Routine19;
    1353..1401: Routine44;
    1402..1512: Routine45;
    1513..1528: Routine20;
    1529..1544: Routine21;
    1552..1566: Routine23;
    1571..1581: Routine24;
    1586..1595: Routine25;
    1604..1613: Routine26;
    1621..1661: Routine27;
    1663..1680: Routine28;
    1682..1690: Routine29;
    1695..1704: Routine30;
    1712..1726: Routine31;
    1728..1747: Routine32;
    1749..1779: Routine22;
    1781..1789: Routine33;
    1797..1804: Routine34;
    1825..1865: Routine46;
    1872..1876: Routine35;
    1880..1887: Routine36;
    1894..1939: Routine37;
    1943..1953: Routine38;
    1954..1954: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
