unit ExAot706_ForLib;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from f77.2/ForLib.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init706(var Image: TCodeModule);
procedure Run706(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init706(var Image: TCodeModule);
  const DataBytes: array[0..847] of Byte = (
    70,111,114,76,105,98,0,0,32,239,219,201,194,203,193,32,208,210,201,32,201,211,208,207,204,206,197,206,201,201,32,208,
    210,207,199,210,193,205,205,217,58,32,37,100,32,92,110,0,32,240,197,210,197,208,207,204,206,197,206,201,197,32,195,197,
    204,207,199,207,32,92,110,0,32,239,212,210,201,195,193,212,197,204,216,206,217,202,32,193,210,199,213,205,197,206,212,32,
    215,32,83,81,82,84,32,92,110,0,0,0,32,240,197,210,197,208,207,204,206,197,206,201,197,32,220,203,211,208,207,206,
    197,206,212,217,32,215,32,69,88,80,32,92,110,0,0,0,32,238,197,32,208,207,204,207,214,201,212,197,204,216,206,217,
    202,32,193,210,199,213,205,197,206,212,32,215,32,76,79,71,32,92,110,0,32,240,210,201,32,215,217,222,201,211,204,197,
    206,201,201,32,83,73,78,32,92,110,0,0,32,240,210,201,32,215,217,222,201,211,204,197,206,201,201,32,67,79,83,32,
    92,110,0,0,32,240,210,201,32,215,217,222,201,211,204,197,206,201,201,32,65,67,79,83,32,92,110,0,32,240,210,201,
    32,215,217,222,201,211,204,197,206,201,201,32,65,83,73,78,32,92,110,0,32,240,210,201,32,215,217,222,201,211,204,197,
    206,201,201,32,84,65,78,32,92,110,0,0,32,240,197,210,197,208,207,204,206,197,206,201,197,32,212,197,203,211,212,207,
    215,207,199,207,32,194,213,198,197,210,193,40,50,48,52,55,41,32,92,110,0,0,0,0,49,1,0,0,62,1,0,0,
    75,1,0,0,88,1,0,0,101,1,0,0,114,1,0,0,140,1,0,0,127,1,0,0,153,1,0,0,166,1,0,0,
    32,70,55,55,32,32,83,84,79,80,58,32,0,0,0,0,48,48,32,92,110,0,0,0,32,37,100,32,92,110,0,0,
    32,37,115,32,92,110,0,0,32,92,110,32,0,0,0,0,219,1,0,0,231,1,0,0,247,1,0,0,32,70,55,55,
    32,32,80,65,85,83,69,58,32,0,0,0,48,48,32,92,110,0,0,0,32,37,100,32,92,110,0,0,32,37,115,32,
    92,110,0,0,32,92,110,32,0,0,0,0,32,240,210,207,196,207,204,214,193,212,216,63,32,40,121,47,110,41,58,0,
    32,92,110,0,108,2,0,0,120,2,0,0,136,2,0,0,32,215,217,218,207,215,32,207,212,211,213,212,211,212,215,213,
    192,221,197,202,32,208,210,207,195,197,196,213,210,217,33,33,33,32,92,110,0,0,0,0,170,11,0,0,184,1,0,0,
    73,2,0,0,239,2,0,0,64,3,0,0,150,3,0,0,213,3,0,0,224,3,0,0,233,3,0,0,116,4,0,0,
    128,4,0,0,54,5,0,0,132,5,0,0,236,5,0,0,70,6,0,0,109,7,0,0,93,7,0,0,19,8,0,0,
    40,8,0,0,134,8,0,0,233,8,0,0,51,9,0,0,74,9,0,0,90,9,0,0,106,9,0,0,134,9,0,0,
    146,9,0,0,159,9,0,0,213,9,0,0,231,9,0,0,0,10,0,0,45,10,0,0,91,10,0,0,112,10,0,0,
    145,10,0,0,219,10,0,0,230,10,0,0,241,10,0,0,254,10,0,0,9,11,0,0,20,11,0,0,168,10,0,0,
    242,10,0,0,21,11,0,0,34,11,0,0,48,11,0,0,61,11,0,0,75,11,0,0,90,11,0,0,106,11,0,0,
    121,11,0,0,137,11,0,0,153,11,0,0,16,1,0,0,201,4,0,0,216,4,0,0,242,4,0,0,17,5,0,0,
    22,5,0,0,27,5,0,0,97,5,0,0,173,6,0,0,93,7,0,0,109,7,0,0,115,7,0,0,206,7,0,0,
    19,8,0,0,40,8,0,0,4,0,0,0,0,2,0,0);

  begin with Image do begin
    Name := 'ForLib'; Path := Name+'.pas';
    Pool := 142; Procs := 68; Code := Procs;
    Multi := 1; Extra := 512;
    Globals := 9; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 849;
  end end;

procedure Run706(var PC: Integer; const D: TDirectContext);
  procedure Routine53;
  label B272, B292, B302, B305, B316, B318, B329, B331, B342, B344, B355, B357, B368, B370, B381, B383, B394, B396, B407, B409, B420, B422, B433, B435, B436, B439;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      272: goto B272;
      292: goto B292;
      302: goto B302;
      305: goto B305;
      316: goto B316;
      318: goto B318;
      329: goto B329;
      331: goto B331;
      342: goto B342;
      344: goto B344;
      355: goto B355;
      357: goto B357;
      368: goto B368;
      370: goto B370;
      381: goto B381;
      383: goto B383;
      394: goto B394;
      396: goto B396;
      407: goto B407;
      409: goto B409;
      420: goto B420;
      422: goto B422;
      433: goto B433;
      435: goto B435;
      436: goto B436;
      439: goto B439;
    else D.Trap('invalid continuation') end;
  B272:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+86;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+2;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v5);
    D.ResultWord(v3);
    D.ResultWord(39);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 292;
    D.Invoke(D.Target(1),12);
    Exit;
  B292:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=9));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(435); goto B435 end else begin D.Step(302); goto B302 end;
  B302:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B305:
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 316;
    D.Invoke(D.Target(1),12);
    Exit;
  B316:
    begin D.Step(436); goto B436 end;
  B318:
    v1 := D.Pool()+18;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 329;
    D.Invoke(D.Target(1),12);
    Exit;
  B329:
    begin D.Step(436); goto B436 end;
  B331:
    v1 := D.Pool()+27;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 342;
    D.Invoke(D.Target(1),12);
    Exit;
  B342:
    begin D.Step(436); goto B436 end;
  B344:
    v1 := D.Pool()+36;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 355;
    D.Invoke(D.Target(1),12);
    Exit;
  B355:
    begin D.Step(436); goto B436 end;
  B357:
    v1 := D.Pool()+45;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 368;
    D.Invoke(D.Target(1),12);
    Exit;
  B368:
    begin D.Step(436); goto B436 end;
  B370:
    v1 := D.Pool()+51;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 381;
    D.Invoke(D.Target(1),12);
    Exit;
  B381:
    begin D.Step(436); goto B436 end;
  B383:
    v1 := D.Pool()+57;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 394;
    D.Invoke(D.Target(1),12);
    Exit;
  B394:
    begin D.Step(436); goto B436 end;
  B396:
    v1 := D.Pool()+63;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 407;
    D.Invoke(D.Target(1),12);
    Exit;
  B407:
    begin D.Step(436); goto B436 end;
  B409:
    v1 := D.Pool()+69;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 420;
    D.Invoke(D.Target(1),12);
    Exit;
  B420:
    begin D.Step(436); goto B436 end;
  B422:
    v1 := D.Pool()+75;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(40);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 433;
    D.Invoke(D.Target(1),12);
    Exit;
  B433:
    begin D.Step(436); goto B436 end;
  B435:
    v1 := D.Argument();
    begin D.Step(436); goto B436 end;
  B436:
    D.Finished^ := True;
    Exit;
  B439:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B440, B466, B472, B475, B485, B487, B499, B503, B516, B521, B542, B547, B566, B570, B581, B584;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      440: goto B440;
      466: goto B466;
      472: goto B472;
      475: goto B475;
      485: goto B485;
      487: goto B487;
      499: goto B499;
      503: goto B503;
      516: goto B516;
      521: goto B521;
      542: goto B542;
      547: goto B547;
      566: goto B566;
      570: goto B570;
      581: goto B581;
      584: goto B584;
    else D.Trap('invalid continuation') end;
  B440:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+108;
    D.Words[D.Check(D.Frame^+12)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v4 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Pool()+96;
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 466;
    D.Invoke(D.Target(1),12);
    Exit;
  B466:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(570); goto B570 end else begin D.Step(472); goto B472 end;
  B472:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B475:
    v1 := D.Pool()+100;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 485;
    D.Invoke(D.Target(1),12);
    Exit;
  B485:
    begin D.Step(581); goto B581 end;
  B487:
    v1 := D.Pool()+102;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 499;
    D.Invoke(D.Target(1),12);
    Exit;
  B499:
    D.Release(1);
    begin D.Step(581); goto B581 end;
  B503:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(547); goto B547 end else begin D.Step(521); goto B521 end;
  B521:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := Ord(v9 > 79);
    if v10=0 then begin D.Step(516); goto B516 end else begin D.Step(542); goto B542 end;
  B542:
    D.Words[D.Check(D.Frame^+9)] := 79;
    begin D.Step(516); goto B516 end;
  B547:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Pool()+104;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v5);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 566;
    D.Invoke(D.Target(1),12);
    Exit;
  B566:
    D.Release(1);
    begin D.Step(581); goto B581 end;
  B570:
    v1 := D.Argument();
    v2 := D.Pool()+106;
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 581;
    D.Invoke(D.Target(1),12);
    Exit;
  B581:
    D.Finished^ := True;
    Exit;
  B584:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B585, B611, B617, B620, B630, B632, B644, B648, B661, B666, B687, B692, B711, B715, B726, B734, B736, B746, B747, B750;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      585: goto B585;
      611: goto B611;
      617: goto B617;
      620: goto B620;
      630: goto B630;
      632: goto B632;
      644: goto B644;
      648: goto B648;
      661: goto B661;
      666: goto B666;
      687: goto B687;
      692: goto B692;
      711: goto B711;
      715: goto B715;
      726: goto B726;
      734: goto B734;
      736: goto B736;
      746: goto B746;
      747: goto B747;
      750: goto B750;
    else D.Trap('invalid continuation') end;
  B585:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+129;
    D.Words[D.Check(D.Frame^+12)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v4 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Pool()+111;
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 611;
    D.Invoke(D.Target(1),12);
    Exit;
  B611:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(715); goto B715 end else begin D.Step(617); goto B617 end;
  B617:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B620:
    v1 := D.Pool()+115;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 630;
    D.Invoke(D.Target(1),12);
    Exit;
  B630:
    begin D.Step(726); goto B726 end;
  B632:
    v1 := D.Pool()+117;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 644;
    D.Invoke(D.Target(1),12);
    Exit;
  B644:
    D.Release(1);
    begin D.Step(726); goto B726 end;
  B648:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    begin D.Step(661); goto B661 end;
  B661:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(692); goto B692 end else begin D.Step(666); goto B666 end;
  B666:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := Ord(v9 > 79);
    if v10=0 then begin D.Step(661); goto B661 end else begin D.Step(687); goto B687 end;
  B687:
    D.Words[D.Check(D.Frame^+9)] := 79;
    begin D.Step(661); goto B661 end;
  B692:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Pool()+119;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v5);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 711;
    D.Invoke(D.Target(1),12);
    Exit;
  B711:
    D.Release(1);
    begin D.Step(726); goto B726 end;
  B715:
    v1 := D.Argument();
    v2 := D.Pool()+121;
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 726;
    D.Invoke(D.Target(1),12);
    Exit;
  B726:
    v1 := D.Pool()+123;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 734;
    D.Invoke(D.Target(1),10);
    Exit;
  B734:
    v1 := D.Argument();
    if v1=0 then begin D.Step(747); goto B747 end else begin D.Step(736); goto B736 end;
  B736:
    v1 := D.Pool()+128;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 746;
    D.Invoke(D.Target(1),12);
    Exit;
  B746:
    D.ReturnFrame();
    Exit;
  B747:
    D.Finished^ := True;
    Exit;
  B750:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B751, B779, B784, B792, B802, B810, B814, B822, B830;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      751: goto B751;
      779: goto B779;
      784: goto B784;
      792: goto B792;
      802: goto B802;
      810: goto B810;
      814: goto B814;
      822: goto B822;
      830: goto B830;
    else D.Trap('invalid continuation') end;
  B751:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.Words[D.Check(D.Frame^+10)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    D.Words[D.Check(D.Frame^+11)] := v14;
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(779); goto B779 end;
  B779:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(830); goto B830 end else begin D.Step(784); goto B784 end;
  B784:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+15)] := v5;
    begin D.Step(792); goto B792 end;
  B792:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := Ord(v3 <> v6);
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(822); goto B822 end else begin D.Step(802); goto B802 end;
  B802:
    v1 := D.Check(D.Frame^+15);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(814); goto B814 end else begin D.Step(810); goto B810 end;
  B810:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B814:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(792); goto B792 end;
  B822:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(779); goto B779 end;
  B830:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B832, B849, B880, B894, B902, B911;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      832: goto B832;
      849: goto B849;
      880: goto B880;
      894: goto B894;
      902: goto B902;
      911: goto B911;
    else D.Trap('invalid continuation') end;
  B832:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := Ord(v3 >= 1);
    if v4=0 then begin D.Step(911); goto B911 end else begin D.Step(849); goto B849 end;
  B849:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v5) * (v6));
    Inc(D.Words[D.Check(v1)],v7);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Check(D.Frame^+4)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v8)+(v10))];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    if (v14<0) or (v14>v15) then D.Trap('range');
    v16 := D.Words[D.Check(Int64(v13)+(v14))];
    v17 := LongInt(Int64(v12) - (v16));
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(D.Frame^+7)] := v18;
    v19 := Ord(v18 > 0);
    if v19=0 then begin D.Step(894); goto B894 end else begin D.Step(880); goto B880 end;
  B880:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) * (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+(v6))] := v8;
    begin D.Step(902); goto B902 end;
  B894:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 0;
    begin D.Step(902); goto B902 end;
  B902:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(849); goto B849 end else begin D.Step(911); goto B911 end;
  B911:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+(0))] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B918, B941, B944, B959, B980;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      918: goto B918;
      941: goto B941;
      944: goto B944;
      959: goto B959;
      980: goto B980;
    else D.Trap('invalid continuation') end;
  B918:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := Ord(v10 > 2047);
    if v11=0 then begin D.Step(944); goto B944 end else begin D.Step(941); goto B941 end;
  B941:
    D.ResultWord(10);
    PC := 944;
    D.Enter(53,D.Frame^);
    Exit;
  B944:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 1;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := Ord(v5 >= 1);
    if v6=0 then begin D.Step(980); goto B980 end else begin D.Step(959); goto B959 end;
  B959:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Global(2);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(959); goto B959 end else begin D.Step(980); goto B980 end;
  B980:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B981, B984;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      981: goto B981;
      984: goto B984;
    else D.Trap('invalid continuation') end;
  B981:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 984;
    D.Enter(5,D.Frame^);
    Exit;
  B984:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Reserve(0);
    v3 := LongInt(Int64(v2) - (1));
    Dec(D.Words[D.Check(v3)],1);
    D.RestoreValues(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B992, B998, B1000;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      992: goto B992;
      998: goto B998;
      1000: goto B1000;
    else D.Trap('invalid continuation') end;
  B992:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1000); goto B1000 end else begin D.Step(998); goto B998 end;
  B998:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(2)] := v1;
    begin D.Step(1000); goto B1000 end;
  B1000:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1001, B1027, B1040, B1043, B1060, B1063, B1065, B1070, B1075, B1078, B1081, B1086, B1095, B1098, B1106, B1109, B1112, B1117, B1126, B1129, B1137;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1001: goto B1001;
      1027: goto B1027;
      1040: goto B1040;
      1043: goto B1043;
      1060: goto B1060;
      1063: goto B1063;
      1065: goto B1065;
      1070: goto B1070;
      1075: goto B1075;
      1078: goto B1078;
      1081: goto B1081;
      1086: goto B1086;
      1095: goto B1095;
      1098: goto B1098;
      1106: goto B1106;
      1109: goto B1109;
      1112: goto B1112;
      1117: goto B1117;
      1126: goto B1126;
      1129: goto B1129;
      1137: goto B1137;
    else D.Trap('invalid continuation') end;
  B1001:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.Words[D.Check(D.Frame^+10)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    D.Words[D.Check(D.Frame^+11)] := v14;
    begin D.Step(1027); goto B1027 end;
  B1027:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(1043); goto B1043 end else begin D.Step(1040); goto B1040 end;
  B1040:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1043:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+11);
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v5 <= 0);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1063); goto B1063 end end else begin D.Step(1060); goto B1060 end;
  B1060:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(1063); goto B1063 end;
  B1063:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1027); goto B1027 end else begin D.Step(1065); goto B1065 end;
  B1065:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1109); goto B1109 end else begin D.Step(1070); goto B1070 end;
  B1070:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1078); goto B1078 end else begin D.Step(1075); goto B1075 end;
  B1075:
    D.ResultWord(0);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1078:
    D.Words[D.Check(D.Frame^+12)] := 32;
    begin D.Step(1081); goto B1081 end;
  B1081:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1106); goto B1106 end else begin D.Step(1086); goto B1086 end;
  B1086:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1098); goto B1098 end else begin D.Step(1095); goto B1095 end;
  B1095:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1098:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+11);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1081); goto B1081 end;
  B1106:
    D.ResultWord(0);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1109:
    D.Words[D.Check(D.Frame^+13)] := 32;
    begin D.Step(1112); goto B1112 end;
  B1112:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1137); goto B1137 end else begin D.Step(1117); goto B1117 end;
  B1117:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1129); goto B1129 end else begin D.Step(1126); goto B1126 end;
  B1126:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1129:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1112); goto B1112 end;
  B1137:
    D.ResultWord(0);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1140, B1144;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1140: goto B1140;
      1144: goto B1144;
    else D.Trap('invalid continuation') end;
  B1140:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1144;
    D.Enter(8,D.Frame^);
    Exit;
  B1144:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(0);
    v3 := LongInt(Int64(v2) - (1));
    Dec(D.Words[D.Check(v3)],1);
    v4 := D.Argument();
    D.RestoreValues(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1152, B1178, B1201, B1204, B1206, B1211, B1224;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1152: goto B1152;
      1178: goto B1178;
      1201: goto B1201;
      1204: goto B1204;
      1206: goto B1206;
      1211: goto B1211;
      1224: goto B1224;
    else D.Trap('invalid continuation') end;
  B1152:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.Words[D.Check(D.Frame^+10)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    D.Words[D.Check(D.Frame^+11)] := v14;
    begin D.Step(1178); goto B1178 end;
  B1178:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v8)],1);
    v9 := D.Check(D.Frame^+11);
    Dec(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := Ord(v10 <= 0);
    if v11<>0 then begin D.ResultWord(1); begin D.Step(1204); goto B1204 end end else begin D.Step(1201); goto B1201 end;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(1204); goto B1204 end;
  B1204:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1178); goto B1178 end else begin D.Step(1206); goto B1206 end;
  B1206:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1224); goto B1224 end else begin D.Step(1211); goto B1211 end;
  B1211:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v4)],1);
    begin D.Step(1206); goto B1206 end;
  B1224:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B1225;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1225: goto B1225;
    else D.Trap('invalid continuation') end;
  B1225:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(RolDWord(Cardinal(v2),9 and 31));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := v3 and (255);
    v5 := LongInt(Int64(v4) - (128));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B1240;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1240: goto B1240;
    else D.Trap('invalid continuation') end;
  B1240:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(RolDWord(Cardinal(v4),9 and 31));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Check(Int64(v6)+128);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := -(256);
    v11 := v9 and (v10);
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := v11 or (v12);
    v14 := LongInt(RorDWord(Cardinal(v13),9 and 31));
    D.Words[D.Check(Int64(v8)+0)] := v14;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B1266;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1266: goto B1266;
    else D.Trap('invalid continuation') end;
  B1266:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(RolDWord(Cardinal(v3),9 and 31));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := v4 and (255);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := v7 and (255);
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := -(256);
    v11 := v9 and (v10);
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := v11 or (v12);
    v14 := LongInt(RorDWord(Cardinal(v13),9 and 31));
    D.ResultWord(v14);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B1297;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1297: goto B1297;
    else D.Trap('invalid continuation') end;
  B1297:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := RealBits(v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B1302;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1302: goto B1302;
    else D.Trap('invalid continuation') end;
  B1302:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Trunc(RealValue(v2));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B1307, B1313, B1316, B1317, B1324, B1328, B1332;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1307: goto B1307;
      1313: goto B1313;
      1316: goto B1316;
      1317: goto B1317;
      1324: goto B1324;
      1328: goto B1328;
      1332: goto B1332;
    else D.Trap('invalid continuation') end;
  B1307:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1317); goto B1317 end else begin D.Step(1313); goto B1313 end;
  B1313:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1316;
    D.Enter(57,D.Frame^);
    Exit;
  B1316:
    D.ReturnFrame();
    Exit;
  B1317:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1328); goto B1328 end else begin D.Step(1324); goto B1324 end;
  B1324:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1328:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 1332;
    D.Enter(57,D.Frame^);
    Exit;
  B1332:
    v1 := D.Argument();
    v2 := RealBits(-RealValue(v1));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1334, B1346, B1349, B1355, B1364, B1365, B1375;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1334: goto B1334;
      1346: goto B1346;
      1349: goto B1349;
      1355: goto B1355;
      1364: goto B1364;
      1365: goto B1365;
      1375: goto B1375;
    else D.Trap('invalid continuation') end;
  B1334:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := RealBits(Abs(RealValue(v2)));
    v4 := Ord(((v3 and $7fffffff)<=$7f800000) and True and (RealValue(v3)>RealValue(1325400064)));
    v5 := Ord(((v3 and $7fffffff)<=$7f800000) and True and (RealValue(v3)<RealValue(1325400064)));
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1349); goto B1349 end else begin D.Step(1346); goto B1346 end;
  B1346:
    D.ResultWord(1);
    PC := 1349;
    D.Enter(53,D.Frame^);
    Exit;
  B1349:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(0)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(0)));
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1365); goto B1365 end else begin D.Step(1355); goto B1355 end;
  B1355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(RealValue(v1) + RealValue(1056964608));
    D.ResultWord(v2);
    PC := 1364;
    D.Enter(58,D.Frame^);
    Exit;
  B1364:
    D.ReturnFrame();
    Exit;
  B1365:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(-RealValue(v1));
    v3 := RealBits(RealValue(v2) + RealValue(1056964608));
    D.ResultWord(v3);
    PC := 1375;
    D.Enter(58,D.Frame^);
    Exit;
  B1375:
    v1 := D.Argument();
    v2 := -(v1);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B1377, B1386, B1389, B1390, B1394, B1398, B1404, B1407;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1377: goto B1377;
      1386: goto B1386;
      1389: goto B1389;
      1390: goto B1390;
      1394: goto B1394;
      1398: goto B1398;
      1404: goto B1404;
      1407: goto B1407;
    else D.Trap('invalid continuation') end;
  B1377:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(0)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(0)));
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(1390); goto B1390 end else begin D.Step(1386); goto B1386 end;
  B1386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1389;
    D.Enter(58,D.Frame^);
    Exit;
  B1389:
    D.ReturnFrame();
    Exit;
  B1390:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(-RealValue(v1));
    D.ResultWord(v2);
    PC := 1394;
    D.Enter(58,D.Frame^);
    Exit;
  B1394:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    PC := 1398;
    D.Enter(57,D.Frame^);
    Exit;
  B1398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(-RealValue(v1));
    v3 := D.Argument();
    v4 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v3)>RealValue(v2)));
    v5 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v3)<RealValue(v2)));
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1407); goto B1407 end else begin D.Step(1404); goto B1404 end;
  B1404:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(v1);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1407:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(v1);
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1412, B1421, B1423, B1429, B1432, B1435, B1441, B1450, B1452, B1457, B1515;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1412: goto B1412;
      1421: goto B1421;
      1423: goto B1423;
      1429: goto B1429;
      1432: goto B1432;
      1435: goto B1435;
      1441: goto B1441;
      1450: goto B1450;
      1452: goto B1452;
      1457: goto B1457;
      1515: goto B1515;
    else D.Trap('invalid continuation') end;
  B1412:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(0)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(0)));
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1423); goto B1423 end else begin D.Step(1421); goto B1421 end;
  B1421:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1423:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(0)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(0)));
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1432); goto B1432 end else begin D.Step(1429); goto B1429 end;
  B1429:
    D.ResultWord(2);
    PC := 1432;
    D.Enter(53,D.Frame^);
    Exit;
  B1432:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1435;
    D.Enter(54,D.Frame^);
    Exit;
  B1435:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := v1 and (1);
    if v2=0 then begin D.Step(1452); goto B1452 end else begin D.Step(1441); goto B1441 end;
  B1441:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+4);
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1450;
    D.Enter(55,D.Frame^);
    Exit;
  B1450:
    begin D.Step(1457); goto B1457 end;
  B1452:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1457;
    D.Enter(55,D.Frame^);
    Exit;
  B1457:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(RealValue(1051703935) * RealValue(v1));
    v3 := RealBits(RealValue(v2) + RealValue(1063670304));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := RealBits(RealValue(1056964622) + RealValue(v4));
    if RealValue(v5)=0 then D.Trap('real division by zero');
    v6 := RealBits(RealValue(1052402576) / RealValue(v5));
    v7 := RealBits(RealValue(v3) - RealValue(v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    if RealValue(v9)=0 then D.Trap('real division by zero');
    v10 := RealBits(RealValue(v8) / RealValue(v9));
    v11 := RealBits(RealValue(v7) + RealValue(v10));
    v12 := RealBits(RealValue(v11) * RealValue(1056964608));
    D.Words[D.Check(D.Frame^+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    if RealValue(v14)=0 then D.Trap('real division by zero');
    v15 := RealBits(RealValue(v13) / RealValue(v14));
    v16 := RealBits(RealValue(v12) + RealValue(v15));
    v17 := RealBits(RealValue(v16) * RealValue(1056964608));
    D.Words[D.Check(D.Frame^+6)] := v17;
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := SarLongInt(v18,1 and 31);
    D.ResultWord(v17);
    D.ResultWord(v19);
    PC := 1515;
    D.Enter(56,D.Frame^);
    Exit;
  B1515:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1516, B1536, B1542, B1552, B1554, B1560, B1563, B1605;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1516: goto B1516;
      1536: goto B1536;
      1542: goto B1542;
      1552: goto B1552;
      1554: goto B1554;
      1560: goto B1560;
      1563: goto B1563;
      1605: goto B1605;
    else D.Trap('invalid continuation') end;
  B1516:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if RealValue(1060205080)=0 then D.Trap('real division by zero');
    v3 := RealBits(RealValue(v2) / RealValue(1060205080));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := RealBits(RealValue(v3) + RealValue(1056964608));
    D.ResultWord(v4);
    PC := 1536;
    D.Enter(60,D.Frame^);
    Exit;
  B1536:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 1542;
    D.Enter(59,D.Frame^);
    Exit;
  B1542:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) - RealValue(v2));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := -(128);
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(1554); goto B1554 end else begin D.Step(1552); goto B1552 end;
  B1552:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1554:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 127);
    if v2=0 then begin D.Step(1563); goto B1563 end else begin D.Step(1560); goto B1560 end;
  B1560:
    D.ResultWord(3);
    PC := 1563;
    D.Enter(53,D.Frame^);
    Exit;
  B1563:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(RealValue(v1) * RealValue(v1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := RealBits(RealValue(1030510179) * RealValue(v3));
    v5 := RealBits(RealValue(1088872875) + RealValue(v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := RealBits(RealValue(v5) * RealValue(v6));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := RealBits(RealValue(1101433788) + RealValue(v8));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := RealBits(RealValue(v9) - RealValue(v10));
    if RealValue(v11)=0 then D.Trap('real division by zero');
    v12 := RealBits(RealValue(v7) / RealValue(v11));
    v13 := RealBits(RealValue(v12) + RealValue(1056964608));
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := LongInt(Int64(v14) + (1));
    D.ResultWord(v13);
    D.ResultWord(v15);
    PC := 1605;
    D.Enter(56,D.Frame^);
    Exit;
  B1605:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1606, B1615, B1618, B1621, B1627, B1698;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1606: goto B1606;
      1615: goto B1615;
      1618: goto B1618;
      1621: goto B1621;
      1627: goto B1627;
      1698: goto B1698;
    else D.Trap('invalid continuation') end;
  B1606:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(0)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(0)));
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(1618); goto B1618 end else begin D.Step(1615); goto B1615 end;
  B1615:
    D.ResultWord(4);
    PC := 1618;
    D.Enter(53,D.Frame^);
    Exit;
  B1618:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1621;
    D.Enter(54,D.Frame^);
    Exit;
  B1621:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1627;
    D.Enter(55,D.Frame^);
    Exit;
  B1627:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(RealValue(1068827891) * RealValue(v1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := RealBits(RealValue(v2) - RealValue(1065353216));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := RealBits(RealValue(v4) + RealValue(1065353216));
    if RealValue(v5)=0 then D.Trap('real division by zero');
    v6 := RealBits(RealValue(v3) / RealValue(v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := RealBits(RealValue(v6) * RealValue(v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := RealBits(RealValue(v10) * RealValue(1050287387));
    v12 := RealBits(RealValue(1053597688) + RealValue(v11));
    v13 := RealBits(RealValue(v9) * RealValue(v12));
    v14 := RealBits(RealValue(1059760858) + RealValue(v13));
    v15 := RealBits(RealValue(v8) * RealValue(v14));
    v16 := RealBits(RealValue(1073741824) + RealValue(v15));
    D.Words[D.Check(D.Frame^+8)] := v16;
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := RealBits(RealValue(v17) * RealValue(v18));
    D.Words[D.Check(D.Frame^+8)] := v19;
    D.ResultWord(1060205080);
    D.SaveValues();
    v20 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v20);
    PC := 1698;
    D.Enter(59,D.Frame^);
    Exit;
  B1698:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) * RealValue(v2));
    v5 := RealBits(RealValue(v4) - RealValue(1051816473));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := RealBits(RealValue(v5) + RealValue(v6));
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B1709, B1721, B1728, B1753, B1759, B1762, B1764, B1767, B1788, B1796, B1801, B1805;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      1709: goto B1709;
      1721: goto B1721;
      1728: goto B1728;
      1753: goto B1753;
      1759: goto B1759;
      1762: goto B1762;
      1764: goto B1764;
      1767: goto B1767;
      1788: goto B1788;
      1796: goto B1796;
      1801: goto B1801;
      1805: goto B1805;
    else D.Trap('invalid continuation') end;
  B1709:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(((v3 and $7fffffff)<=$7f800000) and True and (RealValue(v3)>RealValue(0)));
    v5 := Ord(((v3 and $7fffffff)<=$7f800000) and True and (RealValue(v3)<RealValue(0)));
    v6 := Ord(v4 < v5);
    if v6=0 then begin D.Step(1728); goto B1728 end else begin D.Step(1721); goto B1721 end;
  B1721:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := RealBits(-RealValue(v1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (2));
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(1728); goto B1728 end;
  B1728:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := RealBits(RealValue(v1) * RealValue(1059256707));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Trunc(RealValue(v2));
    v4 := RealBits(v3);
    v5 := RealBits(RealValue(v2) - RealValue(v4));
    v6 := RealBits(Abs(RealValue(v5)));
    v7 := Ord(((v6 and $7fffffff)<=$7f800000) and True and (RealValue(v6)>RealValue(1065353216)));
    v8 := Ord(((v6 and $7fffffff)<=$7f800000) and True and (RealValue(v6)<RealValue(1065353216)));
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1767); goto B1767 end else begin D.Step(1753); goto B1753 end;
  B1753:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1764); goto B1764 end else begin D.Step(1759); goto B1759 end;
  B1759:
    D.ResultWord(5);
    PC := 1762;
    D.Enter(53,D.Frame^);
    Exit;
  B1762:
    begin D.Step(1767); goto B1767 end;
  B1764:
    D.ResultWord(6);
    PC := 1767;
    D.Enter(53,D.Frame^);
    Exit;
  B1767:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Trunc(RealValue(v1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := RealBits(v4);
    v6 := RealBits(RealValue(v3) - RealValue(v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := v9 and (3);
    D.Words[D.Check(D.Frame^+4)] := v10;
    v11 := v10 and (1);
    if v11=0 then begin D.Step(1796); goto B1796 end else begin D.Step(1788); goto B1788 end;
  B1788:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := RealBits(RealValue(1065353216) - RealValue(v1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(1796); goto B1796 end;
  B1796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(1805); goto B1805 end else begin D.Step(1801); goto B1801 end;
  B1801:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := RealBits(RealValue(0) - RealValue(v1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(1805); goto B1805 end;
  B1805:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := RealBits(RealValue(v1) * RealValue(v1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := RealBits(RealValue(1125251079) * RealValue(v3));
    v5 := RealBits(RealValue(v4) + RealValue(-967287528));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := RealBits(RealValue(v5) * RealValue(v6));
    v8 := RealBits(RealValue(v7) + RealValue(1222042851));
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := RealBits(RealValue(v8) * RealValue(v9));
    v11 := RealBits(RealValue(v10) + RealValue(-896083848));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := RealBits(RealValue(v11) * RealValue(v12));
    v14 := RealBits(RealValue(v13) + RealValue(1263481434));
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := RealBits(RealValue(v14) * RealValue(v15));
    D.Words[D.Check(D.Frame^+11)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := RealBits(RealValue(v17) + RealValue(1124378442));
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := RealBits(RealValue(v18) * RealValue(v19));
    v21 := RealBits(RealValue(v20) + RealValue(1175706723));
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := RealBits(RealValue(v21) * RealValue(v22));
    v24 := RealBits(RealValue(v23) + RealValue(1221021288));
    v25 := D.Words[D.Check(D.Frame^+8)];
    v26 := RealBits(RealValue(v24) * RealValue(v25));
    v27 := RealBits(RealValue(v26) + RealValue(1258547151));
    D.Words[D.Check(D.Frame^+12)] := v27;
    v28 := D.Words[D.Check(D.Frame^+11)];
    v29 := D.Words[D.Check(D.Frame^+12)];
    if RealValue(v29)=0 then D.Trap('real division by zero');
    v30 := RealBits(RealValue(v28) / RealValue(v29));
    D.ResultWord(v30);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B1885, B1892, B1896, B1900;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1885: goto B1885;
      1892: goto B1892;
      1896: goto B1896;
      1900: goto B1900;
    else D.Trap('invalid continuation') end;
  B1885:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(0)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(0)));
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(1896); goto B1896 end else begin D.Step(1892); goto B1892 end;
  B1892:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(RealValue(0) - RealValue(v1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1896); goto B1896 end;
  B1896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1900;
    D.Enter(61,D.Frame^);
    Exit;
  B1900:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B1901, B1906;
  var v1, v2: LongInt;
  begin
    case PC of
      1901: goto B1901;
      1906: goto B1906;
    else D.Trap('invalid continuation') end;
  B1901:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1906;
    D.Enter(61,D.Frame^);
    Exit;
  B1906:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B1907;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      1907: goto B1907;
    else D.Trap('invalid continuation') end;
  B1907:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := RealBits(RealValue(v2) * RealValue(v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := RealBits(RealValue(1098988200) * RealValue(v4));
    v6 := RealBits(RealValue(v5) + RealValue(1132869238));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := RealBits(RealValue(v6) * RealValue(v7));
    v9 := RealBits(RealValue(v8) + RealValue(1150296304));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := RealBits(RealValue(v9) * RealValue(v10));
    v12 := RealBits(RealValue(v11) + RealValue(1155435776));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := RealBits(RealValue(v12) * RealValue(v13));
    v15 := RealBits(RealValue(v14) + RealValue(1147155020));
    D.Words[D.Check(D.Frame^+6)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := RealBits(RealValue(v16) + RealValue(1114362866));
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := RealBits(RealValue(v17) * RealValue(v18));
    v20 := RealBits(RealValue(v19) + RealValue(1141248251));
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := RealBits(RealValue(v20) * RealValue(v21));
    v23 := RealBits(RealValue(v22) + RealValue(1154504980));
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := RealBits(RealValue(v23) * RealValue(v24));
    v26 := RealBits(RealValue(v25) + RealValue(1157756251));
    v27 := D.Words[D.Check(D.Frame^+5)];
    v28 := RealBits(RealValue(v26) * RealValue(v27));
    v29 := RealBits(RealValue(v28) + RealValue(1147155020));
    if RealValue(v29)=0 then D.Trap('real division by zero');
    v30 := RealBits(RealValue(v15) / RealValue(v29));
    D.Words[D.Check(D.Frame^+6)] := v30;
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := RealBits(RealValue(v30) * RealValue(v31));
    D.ResultWord(v32);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B1998, B2009, B2012, B2013, B2023, B2038, B2041, B2064;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1998: goto B1998;
      2009: goto B2009;
      2012: goto B2012;
      2013: goto B2013;
      2023: goto B2023;
      2038: goto B2038;
      2041: goto B2041;
      2064: goto B2064;
    else D.Trap('invalid continuation') end;
  B1998:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(1054086094)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(1054086094)));
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(2013); goto B2013 end else begin D.Step(2009); goto B2009 end;
  B2009:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2012;
    D.Enter(64,D.Frame^);
    Exit;
  B2012:
    D.ReturnFrame();
    Exit;
  B2013:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(1075479162)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(1075479162)));
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2041); goto B2041 end else begin D.Step(2023); goto B2023 end;
  B2023:
    D.ResultWord(1070141403);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    if RealValue(v1)=0 then D.Trap('real division by zero');
    v2 := RealBits(RealValue(1065353216) / RealValue(v1));
    D.ResultWord(v2);
    PC := 2038;
    D.Enter(64,D.Frame^);
    Exit;
  B2038:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) - RealValue(v2));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B2041:
    D.ResultWord(1061752794);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(RealValue(v1) - RealValue(1065353216));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := RealBits(RealValue(v3) + RealValue(1065353216));
    if RealValue(v4)=0 then D.Trap('real division by zero');
    v5 := RealBits(RealValue(v2) / RealValue(v4));
    D.ResultWord(v5);
    PC := 2064;
    D.Enter(64,D.Frame^);
    Exit;
  B2064:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) + RealValue(v2));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B2067, B2074, B2077, B2078, B2085;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2067: goto B2067;
      2074: goto B2074;
      2077: goto B2077;
      2078: goto B2078;
      2085: goto B2085;
    else D.Trap('invalid continuation') end;
  B2067:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(0)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(0)));
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2078); goto B2078 end else begin D.Step(2074); goto B2074 end;
  B2074:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2077;
    D.Enter(65,D.Frame^);
    Exit;
  B2077:
    D.ReturnFrame();
    Exit;
  B2078:
    D.ResultWord(0);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(RealValue(0) - RealValue(v1));
    D.ResultWord(v2);
    PC := 2085;
    D.Enter(65,D.Frame^);
    Exit;
  B2085:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) - RealValue(v2));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B2088, B2098, B2104, B2110, B2116, B2122, B2128, B2141, B2144, B2155, B2158, B2164, B2169, B2170, B2179;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2088: goto B2088;
      2098: goto B2098;
      2104: goto B2104;
      2110: goto B2110;
      2116: goto B2116;
      2122: goto B2122;
      2128: goto B2128;
      2141: goto B2141;
      2144: goto B2144;
      2155: goto B2155;
      2158: goto B2158;
      2164: goto B2164;
      2169: goto B2169;
      2170: goto B2170;
      2179: goto B2179;
    else D.Trap('invalid continuation') end;
  B2088:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(((v3 and $7fffffff)<=$7f800000) and True and (RealValue(v3)>RealValue(0)));
    v5 := Ord(((v3 and $7fffffff)<=$7f800000) and True and (RealValue(v3)<RealValue(0)));
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2116); goto B2116 end else begin D.Step(2098); goto B2098 end;
  B2098:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(0)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(0)));
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(2110); goto B2110 end else begin D.Step(2104); goto B2104 end;
  B2104:
    D.ResultWord(1070141403);
    D.ReturnFrame();
    Exit;
  B2110:
    D.ResultWord(-1077342245);
    D.ReturnFrame();
    Exit;
  B2116:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(0)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(0)));
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(2158); goto B2158 end else begin D.Step(2122); goto B2122 end;
  B2122:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(0)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(0)));
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(2144); goto B2144 end else begin D.Step(2128); goto B2128 end;
  B2128:
    D.ResultWord(1078530011);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if RealValue(v2)=0 then D.Trap('real division by zero');
    v3 := RealBits(RealValue(v1) / RealValue(v2));
    v4 := RealBits(RealValue(0) - RealValue(v3));
    D.ResultWord(v4);
    PC := 2141;
    D.Enter(65,D.Frame^);
    Exit;
  B2141:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) - RealValue(v2));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B2144:
    D.ResultWord(-1068953637);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if RealValue(v2)=0 then D.Trap('real division by zero');
    v3 := RealBits(RealValue(v1) / RealValue(v2));
    D.ResultWord(v3);
    PC := 2155;
    D.Enter(65,D.Frame^);
    Exit;
  B2155:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) + RealValue(v2));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B2158:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(0)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(0)));
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2170); goto B2170 end else begin D.Step(2164); goto B2164 end;
  B2164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if RealValue(v2)=0 then D.Trap('real division by zero');
    v3 := RealBits(RealValue(v1) / RealValue(v2));
    D.ResultWord(v3);
    PC := 2169;
    D.Enter(65,D.Frame^);
    Exit;
  B2169:
    D.ReturnFrame();
    Exit;
  B2170:
    D.ResultWord(0);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if RealValue(v2)=0 then D.Trap('real division by zero');
    v3 := RealBits(RealValue(v1) / RealValue(v2));
    v4 := RealBits(RealValue(0) - RealValue(v3));
    D.ResultWord(v4);
    PC := 2179;
    D.Enter(65,D.Frame^);
    Exit;
  B2179:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) - RealValue(v2));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2182, B2189, B2195, B2205, B2207, B2217, B2223, B2234, B2240, B2250, B2254, B2255, B2265, B2269, B2276, B2279;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2182: goto B2182;
      2189: goto B2189;
      2195: goto B2195;
      2205: goto B2205;
      2207: goto B2207;
      2217: goto B2217;
      2223: goto B2223;
      2234: goto B2234;
      2240: goto B2240;
      2250: goto B2250;
      2254: goto B2254;
      2255: goto B2255;
      2265: goto B2265;
      2269: goto B2269;
      2276: goto B2276;
      2279: goto B2279;
    else D.Trap('invalid continuation') end;
  B2182:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(0)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(0)));
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2195); goto B2195 end else begin D.Step(2189); goto B2189 end;
  B2189:
    D.ResultWord(1070141403);
    D.ReturnFrame();
    Exit;
  B2195:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(1065353216)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(1065353216)));
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2207); goto B2207 end else begin D.Step(2205); goto B2205 end;
  B2205:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2207:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(-1082130432)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(-1082130432)));
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2223); goto B2223 end else begin D.Step(2217); goto B2217 end;
  B2217:
    D.ResultWord(1078530009);
    D.ReturnFrame();
    Exit;
  B2223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(Abs(RealValue(v1)));
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(1065353216)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(1065353216)));
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(2276); goto B2276 end else begin D.Step(2234); goto B2234 end;
  B2234:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(0)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(0)));
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2255); goto B2255 end else begin D.Step(2240); goto B2240 end;
  B2240:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(RealValue(v1) * RealValue(v1));
    v3 := RealBits(RealValue(1065353216) - RealValue(v2));
    D.ResultWord(v3);
    PC := 2250;
    D.Enter(12,D.Frame^);
    Exit;
  B2250:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    if RealValue(v1)=0 then D.Trap('real division by zero');
    v3 := RealBits(RealValue(v2) / RealValue(v1));
    D.ResultWord(v3);
    PC := 2254;
    D.Enter(17,D.Frame^);
    Exit;
  B2254:
    D.ReturnFrame();
    Exit;
  B2255:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(RealValue(v1) * RealValue(v1));
    v3 := RealBits(RealValue(1065353216) - RealValue(v2));
    D.ResultWord(v3);
    PC := 2265;
    D.Enter(12,D.Frame^);
    Exit;
  B2265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    if RealValue(v1)=0 then D.Trap('real division by zero');
    v3 := RealBits(RealValue(v2) / RealValue(v1));
    D.ResultWord(v3);
    PC := 2269;
    D.Enter(17,D.Frame^);
    Exit;
  B2269:
    v1 := D.Argument();
    v2 := RealBits(RealValue(v1) + RealValue(1078530009));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B2276:
    D.ResultWord(8);
    PC := 2279;
    D.Enter(53,D.Frame^);
    Exit;
  B2279:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2281, B2288, B2290, B2300, B2306, B2316, B2322, B2333, B2345, B2349, B2350, B2353;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2281: goto B2281;
      2288: goto B2288;
      2290: goto B2290;
      2300: goto B2300;
      2306: goto B2306;
      2316: goto B2316;
      2322: goto B2322;
      2333: goto B2333;
      2345: goto B2345;
      2349: goto B2349;
      2350: goto B2350;
      2353: goto B2353;
    else D.Trap('invalid continuation') end;
  B2281:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(0)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(0)));
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2290); goto B2290 end else begin D.Step(2288); goto B2288 end;
  B2288:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2290:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(1065353216)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(1065353216)));
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2306); goto B2306 end else begin D.Step(2300); goto B2300 end;
  B2300:
    D.ResultWord(1070141403);
    D.ReturnFrame();
    Exit;
  B2306:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(-1082130432)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(-1082130432)));
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2322); goto B2322 end else begin D.Step(2316); goto B2316 end;
  B2316:
    D.ResultWord(-1077342245);
    D.ReturnFrame();
    Exit;
  B2322:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(Abs(RealValue(v1)));
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(1065353216)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(1065353216)));
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(2350); goto B2350 end else begin D.Step(2333); goto B2333 end;
  B2333:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := RealBits(RealValue(v2) * RealValue(v2));
    v4 := RealBits(RealValue(1065353216) - RealValue(v3));
    D.ResultWord(v4);
    PC := 2345;
    D.Enter(12,D.Frame^);
    Exit;
  B2345:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    if RealValue(v2)=0 then D.Trap('real division by zero');
    v4 := RealBits(RealValue(v3) / RealValue(v2));
    D.ResultWord(v4);
    PC := 2349;
    D.Enter(17,D.Frame^);
    Exit;
  B2349:
    D.ReturnFrame();
    Exit;
  B2350:
    D.ResultWord(7);
    PC := 2353;
    D.Enter(53,D.Frame^);
    Exit;
  B2353:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2355, B2361, B2368, B2371, B2373, B2375;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2355: goto B2355;
      2361: goto B2361;
      2368: goto B2368;
      2371: goto B2371;
      2373: goto B2373;
      2375: goto B2375;
    else D.Trap('invalid continuation') end;
  B2355:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 2361;
    D.Enter(16,D.Frame^);
    Exit;
  B2361:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(0)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(0)));
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2373); goto B2373 end else begin D.Step(2368); goto B2368 end;
  B2368:
    D.ResultWord(9);
    PC := 2371;
    D.Enter(53,D.Frame^);
    Exit;
  B2371:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2375;
    D.Enter(15,D.Frame^);
    Exit;
  B2375:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    if RealValue(v1)=0 then D.Trap('real division by zero');
    v3 := RealBits(RealValue(v2) / RealValue(v1));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2378, B2381, B2385;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2378: goto B2378;
      2381: goto B2381;
      2385: goto B2385;
    else D.Trap('invalid continuation') end;
  B2378:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 2381;
    D.Enter(13,D.Frame^);
    Exit;
  B2381:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(-RealValue(v1));
    D.ResultWord(v2);
    PC := 2385;
    D.Enter(13,D.Frame^);
    Exit;
  B2385:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) + RealValue(v2));
    v5 := RealBits(RealValue(v4) * RealValue(1056964608));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2394, B2397, B2401;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2394: goto B2394;
      2397: goto B2397;
      2401: goto B2401;
    else D.Trap('invalid continuation') end;
  B2394:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 2397;
    D.Enter(13,D.Frame^);
    Exit;
  B2397:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(-RealValue(v1));
    D.ResultWord(v2);
    PC := 2401;
    D.Enter(13,D.Frame^);
    Exit;
  B2401:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) - RealValue(v2));
    v5 := RealBits(RealValue(v4) * RealValue(1056964608));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2410, B2421;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2410: goto B2410;
      2421: goto B2421;
    else D.Trap('invalid continuation') end;
  B2410:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := RealBits(RealValue(1073741824) * RealValue(v2));
    D.ResultWord(v3);
    PC := 2421;
    D.Enter(13,D.Frame^);
    Exit;
  B2421:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := RealBits(RealValue(v1) - RealValue(1065353216));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := RealBits(RealValue(v3) + RealValue(1065353216));
    if RealValue(v4)=0 then D.Trap('real division by zero');
    v5 := RealBits(RealValue(v2) / RealValue(v4));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2438, B2447;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2438: goto B2438;
      2447: goto B2447;
    else D.Trap('invalid continuation') end;
  B2438:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(1054759897);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 2447;
    D.Enter(14,D.Frame^);
    Exit;
  B2447:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) * RealValue(v2));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2450, B2462;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2450: goto B2450;
      2462: goto B2462;
    else D.Trap('invalid continuation') end;
  B2450:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := RealBits(RealValue(v3) * RealValue(v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := RealBits(RealValue(v5) * RealValue(v5));
    v7 := RealBits(RealValue(v4) + RealValue(v6));
    D.ResultWord(v7);
    PC := 2462;
    D.Enter(12,D.Frame^);
    Exit;
  B2462:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2463, B2474, B2483, B2500, B2503, B2509, B2512;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2463: goto B2463;
      2474: goto B2474;
      2483: goto B2483;
      2500: goto B2500;
      2503: goto B2503;
      2509: goto B2509;
      2512: goto B2512;
    else D.Trap('invalid continuation') end;
  B2463:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := RealBits(Abs(RealValue(v3)));
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2474;
    D.Enter(26,D.Frame^);
    Exit;
  B2474:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) + RealValue(v2));
    v5 := RealBits(RealValue(v4) * RealValue(1056964608));
    D.ResultWord(v5);
    PC := 2483;
    D.Enter(12,D.Frame^);
    Exit;
  B2483:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := RealBits(RealValue(1073741824) * RealValue(v3));
    if RealValue(v4)=0 then D.Trap('real division by zero');
    v5 := RealBits(RealValue(v2) / RealValue(v4));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(((v6 and $7fffffff)<=$7f800000) and True and (RealValue(v6)>RealValue(0)));
    v8 := Ord(((v6 and $7fffffff)<=$7f800000) and True and (RealValue(v6)<RealValue(0)));
    v9 := Ord(v7 >= v8);
    if v9=0 then begin D.Step(2503); goto B2503 end else begin D.Step(2500); goto B2500 end;
  B2500:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B2503:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(0)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(0)));
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(2512); goto B2512 end else begin D.Step(2509); goto B2509 end;
  B2509:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B2512:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := RealBits(-RealValue(v1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := RealBits(-RealValue(v3));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2517, B2525, B2526, B2531;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2517: goto B2517;
      2525: goto B2525;
      2526: goto B2526;
      2531: goto B2531;
    else D.Trap('invalid continuation') end;
  B2517:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2525;
    D.Enter(26,D.Frame^);
    Exit;
  B2525:
    PC := 2526;
    D.Enter(14,D.Frame^);
    Exit;
  B2526:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2531;
    D.Enter(18,D.Frame^);
    Exit;
  B2531:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2535, B2541, B2547, B2554;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2535: goto B2535;
      2541: goto B2541;
      2547: goto B2547;
      2554: goto B2554;
    else D.Trap('invalid continuation') end;
  B2535:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 2541;
    D.Enter(13,D.Frame^);
    Exit;
  B2541:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 2547;
    D.Enter(16,D.Frame^);
    Exit;
  B2547:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) * RealValue(v2));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    PC := 2554;
    D.Enter(15,D.Frame^);
    Exit;
  B2554:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) * RealValue(v2));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2560, B2566, B2577, B2591;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2560: goto B2560;
      2566: goto B2566;
      2577: goto B2577;
      2591: goto B2591;
    else D.Trap('invalid continuation') end;
  B2560:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 2566;
    D.Enter(13,D.Frame^);
    Exit;
  B2566:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if RealValue(v2)=0 then D.Trap('real division by zero');
    v3 := RealBits(RealValue(1065353216) / RealValue(v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 2577;
    D.Enter(15,D.Frame^);
    Exit;
  B2577:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := RealBits(RealValue(v1) + RealValue(v2));
    v4 := D.Argument();
    v5 := RealBits(RealValue(v4) * RealValue(v3));
    v6 := RealBits(RealValue(v5) * RealValue(1056964608));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    PC := 2591;
    D.Enter(16,D.Frame^);
    Exit;
  B2591:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := RealBits(RealValue(v1) - RealValue(v2));
    v4 := D.Argument();
    v5 := RealBits(RealValue(v4) * RealValue(v3));
    v6 := RealBits(RealValue(v5) * RealValue(1056964608));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2605, B2611, B2623, B2636;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2605: goto B2605;
      2611: goto B2611;
      2623: goto B2623;
      2636: goto B2636;
    else D.Trap('invalid continuation') end;
  B2605:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 2611;
    D.Enter(13,D.Frame^);
    Exit;
  B2611:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if RealValue(v2)=0 then D.Trap('real division by zero');
    v3 := RealBits(RealValue(1065353216) / RealValue(v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 2623;
    D.Enter(16,D.Frame^);
    Exit;
  B2623:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := RealBits(RealValue(v1) + RealValue(v2));
    v4 := D.Argument();
    v5 := RealBits(RealValue(v4) * RealValue(v3));
    if RealValue(1073741824)=0 then D.Trap('real division by zero');
    v6 := RealBits(RealValue(v5) / RealValue(1073741824));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    PC := 2636;
    D.Enter(15,D.Frame^);
    Exit;
  B2636:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := RealBits(RealValue(v1) - RealValue(v2));
    v4 := D.Argument();
    v5 := RealBits(RealValue(v4) * RealValue(v3));
    if RealValue(1073741824)=0 then D.Trap('real division by zero');
    v6 := RealBits(RealValue(v5) / RealValue(1073741824));
    v7 := RealBits(-RealValue(v6));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2651;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2651: goto B2651;
    else D.Trap('invalid continuation') end;
  B2651:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := RealBits(RealValue(v4) * RealValue(v5));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := RealBits(RealValue(v7) * RealValue(v8));
    v10 := RealBits(RealValue(v6) - RealValue(v9));
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := RealBits(RealValue(v11) * RealValue(v12));
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := RealBits(RealValue(v14) * RealValue(v15));
    v17 := RealBits(RealValue(v13) + RealValue(v16));
    D.ResultWord(v10);
    D.ResultWord(v17);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2672;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      2672: goto B2672;
    else D.Trap('invalid continuation') end;
  B2672:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := RealBits(RealValue(v5) * RealValue(v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := RealBits(RealValue(v7) * RealValue(v7));
    v9 := RealBits(RealValue(v6) + RealValue(v8));
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := RealBits(RealValue(v10) * RealValue(v11));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := RealBits(RealValue(v13) * RealValue(v14));
    v16 := RealBits(RealValue(v12) + RealValue(v15));
    v17 := D.Words[D.Check(D.Frame^+8)];
    if RealValue(v17)=0 then D.Trap('real division by zero');
    v18 := RealBits(RealValue(v16) / RealValue(v17));
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := RealBits(RealValue(v19) * RealValue(v20));
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := RealBits(RealValue(v22) * RealValue(v23));
    v25 := RealBits(RealValue(v21) - RealValue(v24));
    v26 := D.Words[D.Check(D.Frame^+8)];
    if RealValue(v26)=0 then D.Trap('real division by zero');
    v27 := RealBits(RealValue(v25) / RealValue(v26));
    D.ResultWord(v18);
    D.ResultWord(v27);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2705, B2714, B2716, B2717, B2720, B2727;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2705: goto B2705;
      2714: goto B2714;
      2716: goto B2716;
      2717: goto B2717;
      2720: goto B2720;
      2727: goto B2727;
    else D.Trap('invalid continuation') end;
  B2705:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(2716); goto B2716 end else begin D.Step(2714); goto B2714 end;
  B2714:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2716:
    D.ResultWord(1);
    begin D.Step(2717); goto B2717 end;
  B2717:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(2727); goto B2727 end else begin D.Step(2720); goto B2720 end;
  B2720:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) * (v1));
    v4 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v4)],1);
    D.ResultWord(v3);
    begin D.Step(2717); goto B2717 end;
  B2727:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B2728, B2737, B2744, B2746, B2752, B2757, B2766, B2769, B2777;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2728: goto B2728;
      2737: goto B2737;
      2744: goto B2744;
      2746: goto B2746;
      2752: goto B2752;
      2757: goto B2757;
      2766: goto B2766;
      2769: goto B2769;
      2777: goto B2777;
    else D.Trap('invalid continuation') end;
  B2728:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(2744); goto B2744 end else begin D.Step(2737); goto B2737 end;
  B2737:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(2746); goto B2746 end;
  B2744:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2746); goto B2746 end;
  B2746:
    D.Words[D.Check(D.Frame^+8)] := 1065353216;
    begin D.Step(2752); goto B2752 end;
  B2752:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2766); goto B2766 end else begin D.Step(2757); goto B2757 end;
  B2757:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := RealBits(RealValue(v1) * RealValue(v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v4)],1);
    begin D.Step(2752); goto B2752 end;
  B2766:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(2777); goto B2777 end else begin D.Step(2769); goto B2769 end;
  B2769:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if RealValue(v1)=0 then D.Trap('real division by zero');
    v2 := RealBits(RealValue(1065353216) / RealValue(v1));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B2777:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2779, B2784;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2779: goto B2779;
      2784: goto B2784;
    else D.Trap('invalid continuation') end;
  B2779:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2784;
    D.Enter(41,D.Frame^);
    Exit;
  B2784:
    v1 := D.Take();
    v2 := LongInt(Int64(v1) - (2));
    D.Store(v2);
    v3 := D.Argument();
    D.RestoreValues(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2790, B2795;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2790: goto B2790;
      2795: goto B2795;
    else D.Trap('invalid continuation') end;
  B2790:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2795;
    D.Enter(41,D.Frame^);
    Exit;
  B2795:
    v1 := D.Take();
    v2 := LongInt(Int64(v1) - (2));
    D.Store(v2);
    v3 := D.Argument();
    D.RestoreValues(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2801;
  begin
    case PC of
      2801: goto B2801;
    else D.Trap('invalid continuation') end;
  B2801:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B2802, B2810, B2813;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2802: goto B2802;
      2810: goto B2810;
      2813: goto B2813;
    else D.Trap('invalid continuation') end;
  B2802:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 2810;
    D.Enter(14,D.Frame^);
    Exit;
  B2810:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) * RealValue(v2));
    D.ResultWord(v4);
    PC := 2813;
    D.Enter(13,D.Frame^);
    Exit;
  B2813:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B2814, B2819;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2814: goto B2814;
      2819: goto B2819;
    else D.Trap('invalid continuation') end;
  B2814:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2819;
    D.Enter(42,D.Frame^);
    Exit;
  B2819:
    v1 := D.Take();
    v2 := LongInt(Int64(v1) - (2));
    D.Store(v2);
    v3 := D.Argument();
    D.RestoreValues(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B2825, B2830;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2825: goto B2825;
      2830: goto B2830;
    else D.Trap('invalid continuation') end;
  B2825:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2830;
    D.Enter(42,D.Frame^);
    Exit;
  B2830:
    v1 := D.Take();
    v2 := LongInt(Int64(v1) - (2));
    D.Store(v2);
    v3 := D.Argument();
    D.RestoreValues(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B2836;
  begin
    case PC of
      2836: goto B2836;
    else D.Trap('invalid continuation') end;
  B2836:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B2837, B2846, B2848;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2837: goto B2837;
      2846: goto B2846;
      2848: goto B2848;
    else D.Trap('invalid continuation') end;
  B2837:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(2848); goto B2848 end else begin D.Step(2846); goto B2846 end;
  B2846:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2848:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B2850, B2860, B2862;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2850: goto B2850;
      2860: goto B2860;
      2862: goto B2862;
    else D.Trap('invalid continuation') end;
  B2850:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v4 and $7fffffff)<=$7f800000) and (RealValue(v3)>RealValue(v4)));
    v6 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v4 and $7fffffff)<=$7f800000) and (RealValue(v3)<RealValue(v4)));
    v7 := Ord(v5 >= v6);
    if v7=0 then begin D.Step(2862); goto B2862 end else begin D.Step(2860); goto B2860 end;
  B2860:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2862:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B2864, B2873, B2875;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2864: goto B2864;
      2873: goto B2873;
      2875: goto B2875;
    else D.Trap('invalid continuation') end;
  B2864:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(2875); goto B2875 end else begin D.Step(2873); goto B2873 end;
  B2873:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2875:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B2877, B2887, B2889;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2877: goto B2877;
      2887: goto B2887;
      2889: goto B2889;
    else D.Trap('invalid continuation') end;
  B2877:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v4 and $7fffffff)<=$7f800000) and (RealValue(v3)>RealValue(v4)));
    v6 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v4 and $7fffffff)<=$7f800000) and (RealValue(v3)<RealValue(v4)));
    v7 := Ord(v5 <= v6);
    if v7=0 then begin D.Step(2889); goto B2889 end else begin D.Step(2887); goto B2887 end;
  B2887:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2889:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B2891, B2902, B2905;
  var v1, v2: LongInt;
  begin
    case PC of
      2891: goto B2891;
      2902: goto B2902;
      2905: goto B2905;
    else D.Trap('invalid continuation') end;
  B2891:
    v1 := D.Pool()+132;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2902;
    D.Invoke(D.Target(1),12);
    Exit;
  B2902:
    D.Finished^ := True;
    Exit;
  B2905:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B2906, B2916, B2920;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2906: goto B2906;
      2916: goto B2916;
      2920: goto B2920;
    else D.Trap('invalid continuation') end;
  B2906:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v4 and $7fffffff)<=$7f800000) and (RealValue(v3)>RealValue(v4)));
    v6 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v4 and $7fffffff)<=$7f800000) and (RealValue(v3)<RealValue(v4)));
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2920); goto B2920 end else begin D.Step(2916); goto B2916 end;
  B2916:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := RealBits(RealValue(v1) - RealValue(v2));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B2920:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B2922, B2931, B2935;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2922: goto B2922;
      2931: goto B2931;
      2935: goto B2935;
    else D.Trap('invalid continuation') end;
  B2922:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2935); goto B2935 end else begin D.Step(2931); goto B2931 end;
  B2931:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B2935:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B2937;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2937: goto B2937;
    else D.Trap('invalid continuation') end;
  B2937:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if RealValue(v4)=0 then D.Trap('real division by zero');
    v5 := RealBits(RealValue(v3) / RealValue(v4));
    v6 := Trunc(RealValue(v5));
    v7 := RealBits(v6);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := RealBits(RealValue(v7) * RealValue(v8));
    v10 := RealBits(RealValue(v3) - RealValue(v9));
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B2953, B2962, B2965;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2953: goto B2953;
      2962: goto B2962;
      2965: goto B2965;
    else D.Trap('invalid continuation') end;
  B2953:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2965); goto B2965 end else begin D.Step(2962); goto B2962 end;
  B2962:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B2965:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    v3 := -(v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B2969, B2979, B2982;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2969: goto B2969;
      2979: goto B2979;
      2982: goto B2982;
    else D.Trap('invalid continuation') end;
  B2969:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(((v3 and $7fffffff)<=$7f800000) and True and (RealValue(v3)>RealValue(0)));
    v5 := Ord(((v3 and $7fffffff)<=$7f800000) and True and (RealValue(v3)<RealValue(0)));
    v6 := Ord(v4 >= v5);
    if v6=0 then begin D.Step(2982); goto B2982 end else begin D.Step(2979); goto B2979 end;
  B2979:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := RealBits(Abs(RealValue(v1)));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B2982:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := RealBits(Abs(RealValue(v1)));
    v3 := RealBits(-RealValue(v2));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2986;
  var v1: LongInt;
  begin
    case PC of
      2986: goto B2986;
    else D.Trap('invalid continuation') end;
  B2986:
    D.Words[D.Global(2)] := 0;
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(3)] := v1;
    D.Words[D.Global(5)] := 1016003124;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    272..439: Routine53;
    440..584: Routine1;
    585..750: Routine2;
    751..830: Routine3;
    832..911: Routine4;
    918..980: Routine5;
    981..984: Routine6;
    992..1000: Routine7;
    1001..1137: Routine8;
    1140..1144: Routine9;
    1152..1224: Routine10;
    1225..1225: Routine54;
    1240..1240: Routine55;
    1266..1266: Routine56;
    1297..1297: Routine57;
    1302..1302: Routine58;
    1307..1332: Routine59;
    1334..1375: Routine11;
    1377..1407: Routine60;
    1412..1515: Routine12;
    1516..1605: Routine13;
    1606..1698: Routine14;
    1709..1805: Routine61;
    1885..1900: Routine62;
    1901..1906: Routine63;
    1907..1907: Routine64;
    1998..2064: Routine65;
    2067..2085: Routine66;
    2088..2179: Routine67;
    2182..2279: Routine19;
    2281..2353: Routine20;
    2355..2375: Routine21;
    2378..2385: Routine22;
    2394..2401: Routine23;
    2410..2421: Routine24;
    2438..2447: Routine25;
    2450..2462: Routine26;
    2463..2512: Routine27;
    2517..2531: Routine28;
    2535..2554: Routine29;
    2560..2591: Routine30;
    2605..2636: Routine31;
    2651..2651: Routine32;
    2672..2672: Routine33;
    2705..2727: Routine34;
    2728..2777: Routine41;
    2779..2784: Routine35;
    2790..2795: Routine36;
    2801..2801: Routine37;
    2802..2813: Routine42;
    2814..2819: Routine38;
    2825..2830: Routine39;
    2836..2836: Routine40;
    2837..2848: Routine43;
    2850..2862: Routine44;
    2864..2875: Routine45;
    2877..2889: Routine46;
    2891..2905: Routine47;
    2906..2920: Routine48;
    2922..2935: Routine49;
    2937..2937: Routine50;
    2953..2965: Routine51;
    2969..2982: Routine52;
    2986..2986: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
