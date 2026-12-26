unit ExAot461_ttyWindows;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from archive/ttyWindows.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init461(var Image: TCodeModule);
procedure Run461(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init461(var Image: TCodeModule);
  const DataBytes: array[0..435] of Byte = (
    116,116,121,87,105,110,100,111,119,115,0,0,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    0,0,0,0,0,0,0,0,174,24,0,0,195,24,0,0,29,26,0,0,39,26,0,0,0,0,0,0,37,115,0,0,
    24,39,0,0,189,13,0,0,195,13,0,0,75,14,0,0,125,14,0,0,171,14,0,0,183,14,0,0,255,16,0,0,
    9,15,0,0,42,22,0,0,150,22,0,0,255,14,0,0,88,23,0,0,190,1,0,0,170,23,0,0,231,23,0,0,
    228,34,0,0,236,36,0,0,154,36,0,0,170,36,0,0,149,34,0,0,170,27,0,0,106,29,0,0,95,30,0,0,
    190,31,0,0,124,24,0,0,243,25,0,0,116,33,0,0,34,38,0,0,19,19,0,0,106,37,0,0,71,37,0,0,
    213,37,0,0,252,37,0,0,141,37,0,0,177,37,0,0,5,18,0,0,29,21,0,0,193,21,0,0,202,20,0,0,
    160,20,0,0,59,23,0,0,44,1,0,0,51,1,0,0,57,1,0,0,70,1,0,0,83,1,0,0,162,1,0,0,
    41,2,0,0,127,2,0,0,1,3,0,0,37,3,0,0,109,3,0,0,113,4,0,0,0,5,0,0,238,5,0,0,
    32,6,0,0,193,6,0,0,118,8,0,0,178,8,0,0,241,8,0,0,207,9,0,0,242,10,0,0,2,13,0,0,
    47,14,0,0,207,17,0,0,219,17,0,0,88,21,0,0,205,26,0,0,141,28,0,0,167,34,0,0,205,34,0,0,
    145,36,0,0,87,38,0,0,75,38,0,0,6,0,0,0,3,0,0,0);

  begin with Image do begin
    Name := 'ttyWindows'; Path := Name+'.pas';
    Pool := 32; Procs := 75; Code := Procs;
    Multi := 1; Extra := 3;
    Globals := 26; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 6;
    Imports[1].Target := 37;
    Imports[2].Target := 38;
    Imports[3].Target := 33;
    Imports[4].Target := 55;
    Imports[5].Target := 56;
    Imports[6].Target := 35;
    Imports[7].Target := 34;
    Imports[8].Target := 7;
  end end;

procedure Run461(var PC: Integer; const D: TDirectContext);
  procedure Routine42;
  label B300;
  var v1: LongInt;
  begin
    case PC of
      300: goto B300;
    else D.Trap('invalid continuation') end;
  B300:
    D.Words[D.Global(9)] := 0;
    v1 := D.ExternalWord(D.Target(8),3);
    D.Words[D.Global(10)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B307;
  begin
    case PC of
      307: goto B307;
    else D.Trap('invalid continuation') end;
  B307:
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(10)] := 132;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B313, B322, B324;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      313: goto B313;
      322: goto B322;
      324: goto B324;
    else D.Trap('invalid continuation') end;
  B313:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(324); goto B324 end else begin D.Step(322); goto B322 end;
  B322:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B324:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B326, B335, B337;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      326: goto B326;
      335: goto B335;
      337: goto B337;
    else D.Trap('invalid continuation') end;
  B326:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(337); goto B337 end else begin D.Step(335); goto B335 end;
  B335:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B339, B345, B346, B351, B356, B366, B370, B371, B381, B389, B393, B394, B413, B417;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      339: goto B339;
      345: goto B345;
      346: goto B346;
      351: goto B351;
      356: goto B356;
      366: goto B366;
      370: goto B370;
      371: goto B371;
      381: goto B381;
      389: goto B389;
      393: goto B393;
      394: goto B394;
      413: goto B413;
      417: goto B417;
    else D.Trap('invalid continuation') end;
  B339:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(11)];
    if v2=0 then begin D.Step(346); goto B346 end else begin D.Step(345); goto B345 end;
  B345:
    D.ReturnFrame();
    Exit;
  B346:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(371); goto B371 end else begin D.Step(351); goto B351 end;
  B351:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(370); goto B370 end else begin D.Step(356); goto B356 end;
  B356:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),5);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(370); goto B370 end else begin D.Step(366); goto B366 end;
  B366:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 370;
    D.Invoke(D.Target(1),27);
    Exit;
  B370:
    D.ReturnFrame();
    Exit;
  B371:
    v1 := D.Words[D.Global(13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(394); goto B394 end else begin D.Step(381); goto B381 end;
  B381:
    v1 := D.ExternalWord(D.Target(1),5);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    if v2=0 then begin D.Step(393); goto B393 end else begin D.Step(389); goto B389 end;
  B389:
    D.ResultWord(0);
    PC := 393;
    D.Invoke(D.Target(1),27);
    Exit;
  B393:
    D.ReturnFrame();
    Exit;
  B394:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := LongInt(Int64(v13) + (v15));
    D.ResultWord(v8);
    D.ResultWord(v16);
    PC := 413;
    D.Invoke(D.Target(1),8);
    Exit;
  B413:
    D.ResultWord(1);
    PC := 417;
    D.Invoke(D.Target(1),27);
    Exit;
  B417:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B418, B423, B430, B440, B444;
  var v1, v2: LongInt;
  begin
    case PC of
      418: goto B418;
      423: goto B423;
      430: goto B430;
      440: goto B440;
      444: goto B444;
    else D.Trap('invalid continuation') end;
  B418:
    D.Reserve(2);
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(430); goto B430 end else begin D.Step(423); goto B423 end;
  B423:
    v1 := D.ExternalWord(D.Target(1),5);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B430:
    v1 := D.ExternalWord(D.Target(1),5);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    if v2=0 then begin D.Step(444); goto B444 end else begin D.Step(440); goto B440 end;
  B440:
    D.ResultWord(0);
    PC := 444;
    D.Invoke(D.Target(1),27);
    Exit;
  B444:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B446, B456, B461, B464, B467, B480, B486, B487, B492, B503, B508, B517, B519, B521, B522, B527, B531, B533, B534, B545, B549, B552;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      446: goto B446;
      456: goto B456;
      461: goto B461;
      464: goto B464;
      467: goto B467;
      480: goto B480;
      486: goto B486;
      487: goto B487;
      492: goto B492;
      503: goto B503;
      508: goto B508;
      517: goto B517;
      519: goto B519;
      521: goto B521;
      522: goto B522;
      527: goto B527;
      531: goto B531;
      533: goto B533;
      534: goto B534;
      545: goto B545;
      549: goto B549;
      552: goto B552;
    else D.Trap('invalid continuation') end;
  B446:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.ResultWord(0); begin D.Step(461); goto B461 end end else begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(461); goto B461 end;
  B461:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(467); goto B467 end else begin D.Step(464); goto B464 end;
  B464:
    D.Trap('TRAP 79');
    Exit;
  B467:
    D.Words[D.Global(9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(487); goto B487 end else begin D.Step(480); goto B480 end;
  B480:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(487); goto B487 end else begin D.Step(486); goto B486 end;
  B486:
    D.ReturnFrame();
    Exit;
  B487:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(517); goto B517 end end else begin D.Step(492); goto B492 end;
  B492:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v3) - (v6));
    v8 := Ord(v1 >= v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(517); goto B517 end end else begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(517); goto B517 end end else begin D.Step(508); goto B508 end;
  B508:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v3) - (v6));
    v8 := Ord(v1 >= v7);
    D.ResultWord(v8);
    begin D.Step(517); goto B517 end;
  B517:
    v1 := D.Argument();
    if v1=0 then begin D.Step(522); goto B522 end else begin D.Step(519); goto B519 end;
  B519:
    PC := 521;
    D.Enter(43,D.Frame^);
    Exit;
  B521:
    D.ReturnFrame();
    Exit;
  B522:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(534); goto B534 end else begin D.Step(527); goto B527 end;
  B527:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(534); goto B534 end else begin D.Step(531); goto B531 end;
  B531:
    PC := 533;
    D.Enter(47,D.Frame^);
    Exit;
  B533:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(534); goto B534 end;
  B534:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Global(13)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(552); goto B552 end else begin D.Step(545); goto B545 end;
  B545:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(552); goto B552 end else begin D.Step(549); goto B549 end;
  B549:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 552;
    D.Enter(46,D.Frame^);
    Exit;
  B552:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B553, B563, B566, B586, B591, B597, B608, B615, B618, B628, B638;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      553: goto B553;
      563: goto B563;
      566: goto B566;
      586: goto B586;
      591: goto B591;
      597: goto B597;
      608: goto B608;
      615: goto B615;
      618: goto B618;
      628: goto B628;
      638: goto B638;
    else D.Trap('invalid continuation') end;
  B553:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(566); goto B566 end else begin D.Step(563); goto B563 end;
  B563:
    D.Trap('TRAP 72');
    Exit;
  B566:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v7)+18)] := 1;
    v8 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+5)] := v8;
    begin D.Step(586); goto B586 end;
  B586:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(628); goto B628 end else begin D.Step(591); goto B591 end;
  B591:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    if v2=0 then begin D.Step(628); goto B628 end else begin D.Step(597); goto B597 end;
  B597:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(615); goto B615 end end else begin D.Step(608); goto B608 end;
  B608:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    D.ResultWord(v7);
    begin D.Step(615); goto B615 end;
  B615:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(628); goto B628 end else begin D.Step(618); goto B618 end;
  B618:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+18)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+18)] := 0;
    begin D.Step(628); goto B628 end;
  B628:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(586); goto B586 end else begin D.Step(638); goto B638 end;
  B638:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B639, B687, B696, B705, B709, B718, B727, B736, B740, B750, B754, B764, B768;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      639: goto B639;
      687: goto B687;
      696: goto B696;
      705: goto B705;
      709: goto B709;
      718: goto B718;
      727: goto B727;
      736: goto B736;
      740: goto B740;
      750: goto B750;
      754: goto B754;
      764: goto B764;
      768: goto B768;
    else D.Trap('invalid continuation') end;
  B639:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (255);
    v4 := LongInt(Int64(v3) - (128));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(RorDWord(Cardinal(v5),8 and 31));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := v6 and (255);
    v8 := LongInt(Int64(v7) - (128));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(RorDWord(Cardinal(v9),8 and 31));
    D.Words[D.Check(D.Frame^+4)] := v10;
    v11 := v10 and (1);
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(RorDWord(Cardinal(v12),1 and 31));
    D.Words[D.Check(D.Frame^+4)] := v13;
    v14 := v13 and (1);
    D.Words[D.Check(D.Frame^+8)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.ExternalWord(D.Target(1),5);
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+8)];
    v18 := Ord(v15 >= v17);
    if v18=0 then begin D.Step(709); goto B709 end else begin D.Step(687); goto B687 end;
  B687:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),5);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(709); goto B709 end else begin D.Step(696); goto B696 end;
  B696:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),5);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(709); goto B709 end else begin D.Step(705); goto B705 end;
  B705:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 709;
    D.Invoke(D.Target(1),37);
    Exit;
  B709:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),5);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(740); goto B740 end else begin D.Step(718); goto B718 end;
  B718:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),5);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(740); goto B740 end else begin D.Step(727); goto B727 end;
  B727:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),5);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(740); goto B740 end else begin D.Step(736); goto B736 end;
  B736:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 740;
    D.Invoke(D.Target(1),38);
    Exit;
  B740:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(1),5);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+24)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(754); goto B754 end else begin D.Step(750); goto B750 end;
  B750:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 754;
    D.Invoke(D.Target(1),29);
    Exit;
  B754:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(1),5);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(768); goto B768 end else begin D.Step(764); goto B764 end;
  B764:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 768;
    D.Invoke(D.Target(1),28);
    Exit;
  B768:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B769;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      769: goto B769;
    else D.Trap('invalid continuation') end;
  B769:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (3));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Check(Int64(v4)+128);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := D.Check(Int64(v7)+128);
    v9 := LongInt(RolDWord(Cardinal(v8),8 and 31));
    v10 := LongInt(Int64(v5) + (v9));
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+13)];
    v13 := v12 and (1);
    v14 := LongInt(RolDWord(Cardinal(v13),16 and 31));
    v15 := LongInt(Int64(v10) + (v14));
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+12)];
    v18 := v17 and (1);
    v19 := LongInt(RolDWord(Cardinal(v18),17 and 31));
    v20 := LongInt(Int64(v15) + (v19));
    D.ResultWord(v20);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B805, B810, B815, B819, B826, B841, B846, B854, B866, B876;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      805: goto B805;
      810: goto B810;
      815: goto B815;
      819: goto B819;
      826: goto B826;
      841: goto B841;
      846: goto B846;
      854: goto B854;
      866: goto B866;
      876: goto B876;
    else D.Trap('invalid continuation') end;
  B805:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(810); goto B810 end;
  B810:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(876); goto B876 end else begin D.Step(815); goto B815 end;
  B815:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(819); goto B819 end;
  B819:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(846); goto B846 end else begin D.Step(826); goto B826 end;
  B826:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (2));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Words[D.Check(Int64(v11)+(v9))];
    v13 := Ord(v6 = v12);
    if v13=0 then begin D.Step(846); goto B846 end else begin D.Step(841); goto B841 end;
  B841:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(819); goto B819 end;
  B846:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.ResultWord(v6);
    PC := 854;
    D.Enter(49,D.Frame^);
    Exit;
  B854:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v1)+1)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) - (v6));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 866;
    D.Invoke(D.Target(1),6);
    Exit;
  B866:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    Dec(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(810); goto B810 end;
  B876:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B877, B928, B939, B941, B944, B957, B970, B979, B990, B1001, B1003, B1010, B1015, B1016, B1027, B1038, B1040, B1043, B1050, B1057, B1072, B1089, B1096, B1100, B1101, B1109, B1110, B1118, B1127, B1136;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      877: goto B877;
      928: goto B928;
      939: goto B939;
      941: goto B941;
      944: goto B944;
      957: goto B957;
      970: goto B970;
      979: goto B979;
      990: goto B990;
      1001: goto B1001;
      1003: goto B1003;
      1010: goto B1010;
      1015: goto B1015;
      1016: goto B1016;
      1027: goto B1027;
      1038: goto B1038;
      1040: goto B1040;
      1043: goto B1043;
      1050: goto B1050;
      1057: goto B1057;
      1072: goto B1072;
      1089: goto B1089;
      1096: goto B1096;
      1100: goto B1100;
      1101: goto B1101;
      1109: goto B1109;
      1110: goto B1110;
      1118: goto B1118;
      1127: goto B1127;
      1136: goto B1136;
    else D.Trap('invalid continuation') end;
  B877:
    D.SaveValues();
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v3,v4,2);
    D.Words[D.Check(D.Frame^+13)] := 32768;
    v5 := D.Check(D.Frame^+11);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (2));
    D.ForwardWords(v5,v7,2);
    D.Words[D.Check(D.Frame^+16)] := 65280;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    D.Words[D.Check(D.Frame^+14)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(D.Frame^+14)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    if (v13<0) or (v13>v14) then D.Trap('range');
    v15 := D.Bytes[D.ByteIndex(v12,v13)];
    v16 := Ord(v15 <> 32);
    if v16<>0 then begin D.ResultWord(1); begin D.Step(939); goto B939 end end else begin D.Step(928); goto B928 end;
  B928:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := v4 and (v5);
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := Ord(v6 <> v7);
    D.ResultWord(v8);
    begin D.Step(939); goto B939 end;
  B939:
    v1 := D.Argument();
    if v1=0 then begin D.Step(944); goto B944 end else begin D.Step(941); goto B941 end;
  B941:
    v1 := D.Check(D.Frame^+14);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(944); goto B944 end;
  B944:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    v6 := Ord(v5 = 32);
    if v6=0 then begin D.Step(1003); goto B1003 end else begin D.Step(957); goto B957 end;
  B957:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := v4 and (v5);
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(1003); goto B1003 end else begin D.Step(970); goto B970 end;
  B970:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1001); goto B1001 end end else begin D.Step(979); goto B979 end;
  B979:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1001); goto B1001 end end else begin D.Step(990); goto B990 end;
  B990:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := v4 and (v5);
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := Ord(v6 <> v7);
    D.ResultWord(v8);
    begin D.Step(1001); goto B1001 end;
  B1001:
    v1 := D.Argument();
    if v1=0 then begin D.Step(970); goto B970 end else begin D.Step(1003); goto B1003 end;
  B1003:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 <= 12);
    if v4=0 then begin D.Step(1016); goto B1016 end else begin D.Step(1010); goto B1010 end;
  B1010:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1015;
    D.Enter(51,D.Frame^);
    Exit;
  B1015:
    D.ReturnFrame();
    Exit;
  B1016:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1038); goto B1038 end end else begin D.Step(1027); goto B1027 end;
  B1027:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := v4 and (v5);
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := Ord(v6 <> v7);
    D.ResultWord(v8);
    begin D.Step(1038); goto B1038 end;
  B1038:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1043); goto B1043 end else begin D.Step(1040); goto B1040 end;
  B1040:
    v1 := D.Check(D.Frame^+15);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1043); goto B1043 end;
  B1043:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(1057); goto B1057 end else begin D.Step(1050); goto B1050 end;
  B1050:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1057;
    D.Enter(51,D.Frame^);
    Exit;
  B1057:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+10)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v1,v5)];
    v8 := Ord(v7 = 32);
    if v8=0 then begin D.Step(1110); goto B1110 end else begin D.Step(1072); goto B1072 end;
  B1072:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+12)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v1)+(v5))];
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := v7 and (v8);
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(1110); goto B1110 end else begin D.Step(1089); goto B1089 end;
  B1089:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(2)];
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(1101); goto B1101 end else begin D.Step(1096); goto B1096 end;
  B1096:
    D.ResultWord(0);
    PC := 1100;
    D.Invoke(D.Target(1),13);
    Exit;
  B1100:
    D.ReturnFrame();
    Exit;
  B1101:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 1109;
    D.Invoke(D.Target(1),14);
    Exit;
  B1109:
    D.ReturnFrame();
    Exit;
  B1110:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 1118;
    D.Invoke(D.Target(1),14);
    Exit;
  B1118:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 1127;
    D.Invoke(D.Target(1),8);
    Exit;
  B1127:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 1136;
    D.Enter(51,D.Frame^);
    Exit;
  B1136:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B1137, B1143, B1144, B1149, B1152, B1157, B1160, B1173, B1178, B1186, B1191, B1196, B1199, B1201, B1202, B1216, B1227, B1233, B1246, B1248, B1269, B1279;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1137: goto B1137;
      1143: goto B1143;
      1144: goto B1144;
      1149: goto B1149;
      1152: goto B1152;
      1157: goto B1157;
      1160: goto B1160;
      1173: goto B1173;
      1178: goto B1178;
      1186: goto B1186;
      1191: goto B1191;
      1196: goto B1196;
      1199: goto B1199;
      1201: goto B1201;
      1202: goto B1202;
      1216: goto B1216;
      1227: goto B1227;
      1233: goto B1233;
      1246: goto B1246;
      1248: goto B1248;
      1269: goto B1269;
      1279: goto B1279;
    else D.Trap('invalid continuation') end;
  B1137:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(1144); goto B1144 end else begin D.Step(1143); goto B1143 end;
  B1143:
    D.ReturnFrame();
    Exit;
  B1144:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1152); goto B1152 end else begin D.Step(1149); goto B1149 end;
  B1149:
    D.Trap('TRAP 72');
    Exit;
  B1152:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1160); goto B1160 end else begin D.Step(1157); goto B1157 end;
  B1157:
    D.Trap('TRAP 72');
    Exit;
  B1160:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(1178); goto B1178 end else begin D.Step(1173); goto B1173 end;
  B1173:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(1178); goto B1178 end;
  B1178:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(1191); goto B1191 end else begin D.Step(1186); goto B1186 end;
  B1186:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(1191); goto B1191 end;
  B1191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1199); goto B1199 end end else begin D.Step(1196); goto B1196 end;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(1199); goto B1199 end;
  B1199:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1202); goto B1202 end else begin D.Step(1201); goto B1201 end;
  B1201:
    D.ReturnFrame();
    Exit;
  B1202:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+16)] := v5;
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(1279); goto B1279 end else begin D.Step(1216); goto B1216 end;
  B1216:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v6) + (v7));
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 1227;
    D.Invoke(D.Target(1),8);
    Exit;
  B1227:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 20);
    if v2=0 then begin D.Step(1248); goto B1248 end else begin D.Step(1233); goto B1233 end;
  B1233:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1246;
    D.Enter(51,D.Frame^);
    Exit;
  B1246:
    begin D.Step(1269); goto B1269 end;
  B1248:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+8)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Check(v10);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    v14 := LongInt(Cardinal(v11) shl (2 and 31));
    v15 := LongInt(Int64(v13) + (v14));
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 1269;
    D.Enter(52,D.Frame^);
    Exit;
  B1269:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1216); goto B1216 end else begin D.Step(1279); goto B1279 end;
  B1279:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B1280, B1288, B1291, B1293, B1294, B1299, B1323, B1324, B1336, B1346, B1349, B1375, B1380, B1385, B1388, B1390, B1400, B1403, B1408, B1415, B1417, B1427, B1431, B1436, B1443, B1445, B1455, B1459, B1464, B1465, B1470, B1477, B1479, B1489, B1491, B1496, B1503, B1505, B1515, B1517;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1280: goto B1280;
      1288: goto B1288;
      1291: goto B1291;
      1293: goto B1293;
      1294: goto B1294;
      1299: goto B1299;
      1323: goto B1323;
      1324: goto B1324;
      1336: goto B1336;
      1346: goto B1346;
      1349: goto B1349;
      1375: goto B1375;
      1380: goto B1380;
      1385: goto B1385;
      1388: goto B1388;
      1390: goto B1390;
      1400: goto B1400;
      1403: goto B1403;
      1408: goto B1408;
      1415: goto B1415;
      1417: goto B1417;
      1427: goto B1427;
      1431: goto B1431;
      1436: goto B1436;
      1443: goto B1443;
      1445: goto B1445;
      1455: goto B1455;
      1459: goto B1459;
      1464: goto B1464;
      1465: goto B1465;
      1470: goto B1470;
      1477: goto B1477;
      1479: goto B1479;
      1489: goto B1489;
      1491: goto B1491;
      1496: goto B1496;
      1503: goto B1503;
      1505: goto B1505;
      1515: goto B1515;
      1517: goto B1517;
    else D.Trap('invalid continuation') end;
  B1280:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1291); goto B1291 end end else begin D.Step(1288); goto B1288 end;
  B1288:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(1291); goto B1291 end;
  B1291:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1294); goto B1294 end else begin D.Step(1293); goto B1293 end;
  B1293:
    D.ReturnFrame();
    Exit;
  B1294:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1324); goto B1324 end else begin D.Step(1299); goto B1299 end;
  B1299:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v12) - (v13));
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := LongInt(Int64(v15) - (v16));
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v17);
    PC := 1323;
    D.Enter(53,D.Frame^);
    Exit;
  B1323:
    D.ReturnFrame();
    Exit;
  B1324:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+22)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+17)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1349); goto B1349 end else begin D.Step(1336); goto B1336 end;
  B1336:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1346;
    D.Enter(54,D.Frame^);
    Exit;
  B1346:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1349:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := LongInt(Int64(v6) + (v8));
    D.Words[D.Check(D.Frame^+13)] := v9;
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(D.Frame^+15)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := LongInt(Int64(v10) + (v12));
    D.Words[D.Check(D.Frame^+14)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := Ord(v14 <= v15);
    if v16<>0 then begin D.ResultWord(1); begin D.Step(1388); goto B1388 end end else begin D.Step(1375); goto B1375 end;
  B1375:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 <= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1388); goto B1388 end end else begin D.Step(1380); goto B1380 end;
  B1380:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1388); goto B1388 end end else begin D.Step(1385); goto B1385 end;
  B1385:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(1388); goto B1388 end;
  B1388:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1403); goto B1403 end else begin D.Step(1390); goto B1390 end;
  B1390:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1400;
    D.Enter(54,D.Frame^);
    Exit;
  B1400:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1403:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1431); goto B1431 end else begin D.Step(1408); goto B1408 end;
  B1408:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1417); goto B1417 end else begin D.Step(1415); goto B1415 end;
  B1415:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1417); goto B1417 end;
  B1417:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1427;
    D.Enter(54,D.Frame^);
    Exit;
  B1427:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1431); goto B1431 end;
  B1431:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1459); goto B1459 end else begin D.Step(1436); goto B1436 end;
  B1436:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1445); goto B1445 end else begin D.Step(1443); goto B1443 end;
  B1443:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1445); goto B1445 end;
  B1445:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1455;
    D.Enter(54,D.Frame^);
    Exit;
  B1455:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1459); goto B1459 end;
  B1459:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1465); goto B1465 end else begin D.Step(1464); goto B1464 end;
  B1464:
    D.ReturnFrame();
    Exit;
  B1465:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1491); goto B1491 end else begin D.Step(1470); goto B1470 end;
  B1470:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1479); goto B1479 end else begin D.Step(1477); goto B1477 end;
  B1477:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(1479); goto B1479 end;
  B1479:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1489;
    D.Enter(54,D.Frame^);
    Exit;
  B1489:
    D.Release(1);
    begin D.Step(1491); goto B1491 end;
  B1491:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1517); goto B1517 end else begin D.Step(1496); goto B1496 end;
  B1496:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1505); goto B1505 end else begin D.Step(1503); goto B1503 end;
  B1503:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(1505); goto B1505 end;
  B1505:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1515;
    D.Enter(54,D.Frame^);
    Exit;
  B1515:
    D.Release(1);
    begin D.Step(1517); goto B1517 end;
  B1517:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B1518, B1526, B1529, B1531, B1562, B1567;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      1518: goto B1518;
      1526: goto B1526;
      1529: goto B1529;
      1531: goto B1531;
      1562: goto B1562;
      1567: goto B1567;
    else D.Trap('invalid continuation') end;
  B1518:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1529); goto B1529 end else begin D.Step(1526); goto B1526 end;
  B1526:
    D.Trap('TRAP 72');
    Exit;
  B1529:
    PC := 1531;
    D.Enter(47,D.Frame^);
    Exit;
  B1531:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (3));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := LongInt(Int64(v11) + (v12));
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := LongInt(Int64(v15) + (v16));
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := LongInt(Int64(v17) + (v18));
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := LongInt(Int64(v21) + (v22));
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := LongInt(Int64(v23) + (v24));
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    D.ResultWord(v19);
    D.ResultWord(v25);
    PC := 1562;
    D.Enter(54,D.Frame^);
    Exit;
  B1562:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1567;
    D.Enter(46,D.Frame^);
    Exit;
  B1567:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B1568, B1574, B1575, B1580, B1583, B1588, B1591, B1604, B1609, B1617, B1622, B1627, B1630, B1632, B1633, B1637, B1642, B1646, B1651, B1654, B1658, B1664, B1667, B1671, B1672, B1675, B1688, B1699, B1709, B1713, B1715, B1719, B1728;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1568: goto B1568;
      1574: goto B1574;
      1575: goto B1575;
      1580: goto B1580;
      1583: goto B1583;
      1588: goto B1588;
      1591: goto B1591;
      1604: goto B1604;
      1609: goto B1609;
      1617: goto B1617;
      1622: goto B1622;
      1627: goto B1627;
      1630: goto B1630;
      1632: goto B1632;
      1633: goto B1633;
      1637: goto B1637;
      1642: goto B1642;
      1646: goto B1646;
      1651: goto B1651;
      1654: goto B1654;
      1658: goto B1658;
      1664: goto B1664;
      1667: goto B1667;
      1671: goto B1671;
      1672: goto B1672;
      1675: goto B1675;
      1688: goto B1688;
      1699: goto B1699;
      1709: goto B1709;
      1713: goto B1713;
      1715: goto B1715;
      1719: goto B1719;
      1728: goto B1728;
    else D.Trap('invalid continuation') end;
  B1568:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(1575); goto B1575 end else begin D.Step(1574); goto B1574 end;
  B1574:
    D.ReturnFrame();
    Exit;
  B1575:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1583); goto B1583 end else begin D.Step(1580); goto B1580 end;
  B1580:
    D.Trap('TRAP 72');
    Exit;
  B1583:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1591); goto B1591 end else begin D.Step(1588); goto B1588 end;
  B1588:
    D.Trap('TRAP 72');
    Exit;
  B1591:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(1609); goto B1609 end else begin D.Step(1604); goto B1604 end;
  B1604:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(1609); goto B1609 end;
  B1609:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(1622); goto B1622 end else begin D.Step(1617); goto B1617 end;
  B1617:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(1622); goto B1622 end;
  B1622:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1630); goto B1630 end end else begin D.Step(1627); goto B1627 end;
  B1627:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(1630); goto B1630 end;
  B1630:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1633); goto B1633 end else begin D.Step(1632); goto B1632 end;
  B1632:
    D.ReturnFrame();
    Exit;
  B1633:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1672); goto B1672 end else begin D.Step(1637); goto B1637 end;
  B1637:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1672); goto B1672 end else begin D.Step(1642); goto B1642 end;
  B1642:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1672); goto B1672 end else begin D.Step(1646); goto B1646 end;
  B1646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1672); goto B1672 end else begin D.Step(1651); goto B1651 end;
  B1651:
    D.ResultWord(0);
    PC := 1654;
    D.Enter(49,D.Frame^);
    Exit;
  B1654:
    D.ResultWord(2);
    PC := 1658;
    D.Invoke(D.Target(1),12);
    Exit;
  B1658:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1671); goto B1671 end else begin D.Step(1664); goto B1664 end;
  B1664:
    PC := 1667;
    D.Invoke(D.Target(1),9);
    Exit;
  B1667:
    D.ResultWord(0);
    PC := 1671;
    D.Invoke(D.Target(1),12);
    Exit;
  B1671:
    D.ReturnFrame();
    Exit;
  B1672:
    D.ResultWord(0);
    PC := 1675;
    D.Enter(49,D.Frame^);
    Exit;
  B1675:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(1728); goto B1728 end else begin D.Step(1688); goto B1688 end;
  B1688:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v6) + (v7));
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 1699;
    D.Invoke(D.Target(1),8);
    Exit;
  B1699:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Global(2)];
    v8 := Ord(v6 >= v7);
    if v8=0 then begin D.Step(1715); goto B1715 end else begin D.Step(1709); goto B1709 end;
  B1709:
    D.ResultWord(0);
    PC := 1713;
    D.Invoke(D.Target(1),13);
    Exit;
  B1713:
    begin D.Step(1719); goto B1719 end;
  B1715:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1719;
    D.Invoke(D.Target(1),14);
    Exit;
  B1719:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1688); goto B1688 end else begin D.Step(1728); goto B1728 end;
  B1728:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B1729, B1739, B1742, B1744, B1745, B1754, B1760, B1764, B1791, B1792, B1799, B1818, B1821, B1829, B1848, B1851, B1884, B1889, B1895, B1899, B1901, B1920, B1923, B1928, B1935, B1937, B1956, B1960, B1966, B1974, B1976, B1995, B1999, B2004, B2009, B2016, B2018, B2037, B2039, B2045, B2053, B2055, B2074, B2076, B2079, B2086, B2088, B2099, B2101, B2119, B2123, B2130, B2134, B2139, B2144, B2159, B2161, B2165;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1729: goto B1729;
      1739: goto B1739;
      1742: goto B1742;
      1744: goto B1744;
      1745: goto B1745;
      1754: goto B1754;
      1760: goto B1760;
      1764: goto B1764;
      1791: goto B1791;
      1792: goto B1792;
      1799: goto B1799;
      1818: goto B1818;
      1821: goto B1821;
      1829: goto B1829;
      1848: goto B1848;
      1851: goto B1851;
      1884: goto B1884;
      1889: goto B1889;
      1895: goto B1895;
      1899: goto B1899;
      1901: goto B1901;
      1920: goto B1920;
      1923: goto B1923;
      1928: goto B1928;
      1935: goto B1935;
      1937: goto B1937;
      1956: goto B1956;
      1960: goto B1960;
      1966: goto B1966;
      1974: goto B1974;
      1976: goto B1976;
      1995: goto B1995;
      1999: goto B1999;
      2004: goto B2004;
      2009: goto B2009;
      2016: goto B2016;
      2018: goto B2018;
      2037: goto B2037;
      2039: goto B2039;
      2045: goto B2045;
      2053: goto B2053;
      2055: goto B2055;
      2074: goto B2074;
      2076: goto B2076;
      2079: goto B2079;
      2086: goto B2086;
      2088: goto B2088;
      2099: goto B2099;
      2101: goto B2101;
      2119: goto B2119;
      2123: goto B2123;
      2130: goto B2130;
      2134: goto B2134;
      2139: goto B2139;
      2144: goto B2144;
      2159: goto B2159;
      2161: goto B2161;
      2165: goto B2165;
    else D.Trap('invalid continuation') end;
  B1729:
    D.SaveValues();
    D.Reserve(9);
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1742); goto B1742 end end else begin D.Step(1739); goto B1739 end;
  B1739:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(1742); goto B1742 end;
  B1742:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1745); goto B1745 end else begin D.Step(1744); goto B1744 end;
  B1744:
    D.ReturnFrame();
    Exit;
  B1745:
    v1 := D.Words[D.Check(D.Frame^-2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=0 then begin D.Step(1792); goto B1792 end else begin D.Step(1754); goto B1754 end;
  B1754:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1792); goto B1792 end else begin D.Step(1760); goto B1760 end;
  B1760:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=0 then begin D.Step(1791); goto B1791 end else begin D.Step(1764); goto B1764 end;
  B1764:
    v1 := D.Words[D.Check(D.Frame^-3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^-3)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+18)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v12) - (v13));
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := LongInt(Int64(v15) - (v16));
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v17);
    PC := 1791;
    D.Enter(56,D.Frame^);
    Exit;
  B1791:
    D.ReturnFrame();
    Exit;
  B1792:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1821); goto B1821 end else begin D.Step(1799); goto B1799 end;
  B1799:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1818;
    D.Enter(57,D.Frame^);
    Exit;
  B1818:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B1821:
    v1 := D.Words[D.Check(D.Frame^-2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1851); goto B1851 end else begin D.Step(1829); goto B1829 end;
  B1829:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1848;
    D.Enter(57,D.Frame^);
    Exit;
  B1848:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B1851:
    v1 := D.Words[D.Check(D.Frame^-2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+18)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+18)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+15)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := LongInt(Int64(v6) + (v8));
    D.Words[D.Check(D.Frame^+16)] := v9;
    v10 := D.Words[D.Check(D.Frame^+15)];
    v11 := D.Words[D.Check(D.Frame^+18)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := LongInt(Int64(v10) + (v12));
    D.Words[D.Check(D.Frame^+17)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+14)];
    v16 := Ord(v14 <= v15);
    if v16<>0 then begin D.ResultWord(1); begin D.Step(1899); goto B1899 end end else begin D.Step(1884); goto B1884 end;
  B1884:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v1 <= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1899); goto B1899 end end else begin D.Step(1889); goto B1889 end;
  B1889:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1899); goto B1899 end end else begin D.Step(1895); goto B1895 end;
  B1895:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(1899); goto B1899 end;
  B1899:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1923); goto B1923 end else begin D.Step(1901); goto B1901 end;
  B1901:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1920;
    D.Enter(57,D.Frame^);
    Exit;
  B1920:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B1923:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1960); goto B1960 end else begin D.Step(1928); goto B1928 end;
  B1928:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1937); goto B1937 end else begin D.Step(1935); goto B1935 end;
  B1935:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1937); goto B1937 end;
  B1937:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1956;
    D.Enter(57,D.Frame^);
    Exit;
  B1956:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1960); goto B1960 end;
  B1960:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1999); goto B1999 end else begin D.Step(1966); goto B1966 end;
  B1966:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1976); goto B1976 end else begin D.Step(1974); goto B1974 end;
  B1974:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1976); goto B1976 end;
  B1976:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1995;
    D.Enter(57,D.Frame^);
    Exit;
  B1995:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1999); goto B1999 end;
  B1999:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2076); goto B2076 end else begin D.Step(2004); goto B2004 end;
  B2004:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2039); goto B2039 end else begin D.Step(2009); goto B2009 end;
  B2009:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(2018); goto B2018 end else begin D.Step(2016); goto B2016 end;
  B2016:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(2018); goto B2018 end;
  B2018:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2037;
    D.Enter(57,D.Frame^);
    Exit;
  B2037:
    D.Release(3);
    begin D.Step(2039); goto B2039 end;
  B2039:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2076); goto B2076 end else begin D.Step(2045); goto B2045 end;
  B2045:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2055); goto B2055 end else begin D.Step(2053); goto B2053 end;
  B2053:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(2055); goto B2055 end;
  B2055:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2074;
    D.Enter(57,D.Frame^);
    Exit;
  B2074:
    D.Release(3);
    begin D.Step(2076); goto B2076 end;
  B2076:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(2161); goto B2161 end else begin D.Step(2079); goto B2079 end;
  B2079:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2088); goto B2088 end else begin D.Step(2086); goto B2086 end;
  B2086:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(2088); goto B2088 end;
  B2088:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 < v5);
    if v6=0 then begin D.Step(2101); goto B2101 end else begin D.Step(2099); goto B2099 end;
  B2099:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(2101); goto B2101 end;
  B2101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (3));
    D.Words[D.Check(D.Frame^+18)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := Ord(v6 > v8);
    if v9=0 then begin D.Step(2123); goto B2123 end else begin D.Step(2119); goto B2119 end;
  B2119:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(2123); goto B2123 end;
  B2123:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(2134); goto B2134 end else begin D.Step(2130); goto B2130 end;
  B2130:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(2134); goto B2134 end;
  B2134:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2161); goto B2161 end else begin D.Step(2139); goto B2139 end;
  B2139:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2161); goto B2161 end else begin D.Step(2144); goto B2144 end;
  B2144:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := LongInt(Int64(v8) + (v9));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 2159;
    D.Enter(54,D.Frame^);
    Exit;
  B2159:
    D.Release(1);
    begin D.Step(2161); goto B2161 end;
  B2161:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    PC := 2165;
    D.Enter(48,D.Frame^);
    Exit;
  B2165:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B2166, B2174, B2177, B2179, B2220, B2225;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      2166: goto B2166;
      2174: goto B2174;
      2177: goto B2177;
      2179: goto B2179;
      2220: goto B2220;
      2225: goto B2225;
    else D.Trap('invalid continuation') end;
  B2166:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2177); goto B2177 end else begin D.Step(2174); goto B2174 end;
  B2174:
    D.Trap('TRAP 72');
    Exit;
  B2177:
    PC := 2179;
    D.Enter(47,D.Frame^);
    Exit;
  B2179:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (3));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Reserve(3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.Words[D.Check(Int64(v4)+2)] := 1;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := LongInt(Int64(v16) + (v17));
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(Int64(v19)+5)];
    v21 := LongInt(Int64(v18) + (v20));
    v22 := D.Words[D.Check(D.Frame^+10)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := D.Words[D.Check(D.Frame^+6)];
    v25 := LongInt(Int64(v23) + (v24));
    v26 := D.Words[D.Check(D.Frame^+10)];
    v27 := D.Words[D.Check(Int64(v26)+4)];
    v28 := LongInt(Int64(v25) + (v27));
    D.ResultWord(0);
    D.ResultWord(v10);
    D.ResultWord(v14);
    D.ResultWord(v21);
    D.ResultWord(v28);
    PC := 2220;
    D.Enter(57,D.Frame^);
    Exit;
  B2220:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 2225;
    D.Enter(46,D.Frame^);
    Exit;
  B2225:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B2226, B2239, B2253, B2269, B2278, B2288;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2226: goto B2226;
      2239: goto B2239;
      2253: goto B2253;
      2269: goto B2269;
      2278: goto B2278;
      2288: goto B2288;
    else D.Trap('invalid continuation') end;
  B2226:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2278); goto B2278 end else begin D.Step(2239); goto B2239 end;
  B2239:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Cardinal(v2) shl (2 and 31));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 2253;
    D.Invoke(D.Target(8),6);
    Exit;
  B2253:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Cardinal(v2) shl (2 and 31));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) + (2));
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 2269;
    D.Invoke(D.Target(8),6);
    Exit;
  B2269:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2239); goto B2239 end else begin D.Step(2278); goto B2278 end;
  B2278:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 2288;
    D.Invoke(D.Target(8),6);
    Exit;
  B2288:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B2289, B2306, B2312, B2314, B2315, B2326, B2369, B2380, B2398, B2404, B2406, B2409, B2410, B2430, B2436, B2438, B2441, B2442, B2451, B2461, B2485, B2499, B2508;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      2289: goto B2289;
      2306: goto B2306;
      2312: goto B2312;
      2314: goto B2314;
      2315: goto B2315;
      2326: goto B2326;
      2369: goto B2369;
      2380: goto B2380;
      2398: goto B2398;
      2404: goto B2404;
      2406: goto B2406;
      2409: goto B2409;
      2410: goto B2410;
      2430: goto B2430;
      2436: goto B2436;
      2438: goto B2438;
      2441: goto B2441;
      2442: goto B2442;
      2451: goto B2451;
      2461: goto B2461;
      2485: goto B2485;
      2499: goto B2499;
      2508: goto B2508;
    else D.Trap('invalid continuation') end;
  B2289:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(16);
    PC := 2306;
    D.Invoke(D.Target(8),6);
    Exit;
  B2306:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2315); goto B2315 end else begin D.Step(2312); goto B2312 end;
  B2312:
    PC := 2314;
    D.Enter(42,D.Frame^);
    Exit;
  B2314:
    D.ReturnFrame();
    Exit;
  B2315:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2369); goto B2369 end else begin D.Step(2326); goto B2326 end;
  B2326:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Cardinal(v2) shl (2 and 31));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) + (1));
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := LongInt(Cardinal(v10) shl (2 and 31));
    v14 := LongInt(Int64(v12) + (v13));
    v15 := LongInt(Int64(v14) + (2));
    v16 := LongInt(Int64(v15) + (1));
    v17 := -(1);
    D.Words[D.Check(Int64(v16)+0)] := v17;
    D.Words[D.Check(Int64(v15)+0)] := 2147483520;
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Check(D.Frame^+8)] := v19;
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := Ord(v19 > v20);
    if v21=0 then begin D.Step(2326); goto B2326 end else begin D.Step(2369); goto B2369 end;
  B2369:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2451); goto B2451 end else begin D.Step(2380); goto B2380 end;
  B2380:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Cardinal(v2) shl (2 and 31));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) + (1));
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 2398;
    D.Invoke(D.Target(8),6);
    Exit;
  B2398:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2410); goto B2410 end else begin D.Step(2404); goto B2404 end;
  B2404:
    PC := 2406;
    D.Enter(42,D.Frame^);
    Exit;
  B2406:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2409;
    D.Enter(59,D.Frame^);
    Exit;
  B2409:
    D.ReturnFrame();
    Exit;
  B2410:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Cardinal(v2) shl (2 and 31));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) + (2));
    v8 := LongInt(Int64(v7) + (1));
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 2430;
    D.Invoke(D.Target(8),6);
    Exit;
  B2430:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2442); goto B2442 end else begin D.Step(2436); goto B2436 end;
  B2436:
    PC := 2438;
    D.Enter(42,D.Frame^);
    Exit;
  B2438:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2441;
    D.Enter(59,D.Frame^);
    Exit;
  B2441:
    D.ReturnFrame();
    Exit;
  B2442:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2380); goto B2380 end else begin D.Step(2451); goto B2451 end;
  B2451:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2508); goto B2508 end else begin D.Step(2461); goto B2461 end;
  B2461:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Cardinal(v2) shl (2 and 31));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    v9 := LongInt(Int64(v8) + (4));
    v10 := SarLongInt(v9,2 and 31);
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(538976288);
    PC := 2485;
    D.Invoke(D.Target(3),6);
    Exit;
  B2485:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Cardinal(v2) shl (2 and 31));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(Int64(v6)+3)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2499;
    D.Invoke(D.Target(3),6);
    Exit;
  B2499:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2461); goto B2461 end else begin D.Step(2508); goto B2508 end;
  B2508:
    D.Words[D.Global(9)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B2511, B2578, B2590, B2602, B2614, B2648, B2689, B2705, B2721, B2733, B2769;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      2511: goto B2511;
      2578: goto B2578;
      2590: goto B2590;
      2602: goto B2602;
      2614: goto B2614;
      2648: goto B2648;
      2689: goto B2689;
      2705: goto B2705;
      2721: goto B2721;
      2733: goto B2733;
      2769: goto B2769;
    else D.Trap('invalid continuation') end;
  B2511:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 1+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v6 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v7 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v7;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v8 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+13)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Check(v12);
    if (0<0) or (0>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := LongInt(Cardinal(0) shl (2 and 31));
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(D.Frame^+12)] := v18;
    v19 := D.Check(D.Frame^+8);
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Check(v20);
    if (0<0) or (0>D.Words[D.Check(v21+1)]) then D.Trap('dynamic array range');
    v22 := D.Words[v21];
    v23 := LongInt(Cardinal(0) shl (2 and 31));
    v24 := LongInt(Int64(v22) + (v23));
    D.ForwardWords(v19,v24,2);
    v25 := D.Check(D.Frame^+10);
    v26 := D.Words[D.Check(D.Frame^+5)];
    v27 := D.Words[D.Check(D.Frame^+13)];
    v28 := LongInt(Int64(v27) - (1));
    v29 := D.Check(v26);
    if (v28<0) or (v28>D.Words[D.Check(v29+1)]) then D.Trap('dynamic array range');
    v30 := D.Words[v29];
    v31 := LongInt(Cardinal(v28) shl (2 and 31));
    v32 := LongInt(Int64(v30) + (v31));
    D.ForwardWords(v25,v32,2);
    v33 := D.Words[D.Check(D.Frame^+12)];
    v34 := LongInt(Int64(v33) - (1));
    D.Words[D.Check(D.Frame^+15)] := v34;
    v35 := D.Words[D.Check(D.Frame^+4)];
    if v35=0 then begin D.Step(2689); goto B2689 end else begin D.Step(2578); goto B2578 end;
  B2578:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := SarLongInt(v3,2 and 31);
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2590;
    D.Invoke(D.Target(3),6);
    Exit;
  B2590:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := SarLongInt(v3,2 and 31);
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2602;
    D.Invoke(D.Target(3),6);
    Exit;
  B2602:
    D.Words[D.Check(D.Frame^+14)] := 1;
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) - (2));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(2648); goto B2648 end else begin D.Step(2614); goto B2614 end;
  B2614:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    D.ForwardWords(v1,v7,2);
    v8 := D.Words[D.Check(D.Frame^+6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^+7)];
    if (0<0) or (0>v9) then D.Trap('range');
    v10 := D.Words[D.Global(5)];
    D.Bytes[D.ByteIndex(v8,0)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^+6)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(D.Frame^+15)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := D.Words[D.Global(5)];
    D.Bytes[D.ByteIndex(v11,v12)] := Byte(v14);
    v15 := D.Words[D.Check(D.Frame^+14)];
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(D.Frame^+14)] := v16;
    v17 := D.Words[D.Check(D.Frame^+16)];
    v18 := Ord(v16 > v17);
    if v18=0 then begin D.Step(2614); goto B2614 end else begin D.Step(2648); goto B2648 end;
  B2648:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Global(6)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Global(6)];
    v9 := D.Bytes[D.ByteIndex(v8,2)];
    D.Bytes[D.ByteIndex(v5,v6)] := Byte(v9);
    v10 := D.Words[D.Check(D.Frame^+10)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+11)];
    if (0<0) or (0>v11) then D.Trap('range');
    v12 := D.Words[D.Global(6)];
    v13 := LongInt(Int64(v12) + (2));
    v14 := D.Bytes[D.ByteIndex(v13,0)];
    D.Bytes[D.ByteIndex(v10,0)] := Byte(v14);
    v15 := D.Words[D.Check(D.Frame^+10)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(D.Frame^+15)];
    v17 := D.Words[D.Check(D.Frame^+11)];
    if (v16<0) or (v16>v17) then D.Trap('range');
    v18 := D.Words[D.Global(6)];
    v19 := LongInt(Int64(v18) + (2));
    v20 := D.Bytes[D.ByteIndex(v19,2)];
    D.Bytes[D.ByteIndex(v15,v16)] := Byte(v20);
    D.ReturnFrame();
    Exit;
  B2689:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := SarLongInt(v3,2 and 31);
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(538976288);
    PC := 2705;
    D.Invoke(D.Target(3),6);
    Exit;
  B2705:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := SarLongInt(v3,2 and 31);
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(538976288);
    PC := 2721;
    D.Invoke(D.Target(3),6);
    Exit;
  B2721:
    D.Words[D.Check(D.Frame^+14)] := 1;
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) - (2));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(2769); goto B2769 end else begin D.Step(2733); goto B2733 end;
  B2733:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    D.ForwardWords(v1,v7,2);
    v8 := D.Words[D.Check(D.Frame^+6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^+7)];
    if (0<0) or (0>v9) then D.Trap('range');
    D.Bytes[D.ByteIndex(v8,0)] := Byte(32);
    v10 := D.Words[D.Check(D.Frame^+6)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+15)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    if (v11<0) or (v11>v12) then D.Trap('range');
    D.Bytes[D.ByteIndex(v10,v11)] := Byte(32);
    v13 := D.Words[D.Check(D.Frame^+14)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+14)] := v14;
    v15 := D.Words[D.Check(D.Frame^+16)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(2733); goto B2733 end else begin D.Step(2769); goto B2769 end;
  B2769:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,0)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(32);
    v6 := D.Words[D.Check(D.Frame^+10)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+11)];
    if (0<0) or (0>v7) then D.Trap('range');
    D.Bytes[D.ByteIndex(v6,0)] := Byte(32);
    v8 := D.Words[D.Check(D.Frame^+10)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    D.Bytes[D.ByteIndex(v8,v9)] := Byte(32);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B2802, B2816, B2819, B2824, B2825, B2844, B2852, B2857, B2858, B2877, B2897, B2919, B2928, B2932, B2933, B2944, B3057, B3079, B3103, B3127, B3153;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80, v81, v82, v83, v84, v85, v86, v87, v88, v89, v90, v91, v92, v93, v94, v95, v96, v97, v98, v99, v100, v101, v102, v103, v104, v105, v106, v107, v108, v109, v110, v111, v112, v113, v114, v115, v116, v117, v118, v119, v120, v121, v122, v123, v124, v125, v126, v127, v128, v129, v130, v131, v132, v133, v134, v135, v136, v137, v138, v139, v140, v141, v142, v143, v144, v145, v146, v147, v148, v149, v150, v151, v152, v153, v154, v155, v156, v157, v158, v159, v160: LongInt;
  begin
    case PC of
      2802: goto B2802;
      2816: goto B2816;
      2819: goto B2819;
      2824: goto B2824;
      2825: goto B2825;
      2844: goto B2844;
      2852: goto B2852;
      2857: goto B2857;
      2858: goto B2858;
      2877: goto B2877;
      2897: goto B2897;
      2919: goto B2919;
      2928: goto B2928;
      2932: goto B2932;
      2933: goto B2933;
      2944: goto B2944;
      3057: goto B3057;
      3079: goto B3079;
      3103: goto B3103;
      3127: goto B3127;
      3153: goto B3153;
    else D.Trap('invalid continuation') end;
  B2802:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(2819); goto B2819 end else begin D.Step(2816); goto B2816 end;
  B2816:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(2819); goto B2819 end;
  B2819:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2825); goto B2825 end else begin D.Step(2824); goto B2824 end;
  B2824:
    D.ReturnFrame();
    Exit;
  B2825:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(v1);
    if (0<0) or (0>D.Words[D.Check(v2+1)]) then D.Trap('dynamic array range');
    v3 := D.Words[v2];
    v4 := LongInt(Cardinal(0) shl (2 and 31));
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Check(v7);
    if (0<0) or (0>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Cardinal(0) shl (2 and 31));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := Ord(v6 > v12);
    if v13=0 then begin D.Step(2852); goto B2852 end else begin D.Step(2844); goto B2844 end;
  B2844:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(v1);
    if (0<0) or (0>D.Words[D.Check(v2+1)]) then D.Trap('dynamic array range');
    v3 := D.Words[v2];
    v4 := LongInt(Cardinal(0) shl (2 and 31));
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    begin D.Step(2852); goto B2852 end;
  B2852:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2858); goto B2858 end else begin D.Step(2857); goto B2857 end;
  B2857:
    D.ReturnFrame();
    Exit;
  B2858:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v7) - (v8));
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := Ord(v6 <= v9);
    if v10=0 then begin D.Step(2928); goto B2928 end else begin D.Step(2877); goto B2877 end;
  B2877:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Cardinal(v2) shl (2 and 31));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := LongInt(Cardinal(v10) shl (2 and 31));
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 2897;
    D.Invoke(D.Target(3),2);
    Exit;
  B2897:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Cardinal(v2) shl (2 and 31));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Check(v10);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    v14 := LongInt(Cardinal(v11) shl (2 and 31));
    v15 := LongInt(Int64(v13) + (v14));
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := LongInt(Int64(v16) + (v17));
    v19 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v9);
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 2919;
    D.Invoke(D.Target(3),1);
    Exit;
  B2919:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2877); goto B2877 end else begin D.Step(2928); goto B2928 end;
  B2928:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2933); goto B2933 end else begin D.Step(2932); goto B2932 end;
  B2932:
    D.ReturnFrame();
    Exit;
  B2933:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(3057); goto B3057 end else begin D.Step(2944); goto B2944 end;
  B2944:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Cardinal(v2) shl (2 and 31));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Check(v6);
    if (0<0) or (0>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := LongInt(Cardinal(v10) shl (2 and 31));
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Check(v14);
    if (0<0) or (0>D.Words[D.Check(v15+1)]) then D.Trap('dynamic array range');
    v16 := D.Words[v15];
    v17 := D.Bytes[D.ByteIndex(v16,0)];
    D.Bytes[D.ByteIndex(v8,0)] := Byte(v17);
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := D.Check(v18);
    if (v19<0) or (v19>D.Words[D.Check(v20+1)]) then D.Trap('dynamic array range');
    v21 := D.Words[v20];
    v22 := LongInt(Cardinal(v19) shl (2 and 31));
    v23 := LongInt(Int64(v21) + (v22));
    v24 := D.Words[D.Check(D.Frame^+6)];
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := D.Check(v24);
    if (v25<0) or (v25>D.Words[D.Check(v26+1)]) then D.Trap('dynamic array range');
    v27 := D.Words[v26];
    v28 := LongInt(Cardinal(v25) shl (2 and 31));
    v29 := LongInt(Int64(v27) + (v28));
    v30 := D.Words[D.Check(Int64(v29)+1)];
    v31 := D.Check(v23);
    if (v30<0) or (v30>D.Words[D.Check(v31+1)]) then D.Trap('dynamic array range');
    v32 := D.Words[v31];
    v33 := D.Words[D.Check(D.Frame^+5)];
    v34 := D.Words[D.Check(D.Frame^+7)];
    v35 := D.Check(v33);
    if (v34<0) or (v34>D.Words[D.Check(v35+1)]) then D.Trap('dynamic array range');
    v36 := D.Words[v35];
    v37 := LongInt(Cardinal(v34) shl (2 and 31));
    v38 := LongInt(Int64(v36) + (v37));
    v39 := D.Words[D.Check(D.Frame^+5)];
    v40 := D.Words[D.Check(D.Frame^+7)];
    v41 := D.Check(v39);
    if (v40<0) or (v40>D.Words[D.Check(v41+1)]) then D.Trap('dynamic array range');
    v42 := D.Words[v41];
    v43 := LongInt(Cardinal(v40) shl (2 and 31));
    v44 := LongInt(Int64(v42) + (v43));
    v45 := D.Words[D.Check(Int64(v44)+1)];
    v46 := D.Check(v38);
    if (v45<0) or (v45>D.Words[D.Check(v46+1)]) then D.Trap('dynamic array range');
    v47 := D.Words[v46];
    v48 := D.Bytes[D.ByteIndex(v47,v45)];
    D.Bytes[D.ByteIndex(v32,v30)] := Byte(v48);
    v49 := D.Words[D.Check(D.Frame^+6)];
    v50 := D.Words[D.Check(D.Frame^+7)];
    v51 := D.Check(v49);
    if (v50<0) or (v50>D.Words[D.Check(v51+1)]) then D.Trap('dynamic array range');
    v52 := D.Words[v51];
    v53 := LongInt(Cardinal(v50) shl (2 and 31));
    v54 := LongInt(Int64(v52) + (v53));
    v55 := LongInt(Int64(v54) + (2));
    v56 := D.Check(v55);
    if (0<0) or (0>D.Words[D.Check(v56+1)]) then D.Trap('dynamic array range');
    v57 := D.Words[v56];
    v58 := D.Words[D.Check(D.Frame^+5)];
    v59 := D.Words[D.Check(D.Frame^+7)];
    v60 := D.Check(v58);
    if (v59<0) or (v59>D.Words[D.Check(v60+1)]) then D.Trap('dynamic array range');
    v61 := D.Words[v60];
    v62 := LongInt(Cardinal(v59) shl (2 and 31));
    v63 := LongInt(Int64(v61) + (v62));
    v64 := LongInt(Int64(v63) + (2));
    v65 := D.Check(v64);
    if (0<0) or (0>D.Words[D.Check(v65+1)]) then D.Trap('dynamic array range');
    v66 := D.Words[v65];
    v67 := D.Words[D.Check(Int64(v66)+(0))];
    D.Words[D.Check(Int64(v57)+(0))] := v67;
    v68 := D.Words[D.Check(D.Frame^+6)];
    v69 := D.Words[D.Check(D.Frame^+7)];
    v70 := D.Check(v68);
    if (v69<0) or (v69>D.Words[D.Check(v70+1)]) then D.Trap('dynamic array range');
    v71 := D.Words[v70];
    v72 := LongInt(Cardinal(v69) shl (2 and 31));
    v73 := LongInt(Int64(v71) + (v72));
    v74 := LongInt(Int64(v73) + (2));
    v75 := D.Words[D.Check(D.Frame^+6)];
    v76 := D.Words[D.Check(D.Frame^+7)];
    v77 := D.Check(v75);
    if (v76<0) or (v76>D.Words[D.Check(v77+1)]) then D.Trap('dynamic array range');
    v78 := D.Words[v77];
    v79 := LongInt(Cardinal(v76) shl (2 and 31));
    v80 := LongInt(Int64(v78) + (v79));
    v81 := D.Words[D.Check(Int64(v80)+3)];
    v82 := D.Check(v74);
    if (v81<0) or (v81>D.Words[D.Check(v82+1)]) then D.Trap('dynamic array range');
    v83 := D.Words[v82];
    v84 := D.Words[D.Check(D.Frame^+5)];
    v85 := D.Words[D.Check(D.Frame^+7)];
    v86 := D.Check(v84);
    if (v85<0) or (v85>D.Words[D.Check(v86+1)]) then D.Trap('dynamic array range');
    v87 := D.Words[v86];
    v88 := LongInt(Cardinal(v85) shl (2 and 31));
    v89 := LongInt(Int64(v87) + (v88));
    v90 := LongInt(Int64(v89) + (2));
    v91 := D.Words[D.Check(D.Frame^+5)];
    v92 := D.Words[D.Check(D.Frame^+7)];
    v93 := D.Check(v91);
    if (v92<0) or (v92>D.Words[D.Check(v93+1)]) then D.Trap('dynamic array range');
    v94 := D.Words[v93];
    v95 := LongInt(Cardinal(v92) shl (2 and 31));
    v96 := LongInt(Int64(v94) + (v95));
    v97 := D.Words[D.Check(Int64(v96)+3)];
    v98 := D.Check(v90);
    if (v97<0) or (v97>D.Words[D.Check(v98+1)]) then D.Trap('dynamic array range');
    v99 := D.Words[v98];
    v100 := D.Words[D.Check(Int64(v99)+(v97))];
    D.Words[D.Check(Int64(v83)+(v81))] := v100;
    v101 := D.Words[D.Check(D.Frame^+7)];
    v102 := LongInt(Int64(v101) + (1));
    D.Words[D.Check(D.Frame^+7)] := v102;
    v103 := D.Words[D.Check(D.Frame^+10)];
    v104 := Ord(v102 > v103);
    if v104=0 then begin D.Step(2944); goto B2944 end else begin D.Step(3057); goto B3057 end;
  B3057:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(v1);
    if (0<0) or (0>D.Words[D.Check(v2+1)]) then D.Trap('dynamic array range');
    v3 := D.Words[v2];
    v4 := LongInt(Cardinal(0) shl (2 and 31));
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Check(v7);
    if (0<0) or (0>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Cardinal(0) shl (2 and 31));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := LongInt(Int64(v13) - (1));
    D.ResultWord(v6);
    D.ResultWord(1);
    D.ResultWord(v12);
    D.ResultWord(1);
    D.ResultWord(v14);
    PC := 3079;
    D.Invoke(D.Target(3),2);
    Exit;
  B3079:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(v1);
    if (0<0) or (0>D.Words[D.Check(v2+1)]) then D.Trap('dynamic array range');
    v3 := D.Words[v2];
    v4 := LongInt(Cardinal(0) shl (2 and 31));
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Check(v8);
    if (0<0) or (0>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := LongInt(Cardinal(0) shl (2 and 31));
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := LongInt(Int64(v13) + (1));
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := LongInt(Int64(v15) - (1));
    D.ResultWord(v7);
    D.ResultWord(v14);
    D.ResultWord(v16);
    PC := 3103;
    D.Invoke(D.Target(3),1);
    Exit;
  B3103:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Check(v1);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Check(v9);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    v14 := LongInt(Cardinal(v11) shl (2 and 31));
    v15 := LongInt(Int64(v13) + (v14));
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := LongInt(Int64(v17) - (1));
    D.ResultWord(v8);
    D.ResultWord(1);
    D.ResultWord(v16);
    D.ResultWord(1);
    D.ResultWord(v18);
    PC := 3127;
    D.Invoke(D.Target(3),2);
    Exit;
  B3127:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Check(v1);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Check(v10);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := LongInt(Cardinal(v12) shl (2 and 31));
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(Int64(v16)+2)];
    v18 := LongInt(Int64(v17) + (1));
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := LongInt(Int64(v19) - (1));
    D.ResultWord(v9);
    D.ResultWord(v18);
    D.ResultWord(v20);
    PC := 3153;
    D.Invoke(D.Target(3),1);
    Exit;
  B3153:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(v1);
    if (0<0) or (0>D.Words[D.Check(v2+1)]) then D.Trap('dynamic array range');
    v3 := D.Words[v2];
    v4 := LongInt(Cardinal(0) shl (2 and 31));
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Check(v6);
    if (0<0) or (0>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Cardinal(0) shl (2 and 31));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Check(v5);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Check(v14);
    if (0<0) or (0>D.Words[D.Check(v15+1)]) then D.Trap('dynamic array range');
    v16 := D.Words[v15];
    v17 := LongInt(Cardinal(0) shl (2 and 31));
    v18 := LongInt(Int64(v16) + (v17));
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Check(v19);
    if (0<0) or (0>D.Words[D.Check(v20+1)]) then D.Trap('dynamic array range');
    v21 := D.Words[v20];
    v22 := LongInt(Cardinal(0) shl (2 and 31));
    v23 := LongInt(Int64(v21) + (v22));
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := D.Check(v18);
    if (v24<0) or (v24>D.Words[D.Check(v25+1)]) then D.Trap('dynamic array range');
    v26 := D.Words[v25];
    v27 := D.Bytes[D.ByteIndex(v26,v24)];
    D.Bytes[D.ByteIndex(v13,v11)] := Byte(v27);
    v28 := D.Words[D.Check(D.Frame^+6)];
    v29 := D.Check(v28);
    if (0<0) or (0>D.Words[D.Check(v29+1)]) then D.Trap('dynamic array range');
    v30 := D.Words[v29];
    v31 := LongInt(Cardinal(0) shl (2 and 31));
    v32 := LongInt(Int64(v30) + (v31));
    v33 := LongInt(Int64(v32) + (2));
    v34 := D.Words[D.Check(D.Frame^+6)];
    v35 := D.Check(v34);
    if (0<0) or (0>D.Words[D.Check(v35+1)]) then D.Trap('dynamic array range');
    v36 := D.Words[v35];
    v37 := LongInt(Cardinal(0) shl (2 and 31));
    v38 := LongInt(Int64(v36) + (v37));
    v39 := D.Words[D.Check(Int64(v38)+3)];
    v40 := D.Check(v33);
    if (v39<0) or (v39>D.Words[D.Check(v40+1)]) then D.Trap('dynamic array range');
    v41 := D.Words[v40];
    v42 := D.Words[D.Check(D.Frame^+5)];
    v43 := D.Check(v42);
    if (0<0) or (0>D.Words[D.Check(v43+1)]) then D.Trap('dynamic array range');
    v44 := D.Words[v43];
    v45 := LongInt(Cardinal(0) shl (2 and 31));
    v46 := LongInt(Int64(v44) + (v45));
    v47 := LongInt(Int64(v46) + (2));
    v48 := D.Words[D.Check(D.Frame^+5)];
    v49 := D.Check(v48);
    if (0<0) or (0>D.Words[D.Check(v49+1)]) then D.Trap('dynamic array range');
    v50 := D.Words[v49];
    v51 := LongInt(Cardinal(0) shl (2 and 31));
    v52 := LongInt(Int64(v50) + (v51));
    v53 := D.Words[D.Check(Int64(v52)+3)];
    v54 := D.Check(v47);
    if (v53<0) or (v53>D.Words[D.Check(v54+1)]) then D.Trap('dynamic array range');
    v55 := D.Words[v54];
    v56 := D.Words[D.Check(Int64(v55)+(v53))];
    D.Words[D.Check(Int64(v41)+(v39))] := v56;
    v57 := D.Words[D.Check(D.Frame^+6)];
    v58 := D.Words[D.Check(D.Frame^+6)];
    v59 := D.Words[D.Check(Int64(v58)+1)];
    v60 := D.Check(v57);
    if (v59<0) or (v59>D.Words[D.Check(v60+1)]) then D.Trap('dynamic array range');
    v61 := D.Words[v60];
    v62 := LongInt(Cardinal(v59) shl (2 and 31));
    v63 := LongInt(Int64(v61) + (v62));
    v64 := D.Words[D.Check(D.Frame^+6)];
    v65 := D.Check(v64);
    if (0<0) or (0>D.Words[D.Check(v65+1)]) then D.Trap('dynamic array range');
    v66 := D.Words[v65];
    v67 := LongInt(Cardinal(0) shl (2 and 31));
    v68 := LongInt(Int64(v66) + (v67));
    v69 := D.Words[D.Check(Int64(v68)+1)];
    v70 := D.Check(v63);
    if (v69<0) or (v69>D.Words[D.Check(v70+1)]) then D.Trap('dynamic array range');
    v71 := D.Words[v70];
    v72 := D.Words[D.Check(D.Frame^+5)];
    v73 := D.Words[D.Check(D.Frame^+5)];
    v74 := D.Words[D.Check(Int64(v73)+1)];
    v75 := D.Check(v72);
    if (v74<0) or (v74>D.Words[D.Check(v75+1)]) then D.Trap('dynamic array range');
    v76 := D.Words[v75];
    v77 := LongInt(Cardinal(v74) shl (2 and 31));
    v78 := LongInt(Int64(v76) + (v77));
    v79 := D.Words[D.Check(D.Frame^+5)];
    v80 := D.Check(v79);
    if (0<0) or (0>D.Words[D.Check(v80+1)]) then D.Trap('dynamic array range');
    v81 := D.Words[v80];
    v82 := LongInt(Cardinal(0) shl (2 and 31));
    v83 := LongInt(Int64(v81) + (v82));
    v84 := D.Words[D.Check(Int64(v83)+1)];
    v85 := D.Check(v78);
    if (v84<0) or (v84>D.Words[D.Check(v85+1)]) then D.Trap('dynamic array range');
    v86 := D.Words[v85];
    v87 := D.Bytes[D.ByteIndex(v86,v84)];
    D.Bytes[D.ByteIndex(v71,v69)] := Byte(v87);
    v88 := D.Words[D.Check(D.Frame^+6)];
    v89 := D.Words[D.Check(D.Frame^+6)];
    v90 := D.Words[D.Check(Int64(v89)+1)];
    v91 := D.Check(v88);
    if (v90<0) or (v90>D.Words[D.Check(v91+1)]) then D.Trap('dynamic array range');
    v92 := D.Words[v91];
    v93 := LongInt(Cardinal(v90) shl (2 and 31));
    v94 := LongInt(Int64(v92) + (v93));
    v95 := LongInt(Int64(v94) + (2));
    v96 := D.Words[D.Check(D.Frame^+6)];
    v97 := D.Check(v96);
    if (0<0) or (0>D.Words[D.Check(v97+1)]) then D.Trap('dynamic array range');
    v98 := D.Words[v97];
    v99 := LongInt(Cardinal(0) shl (2 and 31));
    v100 := LongInt(Int64(v98) + (v99));
    v101 := D.Words[D.Check(Int64(v100)+3)];
    v102 := D.Check(v95);
    if (v101<0) or (v101>D.Words[D.Check(v102+1)]) then D.Trap('dynamic array range');
    v103 := D.Words[v102];
    v104 := D.Words[D.Check(D.Frame^+5)];
    v105 := D.Words[D.Check(D.Frame^+5)];
    v106 := D.Words[D.Check(Int64(v105)+1)];
    v107 := D.Check(v104);
    if (v106<0) or (v106>D.Words[D.Check(v107+1)]) then D.Trap('dynamic array range');
    v108 := D.Words[v107];
    v109 := LongInt(Cardinal(v106) shl (2 and 31));
    v110 := LongInt(Int64(v108) + (v109));
    v111 := LongInt(Int64(v110) + (2));
    v112 := D.Words[D.Check(D.Frame^+5)];
    v113 := D.Check(v112);
    if (0<0) or (0>D.Words[D.Check(v113+1)]) then D.Trap('dynamic array range');
    v114 := D.Words[v113];
    v115 := LongInt(Cardinal(0) shl (2 and 31));
    v116 := LongInt(Int64(v114) + (v115));
    v117 := D.Words[D.Check(Int64(v116)+3)];
    v118 := D.Check(v111);
    if (v117<0) or (v117>D.Words[D.Check(v118+1)]) then D.Trap('dynamic array range');
    v119 := D.Words[v118];
    v120 := D.Words[D.Check(Int64(v119)+(v117))];
    D.Words[D.Check(Int64(v103)+(v101))] := v120;
    v121 := D.Words[D.Check(D.Frame^+6)];
    v122 := D.Words[D.Check(D.Frame^+6)];
    v123 := D.Words[D.Check(Int64(v122)+1)];
    v124 := D.Check(v121);
    if (v123<0) or (v123>D.Words[D.Check(v124+1)]) then D.Trap('dynamic array range');
    v125 := D.Words[v124];
    v126 := LongInt(Cardinal(v123) shl (2 and 31));
    v127 := LongInt(Int64(v125) + (v126));
    v128 := D.Check(v127);
    if (0<0) or (0>D.Words[D.Check(v128+1)]) then D.Trap('dynamic array range');
    v129 := D.Words[v128];
    v130 := D.Words[D.Check(D.Frame^+5)];
    v131 := D.Words[D.Check(D.Frame^+5)];
    v132 := D.Words[D.Check(Int64(v131)+1)];
    v133 := D.Check(v130);
    if (v132<0) or (v132>D.Words[D.Check(v133+1)]) then D.Trap('dynamic array range');
    v134 := D.Words[v133];
    v135 := LongInt(Cardinal(v132) shl (2 and 31));
    v136 := LongInt(Int64(v134) + (v135));
    v137 := D.Check(v136);
    if (0<0) or (0>D.Words[D.Check(v137+1)]) then D.Trap('dynamic array range');
    v138 := D.Words[v137];
    v139 := D.Bytes[D.ByteIndex(v138,0)];
    D.Bytes[D.ByteIndex(v129,0)] := Byte(v139);
    v140 := D.Words[D.Check(D.Frame^+6)];
    v141 := D.Words[D.Check(D.Frame^+6)];
    v142 := D.Words[D.Check(Int64(v141)+1)];
    v143 := D.Check(v140);
    if (v142<0) or (v142>D.Words[D.Check(v143+1)]) then D.Trap('dynamic array range');
    v144 := D.Words[v143];
    v145 := LongInt(Cardinal(v142) shl (2 and 31));
    v146 := LongInt(Int64(v144) + (v145));
    v147 := LongInt(Int64(v146) + (2));
    v148 := D.Check(v147);
    if (0<0) or (0>D.Words[D.Check(v148+1)]) then D.Trap('dynamic array range');
    v149 := D.Words[v148];
    v150 := D.Words[D.Check(D.Frame^+5)];
    v151 := D.Words[D.Check(D.Frame^+5)];
    v152 := D.Words[D.Check(Int64(v151)+1)];
    v153 := D.Check(v150);
    if (v152<0) or (v152>D.Words[D.Check(v153+1)]) then D.Trap('dynamic array range');
    v154 := D.Words[v153];
    v155 := LongInt(Cardinal(v152) shl (2 and 31));
    v156 := LongInt(Int64(v154) + (v155));
    v157 := LongInt(Int64(v156) + (2));
    v158 := D.Check(v157);
    if (0<0) or (0>D.Words[D.Check(v158+1)]) then D.Trap('dynamic array range');
    v159 := D.Words[v158];
    v160 := D.Words[D.Check(Int64(v159)+(0))];
    D.Words[D.Check(Int64(v149)+(0))] := v160;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B3330, B3340, B3346, B3348, B3349, B3372, B3375, B3451, B3459, B3478, B3509;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      3330: goto B3330;
      3340: goto B3340;
      3346: goto B3346;
      3348: goto B3348;
      3349: goto B3349;
      3372: goto B3372;
      3375: goto B3375;
      3451: goto B3451;
      3459: goto B3459;
      3478: goto B3478;
      3509: goto B3509;
    else D.Trap('invalid continuation') end;
  B3330:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(23);
    PC := 3340;
    D.Invoke(D.Target(8),4);
    Exit;
  B3340:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3349); goto B3349 end else begin D.Step(3346); goto B3346 end;
  B3346:
    PC := 3348;
    D.Enter(42,D.Frame^);
    Exit;
  B3348:
    D.ReturnFrame();
    Exit;
  B3349:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := LongInt(Int64(v2) + (1));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v6 := D.ExternalWord(D.Target(8),2);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(3375); goto B3375 end else begin D.Step(3372); goto B3372 end;
  B3372:
    D.Trap('TRAP 72');
    Exit;
  B3375:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+21)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+17)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+22)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+18)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+19)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (3));
    D.Words[D.Check(D.Frame^+7)] := v7;
    D.Words[D.Check(Int64(v7)+0)] := 0;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+5)] := 0;
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+2)] := 0;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+1)] := 0;
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+4)] := 0;
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v12)+3)] := 0;
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v13)+7)] := 0;
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v14)+6)] := 0;
    v15 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v15)+8)] := 1;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.ExternalWord(D.Target(1),5);
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+8)];
    D.Words[D.Check(Int64(v16)+10)] := v18;
    v19 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v19)+9)] := 0;
    v20 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v20)+11)] := 0;
    v21 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v21)+12)] := 0;
    v22 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v22)+13)] := 0;
    v23 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v23);
    D.SaveValues();
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := D.Words[D.Check(Int64(v24)+0)];
    D.ResultWord(v25);
    PC := 3451;
    D.Enter(50,D.Frame^);
    Exit;
  B3451:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+20)] := v2;
    v4 := D.Words[D.Global(12)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(3478); goto B3478 end else begin D.Step(3459); goto B3459 end;
  B3459:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+21)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+22)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Global(12)] := v10;
    begin D.Step(3509); goto B3509 end;
  B3478:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+22)];
    D.Words[D.Check(Int64(v2)+22)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+22)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+21)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+22)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v13)+21)] := v15;
    begin D.Step(3509); goto B3509 end;
  B3509:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Global(9)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B3517, B3522;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3517: goto B3517;
      3522: goto B3522;
    else D.Trap('invalid continuation') end;
  B3517:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3522;
    D.Enter(63,D.Frame^);
    Exit;
  B3522:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B3523, B3530, B3533, B3541, B3544, B3550, B3552, B3553, B3560, B3563, B3569, B3574, B3580, B3584, B3610, B3617, B3628;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3523: goto B3523;
      3530: goto B3530;
      3533: goto B3533;
      3541: goto B3541;
      3544: goto B3544;
      3550: goto B3550;
      3552: goto B3552;
      3553: goto B3553;
      3560: goto B3560;
      3563: goto B3563;
      3569: goto B3569;
      3574: goto B3574;
      3580: goto B3580;
      3584: goto B3584;
      3610: goto B3610;
      3617: goto B3617;
      3628: goto B3628;
    else D.Trap('invalid continuation') end;
  B3523:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(3533); goto B3533 end else begin D.Step(3530); goto B3530 end;
  B3530:
    D.Words[D.Global(9)] := 1;
    D.ReturnFrame();
    Exit;
  B3533:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(14)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(3544); goto B3544 end else begin D.Step(3541); goto B3541 end;
  B3541:
    D.Trap('TRAP 79');
    Exit;
  B3544:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3553); goto B3553 end else begin D.Step(3550); goto B3550 end;
  B3550:
    PC := 3552;
    D.Enter(43,D.Frame^);
    Exit;
  B3552:
    D.ReturnFrame();
    Exit;
  B3553:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+17)];
    if v3=0 then begin D.Step(3563); goto B3563 end else begin D.Step(3560); goto B3560 end;
  B3560:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 3563;
    D.Enter(4,D.Frame^);
    Exit;
  B3563:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(3574); goto B3574 end else begin D.Step(3569); goto B3569 end;
  B3569:
    v1 := D.Words[D.Global(12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.Words[D.Global(12)] := v2;
    begin D.Step(3574); goto B3574 end;
  B3574:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(3584); goto B3584 end else begin D.Step(3580); goto B3580 end;
  B3580:
    D.Words[D.Global(12)] := 2147483520;
    begin D.Step(3610); goto B3610 end;
  B3584:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+22)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+21)];
    D.Words[D.Check(Int64(v3)+21)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+21)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+22)];
    D.Words[D.Check(Int64(v9)+22)] := v12;
    begin D.Step(3610); goto B3610 end;
  B3610:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 3617;
    D.Enter(59,D.Frame^);
    Exit;
  B3617:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(23);
    PC := 3628;
    D.Invoke(D.Target(8),5);
    Exit;
  B3628:
    D.Words[D.Global(9)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B3631, B3638, B3639, B3645, B3646, B3656;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3631: goto B3631;
      3638: goto B3638;
      3639: goto B3639;
      3645: goto B3645;
      3646: goto B3646;
      3656: goto B3656;
    else D.Trap('invalid continuation') end;
  B3631:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Global(13)] := v1;
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3639); goto B3639 end else begin D.Step(3638); goto B3638 end;
  B3638:
    D.ReturnFrame();
    Exit;
  B3639:
    v1 := D.Words[D.Global(13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    if v2=0 then begin D.Step(3646); goto B3646 end else begin D.Step(3645); goto B3645 end;
  B3645:
    D.ReturnFrame();
    Exit;
  B3646:
    v1 := D.Words[D.Global(13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.Words[D.Global(13)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3639); goto B3639 end else begin D.Step(3656); goto B3656 end;
  B3656:
    D.Words[D.Global(13)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B3659, B3667, B3672, B3675, B3678, B3684, B3685, B3692, B3703, B3706;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3659: goto B3659;
      3667: goto B3667;
      3672: goto B3672;
      3675: goto B3675;
      3678: goto B3678;
      3684: goto B3684;
      3685: goto B3685;
      3692: goto B3692;
      3703: goto B3703;
      3706: goto B3706;
    else D.Trap('invalid continuation') end;
  B3659:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(3672); goto B3672 end end else begin D.Step(3667); goto B3667 end;
  B3667:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(3672); goto B3672 end;
  B3672:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3678); goto B3678 end else begin D.Step(3675); goto B3675 end;
  B3675:
    D.Trap('TRAP 79');
    Exit;
  B3678:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    if v2=0 then begin D.Step(3685); goto B3685 end else begin D.Step(3684); goto B3684 end;
  B3684:
    D.ReturnFrame();
    Exit;
  B3685:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+17)] := 1;
    PC := 3692;
    D.Enter(64,D.Frame^);
    Exit;
  B3692:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3703;
    D.Enter(55,D.Frame^);
    Exit;
  B3703:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3706;
    D.Enter(48,D.Frame^);
    Exit;
  B3706:
    D.Words[D.Global(9)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B3709, B3715, B3720, B3723, B3726, B3733, B3734, B3741, B3752;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3709: goto B3709;
      3715: goto B3715;
      3720: goto B3720;
      3723: goto B3723;
      3726: goto B3726;
      3733: goto B3733;
      3734: goto B3734;
      3741: goto B3741;
      3752: goto B3752;
    else D.Trap('invalid continuation') end;
  B3709:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(3720); goto B3720 end end else begin D.Step(3715); goto B3715 end;
  B3715:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(3720); goto B3720 end;
  B3720:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3726); goto B3726 end else begin D.Step(3723); goto B3723 end;
  B3723:
    D.Trap('TRAP 79');
    Exit;
  B3726:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3734); goto B3734 end else begin D.Step(3733); goto B3733 end;
  B3733:
    D.ReturnFrame();
    Exit;
  B3734:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+17)] := 0;
    PC := 3741;
    D.Enter(64,D.Frame^);
    Exit;
  B3741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3752;
    D.Enter(58,D.Frame^);
    Exit;
  B3752:
    D.Words[D.Global(9)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B3755, B3761, B3766;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3755: goto B3755;
      3761: goto B3761;
      3766: goto B3766;
    else D.Trap('invalid continuation') end;
  B3755:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3766); goto B3766 end end else begin D.Step(3761); goto B3761 end;
  B3761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(3766); goto B3766 end;
  B3766:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B3767, B3776, B3779, B3781, B3783, B3790, B3793, B3800, B3803, B3808, B3811, B3816, B3820, B3830, B3832, B3837;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3767: goto B3767;
      3776: goto B3776;
      3779: goto B3779;
      3781: goto B3781;
      3783: goto B3783;
      3790: goto B3790;
      3793: goto B3793;
      3800: goto B3800;
      3803: goto B3803;
      3808: goto B3808;
      3811: goto B3811;
      3816: goto B3816;
      3820: goto B3820;
      3830: goto B3830;
      3832: goto B3832;
      3837: goto B3837;
    else D.Trap('invalid continuation') end;
  B3767:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3779); goto B3779 end end else begin D.Step(3776); goto B3776 end;
  B3776:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(3779); goto B3779 end;
  B3779:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3783); goto B3783 end else begin D.Step(3781); goto B3781 end;
  B3781:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3783:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3793); goto B3793 end else begin D.Step(3790); goto B3790 end;
  B3790:
    D.Trap('TRAP 79');
    Exit;
  B3793:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3803); goto B3803 end else begin D.Step(3800); goto B3800 end;
  B3800:
    D.Trap('TRAP 79');
    Exit;
  B3803:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3811); goto B3811 end else begin D.Step(3808); goto B3808 end;
  B3808:
    D.Trap('TRAP 72');
    Exit;
  B3811:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3820); goto B3820 end else begin D.Step(3816); goto B3816 end;
  B3816:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B3820:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3832); goto B3832 end else begin D.Step(3830); goto B3830 end;
  B3830:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3832:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3820); goto B3820 end else begin D.Step(3837); goto B3837 end;
  B3837:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B3839, B3845, B3848;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3839: goto B3839;
      3845: goto B3845;
      3848: goto B3848;
    else D.Trap('invalid continuation') end;
  B3839:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(13)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(3848); goto B3848 end end else begin D.Step(3845); goto B3845 end;
  B3845:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 <> 2147483520);
    D.ResultWord(v2);
    begin D.Step(3848); goto B3848 end;
  B3848:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B3849, B3879, B3884, B3887, B3890, B3903, B3910, B3913, B3918, B3925, B3927, B3929, B3930, B3935, B3942, B3944, B3946, B3947, B3952, B3957, B3960, B3962, B3964, B3965, B3971, B3973, B3991, B4026, B4031, B4038, B4072, B4074, B4079, B4100, B4104, B4105, B4115, B4118, B4123, B4130, B4141, B4147, B4179, B4187, B4219, B4223, B4228, B4259, B4261, B4269, B4300, B4304, B4309, B4342, B4344, B4348;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      3849: goto B3849;
      3879: goto B3879;
      3884: goto B3884;
      3887: goto B3887;
      3890: goto B3890;
      3903: goto B3903;
      3910: goto B3910;
      3913: goto B3913;
      3918: goto B3918;
      3925: goto B3925;
      3927: goto B3927;
      3929: goto B3929;
      3930: goto B3930;
      3935: goto B3935;
      3942: goto B3942;
      3944: goto B3944;
      3946: goto B3946;
      3947: goto B3947;
      3952: goto B3952;
      3957: goto B3957;
      3960: goto B3960;
      3962: goto B3962;
      3964: goto B3964;
      3965: goto B3965;
      3971: goto B3971;
      3973: goto B3973;
      3991: goto B3991;
      4026: goto B4026;
      4031: goto B4031;
      4038: goto B4038;
      4072: goto B4072;
      4074: goto B4074;
      4079: goto B4079;
      4100: goto B4100;
      4104: goto B4104;
      4105: goto B4105;
      4115: goto B4115;
      4118: goto B4118;
      4123: goto B4123;
      4130: goto B4130;
      4141: goto B4141;
      4147: goto B4147;
      4179: goto B4179;
      4187: goto B4187;
      4219: goto B4219;
      4223: goto B4223;
      4228: goto B4228;
      4259: goto B4259;
      4261: goto B4261;
      4269: goto B4269;
      4300: goto B4300;
      4304: goto B4304;
      4309: goto B4309;
      4342: goto B4342;
      4344: goto B4344;
      4348: goto B4348;
    else D.Trap('invalid continuation') end;
  B3849:
    D.Reserve(16);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v5;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v6 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v6;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v7 := -(1);
    D.Words[D.Check(D.Frame^+15)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v8 <> 2147483520);
    if v9=0 then begin D.ResultWord(0); begin D.Step(3884); goto B3884 end end else begin D.Step(3879); goto B3879 end;
  B3879:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(3884); goto B3884 end;
  B3884:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3890); goto B3890 end else begin D.Step(3887); goto B3887 end;
  B3887:
    D.Trap('TRAP 79');
    Exit;
  B3890:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(3913); goto B3913 end else begin D.Step(3903); goto B3903 end;
  B3903:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(3913); goto B3913 end else begin D.Step(3910); goto B3910 end;
  B3910:
    D.Words[D.Global(9)] := 1;
    D.ReturnFrame();
    Exit;
  B3913:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3925); goto B3925 end end else begin D.Step(3918); goto B3918 end;
  B3918:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(3)];
    v6 := Ord(v4 > v5);
    D.ResultWord(v6);
    begin D.Step(3925); goto B3925 end;
  B3925:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3930); goto B3930 end else begin D.Step(3927); goto B3927 end;
  B3927:
    PC := 3929;
    D.Enter(43,D.Frame^);
    Exit;
  B3929:
    D.ReturnFrame();
    Exit;
  B3930:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3942); goto B3942 end end else begin D.Step(3935); goto B3935 end;
  B3935:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(2)];
    v6 := Ord(v4 > v5);
    D.ResultWord(v6);
    begin D.Step(3942); goto B3942 end;
  B3942:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3947); goto B3947 end else begin D.Step(3944); goto B3944 end;
  B3944:
    PC := 3946;
    D.Enter(43,D.Frame^);
    Exit;
  B3946:
    D.ReturnFrame();
    Exit;
  B3947:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(3965); goto B3965 end else begin D.Step(3952); goto B3952 end;
  B3952:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 3);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3960); goto B3960 end end else begin D.Step(3957); goto B3957 end;
  B3957:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 3);
    D.ResultWord(v2);
    begin D.Step(3960); goto B3960 end;
  B3960:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3965); goto B3965 end else begin D.Step(3962); goto B3962 end;
  B3962:
    PC := 3964;
    D.Enter(43,D.Frame^);
    Exit;
  B3964:
    D.ReturnFrame();
    Exit;
  B3965:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    if v2=0 then begin D.Step(4079); goto B4079 end else begin D.Step(3971); goto B3971 end;
  B3971:
    PC := 3973;
    D.Enter(47,D.Frame^);
    Exit;
  B3973:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+18)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+17)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(4031); goto B4031 end else begin D.Step(3991); goto B3991 end;
  B3991:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+19)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(D.Frame^+19)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+19)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(D.Frame^+19)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Check(D.Frame^+19)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    v19 := LongInt(Int64(v16) + (v18));
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v14);
    D.ResultWord(v19);
    PC := 4026;
    D.Enter(57,D.Frame^);
    Exit;
  B4026:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+18)] := v1;
    begin D.Step(4031); goto B4031 end;
  B4031:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(4074); goto B4074 end else begin D.Step(4038); goto B4038 end;
  B4038:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+19)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+19)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+18)];
    v13 := LongInt(Int64(v11) + (v12));
    v14 := D.Words[D.Check(D.Frame^+19)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Check(D.Frame^+19)];
    v17 := D.Words[D.Check(Int64(v16)+4)];
    v18 := LongInt(Int64(v15) + (v17));
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    D.ResultWord(v18);
    PC := 4072;
    D.Enter(57,D.Frame^);
    Exit;
  B4072:
    D.Release(3);
    begin D.Step(4074); goto B4074 end;
  B4074:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+17)] := 1;
    begin D.Step(4079); goto B4079 end;
  B4079:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Check(D.Frame^+7);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+20)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 4100;
    D.Enter(60,D.Frame^);
    Exit;
  B4100:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4105); goto B4105 end else begin D.Step(4104); goto B4104 end;
  B4104:
    D.ReturnFrame();
    Exit;
  B4105:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4118); goto B4118 end else begin D.Step(4115); goto B4115 end;
  B4115:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    begin D.Step(4118); goto B4118 end;
  B4118:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(4130); goto B4130 end else begin D.Step(4123); goto B4123 end;
  B4123:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4130;
    D.Enter(61,D.Frame^);
    Exit;
  B4130:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4141;
    D.Enter(62,D.Frame^);
    Exit;
  B4141:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 4147;
    D.Enter(59,D.Frame^);
    Exit;
  B4147:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(D.Frame^+18)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Check(D.Frame^+7);
    D.ForwardWords(v10,v11,2);
    v12 := D.Words[D.Check(D.Frame^+6)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+17)];
    if v13=0 then begin D.Step(4348); goto B4348 end else begin D.Step(4179); goto B4179 end;
  B4179:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(4223); goto B4223 end else begin D.Step(4187); goto B4187 end;
  B4187:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+19)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+19)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+19)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := D.Words[D.Check(D.Frame^+19)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(D.Frame^+19)];
    v20 := D.Words[D.Check(Int64(v19)+4)];
    v21 := LongInt(Int64(v18) + (v20));
    D.ResultWord(v2);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v16);
    D.ResultWord(v21);
    PC := 4219;
    D.Enter(54,D.Frame^);
    Exit;
  B4219:
    D.Release(1);
    begin D.Step(4261); goto B4261 end;
  B4223:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(4261); goto B4261 end else begin D.Step(4228); goto B4228 end;
  B4228:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+19)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+19)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := D.Words[D.Check(D.Frame^+19)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Check(D.Frame^+19)];
    v19 := D.Words[D.Check(Int64(v18)+4)];
    v20 := LongInt(Int64(v17) + (v19));
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v15);
    D.ResultWord(v20);
    PC := 4259;
    D.Enter(54,D.Frame^);
    Exit;
  B4259:
    D.Release(1);
    begin D.Step(4261); goto B4261 end;
  B4261:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(4304); goto B4304 end else begin D.Step(4269); goto B4269 end;
  B4269:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := D.Words[D.Check(D.Frame^+19)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+18)];
    v15 := LongInt(Int64(v13) + (v14));
    v16 := D.Words[D.Check(D.Frame^+19)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Check(D.Frame^+19)];
    v19 := D.Words[D.Check(Int64(v18)+4)];
    v20 := LongInt(Int64(v17) + (v19));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v11);
    D.ResultWord(v15);
    D.ResultWord(v20);
    PC := 4300;
    D.Enter(54,D.Frame^);
    Exit;
  B4300:
    D.Release(1);
    begin D.Step(4344); goto B4344 end;
  B4304:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(4344); goto B4344 end else begin D.Step(4309); goto B4309 end;
  B4309:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Check(D.Frame^+19)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+19)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := LongInt(Int64(v15) - (1));
    v17 := D.Words[D.Check(D.Frame^+19)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(D.Frame^+19)];
    v20 := D.Words[D.Check(Int64(v19)+4)];
    v21 := LongInt(Int64(v18) + (v20));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v10);
    D.ResultWord(v16);
    D.ResultWord(v21);
    PC := 4342;
    D.Enter(54,D.Frame^);
    Exit;
  B4342:
    D.Release(1);
    begin D.Step(4344); goto B4344 end;
  B4344:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 4348;
    D.Enter(46,D.Frame^);
    Exit;
  B4348:
    D.Words[D.Global(9)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B4351, B4366, B4371, B4374, B4377, B4390, B4396, B4399, B4404, B4410, B4412, B4414, B4415, B4420, B4426, B4428, B4430, B4431, B4438, B4445, B4450, B4454, B4455, B4460, B4462, B4464, B4507, B4541, B4553, B4555, B4558;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      4351: goto B4351;
      4366: goto B4366;
      4371: goto B4371;
      4374: goto B4374;
      4377: goto B4377;
      4390: goto B4390;
      4396: goto B4396;
      4399: goto B4399;
      4404: goto B4404;
      4410: goto B4410;
      4412: goto B4412;
      4414: goto B4414;
      4415: goto B4415;
      4420: goto B4420;
      4426: goto B4426;
      4428: goto B4428;
      4430: goto B4430;
      4431: goto B4431;
      4438: goto B4438;
      4445: goto B4445;
      4450: goto B4450;
      4454: goto B4454;
      4455: goto B4455;
      4460: goto B4460;
      4462: goto B4462;
      4464: goto B4464;
      4507: goto B4507;
      4541: goto B4541;
      4553: goto B4553;
      4555: goto B4555;
      4558: goto B4558;
    else D.Trap('invalid continuation') end;
  B4351:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.ResultWord(0); begin D.Step(4371); goto B4371 end end else begin D.Step(4366); goto B4366 end;
  B4366:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(4371); goto B4371 end;
  B4371:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4377); goto B4377 end else begin D.Step(4374); goto B4374 end;
  B4374:
    D.Trap('TRAP 79');
    Exit;
  B4377:
    D.Words[D.Global(9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(4399); goto B4399 end else begin D.Step(4390); goto B4390 end;
  B4390:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(4399); goto B4399 end else begin D.Step(4396); goto B4396 end;
  B4396:
    D.Words[D.Global(9)] := 1;
    D.ReturnFrame();
    Exit;
  B4399:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4410); goto B4410 end end else begin D.Step(4404); goto B4404 end;
  B4404:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(3)];
    v6 := Ord(v4 > v5);
    D.ResultWord(v6);
    begin D.Step(4410); goto B4410 end;
  B4410:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4415); goto B4415 end else begin D.Step(4412); goto B4412 end;
  B4412:
    PC := 4414;
    D.Enter(43,D.Frame^);
    Exit;
  B4414:
    D.ReturnFrame();
    Exit;
  B4415:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4426); goto B4426 end end else begin D.Step(4420); goto B4420 end;
  B4420:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(2)];
    v6 := Ord(v4 > v5);
    D.ResultWord(v6);
    begin D.Step(4426); goto B4426 end;
  B4426:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4431); goto B4431 end else begin D.Step(4428); goto B4428 end;
  B4428:
    PC := 4430;
    D.Enter(43,D.Frame^);
    Exit;
  B4430:
    D.ReturnFrame();
    Exit;
  B4431:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4445); goto B4445 end else begin D.Step(4438); goto B4438 end;
  B4438:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.ReturnFrame();
    Exit;
  B4445:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4450;
    D.Enter(63,D.Frame^);
    Exit;
  B4450:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4455); goto B4455 end else begin D.Step(4454); goto B4454 end;
  B4454:
    D.ReturnFrame();
    Exit;
  B4455:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4462); goto B4462 end else begin D.Step(4460); goto B4460 end;
  B4460:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(12)] := v1;
    begin D.Step(4462); goto B4462 end;
  B4462:
    PC := 4464;
    D.Enter(47,D.Frame^);
    Exit;
  B4464:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (3));
    D.ForwardWords(v2,v4,14);
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (3));
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (3));
    D.ForwardWords(v6,v8,14);
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v13);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(D.Frame^+10)];
    v22 := D.Words[D.Check(Int64(v21)+5)];
    v23 := LongInt(Int64(v20) + (v22));
    v24 := D.Words[D.Check(D.Frame^+10)];
    v25 := D.Words[D.Check(Int64(v24)+1)];
    v26 := D.Words[D.Check(D.Frame^+10)];
    v27 := D.Words[D.Check(Int64(v26)+4)];
    v28 := LongInt(Int64(v25) + (v27));
    D.ResultWord(v14);
    D.ResultWord(v16);
    D.ResultWord(v18);
    D.ResultWord(v23);
    D.ResultWord(v28);
    PC := 4507;
    D.Enter(54,D.Frame^);
    Exit;
  B4507:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Reserve(3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    D.Words[D.Check(Int64(v3)+2)] := 1;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    v19 := LongInt(Int64(v16) + (v18));
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v14);
    D.ResultWord(v19);
    PC := 4541;
    D.Enter(57,D.Frame^);
    Exit;
  B4541:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v2,v3,14);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    PC := 4553;
    D.Enter(2,D.Frame^);
    Exit;
  B4553:
    PC := 4555;
    D.Enter(64,D.Frame^);
    Exit;
  B4555:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4558;
    D.Enter(46,D.Frame^);
    Exit;
  B4558:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B4559, B4570;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4559: goto B4559;
      4570: goto B4570;
    else D.Trap('invalid continuation') end;
  B4559:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v2));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4570;
    D.Invoke(D.Target(3),4);
    Exit;
  B4570:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B4571, B4587, B4612;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      4571: goto B4571;
      4587: goto B4587;
      4612: goto B4612;
    else D.Trap('invalid continuation') end;
  B4571:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(4612); goto B4612 end else begin D.Step(4587); goto B4587 end;
  B4587:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    v8 := v7 xor (65536);
    D.Words[D.Check(Int64(v1)+(v2))] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(4587); goto B4587 end else begin D.Step(4612); goto B4612 end;
  B4612:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B4613, B4626, B4632, B4635, B4638, B4651, B4652, B4660, B4668, B4676, B4677, B4688, B4699, B4713, B4727, B4728, B4743, B4751, B4756, B4758, B4760, B4761, B4766, B4770, B4772, B4774, B4775, B4781, B4790, B4793, B4798, B4802, B4808, B4809, B4840, B4866, B4873, B4882;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      4613: goto B4613;
      4626: goto B4626;
      4632: goto B4632;
      4635: goto B4635;
      4638: goto B4638;
      4651: goto B4651;
      4652: goto B4652;
      4660: goto B4660;
      4668: goto B4668;
      4676: goto B4676;
      4677: goto B4677;
      4688: goto B4688;
      4699: goto B4699;
      4713: goto B4713;
      4727: goto B4727;
      4728: goto B4728;
      4743: goto B4743;
      4751: goto B4751;
      4756: goto B4756;
      4758: goto B4758;
      4760: goto B4760;
      4761: goto B4761;
      4766: goto B4766;
      4770: goto B4770;
      4772: goto B4772;
      4774: goto B4774;
      4775: goto B4775;
      4781: goto B4781;
      4790: goto B4790;
      4793: goto B4793;
      4798: goto B4798;
      4802: goto B4802;
      4808: goto B4808;
      4809: goto B4809;
      4840: goto B4840;
      4866: goto B4866;
      4873: goto B4873;
      4882: goto B4882;
    else D.Trap('invalid continuation') end;
  B4613:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(4632); goto B4632 end end else begin D.Step(4626); goto B4626 end;
  B4626:
    v1 := D.Words[D.Check(D.Frame^-2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(4632); goto B4632 end;
  B4632:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4638); goto B4638 end else begin D.Step(4635); goto B4635 end;
  B4635:
    D.Trap('TRAP 79');
    Exit;
  B4638:
    D.Words[D.Global(9)] := 1;
    v1 := D.Words[D.Check(D.Frame^-2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4652); goto B4652 end else begin D.Step(4651); goto B4651 end;
  B4651:
    D.ReturnFrame();
    Exit;
  B4652:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+25;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4728); goto B4728 end else begin D.Step(4660); goto B4660 end;
  B4660:
    v1 := D.Words[D.Check(D.Frame^-2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4668;
    D.Enter(61,D.Frame^);
    Exit;
  B4668:
    v1 := D.Words[D.Check(D.Frame^-2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4677); goto B4677 end else begin D.Step(4676); goto B4676 end;
  B4676:
    D.ReturnFrame();
    Exit;
  B4677:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 4688;
    D.Enter(55,D.Frame^);
    Exit;
  B4688:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 4699;
    D.Enter(55,D.Frame^);
    Exit;
  B4699:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 4713;
    D.Enter(55,D.Frame^);
    Exit;
  B4713:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v7);
    PC := 4727;
    D.Enter(55,D.Frame^);
    Exit;
  B4727:
    D.ReturnFrame();
    Exit;
  B4728:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 127;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4743;
    D.Invoke(D.Target(2),4);
    Exit;
  B4743:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4756); goto B4756 end end else begin D.Step(4751); goto B4751 end;
  B4751:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(4756); goto B4756 end;
  B4756:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4761); goto B4761 end else begin D.Step(4758); goto B4758 end;
  B4758:
    PC := 4760;
    D.Enter(43,D.Frame^);
    Exit;
  B4760:
    D.ReturnFrame();
    Exit;
  B4761:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4770); goto B4770 end end else begin D.Step(4766); goto B4766 end;
  B4766:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(4770); goto B4770 end;
  B4770:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4775); goto B4775 end else begin D.Step(4772); goto B4772 end;
  B4772:
    PC := 4774;
    D.Enter(43,D.Frame^);
    Exit;
  B4774:
    D.ReturnFrame();
    Exit;
  B4775:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4802); goto B4802 end else begin D.Step(4781); goto B4781 end;
  B4781:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(4802); goto B4802 end else begin D.Step(4790); goto B4790 end;
  B4790:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(4798); goto B4798 end else begin D.Step(4793); goto B4793 end;
  B4793:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(4798); goto B4798 end;
  B4798:
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(4809); goto B4809 end;
  B4802:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 4808;
    D.Invoke(D.Target(2),1);
    Exit;
  B4808:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(4809); goto B4809 end;
  B4809:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-2)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Cardinal(v4) shl (2 and 31));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(Int64(v8)+1)];
    D.Store(v10);
    D.Words[D.Check(Int64(v1)+1)] := v9;
    v11 := D.Take();
    D.Words[D.Check(Int64(v1)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(127);
    D.ResultWord(0);
    D.ResultWord(v14);
    PC := 4840;
    D.Invoke(D.Target(2),17);
    Exit;
  B4840:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^-2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(Int64(v7)+3)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^-2)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+20)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 4866;
    D.Enter(65,D.Frame^);
    Exit;
  B4866:
    v1 := D.Words[D.Check(D.Frame^-2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    if v2=0 then begin D.Step(4882); goto B4882 end else begin D.Step(4873); goto B4873 end;
  B4873:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 4882;
    D.Enter(55,D.Frame^);
    Exit;
  B4882:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B4883, B4892, B4897, B4900, B4903, B4916, B4917, B4920, B4922, B4925, B4931, B4935, B4937, B4939, B4940, B4946, B4958, B4989, B5020, B5029, B5038, B5044, B5053, B5059, B5066, B5068, B5075, B5087, B5118, B5149, B5158, B5188, B5211, B5241, B5264, B5270, B5279;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      4883: goto B4883;
      4892: goto B4892;
      4897: goto B4897;
      4900: goto B4900;
      4903: goto B4903;
      4916: goto B4916;
      4917: goto B4917;
      4920: goto B4920;
      4922: goto B4922;
      4925: goto B4925;
      4931: goto B4931;
      4935: goto B4935;
      4937: goto B4937;
      4939: goto B4939;
      4940: goto B4940;
      4946: goto B4946;
      4958: goto B4958;
      4989: goto B4989;
      5020: goto B5020;
      5029: goto B5029;
      5038: goto B5038;
      5044: goto B5044;
      5053: goto B5053;
      5059: goto B5059;
      5066: goto B5066;
      5068: goto B5068;
      5075: goto B5075;
      5087: goto B5087;
      5118: goto B5118;
      5149: goto B5149;
      5158: goto B5158;
      5188: goto B5188;
      5211: goto B5211;
      5241: goto B5241;
      5264: goto B5264;
      5270: goto B5270;
      5279: goto B5279;
    else D.Trap('invalid continuation') end;
  B4883:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.ResultWord(0); begin D.Step(4897); goto B4897 end end else begin D.Step(4892); goto B4892 end;
  B4892:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(4897); goto B4897 end;
  B4897:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4903); goto B4903 end else begin D.Step(4900); goto B4900 end;
  B4900:
    D.Trap('TRAP 79');
    Exit;
  B4903:
    D.Words[D.Global(9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4917); goto B4917 end else begin D.Step(4916); goto B4916 end;
  B4916:
    D.ReturnFrame();
    Exit;
  B4917:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4922); goto B4922 end else begin D.Step(4920); goto B4920 end;
  B4920:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(4922); goto B4922 end;
  B4922:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4940); goto B4940 end else begin D.Step(4925); goto B4925 end;
  B4925:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 < 3);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4935); goto B4935 end end else begin D.Step(4931); goto B4931 end;
  B4931:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 3);
    D.ResultWord(v3);
    begin D.Step(4935); goto B4935 end;
  B4935:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4940); goto B4940 end else begin D.Step(4937); goto B4937 end;
  B4937:
    PC := 4939;
    D.Enter(43,D.Frame^);
    Exit;
  B4939:
    D.ReturnFrame();
    Exit;
  B4940:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then begin D.Step(5068); goto B5068 end else begin D.Step(4946); goto B4946 end;
  B4946:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) - (2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 1;
    v4 := Ord(v3 >= 1);
    if v4=0 then begin D.Step(5029); goto B5029 end else begin D.Step(4958); goto B4958 end;
  B4958:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) - (1));
    v13 := D.Check(v10);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := LongInt(Cardinal(v12) shl (2 and 31));
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(Int64(v18)+4)];
    v20 := LongInt(Int64(v19) - (2));
    D.ResultWord(v8);
    D.ResultWord(1);
    D.ResultWord(v17);
    D.ResultWord(0);
    D.ResultWord(v20);
    PC := 4989;
    D.Invoke(D.Target(3),2);
    Exit;
  B4989:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Check(D.Frame^+5)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := LongInt(Int64(v12) - (1));
    v14 := D.Check(v11);
    if (v13<0) or (v13>D.Words[D.Check(v14+1)]) then D.Trap('dynamic array range');
    v15 := D.Words[v14];
    v16 := LongInt(Cardinal(v13) shl (2 and 31));
    v17 := LongInt(Int64(v15) + (v16));
    v18 := D.Words[D.Check(Int64(v17)+2)];
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := D.Words[D.Check(Int64(v19)+4)];
    v21 := LongInt(Int64(v20) - (2));
    D.ResultWord(v9);
    D.ResultWord(v18);
    D.ResultWord(v21);
    PC := 5020;
    D.Invoke(D.Target(3),1);
    Exit;
  B5020:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(4958); goto B4958 end else begin D.Step(5029); goto B5029 end;
  B5029:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v4) - (3));
    v6 := Ord(v2 > v5);
    if v6=0 then begin D.Step(5044); goto B5044 end else begin D.Step(5038); goto B5038 end;
  B5038:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) - (3));
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(5044); goto B5044 end;
  B5044:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) - (3));
    v6 := Ord(v2 > v5);
    if v6=0 then begin D.Step(5059); goto B5059 end else begin D.Step(5053); goto B5053 end;
  B5053:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (3));
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(5059); goto B5059 end;
  B5059:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 5066;
    D.Enter(61,D.Frame^);
    Exit;
  B5066:
    begin D.Step(5264); goto B5264 end;
  B5068:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5075;
    D.Enter(61,D.Frame^);
    Exit;
  B5075:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) - (2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 1);
    if v4=0 then begin D.Step(5158); goto B5158 end else begin D.Step(5087); goto B5087 end;
  B5087:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Cardinal(v4) shl (2 and 31));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := LongInt(Cardinal(v12) shl (2 and 31));
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(Int64(v18)+4)];
    v20 := LongInt(Int64(v19) - (1));
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(v17);
    D.ResultWord(1);
    D.ResultWord(v20);
    PC := 5118;
    D.Invoke(D.Target(3),2);
    Exit;
  B5118:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Cardinal(v4) shl (2 and 31));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := LongInt(Cardinal(v12) shl (2 and 31));
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(Int64(v16)+2)];
    v18 := LongInt(Int64(v17) + (1));
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := D.Words[D.Check(Int64(v19)+4)];
    v21 := LongInt(Int64(v20) - (1));
    D.ResultWord(v9);
    D.ResultWord(v18);
    D.ResultWord(v21);
    PC := 5149;
    D.Invoke(D.Target(3),1);
    Exit;
  B5149:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5087); goto B5087 end else begin D.Step(5158); goto B5158 end;
  B5158:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := D.Check(v2);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := LongInt(Cardinal(v5) shl (2 and 31));
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(Int64(v9)+1)];
    v12 := LongInt(Int64(v11) + (4));
    v13 := SarLongInt(v12,2 and 31);
    v14 := LongInt(Int64(v13) - (1));
    D.ResultWord(v10);
    D.ResultWord(v14);
    D.ResultWord(538976288);
    PC := 5188;
    D.Invoke(D.Target(3),6);
    Exit;
  B5188:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := D.Check(v2);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := LongInt(Cardinal(v5) shl (2 and 31));
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(Int64(v9)+3)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+20)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 5211;
    D.Invoke(D.Target(3),6);
    Exit;
  B5211:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Check(v2);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := LongInt(Cardinal(v5) shl (2 and 31));
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(Int64(v9)+1)];
    v12 := LongInt(Int64(v11) + (4));
    v13 := SarLongInt(v12,2 and 31);
    v14 := LongInt(Int64(v13) - (1));
    D.ResultWord(v10);
    D.ResultWord(v14);
    D.ResultWord(538976288);
    PC := 5241;
    D.Invoke(D.Target(3),6);
    Exit;
  B5241:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Check(v2);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := LongInt(Cardinal(v5) shl (2 and 31));
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(Int64(v9)+3)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+20)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 5264;
    D.Invoke(D.Target(3),6);
    Exit;
  B5264:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    if v2=0 then begin D.Step(5279); goto B5279 end else begin D.Step(5270); goto B5270 end;
  B5270:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5279;
    D.Enter(55,D.Frame^);
    Exit;
  B5279:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B5280, B5292, B5297, B5300, B5303, B5317;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5280: goto B5280;
      5292: goto B5292;
      5297: goto B5297;
      5300: goto B5300;
      5303: goto B5303;
      5317: goto B5317;
    else D.Trap('invalid continuation') end;
  B5280:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(11)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.ResultWord(0); begin D.Step(5297); goto B5297 end end else begin D.Step(5292); goto B5292 end;
  B5292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(5297); goto B5297 end;
  B5297:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5303); goto B5303 end else begin D.Step(5300); goto B5300 end;
  B5300:
    D.Trap('TRAP 79');
    Exit;
  B5303:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 5317;
    D.Enter(55,D.Frame^);
    Exit;
  B5317:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(11)] := v1;
    D.Words[D.Global(9)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B5322, B5330, B5335, B5338, B5341, B5348, B5351, B5353, B5354, B5364, B5370, B5372, B5374, B5375, B5380, B5386, B5388, B5390, B5391, B5402;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5322: goto B5322;
      5330: goto B5330;
      5335: goto B5335;
      5338: goto B5338;
      5341: goto B5341;
      5348: goto B5348;
      5351: goto B5351;
      5353: goto B5353;
      5354: goto B5354;
      5364: goto B5364;
      5370: goto B5370;
      5372: goto B5372;
      5374: goto B5374;
      5375: goto B5375;
      5380: goto B5380;
      5386: goto B5386;
      5388: goto B5388;
      5390: goto B5390;
      5391: goto B5391;
      5402: goto B5402;
    else D.Trap('invalid continuation') end;
  B5322:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.ResultWord(0); begin D.Step(5335); goto B5335 end end else begin D.Step(5330); goto B5330 end;
  B5330:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(5335); goto B5335 end;
  B5335:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5341); goto B5341 end else begin D.Step(5338); goto B5338 end;
  B5338:
    D.Trap('TRAP 79');
    Exit;
  B5341:
    D.Words[D.Global(9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5351); goto B5351 end end else begin D.Step(5348); goto B5348 end;
  B5348:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(5351); goto B5351 end;
  B5351:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5354); goto B5354 end else begin D.Step(5353); goto B5353 end;
  B5353:
    D.ReturnFrame();
    Exit;
  B5354:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5370); goto B5370 end end else begin D.Step(5364); goto B5364 end;
  B5364:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v3 > v5);
    D.ResultWord(v6);
    begin D.Step(5370); goto B5370 end;
  B5370:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5375); goto B5375 end else begin D.Step(5372); goto B5372 end;
  B5372:
    PC := 5374;
    D.Enter(43,D.Frame^);
    Exit;
  B5374:
    D.ReturnFrame();
    Exit;
  B5375:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5386); goto B5386 end end else begin D.Step(5380); goto B5380 end;
  B5380:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 > v5);
    D.ResultWord(v6);
    begin D.Step(5386); goto B5386 end;
  B5386:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5391); goto B5391 end else begin D.Step(5388); goto B5388 end;
  B5388:
    PC := 5390;
    D.Enter(43,D.Frame^);
    Exit;
  B5390:
    D.ReturnFrame();
    Exit;
  B5391:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Global(11)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5402;
    D.Enter(55,D.Frame^);
    Exit;
  B5402:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(11)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B5405, B5415, B5420, B5425, B5431, B5445, B5455, B5458, B5461;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5405: goto B5405;
      5415: goto B5415;
      5420: goto B5420;
      5425: goto B5425;
      5431: goto B5431;
      5445: goto B5445;
      5455: goto B5455;
      5458: goto B5458;
      5461: goto B5461;
    else D.Trap('invalid continuation') end;
  B5405:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Global(11)] := 0;
    PC := 5415;
    D.Enter(47,D.Frame^);
    Exit;
  B5415:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Global(9)] := 1;
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5420); goto B5420 end;
  B5420:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5461); goto B5461 end else begin D.Step(5425); goto B5425 end;
  B5425:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    if v2=0 then begin D.Step(5445); goto B5445 end else begin D.Step(5431); goto B5431 end;
  B5431:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 5445;
    D.Enter(55,D.Frame^);
    Exit;
  B5445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5420); goto B5420 end else begin D.Step(5455); goto B5455 end;
  B5455:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5458;
    D.Enter(46,D.Frame^);
    Exit;
  B5458:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(11)] := v1;
    D.ReturnFrame();
    Exit;
  B5461:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(11)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B5464, B5476, B5480, B5491, B5495, B5517, B5526, B5548, B5558, B5564, B5568;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      5464: goto B5464;
      5476: goto B5476;
      5480: goto B5480;
      5491: goto B5491;
      5495: goto B5495;
      5517: goto B5517;
      5526: goto B5526;
      5548: goto B5548;
      5558: goto B5558;
      5564: goto B5564;
      5568: goto B5568;
    else D.Trap('invalid continuation') end;
  B5464:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^-3)];
    v6 := Ord(v4 < v5);
    if v6=0 then begin D.Step(5480); goto B5480 end else begin D.Step(5476); goto B5476 end;
  B5476:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(5480); goto B5480 end;
  B5480:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^-6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^-2)];
    v6 := Ord(v4 < v5);
    if v6=0 then begin D.Step(5495); goto B5495 end else begin D.Step(5491); goto B5491 end;
  B5491:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(5495); goto B5495 end;
  B5495:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^-7)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^-3)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := LongInt(Int64(v12) - (v14));
    v16 := Ord(v9 > v15);
    if v16=0 then begin D.Step(5526); goto B5526 end else begin D.Step(5517); goto B5517 end;
  B5517:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(5526); goto B5526 end;
  B5526:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-6)];
    v3 := D.Words[D.Check(D.Frame^-5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^-2)];
    v11 := LongInt(Int64(v10) + (v10));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v11) - (v13));
    v15 := Ord(v9 > v14);
    if v15=0 then begin D.Step(5558); goto B5558 end else begin D.Step(5548); goto B5548 end;
  B5548:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(5558); goto B5558 end;
  B5558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(5568); goto B5568 end end else begin D.Step(5564); goto B5564 end;
  B5564:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    D.ResultWord(v3);
    begin D.Step(5568); goto B5568 end;
  B5568:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B5569, B5580, B5585, B5590, B5596, B5638, B5642, B5655, B5665, B5668, B5671;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      5569: goto B5569;
      5580: goto B5580;
      5585: goto B5585;
      5590: goto B5590;
      5596: goto B5596;
      5638: goto B5638;
      5642: goto B5642;
      5655: goto B5655;
      5665: goto B5665;
      5668: goto B5668;
      5671: goto B5671;
    else D.Trap('invalid continuation') end;
  B5569:
    D.SaveValues();
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Global(11)] := 0;
    PC := 5580;
    D.Enter(47,D.Frame^);
    Exit;
  B5580:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    D.Words[D.Global(9)] := 1;
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(5585); goto B5585 end;
  B5585:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5671); goto B5671 end else begin D.Step(5590); goto B5590 end;
  B5590:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    if v2=0 then begin D.Step(5655); goto B5655 end else begin D.Step(5596); goto B5596 end;
  B5596:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Reserve(7);
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v3)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.Words[D.Check(Int64(v3)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+15)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    D.Words[D.Check(Int64(v3)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+6)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Check(D.Frame^+9);
    v17 := D.Check(D.Frame^+10);
    v18 := D.Check(D.Frame^+12);
    v19 := D.Check(D.Frame^+13);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 5638;
    D.Enter(67,D.Frame^);
    Exit;
  B5638:
    D.Release(7);
    v1 := D.Argument();
    if v1=0 then begin D.Step(5655); goto B5655 end else begin D.Step(5642); goto B5642 end;
  B5642:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 5655;
    D.Enter(55,D.Frame^);
    Exit;
  B5655:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5585); goto B5585 end else begin D.Step(5665); goto B5665 end;
  B5665:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 5668;
    D.Enter(46,D.Frame^);
    Exit;
  B5668:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Global(11)] := v1;
    D.ReturnFrame();
    Exit;
  B5671:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Global(11)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B5674, B5680, B5685, B5688, B5691, B5696, B5699, B5704, B5707, B5763, B5765, B5776, B5779;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      5674: goto B5674;
      5680: goto B5680;
      5685: goto B5685;
      5688: goto B5688;
      5691: goto B5691;
      5696: goto B5696;
      5699: goto B5699;
      5704: goto B5704;
      5707: goto B5707;
      5763: goto B5763;
      5765: goto B5765;
      5776: goto B5776;
      5779: goto B5779;
    else D.Trap('invalid continuation') end;
  B5674:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(5685); goto B5685 end end else begin D.Step(5680); goto B5680 end;
  B5680:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(5685); goto B5685 end;
  B5685:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5691); goto B5691 end else begin D.Step(5688); goto B5688 end;
  B5688:
    D.Trap('TRAP 79');
    Exit;
  B5691:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(5699); goto B5699 end else begin D.Step(5696); goto B5696 end;
  B5696:
    D.Trap('TRAP 72');
    Exit;
  B5699:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5707); goto B5707 end else begin D.Step(5704); goto B5704 end;
  B5704:
    D.Words[D.Global(9)] := 1;
    D.ReturnFrame();
    Exit;
  B5707:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+22)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    D.Words[D.Check(Int64(v2)+21)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+21)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+22)];
    D.Words[D.Check(Int64(v6)+22)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v9)+21)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Global(12)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+22)];
    D.Words[D.Check(Int64(v11)+22)] := v13;
    v14 := D.Words[D.Global(12)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v14)+22)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+22)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v17)+21)] := v18;
    v19 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(12)] := v19;
    v20 := D.Words[D.Check(D.Frame^+4)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := D.Words[D.Check(Int64(v20)+17)];
    if v21=0 then begin D.Step(5776); goto B5776 end else begin D.Step(5763); goto B5763 end;
  B5763:
    PC := 5765;
    D.Enter(64,D.Frame^);
    Exit;
  B5765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5776;
    D.Enter(55,D.Frame^);
    Exit;
  B5776:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5779;
    D.Enter(48,D.Frame^);
    Exit;
  B5779:
    D.Words[D.Global(9)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B5782, B5790, B5795, B5798, B5801, B5806, B5809, B5817, B5818, B5826, B5833, B5835, B5868, B5873, B5878, B5883, B5934, B5941, B5944;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      5782: goto B5782;
      5790: goto B5790;
      5795: goto B5795;
      5798: goto B5798;
      5801: goto B5801;
      5806: goto B5806;
      5809: goto B5809;
      5817: goto B5817;
      5818: goto B5818;
      5826: goto B5826;
      5833: goto B5833;
      5835: goto B5835;
      5868: goto B5868;
      5873: goto B5873;
      5878: goto B5878;
      5883: goto B5883;
      5934: goto B5934;
      5941: goto B5941;
      5944: goto B5944;
    else D.Trap('invalid continuation') end;
  B5782:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(5795); goto B5795 end end else begin D.Step(5790); goto B5790 end;
  B5790:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(5795); goto B5795 end;
  B5795:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5801); goto B5801 end else begin D.Step(5798); goto B5798 end;
  B5798:
    D.Trap('TRAP 79');
    Exit;
  B5801:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(5809); goto B5809 end else begin D.Step(5806); goto B5806 end;
  B5806:
    D.Trap('TRAP 72');
    Exit;
  B5809:
    v1 := D.Words[D.Global(12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5818); goto B5818 end else begin D.Step(5817); goto B5817 end;
  B5817:
    D.ReturnFrame();
    Exit;
  B5818:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    if v2=0 then begin D.Step(5873); goto B5873 end else begin D.Step(5826); goto B5826 end;
  B5826:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+17)] := 0;
    PC := 5833;
    D.Enter(64,D.Frame^);
    Exit;
  B5833:
    PC := 5835;
    D.Enter(47,D.Frame^);
    Exit;
  B5835:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (3));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(Int64(v18)+4)];
    v20 := LongInt(Int64(v17) + (v19));
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v15);
    D.ResultWord(v20);
    PC := 5868;
    D.Enter(57,D.Frame^);
    Exit;
  B5868:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5873;
    D.Enter(46,D.Frame^);
    Exit;
  B5873:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5883); goto B5883 end else begin D.Step(5878); goto B5878 end;
  B5878:
    v1 := D.Words[D.Global(12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.Words[D.Global(12)] := v2;
    begin D.Step(5883); goto B5883 end;
  B5883:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+22)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    D.Words[D.Check(Int64(v2)+21)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+21)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+22)];
    D.Words[D.Check(Int64(v6)+22)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Global(12)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+22)];
    D.Words[D.Check(Int64(v9)+22)] := v11;
    v12 := D.Words[D.Global(12)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+22)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v14)+21)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+22)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v17)+21)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    if v19=0 then begin D.Step(5941); goto B5941 end else begin D.Step(5934); goto B5934 end;
  B5934:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+17)] := 1;
    PC := 5941;
    D.Enter(64,D.Frame^);
    Exit;
  B5941:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5944;
    D.Enter(48,D.Frame^);
    Exit;
  B5944:
    D.Words[D.Global(9)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B5947, B5956, B5961, B5964, B5967;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5947: goto B5947;
      5956: goto B5956;
      5961: goto B5961;
      5964: goto B5964;
      5967: goto B5967;
    else D.Trap('invalid continuation') end;
  B5947:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.ResultWord(0); begin D.Step(5961); goto B5961 end end else begin D.Step(5956); goto B5956 end;
  B5956:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(5961); goto B5961 end;
  B5961:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5967); goto B5967 end else begin D.Step(5964); goto B5964 end;
  B5964:
    D.Trap('TRAP 79');
    Exit;
  B5967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (3));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Global(9)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B5976, B5992, B5999, B6011, B6020, B6026, B6035, B6036, B6049;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5976: goto B5976;
      5992: goto B5992;
      5999: goto B5999;
      6011: goto B6011;
      6020: goto B6020;
      6026: goto B6026;
      6035: goto B6035;
      6036: goto B6036;
      6049: goto B6049;
    else D.Trap('invalid continuation') end;
  B5976:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Global(9)] := 1;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 <> 2147483520);
    if v8=0 then begin D.Step(6049); goto B6049 end else begin D.Step(5992); goto B5992 end;
  B5992:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+17)];
    if v3=0 then begin D.Step(6036); goto B6036 end else begin D.Step(5999); goto B5999 end;
  B5999:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (3));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v4 >= v6);
    if v7=0 then begin D.Step(6036); goto B6036 end else begin D.Step(6011); goto B6011 end;
  B6011:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 < v6);
    if v7=0 then begin D.Step(6036); goto B6036 end else begin D.Step(6020); goto B6020 end;
  B6020:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(6036); goto B6036 end else begin D.Step(6026); goto B6026 end;
  B6026:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 < v6);
    if v7=0 then begin D.Step(6036); goto B6036 end else begin D.Step(6035); goto B6035 end;
  B6035:
    D.ReturnFrame();
    Exit;
  B6036:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(12)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(5992); goto B5992 end else begin D.Step(6049); goto B6049 end;
  B6049:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(10)] := 143;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B6058, B6068, B6073, B6076, B6079, B6085, B6091, B6093, B6094;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      6058: goto B6058;
      6068: goto B6068;
      6073: goto B6073;
      6076: goto B6076;
      6079: goto B6079;
      6085: goto B6085;
      6091: goto B6091;
      6093: goto B6093;
      6094: goto B6094;
    else D.Trap('invalid continuation') end;
  B6058:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(6073); goto B6073 end end else begin D.Step(6068); goto B6068 end;
  B6068:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(6073); goto B6073 end;
  B6073:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6079); goto B6079 end else begin D.Step(6076); goto B6076 end;
  B6076:
    D.Trap('TRAP 79');
    Exit;
  B6079:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 6085;
    D.Invoke(D.Target(8),4);
    Exit;
  B6085:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6094); goto B6094 end else begin D.Step(6091); goto B6091 end;
  B6091:
    PC := 6093;
    D.Enter(42,D.Frame^);
    Exit;
  B6093:
    D.ReturnFrame();
    Exit;
  B6094:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (3));
    D.ForwardWords(v1,v3,14);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+19)];
    D.Words[D.Check(Int64(v4)+14)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+14)];
    D.Words[D.Check(Int64(v7)+19)] := v9;
    D.Words[D.Global(9)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B6119, B6129, B6134, B6137, B6140, B6150, B6156, B6173, B6175, B6176, B6218, B6229, B6241, B6252, B6257, B6261, B6267;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      6119: goto B6119;
      6129: goto B6129;
      6134: goto B6134;
      6137: goto B6137;
      6140: goto B6140;
      6150: goto B6150;
      6156: goto B6156;
      6173: goto B6173;
      6175: goto B6175;
      6176: goto B6176;
      6218: goto B6218;
      6229: goto B6229;
      6241: goto B6241;
      6252: goto B6252;
      6257: goto B6257;
      6261: goto B6261;
      6267: goto B6267;
    else D.Trap('invalid continuation') end;
  B6119:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(6134); goto B6134 end end else begin D.Step(6129); goto B6129 end;
  B6129:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(6134); goto B6134 end;
  B6134:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6140); goto B6140 end else begin D.Step(6137); goto B6137 end;
  B6137:
    D.Trap('TRAP 79');
    Exit;
  B6140:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+19)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(6156); goto B6156 end else begin D.Step(6150); goto B6150 end;
  B6150:
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(10)] := 133;
    D.ReturnFrame();
    Exit;
  B6156:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+14)];
    D.Words[D.Check(Int64(v1)+19)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (3));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(13)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(6176); goto B6176 end else begin D.Step(6173); goto B6173 end;
  B6173:
    PC := 6175;
    D.Enter(47,D.Frame^);
    Exit;
  B6175:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(6176); goto B6176 end;
  B6176:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+11)];
    D.Words[D.Check(Int64(v4)+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.Words[D.Check(Int64(v7)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+10)];
    D.Words[D.Check(Int64(v10)+10)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+7)];
    D.Words[D.Check(Int64(v13)+7)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+5)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+8)];
    D.Words[D.Check(Int64(v16)+8)] := v18;
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := D.Words[D.Check(Int64(v19)+2)];
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := D.Words[D.Check(Int64(v21)+5)];
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := D.Words[D.Check(Int64(v23)+6)];
    v25 := LongInt(Int64(v24) + (v24));
    v26 := LongInt(Int64(v22) - (v25));
    v27 := Ord(v20 < v26);
    if v27=0 then begin D.Step(6229); goto B6229 end else begin D.Step(6218); goto B6218 end;
  B6218:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v2) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(Int64(v1)+2)] := v7;
    begin D.Step(6229); goto B6229 end;
  B6229:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v4) - (v7));
    v9 := Ord(v2 < v8);
    if v9=0 then begin D.Step(6252); goto B6252 end else begin D.Step(6241); goto B6241 end;
  B6241:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v2) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(Int64(v1)+3)] := v7;
    begin D.Step(6252); goto B6252 end;
  B6252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6261); goto B6261 end else begin D.Step(6257); goto B6257 end;
  B6257:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 6261;
    D.Enter(46,D.Frame^);
    Exit;
  B6261:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 6267;
    D.Invoke(D.Target(8),5);
    Exit;
  B6267:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B6268, B6281, B6286, B6289, B6292, B6315, B6318, B6339, B6356, B6390, B6399, B6423, B6445, B6454, B6480, B6505, B6512, B6514, B6516, B6517, B6521, B6526, B6532, B6538, B6543, B6549, B6553, B6558, B6559, B6565, B6582, B6593, B6594, B6603, B6609, B6618, B6624, B6642;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      6268: goto B6268;
      6281: goto B6281;
      6286: goto B6286;
      6289: goto B6289;
      6292: goto B6292;
      6315: goto B6315;
      6318: goto B6318;
      6339: goto B6339;
      6356: goto B6356;
      6390: goto B6390;
      6399: goto B6399;
      6423: goto B6423;
      6445: goto B6445;
      6454: goto B6454;
      6480: goto B6480;
      6505: goto B6505;
      6512: goto B6512;
      6514: goto B6514;
      6516: goto B6516;
      6517: goto B6517;
      6521: goto B6521;
      6526: goto B6526;
      6532: goto B6532;
      6538: goto B6538;
      6543: goto B6543;
      6549: goto B6549;
      6553: goto B6553;
      6558: goto B6558;
      6559: goto B6559;
      6565: goto B6565;
      6582: goto B6582;
      6593: goto B6593;
      6594: goto B6594;
      6603: goto B6603;
      6609: goto B6609;
      6618: goto B6618;
      6624: goto B6624;
      6642: goto B6642;
    else D.Trap('invalid continuation') end;
  B6268:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+26;
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.ResultWord(0); begin D.Step(6286); goto B6286 end end else begin D.Step(6281); goto B6281 end;
  B6281:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(6286); goto B6286 end;
  B6286:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6292); goto B6292 end else begin D.Step(6289); goto B6289 end;
  B6289:
    D.Trap('TRAP 79');
    Exit;
  B6292:
    D.Words[D.Global(9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v3) - (v6));
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) - (1));
    v10 := Ord((v9>=0) and (v9<=1));
    D.ResultWord(v9);
    if v10=0 then begin D.Step(6356); goto B6356 end else begin D.Step(6315); goto B6315 end;
  B6315:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6318:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+10)] := v13;
    begin D.Step(6390); goto B6390 end;
  B6339:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+8)] := v8;
    D.Words[D.Check(D.Frame^+9)] := 1;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(6390); goto B6390 end;
  B6356:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := LongInt(Int64(v10) - (v12));
    D.Words[D.Check(D.Frame^+8)] := v13;
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := D.Words[D.Check(Int64(v16)+6)];
    v18 := LongInt(Int64(v15) + (v17));
    D.Words[D.Check(D.Frame^+9)] := v18;
    v19 := D.Words[D.Check(D.Frame^+12)];
    v20 := D.Words[D.Check(Int64(v19)+4)];
    v21 := D.Words[D.Check(D.Frame^+12)];
    v22 := D.Words[D.Check(Int64(v21)+6)];
    v23 := LongInt(Int64(v22) + (v22));
    v24 := LongInt(Int64(v20) - (v23));
    v25 := D.Words[D.Check(D.Frame^+12)];
    v26 := D.Words[D.Check(Int64(v25)+3)];
    v27 := LongInt(Int64(v24) - (v26));
    D.Words[D.Check(D.Frame^+10)] := v27;
    begin D.Step(6390); goto B6390 end;
  B6390:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(6454); goto B6454 end else begin D.Step(6399); goto B6399 end;
  B6399:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := D.Pool()+3;
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 6423;
    D.Invoke(D.Target(3),2);
    Exit;
  B6423:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(Int64(v7)+3)];
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+20)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 6445;
    D.Enter(65,D.Frame^);
    Exit;
  B6445:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6399); goto B6399 end else begin D.Step(6454); goto B6454 end;
  B6454:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Check(v2);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Cardinal(v7) shl (2 and 31));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Pool()+3;
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 6480;
    D.Invoke(D.Target(3),2);
    Exit;
  B6480:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Check(v2);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Cardinal(v7) shl (2 and 31));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := D.Words[D.Check(Int64(v11)+3)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+20)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v17);
    PC := 6505;
    D.Enter(65,D.Frame^);
    Exit;
  B6505:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6514); goto B6514 end end else begin D.Step(6512); goto B6512 end;
  B6512:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    begin D.Step(6514); goto B6514 end;
  B6514:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6517); goto B6517 end else begin D.Step(6516); goto B6516 end;
  B6516:
    D.ReturnFrame();
    Exit;
  B6517:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6559); goto B6559 end else begin D.Step(6521); goto B6521 end;
  B6521:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6559); goto B6559 end else begin D.Step(6526); goto B6526 end;
  B6526:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6559); goto B6559 end else begin D.Step(6532); goto B6532 end;
  B6532:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6559); goto B6559 end else begin D.Step(6538); goto B6538 end;
  B6538:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6559); goto B6559 end else begin D.Step(6543); goto B6543 end;
  B6543:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.ResultWord(v2);
    PC := 6549;
    D.Enter(49,D.Frame^);
    Exit;
  B6549:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6553;
    D.Invoke(D.Target(1),12);
    Exit;
  B6553:
    v1 := D.ExternalWord(D.Target(1),2);
    if v1=0 then begin D.Step(6559); goto B6559 end else begin D.Step(6558); goto B6558 end;
  B6558:
    D.ReturnFrame();
    Exit;
  B6559:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    if v2=0 then begin D.Step(6594); goto B6594 end else begin D.Step(6565); goto B6565 end;
  B6565:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v4) - (v7));
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := LongInt(Int64(v11) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 6582;
    D.Enter(56,D.Frame^);
    Exit;
  B6582:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 6593;
    D.Enter(56,D.Frame^);
    Exit;
  B6593:
    D.ReturnFrame();
    Exit;
  B6594:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(6609); goto B6609 end else begin D.Step(6603); goto B6603 end;
  B6603:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(6609); goto B6609 end;
  B6609:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(6624); goto B6624 end else begin D.Step(6618); goto B6618 end;
  B6618:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    begin D.Step(6624); goto B6624 end;
  B6624:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v6) - (v9));
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := LongInt(Int64(v13) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v10);
    D.ResultWord(v14);
    PC := 6642;
    D.Enter(55,D.Frame^);
    Exit;
  B6642:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B6643, B6656, B6661, B6664, B6667, B6682, B6685, B6695, B6708, B6726, B6752, B6777, B6784, B6786, B6788, B6789, B6793, B6798, B6804, B6810, B6815, B6821, B6825, B6830, B6831, B6837, B6848, B6849, B6860;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      6643: goto B6643;
      6656: goto B6656;
      6661: goto B6661;
      6664: goto B6664;
      6667: goto B6667;
      6682: goto B6682;
      6685: goto B6685;
      6695: goto B6695;
      6708: goto B6708;
      6726: goto B6726;
      6752: goto B6752;
      6777: goto B6777;
      6784: goto B6784;
      6786: goto B6786;
      6788: goto B6788;
      6789: goto B6789;
      6793: goto B6793;
      6798: goto B6798;
      6804: goto B6804;
      6810: goto B6810;
      6815: goto B6815;
      6821: goto B6821;
      6825: goto B6825;
      6830: goto B6830;
      6831: goto B6831;
      6837: goto B6837;
      6848: goto B6848;
      6849: goto B6849;
      6860: goto B6860;
    else D.Trap('invalid continuation') end;
  B6643:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+28;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.ResultWord(0); begin D.Step(6661); goto B6661 end end else begin D.Step(6656); goto B6656 end;
  B6656:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(6661); goto B6661 end;
  B6661:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6667); goto B6667 end else begin D.Step(6664); goto B6664 end;
  B6664:
    D.Trap('TRAP 79');
    Exit;
  B6667:
    D.Words[D.Global(9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord((v4>=0) and (v4<=1));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(6708); goto B6708 end else begin D.Step(6682); goto B6682 end;
  B6682:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6685:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(6726); goto B6726 end;
  B6695:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v4) - (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    begin D.Step(6726); goto B6726 end;
  B6708:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(v8) - (v11));
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := LongInt(Int64(v12) - (v14));
    D.Words[D.Check(D.Frame^+7)] := v15;
    begin D.Step(6726); goto B6726 end;
  B6726:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Check(v2);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Cardinal(v7) shl (2 and 31));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Pool()+3;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 6752;
    D.Invoke(D.Target(3),2);
    Exit;
  B6752:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Check(v2);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Cardinal(v7) shl (2 and 31));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := D.Words[D.Check(Int64(v11)+3)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+20)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v17);
    PC := 6777;
    D.Enter(65,D.Frame^);
    Exit;
  B6777:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6786); goto B6786 end end else begin D.Step(6784); goto B6784 end;
  B6784:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    begin D.Step(6786); goto B6786 end;
  B6786:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6789); goto B6789 end else begin D.Step(6788); goto B6788 end;
  B6788:
    D.ReturnFrame();
    Exit;
  B6789:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6831); goto B6831 end else begin D.Step(6793); goto B6793 end;
  B6793:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6831); goto B6831 end else begin D.Step(6798); goto B6798 end;
  B6798:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6831); goto B6831 end else begin D.Step(6804); goto B6804 end;
  B6804:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6831); goto B6831 end else begin D.Step(6810); goto B6810 end;
  B6810:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6831); goto B6831 end else begin D.Step(6815); goto B6815 end;
  B6815:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.ResultWord(v2);
    PC := 6821;
    D.Enter(49,D.Frame^);
    Exit;
  B6821:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6825;
    D.Invoke(D.Target(1),13);
    Exit;
  B6825:
    v1 := D.ExternalWord(D.Target(1),2);
    if v1=0 then begin D.Step(6831); goto B6831 end else begin D.Step(6830); goto B6830 end;
  B6830:
    D.ReturnFrame();
    Exit;
  B6831:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    if v2=0 then begin D.Step(6849); goto B6849 end else begin D.Step(6837); goto B6837 end;
  B6837:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 6848;
    D.Enter(56,D.Frame^);
    Exit;
  B6848:
    D.ReturnFrame();
    Exit;
  B6849:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 6860;
    D.Enter(55,D.Frame^);
    Exit;
  B6860:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B6861, B6884, B6894, B6918, B7001, B7014, B7044, B7072, B7081;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49: LongInt;
  begin
    case PC of
      6861: goto B6861;
      6884: goto B6884;
      6894: goto B6894;
      6918: goto B6918;
      7001: goto B7001;
      7014: goto B7014;
      7044: goto B7044;
      7072: goto B7072;
      7081: goto B7081;
    else D.Trap('invalid continuation') end;
  B6861:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (3));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := LongInt(Int64(v12) + (v12));
    v14 := LongInt(Int64(v10) - (v13));
    v15 := Ord(v8 >= v14);
    if v15=0 then begin D.Step(6894); goto B6894 end else begin D.Step(6884); goto B6884 end;
  B6884:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+4)] := v8;
    begin D.Step(6894); goto B6894 end;
  B6894:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(D.Frame^+9)] := v10;
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v11) + (v12));
    D.Words[D.Check(D.Frame^+11)] := v13;
    v14 := Ord(v10 >= v13);
    if v14=0 then begin D.Step(7001); goto B7001 end else begin D.Step(6918); goto B6918 end;
  B6918:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v12) - (v13));
    v15 := D.Check(v11);
    if (v14<0) or (v14>D.Words[D.Check(v15+1)]) then D.Trap('dynamic array range');
    v16 := D.Words[v15];
    v17 := LongInt(Cardinal(v14) shl (2 and 31));
    v18 := LongInt(Int64(v16) + (v17));
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := D.Words[D.Check(Int64(v18)+1)];
    D.Store(v20);
    v21 := D.Take();
    if (v21<0) or (v21>v9) then D.Trap('range');
    v22 := LongInt(Int64(v21) + (4));
    v23 := SarLongInt(v22,2 and 31);
    D.ForwardWords(v8,v19,v23);
    v24 := D.Words[D.Check(D.Frame^+6)];
    if v24=$7FFFFF80 then D.Trap('NIL');
    v25 := LongInt(Int64(v24) + (1));
    v26 := D.Words[D.Check(D.Frame^+7)];
    v27 := D.Check(v25);
    if (v26<0) or (v26>D.Words[D.Check(v27+1)]) then D.Trap('dynamic array range');
    v28 := D.Words[v27];
    v29 := LongInt(Cardinal(v26) shl (2 and 31));
    v30 := LongInt(Int64(v28) + (v29));
    v31 := D.Words[D.Check(Int64(v30)+2)];
    v32 := D.Words[D.Check(Int64(v30)+3)];
    v33 := D.Words[D.Check(D.Frame^+6)];
    if v33=$7FFFFF80 then D.Trap('NIL');
    v34 := LongInt(Int64(v33) + (1));
    v35 := D.Words[D.Check(D.Frame^+7)];
    v36 := D.Words[D.Check(D.Frame^+4)];
    v37 := LongInt(Int64(v35) - (v36));
    v38 := D.Check(v34);
    if (v37<0) or (v37>D.Words[D.Check(v38+1)]) then D.Trap('dynamic array range');
    v39 := D.Words[v38];
    v40 := LongInt(Cardinal(v37) shl (2 and 31));
    v41 := LongInt(Int64(v39) + (v40));
    v42 := D.Words[D.Check(Int64(v41)+2)];
    v43 := D.Words[D.Check(Int64(v41)+3)];
    D.Store(v43);
    v44 := D.Take();
    if (v32<v44) or (v32>v44) then D.Trap('range');
    v45 := LongInt(Int64(v32) + (1));
    D.ForwardWords(v31,v42,v45);
    v46 := D.Words[D.Check(D.Frame^+7)];
    v47 := LongInt(Int64(v46) - (1));
    D.Words[D.Check(D.Frame^+7)] := v47;
    v48 := D.Words[D.Check(D.Frame^+11)];
    v49 := Ord(v47 < v48);
    if v49=0 then begin D.Step(6918); goto B6918 end else begin D.Step(7001); goto B7001 end;
  B7001:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(7081); goto B7081 end else begin D.Step(7014); goto B7014 end;
  B7014:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := D.Pool()+3;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(Int64(v14)+4)];
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(Int64(v16)+6)];
    v18 := LongInt(Int64(v17) + (v17));
    v19 := LongInt(Int64(v15) - (v18));
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v19);
    PC := 7044;
    D.Invoke(D.Target(3),2);
    Exit;
  B7044:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(Int64(v7)+3)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := LongInt(Int64(v15) + (v15));
    v17 := LongInt(Int64(v13) - (v16));
    v18 := D.Words[D.Check(D.Frame^+6)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+20)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v17);
    D.ResultWord(v19);
    PC := 7072;
    D.Enter(65,D.Frame^);
    Exit;
  B7072:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7014); goto B7014 end else begin D.Step(7081); goto B7081 end;
  B7081:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B7082, B7091, B7096, B7099, B7102, B7113, B7114, B7119, B7121, B7122, B7136, B7146, B7150, B7156, B7163, B7165, B7167, B7168, B7172, B7177, B7183, B7189, B7194, B7196, B7203, B7207, B7210, B7211, B7215, B7221, B7227, B7229, B7248, B7252, B7264, B7268, B7280, B7281, B7308;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      7082: goto B7082;
      7091: goto B7091;
      7096: goto B7096;
      7099: goto B7099;
      7102: goto B7102;
      7113: goto B7113;
      7114: goto B7114;
      7119: goto B7119;
      7121: goto B7121;
      7122: goto B7122;
      7136: goto B7136;
      7146: goto B7146;
      7150: goto B7150;
      7156: goto B7156;
      7163: goto B7163;
      7165: goto B7165;
      7167: goto B7167;
      7168: goto B7168;
      7172: goto B7172;
      7177: goto B7177;
      7183: goto B7183;
      7189: goto B7189;
      7194: goto B7194;
      7196: goto B7196;
      7203: goto B7203;
      7207: goto B7207;
      7210: goto B7210;
      7211: goto B7211;
      7215: goto B7215;
      7221: goto B7221;
      7227: goto B7227;
      7229: goto B7229;
      7248: goto B7248;
      7252: goto B7252;
      7264: goto B7264;
      7268: goto B7268;
      7280: goto B7280;
      7281: goto B7281;
      7308: goto B7308;
    else D.Trap('invalid continuation') end;
  B7082:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.ResultWord(0); begin D.Step(7096); goto B7096 end end else begin D.Step(7091); goto B7091 end;
  B7091:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(7096); goto B7096 end;
  B7096:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7102); goto B7102 end else begin D.Step(7099); goto B7099 end;
  B7099:
    D.Trap('TRAP 79');
    Exit;
  B7102:
    D.Words[D.Global(9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(7114); goto B7114 end else begin D.Step(7113); goto B7113 end;
  B7113:
    D.ReturnFrame();
    Exit;
  B7114:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(7122); goto B7122 end else begin D.Step(7119); goto B7119 end;
  B7119:
    PC := 7121;
    D.Enter(43,D.Frame^);
    Exit;
  B7121:
    D.ReturnFrame();
    Exit;
  B7122:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v6) - (v9));
    v11 := Ord(v4 >= v10);
    if v11=0 then begin D.Step(7150); goto B7150 end else begin D.Step(7136); goto B7136 end;
  B7136:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 7146;
    D.Enter(25,D.Frame^);
    Exit;
  B7146:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    D.ReturnFrame();
    Exit;
  B7150:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7156;
    D.Enter(68,D.Frame^);
    Exit;
  B7156:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7165); goto B7165 end end else begin D.Step(7163); goto B7163 end;
  B7163:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    begin D.Step(7165); goto B7165 end;
  B7165:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7168); goto B7168 end else begin D.Step(7167); goto B7167 end;
  B7167:
    D.ReturnFrame();
    Exit;
  B7168:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7211); goto B7211 end else begin D.Step(7172); goto B7172 end;
  B7172:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(7211); goto B7211 end else begin D.Step(7177); goto B7177 end;
  B7177:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(7211); goto B7211 end else begin D.Step(7183); goto B7183 end;
  B7183:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(7211); goto B7211 end else begin D.Step(7189); goto B7189 end;
  B7189:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7211); goto B7211 end else begin D.Step(7194); goto B7194 end;
  B7194:
    PC := 7196;
    D.Enter(47,D.Frame^);
    Exit;
  B7196:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+20)];
    D.ResultWord(v3);
    PC := 7203;
    D.Enter(49,D.Frame^);
    Exit;
  B7203:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7207;
    D.Invoke(D.Target(1),24);
    Exit;
  B7207:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7210;
    D.Enter(46,D.Frame^);
    Exit;
  B7210:
    D.ReturnFrame();
    Exit;
  B7211:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7281); goto B7281 end else begin D.Step(7215); goto B7215 end;
  B7215:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    if v2=0 then begin D.Step(7281); goto B7281 end else begin D.Step(7221); goto B7221 end;
  B7221:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.ResultWord(v2);
    PC := 7227;
    D.Enter(49,D.Frame^);
    Exit;
  B7227:
    PC := 7229;
    D.Enter(47,D.Frame^);
    Exit;
  B7229:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v6) - (v9));
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) - (1));
    v13 := LongInt(Int64(v10) - (v12));
    D.ResultWord(v13);
    D.ResultWord(0);
    PC := 7248;
    D.Invoke(D.Target(1),8);
    Exit;
  B7248:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7252;
    D.Invoke(D.Target(1),26);
    Exit;
  B7252:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v5) + (v7));
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 7264;
    D.Invoke(D.Target(1),8);
    Exit;
  B7264:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7268;
    D.Invoke(D.Target(1),24);
    Exit;
  B7268:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 7280;
    D.Enter(55,D.Frame^);
    Exit;
  B7280:
    D.ReturnFrame();
    Exit;
  B7281:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := LongInt(Int64(v12) + (v12));
    v14 := LongInt(Int64(v10) - (v13));
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(Int64(v17)+6)];
    v19 := LongInt(Int64(v18) + (v18));
    v20 := LongInt(Int64(v16) - (v19));
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(Int64(v21)+2)];
    v23 := LongInt(Int64(v20) - (v22));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v14);
    D.ResultWord(v23);
    PC := 7308;
    D.Enter(55,D.Frame^);
    Exit;
  B7308:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B7309, B7332, B7342, B7366, B7449, B7462, B7492, B7520, B7529;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49: LongInt;
  begin
    case PC of
      7309: goto B7309;
      7332: goto B7332;
      7342: goto B7342;
      7366: goto B7366;
      7449: goto B7449;
      7462: goto B7462;
      7492: goto B7492;
      7520: goto B7520;
      7529: goto B7529;
    else D.Trap('invalid continuation') end;
  B7309:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (3));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := LongInt(Int64(v12) + (v12));
    v14 := LongInt(Int64(v10) - (v13));
    v15 := Ord(v8 >= v14);
    if v15=0 then begin D.Step(7342); goto B7342 end else begin D.Step(7332); goto B7332 end;
  B7332:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+4)] := v8;
    begin D.Step(7342); goto B7342 end;
  B7342:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v12) - (v13));
    D.Words[D.Check(D.Frame^+11)] := v14;
    v15 := Ord(v11 <= v14);
    if v15=0 then begin D.Step(7449); goto B7449 end else begin D.Step(7366); goto B7366 end;
  B7366:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Check(v11);
    if (v14<0) or (v14>D.Words[D.Check(v15+1)]) then D.Trap('dynamic array range');
    v16 := D.Words[v15];
    v17 := LongInt(Cardinal(v14) shl (2 and 31));
    v18 := LongInt(Int64(v16) + (v17));
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := D.Words[D.Check(Int64(v18)+1)];
    D.Store(v20);
    v21 := D.Take();
    if (v21<0) or (v21>v9) then D.Trap('range');
    v22 := LongInt(Int64(v21) + (4));
    v23 := SarLongInt(v22,2 and 31);
    D.ForwardWords(v8,v19,v23);
    v24 := D.Words[D.Check(D.Frame^+6)];
    if v24=$7FFFFF80 then D.Trap('NIL');
    v25 := LongInt(Int64(v24) + (1));
    v26 := D.Words[D.Check(D.Frame^+7)];
    v27 := D.Check(v25);
    if (v26<0) or (v26>D.Words[D.Check(v27+1)]) then D.Trap('dynamic array range');
    v28 := D.Words[v27];
    v29 := LongInt(Cardinal(v26) shl (2 and 31));
    v30 := LongInt(Int64(v28) + (v29));
    v31 := D.Words[D.Check(Int64(v30)+2)];
    v32 := D.Words[D.Check(Int64(v30)+3)];
    v33 := D.Words[D.Check(D.Frame^+6)];
    if v33=$7FFFFF80 then D.Trap('NIL');
    v34 := LongInt(Int64(v33) + (1));
    v35 := D.Words[D.Check(D.Frame^+7)];
    v36 := D.Words[D.Check(D.Frame^+4)];
    v37 := LongInt(Int64(v35) + (v36));
    v38 := D.Check(v34);
    if (v37<0) or (v37>D.Words[D.Check(v38+1)]) then D.Trap('dynamic array range');
    v39 := D.Words[v38];
    v40 := LongInt(Cardinal(v37) shl (2 and 31));
    v41 := LongInt(Int64(v39) + (v40));
    v42 := D.Words[D.Check(Int64(v41)+2)];
    v43 := D.Words[D.Check(Int64(v41)+3)];
    D.Store(v43);
    v44 := D.Take();
    if (v32<v44) or (v32>v44) then D.Trap('range');
    v45 := LongInt(Int64(v32) + (1));
    D.ForwardWords(v31,v42,v45);
    v46 := D.Words[D.Check(D.Frame^+7)];
    v47 := LongInt(Int64(v46) + (1));
    D.Words[D.Check(D.Frame^+7)] := v47;
    v48 := D.Words[D.Check(D.Frame^+11)];
    v49 := Ord(v47 > v48);
    if v49=0 then begin D.Step(7366); goto B7366 end else begin D.Step(7449); goto B7449 end;
  B7449:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := Ord(v4 <= v5);
    if v6=0 then begin D.Step(7529); goto B7529 end else begin D.Step(7462); goto B7462 end;
  B7462:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := D.Pool()+3;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(Int64(v14)+4)];
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(Int64(v16)+6)];
    v18 := LongInt(Int64(v17) + (v17));
    v19 := LongInt(Int64(v15) - (v18));
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v19);
    PC := 7492;
    D.Invoke(D.Target(3),2);
    Exit;
  B7492:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(Int64(v7)+3)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := LongInt(Int64(v15) + (v15));
    v17 := LongInt(Int64(v13) - (v16));
    v18 := D.Words[D.Check(D.Frame^+6)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+20)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v17);
    D.ResultWord(v19);
    PC := 7520;
    D.Enter(65,D.Frame^);
    Exit;
  B7520:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7462); goto B7462 end else begin D.Step(7529); goto B7529 end;
  B7529:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B7530, B7539, B7544, B7547, B7550, B7561, B7562, B7567, B7569, B7570, B7584, B7594, B7598, B7604, B7611, B7613, B7615, B7616, B7620, B7625, B7631, B7637, B7642, B7648, B7650, B7663, B7667, B7670, B7671, B7675, B7681, B7687, B7689, B7702, B7706, B7724, B7728, B7746, B7747, B7774;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      7530: goto B7530;
      7539: goto B7539;
      7544: goto B7544;
      7547: goto B7547;
      7550: goto B7550;
      7561: goto B7561;
      7562: goto B7562;
      7567: goto B7567;
      7569: goto B7569;
      7570: goto B7570;
      7584: goto B7584;
      7594: goto B7594;
      7598: goto B7598;
      7604: goto B7604;
      7611: goto B7611;
      7613: goto B7613;
      7615: goto B7615;
      7616: goto B7616;
      7620: goto B7620;
      7625: goto B7625;
      7631: goto B7631;
      7637: goto B7637;
      7642: goto B7642;
      7648: goto B7648;
      7650: goto B7650;
      7663: goto B7663;
      7667: goto B7667;
      7670: goto B7670;
      7671: goto B7671;
      7675: goto B7675;
      7681: goto B7681;
      7687: goto B7687;
      7689: goto B7689;
      7702: goto B7702;
      7706: goto B7706;
      7724: goto B7724;
      7728: goto B7728;
      7746: goto B7746;
      7747: goto B7747;
      7774: goto B7774;
    else D.Trap('invalid continuation') end;
  B7530:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.ResultWord(0); begin D.Step(7544); goto B7544 end end else begin D.Step(7539); goto B7539 end;
  B7539:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(7544); goto B7544 end;
  B7544:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7550); goto B7550 end else begin D.Step(7547); goto B7547 end;
  B7547:
    D.Trap('TRAP 79');
    Exit;
  B7550:
    D.Words[D.Global(9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(7562); goto B7562 end else begin D.Step(7561); goto B7561 end;
  B7561:
    D.ReturnFrame();
    Exit;
  B7562:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(7570); goto B7570 end else begin D.Step(7567); goto B7567 end;
  B7567:
    PC := 7569;
    D.Enter(43,D.Frame^);
    Exit;
  B7569:
    D.ReturnFrame();
    Exit;
  B7570:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v6) - (v9));
    v11 := Ord(v4 >= v10);
    if v11=0 then begin D.Step(7598); goto B7598 end else begin D.Step(7584); goto B7584 end;
  B7584:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 7594;
    D.Enter(25,D.Frame^);
    Exit;
  B7594:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    D.ReturnFrame();
    Exit;
  B7598:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7604;
    D.Enter(69,D.Frame^);
    Exit;
  B7604:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7613); goto B7613 end end else begin D.Step(7611); goto B7611 end;
  B7611:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    begin D.Step(7613); goto B7613 end;
  B7613:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7616); goto B7616 end else begin D.Step(7615); goto B7615 end;
  B7615:
    D.ReturnFrame();
    Exit;
  B7616:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7671); goto B7671 end else begin D.Step(7620); goto B7620 end;
  B7620:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(7671); goto B7671 end else begin D.Step(7625); goto B7625 end;
  B7625:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(7671); goto B7671 end else begin D.Step(7631); goto B7631 end;
  B7631:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(7671); goto B7671 end else begin D.Step(7637); goto B7637 end;
  B7637:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7671); goto B7671 end else begin D.Step(7642); goto B7642 end;
  B7642:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.ResultWord(v2);
    PC := 7648;
    D.Enter(49,D.Frame^);
    Exit;
  B7648:
    PC := 7650;
    D.Enter(47,D.Frame^);
    Exit;
  B7650:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) + (v8));
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 7663;
    D.Invoke(D.Target(1),8);
    Exit;
  B7663:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7667;
    D.Invoke(D.Target(1),26);
    Exit;
  B7667:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7670;
    D.Enter(46,D.Frame^);
    Exit;
  B7670:
    D.ReturnFrame();
    Exit;
  B7671:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7747); goto B7747 end else begin D.Step(7675); goto B7675 end;
  B7675:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    if v2=0 then begin D.Step(7747); goto B7747 end else begin D.Step(7681); goto B7681 end;
  B7681:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.ResultWord(v2);
    PC := 7687;
    D.Enter(49,D.Frame^);
    Exit;
  B7687:
    PC := 7689;
    D.Enter(47,D.Frame^);
    Exit;
  B7689:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) + (v8));
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 7702;
    D.Invoke(D.Target(1),8);
    Exit;
  B7702:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7706;
    D.Invoke(D.Target(1),26);
    Exit;
  B7706:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v7) + (v7));
    v9 := LongInt(Int64(v5) - (v8));
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := LongInt(Int64(v9) - (v11));
    D.ResultWord(v12);
    D.ResultWord(0);
    PC := 7724;
    D.Invoke(D.Target(1),8);
    Exit;
  B7724:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7728;
    D.Invoke(D.Target(1),24);
    Exit;
  B7728:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v3) - (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) - (1));
    v10 := LongInt(Int64(v7) - (v9));
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v10);
    D.ResultWord(0);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 7746;
    D.Enter(55,D.Frame^);
    Exit;
  B7746:
    D.ReturnFrame();
    Exit;
  B7747:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := LongInt(Int64(v12) + (v12));
    v14 := LongInt(Int64(v10) - (v13));
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(Int64(v17)+6)];
    v19 := LongInt(Int64(v18) + (v18));
    v20 := LongInt(Int64(v16) - (v19));
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := D.Words[D.Check(Int64(v21)+2)];
    v23 := LongInt(Int64(v20) - (v22));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v14);
    D.ResultWord(v23);
    PC := 7774;
    D.Enter(55,D.Frame^);
    Exit;
  B7774:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B7775, B7784, B7789, B7792, B7795, B7802, B7803, B7824, B7828, B7829, B7867, B7885, B7915, B7922, B7924, B7926, B7927, B7931, B7936, B7942, B7948, B7953, B7959, B7961, B7981, B7985, B7988, B7989, B7993, B7999, B8004, B8008, B8010, B8016, B8018, B8038, B8042, B8046, B8067, B8071, B8081, B8086, B8103, B8106, B8107, B8125;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31: LongInt;
  begin
    case PC of
      7775: goto B7775;
      7784: goto B7784;
      7789: goto B7789;
      7792: goto B7792;
      7795: goto B7795;
      7802: goto B7802;
      7803: goto B7803;
      7824: goto B7824;
      7828: goto B7828;
      7829: goto B7829;
      7867: goto B7867;
      7885: goto B7885;
      7915: goto B7915;
      7922: goto B7922;
      7924: goto B7924;
      7926: goto B7926;
      7927: goto B7927;
      7931: goto B7931;
      7936: goto B7936;
      7942: goto B7942;
      7948: goto B7948;
      7953: goto B7953;
      7959: goto B7959;
      7961: goto B7961;
      7981: goto B7981;
      7985: goto B7985;
      7988: goto B7988;
      7989: goto B7989;
      7993: goto B7993;
      7999: goto B7999;
      8004: goto B8004;
      8008: goto B8008;
      8010: goto B8010;
      8016: goto B8016;
      8018: goto B8018;
      8038: goto B8038;
      8042: goto B8042;
      8046: goto B8046;
      8067: goto B8067;
      8071: goto B8071;
      8081: goto B8081;
      8086: goto B8086;
      8103: goto B8103;
      8106: goto B8106;
      8107: goto B8107;
      8125: goto B8125;
    else D.Trap('invalid continuation') end;
  B7775:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.ResultWord(0); begin D.Step(7789); goto B7789 end end else begin D.Step(7784); goto B7784 end;
  B7784:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(7789); goto B7789 end;
  B7789:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7795); goto B7795 end else begin D.Step(7792); goto B7792 end;
  B7792:
    D.Trap('TRAP 79');
    Exit;
  B7795:
    D.Words[D.Global(9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(7803); goto B7803 end else begin D.Step(7802); goto B7802 end;
  B7802:
    D.ReturnFrame();
    Exit;
  B7803:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v3) - (v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := Ord(v11 >= v12);
    if v13=0 then begin D.Step(7829); goto B7829 end else begin D.Step(7824); goto B7824 end;
  B7824:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 7828;
    D.Enter(26,D.Frame^);
    Exit;
  B7828:
    D.ReturnFrame();
    Exit;
  B7829:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Check(v2);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Cardinal(v7) shl (2 and 31));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := D.Words[D.Check(Int64(v19)+3)];
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := D.Words[D.Check(Int64(v21)+6)];
    v23 := LongInt(Int64(v20) + (v22));
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := LongInt(Int64(v23) + (v24));
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := D.Words[D.Check(D.Frame^+9)];
    v28 := D.Words[D.Check(Int64(v27)+3)];
    v29 := LongInt(Int64(v26) - (v28));
    v30 := D.Words[D.Check(D.Frame^+4)];
    v31 := LongInt(Int64(v29) - (v30));
    D.ResultWord(v12);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v25);
    D.ResultWord(v31);
    PC := 7867;
    D.Invoke(D.Target(3),2);
    Exit;
  B7867:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Pool()+3;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(v9);
    PC := 7885;
    D.Invoke(D.Target(3),2);
    Exit;
  B7885:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Check(v2);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Cardinal(v7) shl (2 and 31));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := D.Words[D.Check(Int64(v11)+3)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := LongInt(Int64(v14) - (v15));
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(Int64(v17)+6)];
    v19 := LongInt(Int64(v16) + (v18));
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(D.Frame^+5)];
    if v21=$7FFFFF80 then D.Trap('NIL');
    v22 := D.Words[D.Check(Int64(v21)+20)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v22);
    PC := 7915;
    D.Enter(65,D.Frame^);
    Exit;
  B7915:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7924); goto B7924 end end else begin D.Step(7922); goto B7922 end;
  B7922:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    begin D.Step(7924); goto B7924 end;
  B7924:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7927); goto B7927 end else begin D.Step(7926); goto B7926 end;
  B7926:
    D.ReturnFrame();
    Exit;
  B7927:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7989); goto B7989 end else begin D.Step(7931); goto B7931 end;
  B7931:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(7989); goto B7989 end else begin D.Step(7936); goto B7936 end;
  B7936:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(7989); goto B7989 end else begin D.Step(7942); goto B7942 end;
  B7942:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(7989); goto B7989 end else begin D.Step(7948); goto B7948 end;
  B7948:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7989); goto B7989 end else begin D.Step(7953); goto B7953 end;
  B7953:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.ResultWord(v2);
    PC := 7959;
    D.Enter(49,D.Frame^);
    Exit;
  B7959:
    PC := 7961;
    D.Enter(47,D.Frame^);
    Exit;
  B7961:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    v17 := LongInt(Int64(v14) + (v16));
    D.ResultWord(v9);
    D.ResultWord(v17);
    PC := 7981;
    D.Invoke(D.Target(1),8);
    Exit;
  B7981:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7985;
    D.Invoke(D.Target(1),25);
    Exit;
  B7985:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 7988;
    D.Enter(46,D.Frame^);
    Exit;
  B7988:
    D.ReturnFrame();
    Exit;
  B7989:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8107); goto B8107 end else begin D.Step(7993); goto B7993 end;
  B7993:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8008); goto B8008 end end else begin D.Step(7999); goto B7999 end;
  B7999:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(8107); goto B8107 end else begin D.Step(8004); goto B8004 end;
  B8004:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(8008); goto B8008 end;
  B8008:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8107); goto B8107 end else begin D.Step(8010); goto B8010 end;
  B8010:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.ResultWord(v2);
    PC := 8016;
    D.Enter(49,D.Frame^);
    Exit;
  B8016:
    PC := 8018;
    D.Enter(47,D.Frame^);
    Exit;
  B8018:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    v17 := LongInt(Int64(v14) + (v16));
    D.ResultWord(v9);
    D.ResultWord(v17);
    PC := 8038;
    D.Invoke(D.Target(1),8);
    Exit;
  B8038:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8042;
    D.Invoke(D.Target(1),25);
    Exit;
  B8042:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(8071); goto B8071 end else begin D.Step(8046); goto B8046 end;
  B8046:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := LongInt(Int64(v13) - (v15));
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := LongInt(Int64(v16) - (v17));
    D.ResultWord(v8);
    D.ResultWord(v18);
    PC := 8067;
    D.Invoke(D.Target(1),8);
    Exit;
  B8067:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8071;
    D.Invoke(D.Target(1),23);
    Exit;
  B8071:
    v1 := D.ExternalWord(D.Target(1),5);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 92);
    if v3=0 then begin D.Step(8103); goto B8103 end else begin D.Step(8081); goto B8081 end;
  B8081:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(8103); goto B8103 end else begin D.Step(8086); goto B8086 end;
  B8086:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v11) - (v12));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v13);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 8103;
    D.Enter(55,D.Frame^);
    Exit;
  B8103:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 8106;
    D.Enter(46,D.Frame^);
    Exit;
  B8106:
    D.ReturnFrame();
    Exit;
  B8107:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := LongInt(Int64(v12) - (v14));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v15);
    D.ResultWord(1);
    PC := 8125;
    D.Enter(55,D.Frame^);
    Exit;
  B8125:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B8126, B8139, B8144, B8147, B8150, B8157, B8158, B8179, B8183, B8184, B8214, B8231, B8246, B8275, B8282, B8284, B8286, B8287, B8291, B8296, B8302, B8308, B8313, B8319, B8321, B8341, B8345, B8355, B8360, B8371, B8374, B8375, B8379, B8385, B8390, B8394, B8396, B8402, B8404, B8410, B8429, B8433, B8443, B8448, B8459, B8461, B8482, B8486, B8505, B8509, B8519, B8524, B8541, B8544, B8545, B8563;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      8126: goto B8126;
      8139: goto B8139;
      8144: goto B8144;
      8147: goto B8147;
      8150: goto B8150;
      8157: goto B8157;
      8158: goto B8158;
      8179: goto B8179;
      8183: goto B8183;
      8184: goto B8184;
      8214: goto B8214;
      8231: goto B8231;
      8246: goto B8246;
      8275: goto B8275;
      8282: goto B8282;
      8284: goto B8284;
      8286: goto B8286;
      8287: goto B8287;
      8291: goto B8291;
      8296: goto B8296;
      8302: goto B8302;
      8308: goto B8308;
      8313: goto B8313;
      8319: goto B8319;
      8321: goto B8321;
      8341: goto B8341;
      8345: goto B8345;
      8355: goto B8355;
      8360: goto B8360;
      8371: goto B8371;
      8374: goto B8374;
      8375: goto B8375;
      8379: goto B8379;
      8385: goto B8385;
      8390: goto B8390;
      8394: goto B8394;
      8396: goto B8396;
      8402: goto B8402;
      8404: goto B8404;
      8410: goto B8410;
      8429: goto B8429;
      8433: goto B8433;
      8443: goto B8443;
      8448: goto B8448;
      8459: goto B8459;
      8461: goto B8461;
      8482: goto B8482;
      8486: goto B8486;
      8505: goto B8505;
      8509: goto B8509;
      8519: goto B8519;
      8524: goto B8524;
      8541: goto B8541;
      8544: goto B8544;
      8545: goto B8545;
      8563: goto B8563;
    else D.Trap('invalid continuation') end;
  B8126:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.ResultWord(0); begin D.Step(8144); goto B8144 end end else begin D.Step(8139); goto B8139 end;
  B8139:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(8144); goto B8144 end;
  B8144:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8150); goto B8150 end else begin D.Step(8147); goto B8147 end;
  B8147:
    D.Trap('TRAP 79');
    Exit;
  B8150:
    D.Words[D.Global(9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(8158); goto B8158 end else begin D.Step(8157); goto B8157 end;
  B8157:
    D.ReturnFrame();
    Exit;
  B8158:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v3) - (v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := Ord(v11 >= v12);
    if v13=0 then begin D.Step(8184); goto B8184 end else begin D.Step(8179); goto B8179 end;
  B8179:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8183;
    D.Enter(26,D.Frame^);
    Exit;
  B8183:
    D.ReturnFrame();
    Exit;
  B8184:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Check(v2);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Cardinal(v7) shl (2 and 31));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v13;
    v14 := D.Pool()+3;
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v13);
    D.ResultWord(0);
    D.ResultWord(v14);
    D.ResultWord(0);
    D.ResultWord(v15);
    PC := 8214;
    D.Invoke(D.Target(3),2);
    Exit;
  B8214:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := LongInt(Int64(v9) - (v11));
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v12) - (v13));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v8);
    D.ResultWord(v14);
    PC := 8231;
    D.Invoke(D.Target(3),2);
    Exit;
  B8231:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v8) - (v10));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(v11);
    PC := 8246;
    D.Invoke(D.Target(3),2);
    Exit;
  B8246:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Check(v2);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Cardinal(v7) shl (2 and 31));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := D.Words[D.Check(Int64(v11)+3)];
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := D.Words[D.Check(D.Frame^+11)];
    v17 := D.Words[D.Check(Int64(v16)+6)];
    v18 := LongInt(Int64(v15) + (v17));
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := D.Words[D.Check(Int64(v20)+20)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v21);
    PC := 8275;
    D.Enter(65,D.Frame^);
    Exit;
  B8275:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8284); goto B8284 end end else begin D.Step(8282); goto B8282 end;
  B8282:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    begin D.Step(8284); goto B8284 end;
  B8284:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8287); goto B8287 end else begin D.Step(8286); goto B8286 end;
  B8286:
    D.ReturnFrame();
    Exit;
  B8287:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8375); goto B8375 end else begin D.Step(8291); goto B8291 end;
  B8291:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(8375); goto B8375 end else begin D.Step(8296); goto B8296 end;
  B8296:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(8375); goto B8375 end else begin D.Step(8302); goto B8302 end;
  B8302:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(8375); goto B8375 end else begin D.Step(8308); goto B8308 end;
  B8308:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8375); goto B8375 end else begin D.Step(8313); goto B8313 end;
  B8313:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.ResultWord(v2);
    PC := 8319;
    D.Enter(49,D.Frame^);
    Exit;
  B8319:
    PC := 8321;
    D.Enter(47,D.Frame^);
    Exit;
  B8321:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    v17 := LongInt(Int64(v14) + (v16));
    D.ResultWord(v9);
    D.ResultWord(v17);
    PC := 8341;
    D.Invoke(D.Target(1),8);
    Exit;
  B8341:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8345;
    D.Invoke(D.Target(1),23);
    Exit;
  B8345:
    v1 := D.ExternalWord(D.Target(1),5);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 92);
    if v3=0 then begin D.Step(8371); goto B8371 end else begin D.Step(8355); goto B8355 end;
  B8355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(8371); goto B8371 end else begin D.Step(8360); goto B8360 end;
  B8360:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 8371;
    D.Enter(55,D.Frame^);
    Exit;
  B8371:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 8374;
    D.Enter(46,D.Frame^);
    Exit;
  B8374:
    D.ReturnFrame();
    Exit;
  B8375:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8545); goto B8545 end else begin D.Step(8379); goto B8379 end;
  B8379:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8394); goto B8394 end end else begin D.Step(8385); goto B8385 end;
  B8385:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(8545); goto B8545 end else begin D.Step(8390); goto B8390 end;
  B8390:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(8394); goto B8394 end;
  B8394:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8545); goto B8545 end else begin D.Step(8396); goto B8396 end;
  B8396:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.ResultWord(v2);
    PC := 8402;
    D.Enter(49,D.Frame^);
    Exit;
  B8402:
    PC := 8404;
    D.Enter(47,D.Frame^);
    Exit;
  B8404:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8461); goto B8461 end else begin D.Step(8410); goto B8410 end;
  B8410:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := LongInt(Int64(v13) + (v15));
    D.ResultWord(v8);
    D.ResultWord(v16);
    PC := 8429;
    D.Invoke(D.Target(1),8);
    Exit;
  B8429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8433;
    D.Invoke(D.Target(1),23);
    Exit;
  B8433:
    v1 := D.ExternalWord(D.Target(1),5);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 92);
    if v3=0 then begin D.Step(8541); goto B8541 end else begin D.Step(8443); goto B8443 end;
  B8443:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(8541); goto B8541 end else begin D.Step(8448); goto B8448 end;
  B8448:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 8459;
    D.Enter(55,D.Frame^);
    Exit;
  B8459:
    begin D.Step(8541); goto B8541 end;
  B8461:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := LongInt(Int64(v13) - (v15));
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := LongInt(Int64(v16) - (v17));
    D.ResultWord(v8);
    D.ResultWord(v18);
    PC := 8482;
    D.Invoke(D.Target(1),8);
    Exit;
  B8482:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8486;
    D.Invoke(D.Target(1),25);
    Exit;
  B8486:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := LongInt(Int64(v13) + (v15));
    D.ResultWord(v8);
    D.ResultWord(v16);
    PC := 8505;
    D.Invoke(D.Target(1),8);
    Exit;
  B8505:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8509;
    D.Invoke(D.Target(1),23);
    Exit;
  B8509:
    v1 := D.ExternalWord(D.Target(1),5);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 92);
    if v3=0 then begin D.Step(8541); goto B8541 end else begin D.Step(8519); goto B8519 end;
  B8519:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(8541); goto B8541 end else begin D.Step(8524); goto B8524 end;
  B8524:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v11) + (v12));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v13);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 8541;
    D.Enter(55,D.Frame^);
    Exit;
  B8541:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 8544;
    D.Enter(46,D.Frame^);
    Exit;
  B8544:
    D.ReturnFrame();
    Exit;
  B8545:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := LongInt(Int64(v12) - (v14));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v15);
    D.ResultWord(1);
    PC := 8563;
    D.Enter(55,D.Frame^);
    Exit;
  B8563:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B8564, B8573, B8578, B8581, B8584, B8590, B8591, B8596, B8602, B8604, B8609, B8618, B8623, B8629, B8635, B8640, B8646, B8648, B8654, B8659, B8661, B8665, B8670, B8673, B8674, B8679, B8684, B8686, B8690, B8693, B8694, B8698, B8704, B8709, B8713, B8715, B8721, B8723, B8729, B8738, B8742, B8760, B8764, B8782, B8783, B8804, B8808, B8817, B8821, B8830, B8831, B8852;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      8564: goto B8564;
      8573: goto B8573;
      8578: goto B8578;
      8581: goto B8581;
      8584: goto B8584;
      8590: goto B8590;
      8591: goto B8591;
      8596: goto B8596;
      8602: goto B8602;
      8604: goto B8604;
      8609: goto B8609;
      8618: goto B8618;
      8623: goto B8623;
      8629: goto B8629;
      8635: goto B8635;
      8640: goto B8640;
      8646: goto B8646;
      8648: goto B8648;
      8654: goto B8654;
      8659: goto B8659;
      8661: goto B8661;
      8665: goto B8665;
      8670: goto B8670;
      8673: goto B8673;
      8674: goto B8674;
      8679: goto B8679;
      8684: goto B8684;
      8686: goto B8686;
      8690: goto B8690;
      8693: goto B8693;
      8694: goto B8694;
      8698: goto B8698;
      8704: goto B8704;
      8709: goto B8709;
      8713: goto B8713;
      8715: goto B8715;
      8721: goto B8721;
      8723: goto B8723;
      8729: goto B8729;
      8738: goto B8738;
      8742: goto B8742;
      8760: goto B8760;
      8764: goto B8764;
      8782: goto B8782;
      8783: goto B8783;
      8804: goto B8804;
      8808: goto B8808;
      8817: goto B8817;
      8821: goto B8821;
      8830: goto B8830;
      8831: goto B8831;
      8852: goto B8852;
    else D.Trap('invalid continuation') end;
  B8564:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.ResultWord(0); begin D.Step(8578); goto B8578 end end else begin D.Step(8573); goto B8573 end;
  B8573:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(8578); goto B8578 end;
  B8578:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8584); goto B8584 end else begin D.Step(8581); goto B8581 end;
  B8581:
    D.Trap('TRAP 79');
    Exit;
  B8584:
    D.Words[D.Global(9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8591); goto B8591 end else begin D.Step(8590); goto B8590 end;
  B8590:
    D.ReturnFrame();
    Exit;
  B8591:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(8604); goto B8604 end else begin D.Step(8596); goto B8596 end;
  B8596:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := -(v2);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 8602;
    D.Enter(68,D.Frame^);
    Exit;
  B8602:
    begin D.Step(8609); goto B8609 end;
  B8604:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 8609;
    D.Enter(69,D.Frame^);
    Exit;
  B8609:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8694); goto B8694 end else begin D.Step(8618); goto B8618 end;
  B8618:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(8694); goto B8694 end else begin D.Step(8623); goto B8623 end;
  B8623:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(8694); goto B8694 end else begin D.Step(8629); goto B8629 end;
  B8629:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(8694); goto B8694 end else begin D.Step(8635); goto B8635 end;
  B8635:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8694); goto B8694 end else begin D.Step(8640); goto B8640 end;
  B8640:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.ResultWord(v2);
    PC := 8646;
    D.Enter(49,D.Frame^);
    Exit;
  B8646:
    PC := 8648;
    D.Enter(47,D.Frame^);
    Exit;
  B8648:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(8661); goto B8661 end else begin D.Step(8654); goto B8654 end;
  B8654:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 8659;
    D.Invoke(D.Target(1),17);
    Exit;
  B8659:
    begin D.Step(8665); goto B8665 end;
  B8661:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8665;
    D.Invoke(D.Target(1),18);
    Exit;
  B8665:
    v1 := D.ExternalWord(D.Target(1),2);
    if v1=0 then begin D.Step(8674); goto B8674 end else begin D.Step(8670); goto B8670 end;
  B8670:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 8673;
    D.Enter(46,D.Frame^);
    Exit;
  B8673:
    D.ReturnFrame();
    Exit;
  B8674:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(8686); goto B8686 end else begin D.Step(8679); goto B8679 end;
  B8679:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 8684;
    D.Invoke(D.Target(1),15);
    Exit;
  B8684:
    begin D.Step(8690); goto B8690 end;
  B8686:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8690;
    D.Invoke(D.Target(1),16);
    Exit;
  B8690:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 8693;
    D.Enter(46,D.Frame^);
    Exit;
  B8693:
    D.ReturnFrame();
    Exit;
  B8694:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8831); goto B8831 end else begin D.Step(8698); goto B8698 end;
  B8698:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8713); goto B8713 end end else begin D.Step(8704); goto B8704 end;
  B8704:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(8831); goto B8831 end else begin D.Step(8709); goto B8709 end;
  B8709:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(8713); goto B8713 end;
  B8713:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8831); goto B8831 end else begin D.Step(8715); goto B8715 end;
  B8715:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.ResultWord(v2);
    PC := 8721;
    D.Enter(49,D.Frame^);
    Exit;
  B8721:
    PC := 8723;
    D.Enter(47,D.Frame^);
    Exit;
  B8723:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(8783); goto B8783 end else begin D.Step(8729); goto B8729 end;
  B8729:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 8738;
    D.Invoke(D.Target(1),8);
    Exit;
  B8738:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8742;
    D.Invoke(D.Target(1),26);
    Exit;
  B8742:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v7) + (v7));
    v9 := LongInt(Int64(v5) - (v8));
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := LongInt(Int64(v9) - (v11));
    D.ResultWord(v12);
    D.ResultWord(0);
    PC := 8760;
    D.Invoke(D.Target(1),8);
    Exit;
  B8760:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8764;
    D.Invoke(D.Target(1),24);
    Exit;
  B8764:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v3) - (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) - (1));
    v10 := LongInt(Int64(v7) - (v9));
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v10);
    D.ResultWord(0);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 8782;
    D.Enter(55,D.Frame^);
    Exit;
  B8782:
    D.ReturnFrame();
    Exit;
  B8783:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := LongInt(Int64(v9) + (v9));
    v11 := LongInt(Int64(v7) - (v10));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v12) - (1));
    v14 := LongInt(Int64(v11) - (v13));
    D.ResultWord(v14);
    D.ResultWord(0);
    PC := 8804;
    D.Invoke(D.Target(1),8);
    Exit;
  B8804:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8808;
    D.Invoke(D.Target(1),26);
    Exit;
  B8808:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 8817;
    D.Invoke(D.Target(1),8);
    Exit;
  B8817:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8821;
    D.Invoke(D.Target(1),24);
    Exit;
  B8821:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8830;
    D.Enter(55,D.Frame^);
    Exit;
  B8830:
    D.ReturnFrame();
    Exit;
  B8831:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := LongInt(Int64(v9) + (v9));
    v11 := LongInt(Int64(v7) - (v10));
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := LongInt(Int64(v15) + (v15));
    v17 := LongInt(Int64(v13) - (v16));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v17);
    PC := 8852;
    D.Enter(55,D.Frame^);
    Exit;
  B8852:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B8853, B8870;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8853: goto B8853;
      8870: goto B8870;
    else D.Trap('invalid continuation') end;
  B8853:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 8870;
    D.Enter(16,D.Frame^);
    Exit;
  B8870:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B8871, B8893, B8898, B8904;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      8871: goto B8871;
      8893: goto B8893;
      8898: goto B8898;
      8904: goto B8904;
    else D.Trap('invalid continuation') end;
  B8871:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (3));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v6) - (v9));
    v11 := LongInt(Int64(v10) - (1));
    v12 := Ord(v4 < v11);
    if v12=0 then begin D.Step(8898); goto B8898 end else begin D.Step(8893); goto B8893 end;
  B8893:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  B8898:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 8904;
    D.Enter(69,D.Frame^);
    Exit;
  B8904:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B8909, B8924, B8928;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      8909: goto B8909;
      8924: goto B8924;
      8928: goto B8928;
    else D.Trap('invalid continuation') end;
  B8909:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (3));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+14)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := Ord(v5 < v7);
    if v8=0 then begin D.Step(8928); goto B8928 end else begin D.Step(8924); goto B8924 end;
  B8924:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+14)] := v3;
    begin D.Step(8928); goto B8928 end;
  B8928:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B8932, B8940, B8945, B8948, B8951, B8969, B8974, B8976, B8979, B8991, B8997, B9000, B9057, B9060, B9072, B9077, B9090, B9092, B9094, B9096, B9102, B9104, B9106, B9108, B9113, B9115, B9117, B9122, B9124, B9132, B9139, B9141, B9143, B9144, B9148, B9168, B9169, B9173, B9178, B9184, B9190, B9195, B9201, B9203, B9208, B9214, B9218, B9230, B9232, B9246, B9247, B9251, B9257, B9267, B9269, B9276, B9285, B9289, B9303, B9307, B9327, B9328, B9360;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46: LongInt;
  begin
    case PC of
      8932: goto B8932;
      8940: goto B8940;
      8945: goto B8945;
      8948: goto B8948;
      8951: goto B8951;
      8969: goto B8969;
      8974: goto B8974;
      8976: goto B8976;
      8979: goto B8979;
      8991: goto B8991;
      8997: goto B8997;
      9000: goto B9000;
      9057: goto B9057;
      9060: goto B9060;
      9072: goto B9072;
      9077: goto B9077;
      9090: goto B9090;
      9092: goto B9092;
      9094: goto B9094;
      9096: goto B9096;
      9102: goto B9102;
      9104: goto B9104;
      9106: goto B9106;
      9108: goto B9108;
      9113: goto B9113;
      9115: goto B9115;
      9117: goto B9117;
      9122: goto B9122;
      9124: goto B9124;
      9132: goto B9132;
      9139: goto B9139;
      9141: goto B9141;
      9143: goto B9143;
      9144: goto B9144;
      9148: goto B9148;
      9168: goto B9168;
      9169: goto B9169;
      9173: goto B9173;
      9178: goto B9178;
      9184: goto B9184;
      9190: goto B9190;
      9195: goto B9195;
      9201: goto B9201;
      9203: goto B9203;
      9208: goto B9208;
      9214: goto B9214;
      9218: goto B9218;
      9230: goto B9230;
      9232: goto B9232;
      9246: goto B9246;
      9247: goto B9247;
      9251: goto B9251;
      9257: goto B9257;
      9267: goto B9267;
      9269: goto B9269;
      9276: goto B9276;
      9285: goto B9285;
      9289: goto B9289;
      9303: goto B9303;
      9307: goto B9307;
      9327: goto B9327;
      9328: goto B9328;
      9360: goto B9360;
    else D.Trap('invalid continuation') end;
  B8932:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.ResultWord(0); begin D.Step(8945); goto B8945 end end else begin D.Step(8940); goto B8940 end;
  B8940:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(8945); goto B8945 end;
  B8945:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8951); goto B8951 end else begin D.Step(8948); goto B8948 end;
  B8948:
    D.Trap('TRAP 79');
    Exit;
  B8951:
    D.Words[D.Global(9)] := 1;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+14)] := v7;
    begin D.Step(8969); goto B8969 end;
  B8969:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8976); goto B8976 end end else begin D.Step(8974); goto B8974 end;
  B8974:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(8976); goto B8976 end;
  B8976:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9132); goto B9132 end else begin D.Step(8979); goto B8979 end;
  B8979:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := Ord(v4 >= 32);
    if v5=0 then begin D.Step(9096); goto B9096 end else begin D.Step(8991); goto B8991 end;
  B8991:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(9000); goto B9000 end else begin D.Step(8997); goto B8997 end;
  B8997:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(9000); goto B9000 end;
  B9000:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Check(v2);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Cardinal(v7) shl (2 and 31));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+15)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    v14 := D.Words[D.Check(D.Frame^+15)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := D.Check(v11);
    if (v16<0) or (v16>D.Words[D.Check(v17+1)]) then D.Trap('dynamic array range');
    v18 := D.Words[v17];
    v19 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v18,v16)] := Byte(v19);
    v20 := D.Words[D.Check(D.Frame^+8)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := LongInt(Int64(v20) + (1));
    v22 := D.Words[D.Check(D.Frame^+15)];
    v23 := D.Words[D.Check(Int64(v22)+2)];
    v24 := D.Words[D.Check(D.Frame^+15)];
    v25 := D.Words[D.Check(Int64(v24)+6)];
    v26 := LongInt(Int64(v23) + (v25));
    v27 := D.Check(v21);
    if (v26<0) or (v26>D.Words[D.Check(v27+1)]) then D.Trap('dynamic array range');
    v28 := D.Words[v27];
    v29 := LongInt(Cardinal(v26) shl (2 and 31));
    v30 := LongInt(Int64(v28) + (v29));
    v31 := LongInt(Int64(v30) + (2));
    v32 := D.Words[D.Check(D.Frame^+15)];
    v33 := D.Words[D.Check(Int64(v32)+3)];
    v34 := D.Words[D.Check(D.Frame^+15)];
    v35 := D.Words[D.Check(Int64(v34)+6)];
    v36 := LongInt(Int64(v33) + (v35));
    v37 := D.Check(v31);
    if (v36<0) or (v36>D.Words[D.Check(v37+1)]) then D.Trap('dynamic array range');
    v38 := D.Words[v37];
    v39 := D.Words[D.Check(D.Frame^+8)];
    if v39=$7FFFFF80 then D.Trap('NIL');
    v40 := D.Words[D.Check(Int64(v39)+20)];
    D.Words[D.Check(Int64(v38)+(v36))] := v40;
    v41 := D.Words[D.Check(D.Frame^+15)];
    v42 := LongInt(Int64(v41) + (3));
    Inc(D.Words[D.Check(v42)],1);
    v43 := D.Words[D.Check(D.Frame^+14)];
    v44 := D.Words[D.Check(D.Frame^+15)];
    v45 := D.Words[D.Check(Int64(v44)+3)];
    v46 := Ord(v43 < v45);
    if v46=0 then begin D.Step(9060); goto B9060 end else begin D.Step(9057); goto B9057 end;
  B9057:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    begin D.Step(9060); goto B9060 end;
  B9060:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v4) - (v7));
    v9 := Ord(v2 >= v8);
    if v9=0 then begin D.Step(9124); goto B9124 end else begin D.Step(9072); goto B9072 end;
  B9072:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9090); goto B9090 end else begin D.Step(9077); goto B9077 end;
  B9077:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v2) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(Int64(v1)+3)] := v7;
    begin D.Step(9124); goto B9124 end;
  B9090:
    PC := 9092;
    D.Enter(71,D.Frame^);
    Exit;
  B9092:
    PC := 9094;
    D.Enter(70,D.Frame^);
    Exit;
  B9094:
    begin D.Step(9124); goto B9124 end;
  B9096:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(9108); goto B9108 end else begin D.Step(9102); goto B9102 end;
  B9102:
    PC := 9104;
    D.Enter(71,D.Frame^);
    Exit;
  B9104:
    PC := 9106;
    D.Enter(70,D.Frame^);
    Exit;
  B9106:
    begin D.Step(9124); goto B9124 end;
  B9108:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 13);
    if v2=0 then begin D.Step(9117); goto B9117 end else begin D.Step(9113); goto B9113 end;
  B9113:
    PC := 9115;
    D.Enter(71,D.Frame^);
    Exit;
  B9115:
    begin D.Step(9124); goto B9124 end;
  B9117:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 10);
    if v2=0 then begin D.Step(9124); goto B9124 end else begin D.Step(9122); goto B9122 end;
  B9122:
    PC := 9124;
    D.Enter(70,D.Frame^);
    Exit;
  B9124:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(8969); goto B8969 end;
  B9132:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9141); goto B9141 end end else begin D.Step(9139); goto B9139 end;
  B9139:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    begin D.Step(9141); goto B9141 end;
  B9141:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9144); goto B9144 end else begin D.Step(9143); goto B9143 end;
  B9143:
    D.ReturnFrame();
    Exit;
  B9144:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9169); goto B9169 end else begin D.Step(9148); goto B9148 end;
  B9148:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := D.Words[D.Check(D.Frame^+15)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := LongInt(Int64(v14) - (v15));
    v17 := LongInt(Int64(v16) + (1));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(v17);
    PC := 9168;
    D.Enter(55,D.Frame^);
    Exit;
  B9168:
    D.ReturnFrame();
    Exit;
  B9169:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9247); goto B9247 end else begin D.Step(9173); goto B9173 end;
  B9173:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(9247); goto B9247 end else begin D.Step(9178); goto B9178 end;
  B9178:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(9247); goto B9247 end else begin D.Step(9184); goto B9184 end;
  B9184:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(9247); goto B9247 end else begin D.Step(9190); goto B9190 end;
  B9190:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9247); goto B9247 end else begin D.Step(9195); goto B9195 end;
  B9195:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.ResultWord(v2);
    PC := 9201;
    D.Enter(49,D.Frame^);
    Exit;
  B9201:
    PC := 9203;
    D.Enter(47,D.Frame^);
    Exit;
  B9203:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    PC := 9208;
    D.Invoke(D.Target(1),18);
    Exit;
  B9208:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9218); goto B9218 end else begin D.Step(9214); goto B9214 end;
  B9214:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 9218;
    D.Invoke(D.Target(1),16);
    Exit;
  B9218:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(9232); goto B9232 end else begin D.Step(9230); goto B9230 end;
  B9230:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(9232); goto B9232 end;
  B9232:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v11);
    PC := 9246;
    D.Enter(55,D.Frame^);
    Exit;
  B9246:
    D.ReturnFrame();
    Exit;
  B9247:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9328); goto B9328 end else begin D.Step(9251); goto B9251 end;
  B9251:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    if v2=0 then begin D.Step(9328); goto B9328 end else begin D.Step(9257); goto B9257 end;
  B9257:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := KronosDivide(v4,3,kdDiv);
    v6 := Ord(v1 < v5);
    if v6=0 then begin D.Step(9328); goto B9328 end else begin D.Step(9267); goto B9267 end;
  B9267:
    PC := 9269;
    D.Enter(47,D.Frame^);
    Exit;
  B9269:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+20)];
    D.ResultWord(v3);
    PC := 9276;
    D.Enter(49,D.Frame^);
    Exit;
  B9276:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 9285;
    D.Invoke(D.Target(1),8);
    Exit;
  B9285:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 9289;
    D.Invoke(D.Target(1),26);
    Exit;
  B9289:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) - (v8));
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 9303;
    D.Invoke(D.Target(1),8);
    Exit;
  B9303:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 9307;
    D.Invoke(D.Target(1),24);
    Exit;
  B9307:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := D.Words[D.Check(D.Frame^+15)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := LongInt(Int64(v12) - (v13));
    v15 := LongInt(Int64(v14) + (1));
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(v10);
    D.ResultWord(v15);
    PC := 9327;
    D.Enter(55,D.Frame^);
    Exit;
  B9327:
    D.ReturnFrame();
    Exit;
  B9328:
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v2) - (v5));
    D.Words[D.Check(D.Frame^+14)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := D.Words[D.Check(D.Frame^+15)];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := D.Words[D.Check(D.Frame^+14)];
    v17 := D.Words[D.Check(D.Frame^+13)];
    v18 := LongInt(Int64(v16) - (v17));
    v19 := D.Words[D.Check(D.Frame^+15)];
    v20 := D.Words[D.Check(Int64(v19)+2)];
    v21 := D.Words[D.Check(D.Frame^+12)];
    v22 := LongInt(Int64(v20) - (v21));
    v23 := LongInt(Int64(v22) + (1));
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v15);
    D.ResultWord(v18);
    D.ResultWord(v23);
    PC := 9360;
    D.Enter(55,D.Frame^);
    Exit;
  B9360:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B9361, B9369;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      9361: goto B9361;
      9369: goto B9369;
    else D.Trap('invalid continuation') end;
  B9361:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 9369;
    D.Enter(16,D.Frame^);
    Exit;
  B9369:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B9370, B9383;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      9370: goto B9370;
      9383: goto B9383;
    else D.Trap('invalid continuation') end;
  B9370:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v1);
    v2 := D.Token(0,72);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 9383;
    D.Invoke(D.Target(6),1);
    Exit;
  B9383:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B9386, B9413, B9432, B9438, B9439, B9447, B9451;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      9386: goto B9386;
      9413: goto B9413;
      9432: goto B9432;
      9438: goto B9438;
      9439: goto B9439;
      9447: goto B9447;
      9451: goto B9451;
    else D.Trap('invalid continuation') end;
  B9386:
    D.SaveValues();
    v1 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Pool()+30;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 127;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 9413;
    D.Invoke(D.Target(7),6);
    Exit;
  B9413:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Pool()+31;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 9432;
    D.Enter(18,D.Frame^);
    Exit;
  B9432:
    D.Release(1);
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9439); goto B9439 end else begin D.Step(9438); goto B9438 end;
  B9438:
    D.ReturnFrame();
    Exit;
  B9439:
    v1 := D.ExternalWord(D.Target(7),3);
    D.Words[D.Global(9)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9451); goto B9451 end else begin D.Step(9447); goto B9447 end;
  B9447:
    v1 := D.ExternalWord(D.Target(7),4);
    D.Words[D.Global(10)] := v1;
    begin D.Step(9451); goto B9451 end;
  B9451:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B9452, B9458, B9463, B9466, B9469, B9483, B9489, B9501, B9507, B9532;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      9452: goto B9452;
      9458: goto B9458;
      9463: goto B9463;
      9466: goto B9466;
      9469: goto B9469;
      9483: goto B9483;
      9489: goto B9489;
      9501: goto B9501;
      9507: goto B9507;
      9532: goto B9532;
    else D.Trap('invalid continuation') end;
  B9452:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.ResultWord(0); begin D.Step(9463); goto B9463 end end else begin D.Step(9458); goto B9458 end;
  B9458:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(9463); goto B9463 end;
  B9463:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9469); goto B9469 end else begin D.Step(9466); goto B9466 end;
  B9466:
    D.Trap('TRAP 79');
    Exit;
  B9469:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(9489); goto B9489 end else begin D.Step(9483); goto B9483 end;
  B9483:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(9489); goto B9489 end;
  B9489:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := Ord(v1 > v9);
    if v10=0 then begin D.Step(9507); goto B9507 end else begin D.Step(9501); goto B9501 end;
  B9501:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(9507); goto B9507 end;
  B9507:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Check(v4);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := LongInt(Cardinal(v9) shl (2 and 31));
    v13 := LongInt(Int64(v11) + (v12));
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(Int64(v17)+6)];
    v19 := LongInt(Int64(v16) + (v18));
    v20 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v14);
    D.ResultWord(v19);
    D.ResultWord(v20);
    PC := 9532;
    D.Invoke(D.Target(3),2);
    Exit;
  B9532:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(0);
    D.Words[D.Global(9)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B9543, B9552, B9557, B9560, B9563, B9568, B9573;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9543: goto B9543;
      9552: goto B9552;
      9557: goto B9557;
      9560: goto B9560;
      9563: goto B9563;
      9568: goto B9568;
      9573: goto B9573;
    else D.Trap('invalid continuation') end;
  B9543:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.ResultWord(0); begin D.Step(9557); goto B9557 end end else begin D.Step(9552); goto B9552 end;
  B9552:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(9557); goto B9557 end;
  B9557:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9563); goto B9563 end else begin D.Step(9560); goto B9560 end;
  B9560:
    D.Trap('TRAP 79');
    Exit;
  B9563:
    D.Words[D.Global(9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(9573); goto B9573 end else begin D.Step(9568); goto B9568 end;
  B9568:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+12)] := 1;
    D.ReturnFrame();
    Exit;
  B9573:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+12)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B9578, B9587, B9592, B9595, B9598, B9603, B9608;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9578: goto B9578;
      9587: goto B9587;
      9592: goto B9592;
      9595: goto B9595;
      9598: goto B9598;
      9603: goto B9603;
      9608: goto B9608;
    else D.Trap('invalid continuation') end;
  B9578:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.ResultWord(0); begin D.Step(9592); goto B9592 end end else begin D.Step(9587); goto B9587 end;
  B9587:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(9592); goto B9592 end;
  B9592:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9598); goto B9598 end else begin D.Step(9595); goto B9595 end;
  B9595:
    D.Trap('TRAP 79');
    Exit;
  B9598:
    D.Words[D.Global(9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(9608); goto B9608 end else begin D.Step(9603); goto B9603 end;
  B9603:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+10)] := 1;
    D.ReturnFrame();
    Exit;
  B9608:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+10)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B9613, B9622, B9627, B9630, B9633, B9645;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9613: goto B9613;
      9622: goto B9622;
      9627: goto B9627;
      9630: goto B9630;
      9633: goto B9633;
      9645: goto B9645;
    else D.Trap('invalid continuation') end;
  B9613:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.ResultWord(0); begin D.Step(9627); goto B9627 end end else begin D.Step(9622); goto B9622 end;
  B9622:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(9627); goto B9627 end;
  B9627:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9633); goto B9633 end else begin D.Step(9630); goto B9630 end;
  B9630:
    D.Trap('TRAP 79');
    Exit;
  B9633:
    D.Words[D.Global(9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 9645;
    D.Enter(50,D.Frame^);
    Exit;
  B9645:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+20)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B9649, B9658, B9663, B9666, B9669, B9681;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9649: goto B9649;
      9658: goto B9658;
      9663: goto B9663;
      9666: goto B9666;
      9669: goto B9669;
      9681: goto B9681;
    else D.Trap('invalid continuation') end;
  B9649:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.ResultWord(0); begin D.Step(9663); goto B9663 end end else begin D.Step(9658); goto B9658 end;
  B9658:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(9663); goto B9663 end;
  B9663:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9669); goto B9669 end else begin D.Step(9666); goto B9666 end;
  B9666:
    D.Trap('TRAP 79');
    Exit;
  B9669:
    D.Words[D.Global(9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 9681;
    D.Enter(50,D.Frame^);
    Exit;
  B9681:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+20)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B9685, B9694, B9699, B9702, B9705, B9720;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      9685: goto B9685;
      9694: goto B9694;
      9699: goto B9699;
      9702: goto B9702;
      9705: goto B9705;
      9720: goto B9720;
    else D.Trap('invalid continuation') end;
  B9685:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.ResultWord(0); begin D.Step(9699); goto B9699 end end else begin D.Step(9694); goto B9694 end;
  B9694:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(9699); goto B9699 end;
  B9699:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9705); goto B9705 end else begin D.Step(9702); goto B9702 end;
  B9702:
    D.Trap('TRAP 79');
    Exit;
  B9705:
    D.Words[D.Global(9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (1);
    D.Words[D.Check(Int64(v1)+16)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    PC := 9720;
    D.Enter(50,D.Frame^);
    Exit;
  B9720:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+20)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B9724, B9733, B9738, B9741, B9744, B9758;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      9724: goto B9724;
      9733: goto B9733;
      9738: goto B9738;
      9741: goto B9741;
      9744: goto B9744;
      9758: goto B9758;
    else D.Trap('invalid continuation') end;
  B9724:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.ResultWord(0); begin D.Step(9738); goto B9738 end end else begin D.Step(9733); goto B9733 end;
  B9733:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(9738); goto B9738 end;
  B9738:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9744); goto B9744 end else begin D.Step(9741); goto B9741 end;
  B9741:
    D.Trap('TRAP 79');
    Exit;
  B9744:
    D.Words[D.Global(9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (1);
    D.Words[D.Check(Int64(v1)+15)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    PC := 9758;
    D.Enter(50,D.Frame^);
    Exit;
  B9758:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+20)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B9762, B9771, B9776, B9779, B9782, B9787, B9792, B9800;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9762: goto B9762;
      9771: goto B9771;
      9776: goto B9776;
      9779: goto B9779;
      9782: goto B9782;
      9787: goto B9787;
      9792: goto B9792;
      9800: goto B9800;
    else D.Trap('invalid continuation') end;
  B9762:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.ResultWord(0); begin D.Step(9776); goto B9776 end end else begin D.Step(9771); goto B9771 end;
  B9771:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(9776); goto B9776 end;
  B9776:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9782); goto B9782 end else begin D.Step(9779); goto B9779 end;
  B9779:
    D.Trap('TRAP 79');
    Exit;
  B9782:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(9792); goto B9792 end else begin D.Step(9787); goto B9787 end;
  B9787:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    D.ReturnFrame();
    Exit;
  B9792:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 9800;
    D.Invoke(D.Target(1),27);
    Exit;
  B9800:
    D.Words[D.Global(9)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B9803, B9809, B9814;
  var v1, v2: LongInt;
  begin
    case PC of
      9803: goto B9803;
      9809: goto B9809;
      9814: goto B9814;
    else D.Trap('invalid continuation') end;
  B9803:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9814); goto B9814 end else begin D.Step(9809); goto B9809 end;
  B9809:
    D.ResultWord(142);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B9814:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B9815, B9819, B9825, B9828, B9832, B9838, B9841, B9845, B9851, B9854, B9883, B9957, B9959, B9963, B9965, B9969, B9971, B9975, B9977, B9981, B9983, B9987, B9989, B9993, B9995, B9998, B10002, B10003, B10007;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      9815: goto B9815;
      9819: goto B9819;
      9825: goto B9825;
      9828: goto B9828;
      9832: goto B9832;
      9838: goto B9838;
      9841: goto B9841;
      9845: goto B9845;
      9851: goto B9851;
      9854: goto B9854;
      9883: goto B9883;
      9957: goto B9957;
      9959: goto B9959;
      9963: goto B9963;
      9965: goto B9965;
      9969: goto B9969;
      9971: goto B9971;
      9975: goto B9975;
      9977: goto B9977;
      9981: goto B9981;
      9983: goto B9983;
      9987: goto B9987;
      9989: goto B9989;
      9993: goto B9993;
      9995: goto B9995;
      9998: goto B9998;
      10002: goto B10002;
      10003: goto B10003;
      10007: goto B10007;
    else D.Trap('invalid continuation') end;
  B9815:
    D.ResultWord(0);
    PC := 9819;
    D.Invoke(D.Target(1),43);
    Exit;
  B9819:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9828); goto B9828 end else begin D.Step(9825); goto B9825 end;
  B9825:
    D.Trap('TRAP 142');
    Exit;
  B9828:
    D.ResultWord(0);
    PC := 9832;
    D.Invoke(D.Target(1),27);
    Exit;
  B9832:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9841); goto B9841 end else begin D.Step(9838); goto B9838 end;
  B9838:
    D.Trap('TRAP 142');
    Exit;
  B9841:
    D.ResultWord(2);
    PC := 9845;
    D.Invoke(D.Target(1),12);
    Exit;
  B9845:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9854); goto B9854 end else begin D.Step(9851); goto B9851 end;
  B9851:
    D.Trap('TRAP 142');
    Exit;
  B9854:
    D.Words[D.Global(14)] := 1467446388;
    D.Words[D.Global(9)] := 1;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    v1 := D.ExternalWord(D.Target(1),5);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Global(2)] := v2;
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 9883;
    D.Invoke(D.Target(1),8);
    Exit;
  B9883:
    v1 := D.ExternalWord(D.Target(1),5);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := D.ExternalWord(D.Target(1),5);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (5));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.ExternalWord(D.Target(1),5);
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Global(4)] := v8;
    v9 := D.Words[D.Global(6)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.ExternalWord(D.Target(1),5);
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := LongInt(Int64(v11) + (5));
    v13 := LongInt(Int64(v12) + (1));
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v10)+0)] := v14;
    v15 := D.ExternalWord(D.Target(1),5);
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+3)];
    D.Words[D.Global(5)] := v16;
    v17 := D.Words[D.Global(6)];
    v18 := LongInt(Int64(v17) + (2));
    v19 := D.ExternalWord(D.Target(1),5);
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := LongInt(Int64(v19) + (5));
    v21 := LongInt(Int64(v20) + (2));
    v22 := D.Words[D.Check(Int64(v21)+0)];
    D.Words[D.Check(Int64(v18)+0)] := v22;
    v23 := D.Words[D.Global(4)];
    v24 := LongInt(RolDWord(Cardinal(v23),8 and 31));
    v25 := D.Words[D.Global(4)];
    v26 := LongInt(RolDWord(Cardinal(v25),16 and 31));
    v27 := v24 or (v26);
    v28 := D.Words[D.Global(4)];
    v29 := LongInt(RorDWord(Cardinal(v28),8 and 31));
    v30 := v27 or (v29);
    v31 := D.Words[D.Global(4)];
    v32 := v30 or (v31);
    D.Words[D.Global(15)] := v32;
    D.Words[D.Global(11)] := 0;
    D.ResultWord(2);
    PC := 9957;
    D.Invoke(D.Target(1),14);
    Exit;
  B9957:
    PC := 9959;
    D.Enter(74,D.Frame^);
    Exit;
  B9959:
    D.ResultWord(1);
    PC := 9963;
    D.Invoke(D.Target(1),24);
    Exit;
  B9963:
    PC := 9965;
    D.Enter(74,D.Frame^);
    Exit;
  B9965:
    D.ResultWord(1);
    PC := 9969;
    D.Invoke(D.Target(1),26);
    Exit;
  B9969:
    PC := 9971;
    D.Enter(74,D.Frame^);
    Exit;
  B9971:
    D.ResultWord(1);
    PC := 9975;
    D.Invoke(D.Target(1),23);
    Exit;
  B9975:
    PC := 9977;
    D.Enter(74,D.Frame^);
    Exit;
  B9977:
    D.ResultWord(1);
    PC := 9981;
    D.Invoke(D.Target(1),25);
    Exit;
  B9981:
    PC := 9983;
    D.Enter(74,D.Frame^);
    Exit;
  B9983:
    D.ResultWord(1);
    PC := 9987;
    D.Invoke(D.Target(1),28);
    Exit;
  B9987:
    PC := 9989;
    D.Enter(74,D.Frame^);
    Exit;
  B9989:
    D.ResultWord(0);
    PC := 9993;
    D.Invoke(D.Target(1),28);
    Exit;
  B9993:
    PC := 9995;
    D.Enter(74,D.Frame^);
    Exit;
  B9995:
    v1 := D.Global(7);
    D.ResultWord(v1);
    PC := 9998;
    D.Enter(1,D.Frame^);
    Exit;
  B9998:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10003); goto B10003 end else begin D.Step(10002); goto B10002 end;
  B10002:
    D.ReturnFrame();
    Exit;
  B10003:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10007;
    D.Enter(8,D.Frame^);
    Exit;
  B10007:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B10008, B10018;
  begin
    case PC of
      10008: goto B10008;
      10018: goto B10018;
    else D.Trap('invalid continuation') end;
  B10008:
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    PC := 10018;
    D.Enter(73,D.Frame^);
    Exit;
  B10018:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    300..300: Routine42;
    307..307: Routine43;
    313..324: Routine44;
    326..337: Routine45;
    339..417: Routine46;
    418..444: Routine47;
    446..552: Routine13;
    553..638: Routine48;
    639..768: Routine49;
    769..769: Routine50;
    805..876: Routine51;
    877..1136: Routine52;
    1137..1279: Routine53;
    1280..1517: Routine54;
    1518..1567: Routine55;
    1568..1728: Routine56;
    1729..2165: Routine57;
    2166..2225: Routine58;
    2226..2288: Routine59;
    2289..2508: Routine60;
    2511..2769: Routine61;
    2802..3153: Routine62;
    3330..3509: Routine63;
    3517..3522: Routine1;
    3523..3628: Routine2;
    3631..3656: Routine64;
    3659..3706: Routine3;
    3709..3752: Routine4;
    3755..3766: Routine5;
    3767..3837: Routine6;
    3839..3848: Routine11;
    3849..4348: Routine8;
    4351..4558: Routine7;
    4559..4570: Routine65;
    4571..4612: Routine66;
    4613..4882: Routine36;
    4883..5279: Routine29;
    5280..5317: Routine40;
    5322..5402: Routine39;
    5405..5461: Routine37;
    5464..5568: Routine67;
    5569..5671: Routine38;
    5674..5779: Routine9;
    5782..5944: Routine10;
    5947..5967: Routine41;
    5976..6049: Routine12;
    6058..6094: Routine14;
    6119..6267: Routine15;
    6268..6642: Routine25;
    6643..6860: Routine26;
    6861..7081: Routine68;
    7082..7308: Routine21;
    7309..7529: Routine69;
    7530..7774: Routine22;
    7775..8125: Routine23;
    8126..8563: Routine24;
    8564..8852: Routine27;
    8853..8870: Routine20;
    8871..8904: Routine70;
    8909..8928: Routine71;
    8932..9360: Routine16;
    9361..9369: Routine72;
    9370..9383: Routine18;
    9386..9451: Routine19;
    9452..9532: Routine17;
    9543..9573: Routine31;
    9578..9608: Routine30;
    9613..9645: Routine34;
    9649..9681: Routine35;
    9685..9720: Routine32;
    9724..9758: Routine33;
    9762..9800: Routine28;
    9803..9814: Routine74;
    9815..10007: Routine73;
    10008..10018: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
