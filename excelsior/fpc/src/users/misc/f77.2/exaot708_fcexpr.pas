unit ExAot708_fcExpr;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from f77.2/fcExpr.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init708(var Image: TCodeModule);
procedure Run708(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init708(var Image: TCodeModule);
  const DataBytes: array[0..1119] of Byte = (
    102,99,69,120,112,114,0,0,235,1,0,0,244,1,0,0,253,1,0,0,6,2,0,0,83,1,0,0,91,1,0,0,
    99,1,0,0,107,1,0,0,131,2,0,0,139,2,0,0,139,2,0,0,200,2,0,0,131,2,0,0,233,2,0,0,
    35,4,0,0,42,4,0,0,49,4,0,0,71,4,0,0,60,4,0,0,65,4,0,0,111,4,0,0,119,4,0,0,
    127,4,0,0,152,4,0,0,139,4,0,0,145,4,0,0,178,4,0,0,190,4,0,0,207,4,0,0,224,4,0,0,
    239,4,0,0,254,4,0,0,178,4,0,0,190,4,0,0,207,4,0,0,224,4,0,0,239,4,0,0,254,4,0,0,
    203,5,0,0,207,5,0,0,211,5,0,0,169,5,0,0,173,5,0,0,185,5,0,0,177,5,0,0,132,5,0,0,
    151,5,0,0,136,5,0,0,143,5,0,0,92,5,0,0,99,5,0,0,106,5,0,0,112,7,0,0,160,7,0,0,
    208,7,0,0,0,8,0,0,34,10,0,0,218,11,0,0,53,10,0,0,70,10,0,0,162,10,0,0,189,10,0,0,
    45,11,0,0,195,11,0,0,157,11,0,0,206,12,0,0,128,14,0,0,219,12,0,0,236,12,0,0,72,13,0,0,
    99,13,0,0,211,13,0,0,105,14,0,0,67,14,0,0,147,14,0,0,195,14,0,0,243,14,0,0,35,15,0,0,
    72,18,0,0,83,18,0,0,94,18,0,0,104,18,0,0,115,18,0,0,126,18,0,0,202,17,0,0,216,17,0,0,
    230,17,0,0,255,17,0,0,44,17,0,0,79,17,0,0,102,17,0,0,117,17,0,0,169,17,0,0,169,17,0,0,
    132,17,0,0,150,17,0,0,156,16,0,0,164,16,0,0,172,16,0,0,180,16,0,0,188,16,0,0,200,16,0,0,
    212,16,0,0,224,16,0,0,236,16,0,0,248,16,0,0,18,16,0,0,26,16,0,0,34,16,0,0,42,16,0,0,
    50,16,0,0,62,16,0,0,74,16,0,0,86,16,0,0,98,16,0,0,110,16,0,0,142,15,0,0,150,15,0,0,
    158,15,0,0,166,15,0,0,174,15,0,0,185,15,0,0,196,15,0,0,207,15,0,0,218,15,0,0,229,15,0,0,
    57,21,0,0,67,21,0,0,77,21,0,0,87,21,0,0,97,21,0,0,107,21,0,0,208,20,0,0,208,20,0,0,
    212,20,0,0,224,20,0,0,145,20,0,0,150,20,0,0,155,20,0,0,160,20,0,0,182,20,0,0,182,20,0,0,
    165,20,0,0,173,20,0,0,44,20,0,0,49,20,0,0,54,20,0,0,59,20,0,0,64,20,0,0,73,20,0,0,
    82,20,0,0,91,20,0,0,100,20,0,0,109,20,0,0,191,19,0,0,198,19,0,0,205,19,0,0,212,19,0,0,
    219,19,0,0,228,19,0,0,237,19,0,0,246,19,0,0,255,19,0,0,8,20,0,0,76,19,0,0,83,19,0,0,
    90,19,0,0,97,19,0,0,104,19,0,0,114,19,0,0,124,19,0,0,134,19,0,0,144,19,0,0,154,19,0,0,
    51,22,0,0,58,22,0,0,65,22,0,0,77,22,0,0,51,22,0,0,89,22,0,0,89,22,0,0,106,23,0,0,
    217,23,0,0,217,23,0,0,144,23,0,0,205,23,0,0,170,23,0,0,179,23,0,0,174,23,0,0,183,23,0,0,
    187,23,0,0,191,23,0,0,196,23,0,0,210,24,0,0,217,24,0,0,224,24,0,0,231,24,0,0,142,24,0,0,
    149,24,0,0,156,24,0,0,163,24,0,0,136,27,0,0,151,26,0,0,202,26,0,0,221,26,0,0,251,26,0,0,
    26,27,0,0,57,27,0,0,77,27,0,0,107,27,0,0,220,3,0,0,198,22,0,0,44,1,0,0,94,3,0,0,
    36,2,0,0,52,3,0,0,220,3,0,0,4,4,0,0,11,4,0,0,17,4,0,0,72,4,0,0,159,4,0,0,
    18,5,0,0,7,6,0,0,37,6,0,0,62,6,0,0,75,6,0,0,85,6,0,0,98,6,0,0,123,6,0,0,
    136,6,0,0,149,6,0,0,162,6,0,0,175,6,0,0,193,6,0,0,232,6,0,0,35,7,0,0,94,7,0,0,
    54,8,0,0,100,8,0,0,156,8,0,0,202,8,0,0,243,8,0,0,38,9,0,0,79,9,0,0,141,9,0,0,
    198,9,0,0,239,9,0,0,219,11,0,0,25,12,0,0,82,12,0,0,139,12,0,0,129,14,0,0,89,15,0,0,
    154,18,0,0,180,18,0,0,191,18,0,0,196,18,0,0,212,18,0,0,228,18,0,0,137,21,0,0,230,21,0,0,
    0,22,0,0,30,22,0,0,116,22,0,0,159,22,0,0,202,22,0,0,81,23,0,0,222,23,0,0,9,24,0,0,
    60,24,0,0,47,25,0,0,205,25,0,0,254,25,0,0,59,26,0,0,105,26,0,0,2,0,0,0,41,0,0,0);

  begin with Image do begin
    Name := 'fcExpr'; Path := Name+'.pas';
    Pool := 203; Procs := 75; Code := Procs;
    Multi := 1; Extra := 41;
    Globals := 17; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 707;
    Imports[1].Target := 849;
    Imports[2].Target := 496;
    Imports[3].Target := 719;
    Imports[4].Target := 492;
    Imports[5].Target := 718;
    Imports[6].Target := 709;
    Imports[7].Target := 720;
    Imports[8].Target := 498;
    Imports[9].Target := 495;
  end end;

procedure Run708(var PC: Integer; const D: TDirectContext);
  procedure Routine11;
  label B300, B316, B317, B322, B327, B336, B339, B347, B355, B363, B371, B375, B376, B432, B437, B440, B445, B472, B477, B479, B488, B491, B500, B509, B518, B527, B531, B540, B545, B547;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      300: goto B300;
      316: goto B316;
      317: goto B317;
      322: goto B322;
      327: goto B327;
      336: goto B336;
      339: goto B339;
      347: goto B347;
      355: goto B355;
      363: goto B363;
      371: goto B371;
      375: goto B375;
      376: goto B376;
      432: goto B432;
      437: goto B437;
      440: goto B440;
      445: goto B445;
      472: goto B472;
      477: goto B477;
      479: goto B479;
      488: goto B488;
      491: goto B491;
      500: goto B500;
      509: goto B509;
      518: goto B518;
      527: goto B527;
      531: goto B531;
      540: goto B540;
      545: goto B545;
      547: goto B547;
    else D.Trap('invalid continuation') end;
  B300:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Pool()+6;
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Global(4)];
    if v6=0 then begin D.Step(317); goto B317 end else begin D.Step(316); goto B316 end;
  B316:
    D.ReturnFrame();
    Exit;
  B317:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(440); goto B440 end else begin D.Step(322); goto B322 end;
  B322:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(376); goto B376 end else begin D.Step(327); goto B327 end;
  B327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (57));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(371); goto B371 end else begin D.Step(336); goto B336 end;
  B336:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B339:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v2,v4,kdDiv);
    D.Words[D.Check(Int64(v1)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B347:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) * (v4));
    D.Words[D.Check(Int64(v1)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B355:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B363:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B371:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B375:
    D.ReturnFrame();
    Exit;
  B376:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (2));
    if (v8<0) or (v8>40) then D.Trap('range');
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Global(2)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    if (v11<0) or (v11>40) then D.Trap('range');
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v9,v12,v13);
    v14 := D.Words[D.Global(2)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    if (v15<0) or (v15>40) then D.Trap('range');
    D.Words[D.Check(Int64(v14)+(v15))] := 1;
    v16 := D.Words[D.Global(2)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := LongInt(Int64(v17) + (1));
    if (v18<0) or (v18>40) then D.Trap('range');
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    D.Words[D.Check(Int64(v16)+(v18))] := v20;
    v21 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v21)+0)] := 1;
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v22)+1)] := v23;
    v24 := D.Global(3);
    Inc(D.Words[D.Check(v24)],2);
    v25 := D.Words[D.Global(3)];
    v26 := Ord(v25 > 38);
    if v26=0 then begin D.Step(547); goto B547 end else begin D.Step(432); goto B432 end;
  B432:
    D.ResultWord(42);
    PC := 437;
    D.Invoke(D.Target(5),9);
    Exit;
  B437:
    D.Words[D.Global(4)] := 1;
    D.ReturnFrame();
    Exit;
  B440:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(479); goto B479 end else begin D.Step(445); goto B445 end;
  B445:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>40) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 1;
    v3 := D.Global(3);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Global(3)];
    if (v5<0) or (v5>40) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v4)+(v5))] := v7;
    v8 := D.Global(3);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Global(3)];
    v10 := Ord(v9 > 38);
    if v10=0 then begin D.Step(479); goto B479 end else begin D.Step(472); goto B472 end;
  B472:
    D.ResultWord(42);
    PC := 477;
    D.Invoke(D.Target(5),9);
    Exit;
  B477:
    D.Words[D.Global(4)] := 1;
    begin D.Step(479); goto B479 end;
  B479:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (57));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(527); goto B527 end else begin D.Step(488); goto B488 end;
  B488:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B491:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>40) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 7;
    begin D.Step(531); goto B531 end;
  B500:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>40) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 6;
    begin D.Step(531); goto B531 end;
  B509:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>40) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 4;
    begin D.Step(531); goto B531 end;
  B518:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>40) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 5;
    begin D.Step(531); goto B531 end;
  B527:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B531:
    v1 := D.Global(3);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v2 > 38);
    if v3=0 then begin D.Step(547); goto B547 end else begin D.Step(540); goto B540 end;
  B540:
    D.ResultWord(42);
    PC := 545;
    D.Invoke(D.Target(5),9);
    Exit;
  B545:
    D.Words[D.Global(4)] := 1;
    begin D.Step(547); goto B547 end;
  B547:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B548, B566, B572, B582, B587, B591, B599, B602, B604, B612, B617, B621, B629, B635, B640, B643, B647, B651, B660, B669, B703, B708, B712, B721, B734, B736, B741, B745, B754, B761, B795, B800, B804, B808, B810, B814, B816, B819;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      548: goto B548;
      566: goto B566;
      572: goto B572;
      582: goto B582;
      587: goto B587;
      591: goto B591;
      599: goto B599;
      602: goto B602;
      604: goto B604;
      612: goto B612;
      617: goto B617;
      621: goto B621;
      629: goto B629;
      635: goto B635;
      640: goto B640;
      643: goto B643;
      647: goto B647;
      651: goto B651;
      660: goto B660;
      669: goto B669;
      703: goto B703;
      708: goto B708;
      712: goto B712;
      721: goto B721;
      734: goto B734;
      736: goto B736;
      741: goto B741;
      745: goto B745;
      754: goto B754;
      761: goto B761;
      795: goto B795;
      800: goto B800;
      804: goto B804;
      808: goto B808;
      810: goto B810;
      814: goto B814;
      816: goto B816;
      819: goto B819;
    else D.Trap('invalid continuation') end;
  B548:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+10;
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.ExternalWord(D.Target(5),8);
    v5 := Ord(v4 = 54);
    if v5=0 then begin D.Step(591); goto B591 end else begin D.Step(566); goto B566 end;
  B566:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(582); goto B582 end else begin D.Step(572); goto B572 end;
  B572:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(816); goto B816 end;
  B582:
    D.ResultWord(27);
    PC := 587;
    D.Invoke(D.Target(5),9);
    Exit;
  B587:
    D.Words[D.Global(4)] := 1;
    begin D.Step(816); goto B816 end;
  B591:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(621); goto B621 end else begin D.Step(599); goto B599 end;
  B599:
    PC := 602;
    D.Invoke(D.Target(5),1);
    Exit;
  B602:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 604;
    D.Enter(12,D.Frame^);
    Exit;
  B604:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(816); goto B816 end else begin D.Step(612); goto B612 end;
  B612:
    D.ResultWord(51);
    PC := 617;
    D.Invoke(D.Target(5),10);
    Exit;
  B617:
    D.Words[D.Global(4)] := 1;
    begin D.Step(816); goto B816 end;
  B621:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 53);
    if v2=0 then begin D.Step(810); goto B810 end else begin D.Step(629); goto B629 end;
  B629:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    PC := 635;
    D.Invoke(D.Target(1),3);
    Exit;
  B635:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=5));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(804); goto B804 end else begin D.Step(640); goto B640 end;
  B640:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B643:
    D.ResultWord(14);
    PC := 647;
    D.Invoke(D.Target(5),9);
    Exit;
  B647:
    D.Words[D.Global(4)] := 1;
    begin D.Step(816); goto B816 end;
  B651:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 660;
    D.Invoke(D.Target(1),5);
    Exit;
  B660:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 669;
    D.Invoke(D.Target(1),8);
    Exit;
  B669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Global(3)];
    if (v5<0) or (v5>40) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 2;
    v6 := D.Global(3);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Global(3)];
    if (v8<0) or (v8>40) then D.Trap('range');
    v9 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v7)+(v8))] := v9;
    v10 := D.Global(3);
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Global(3)];
    v12 := Ord(v11 > 38);
    if v12=0 then begin D.Step(816); goto B816 end else begin D.Step(703); goto B703 end;
  B703:
    D.ResultWord(42);
    PC := 708;
    D.Invoke(D.Target(5),9);
    Exit;
  B708:
    D.Words[D.Global(4)] := 1;
    begin D.Step(816); goto B816 end;
  B712:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 721;
    D.Invoke(D.Target(1),5);
    Exit;
  B721:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v5);
    PC := 734;
    D.Invoke(D.Target(1),10);
    Exit;
  B734:
    v1 := D.Argument();
    if v1=0 then begin D.Step(816); goto B816 end else begin D.Step(736); goto B736 end;
  B736:
    D.ResultWord(27);
    PC := 741;
    D.Invoke(D.Target(5),9);
    Exit;
  B741:
    D.Words[D.Global(4)] := 1;
    begin D.Step(816); goto B816 end;
  B745:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 754;
    D.Invoke(D.Target(1),7);
    Exit;
  B754:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 761;
    D.Invoke(D.Target(1),4);
    Exit;
  B761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Global(3)];
    if (v5<0) or (v5>40) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 2;
    v6 := D.Global(3);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Global(3)];
    if (v8<0) or (v8>40) then D.Trap('range');
    v9 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v7)+(v8))] := v9;
    v10 := D.Global(3);
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Global(3)];
    v12 := Ord(v11 > 38);
    if v12=0 then begin D.Step(816); goto B816 end else begin D.Step(795); goto B795 end;
  B795:
    D.ResultWord(42);
    PC := 800;
    D.Invoke(D.Target(5),9);
    Exit;
  B800:
    D.Words[D.Global(4)] := 1;
    begin D.Step(816); goto B816 end;
  B804:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B808:
    begin D.Step(816); goto B816 end;
  B810:
    D.ResultWord(14);
    PC := 814;
    D.Invoke(D.Target(5),9);
    Exit;
  B814:
    D.Words[D.Global(4)] := 1;
    begin D.Step(816); goto B816 end;
  B816:
    PC := 819;
    D.Invoke(D.Target(5),1);
    Exit;
  B819:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B820, B825, B833, B839, B841, B851, B854, B859, B861;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      820: goto B820;
      825: goto B825;
      833: goto B833;
      839: goto B839;
      841: goto B841;
      851: goto B851;
      854: goto B854;
      859: goto B859;
      861: goto B861;
    else D.Trap('invalid continuation') end;
  B820:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 825;
    D.Enter(13,D.Frame^);
    Exit;
  B825:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 58);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(839); goto B839 end end else begin D.Step(833); goto B833 end;
  B833:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 57);
    D.ResultWord(v2);
    begin D.Step(839); goto B839 end;
  B839:
    v1 := D.Argument();
    if v1=0 then begin D.Step(861); goto B861 end else begin D.Step(841); goto B841 end;
  B841:
    v1 := D.ExternalWord(D.Target(5),8);
    if (v1<0) or (v1>72) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 851;
    D.Invoke(D.Target(5),1);
    Exit;
  B851:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 854;
    D.Enter(13,D.Frame^);
    Exit;
  B854:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 859;
    D.Enter(11,D.Frame^);
    Exit;
  B859:
    begin D.Step(825); goto B825 end;
  B861:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B862, B873, B883, B885, B893, B903, B905, B908, B910, B916, B921, B928, B944, B949, B951, B959, B965, B967, B977, B980, B985, B987;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      862: goto B862;
      873: goto B873;
      883: goto B883;
      885: goto B885;
      893: goto B893;
      903: goto B903;
      905: goto B905;
      908: goto B908;
      910: goto B910;
      916: goto B916;
      921: goto B921;
      928: goto B928;
      944: goto B944;
      949: goto B949;
      951: goto B951;
      959: goto B959;
      965: goto B965;
      967: goto B967;
      977: goto B977;
      980: goto B980;
      985: goto B985;
      987: goto B987;
    else D.Trap('invalid continuation') end;
  B862:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(5),8);
    v3 := Ord(v2 = 59);
    if v3=0 then begin D.Step(885); goto B885 end else begin D.Step(873); goto B873 end;
  B873:
    v1 := D.ExternalWord(D.Target(5),8);
    if (v1<0) or (v1>72) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 883;
    D.Invoke(D.Target(5),1);
    Exit;
  B883:
    begin D.Step(908); goto B908 end;
  B885:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 60);
    if v2=0 then begin D.Step(905); goto B905 end else begin D.Step(893); goto B893 end;
  B893:
    v1 := D.ExternalWord(D.Target(5),8);
    if (v1<0) or (v1>72) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 903;
    D.Invoke(D.Target(5),1);
    Exit;
  B903:
    begin D.Step(908); goto B908 end;
  B905:
    D.Words[D.Check(D.Frame^+7)] := 59;
    begin D.Step(908); goto B908 end;
  B908:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 910;
    D.Enter(14,D.Frame^);
    Exit;
  B910:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 60);
    if v2=0 then begin D.Step(951); goto B951 end else begin D.Step(916); goto B916 end;
  B916:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(928); goto B928 end else begin D.Step(921); goto B921 end;
  B921:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(951); goto B951 end;
  B928:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>40) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 3;
    v3 := D.Global(3);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Global(3)];
    v5 := Ord(v4 > 38);
    if v5=0 then begin D.Step(951); goto B951 end else begin D.Step(944); goto B944 end;
  B944:
    D.ResultWord(42);
    PC := 949;
    D.Invoke(D.Target(5),9);
    Exit;
  B949:
    D.Words[D.Global(4)] := 1;
    begin D.Step(951); goto B951 end;
  B951:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 59);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(965); goto B965 end end else begin D.Step(959); goto B959 end;
  B959:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 60);
    D.ResultWord(v2);
    begin D.Step(965); goto B965 end;
  B965:
    v1 := D.Argument();
    if v1=0 then begin D.Step(987); goto B987 end else begin D.Step(967); goto B967 end;
  B967:
    v1 := D.ExternalWord(D.Target(5),8);
    if (v1<0) or (v1>72) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 977;
    D.Invoke(D.Target(5),1);
    Exit;
  B977:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 980;
    D.Enter(14,D.Frame^);
    Exit;
  B980:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 985;
    D.Enter(11,D.Frame^);
    Exit;
  B985:
    begin D.Step(951); goto B951 end;
  B987:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B988, B998, B1002, B1010, B1026;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      988: goto B988;
      998: goto B998;
      1002: goto B1002;
      1010: goto B1010;
      1026: goto B1026;
    else D.Trap('invalid continuation') end;
  B988:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(3)] := 0;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    PC := 998;
    D.Enter(12,D.Frame^);
    Exit;
  B998:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1010); goto B1010 end else begin D.Step(1002); goto B1002 end;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(1026); goto B1026 end;
  B1010:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>40) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Global(3);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    begin D.Step(1026); goto B1026 end;
  B1026:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1028, B1034;
  var v1: LongInt;
  begin
    case PC of
      1028: goto B1028;
      1034: goto B1034;
    else D.Trap('invalid continuation') end;
  B1028:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(2);
    D.ResultWord(6);
    PC := 1034;
    D.Invoke(D.Target(3),41);
    Exit;
  B1034:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1035, B1040;
  begin
    case PC of
      1035: goto B1035;
      1040: goto B1040;
    else D.Trap('invalid continuation') end;
  B1035:
    D.ResultWord(2);
    D.ResultWord(9);
    PC := 1040;
    D.Invoke(D.Target(3),41);
    Exit;
  B1040:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1041, B1056, B1059, B1065, B1066, B1072, B1073, B1079, B1083, B1084, B1088, B1089, B1093, B1094, B1095;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1041: goto B1041;
      1056: goto B1056;
      1059: goto B1059;
      1065: goto B1065;
      1066: goto B1066;
      1072: goto B1072;
      1073: goto B1073;
      1079: goto B1079;
      1083: goto B1083;
      1084: goto B1084;
      1088: goto B1088;
      1089: goto B1089;
      1093: goto B1093;
      1094: goto B1094;
      1095: goto B1095;
    else D.Trap('invalid continuation') end;
  B1041:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+16;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (7));
    v5 := Ord((v4>=0) and (v4<=5));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1094); goto B1094 end else begin D.Step(1056); goto B1056 end;
  B1056:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1059:
    D.ResultWord(159);
    D.ResultWord(0);
    PC := 1065;
    D.Invoke(D.Target(3),10);
    Exit;
  B1065:
    D.ReturnFrame();
    Exit;
  B1066:
    D.ResultWord(159);
    D.ResultWord(0);
    PC := 1072;
    D.Invoke(D.Target(3),10);
    Exit;
  B1072:
    D.ReturnFrame();
    Exit;
  B1073:
    D.ResultWord(159);
    D.ResultWord(0);
    PC := 1079;
    D.Invoke(D.Target(3),10);
    Exit;
  B1079:
    D.ResultWord(0);
    PC := 1083;
    D.Invoke(D.Target(3),40);
    Exit;
  B1083:
    D.ReturnFrame();
    Exit;
  B1084:
    D.ResultWord(0);
    PC := 1088;
    D.Invoke(D.Target(3),40);
    Exit;
  B1088:
    D.ReturnFrame();
    Exit;
  B1089:
    D.ResultWord(0);
    PC := 1093;
    D.Invoke(D.Target(3),40);
    Exit;
  B1093:
    D.ReturnFrame();
    Exit;
  B1094:
    v1 := D.Argument();
    begin D.Step(1095); goto B1095 end;
  B1095:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1096, B1110, B1114, B1116, B1119, B1124, B1132, B1135, B1141, B1143, B1149, B1151, B1157, B1161, B1163, B1167, B1169, B1173, B1175, B1176, B1179, B1182;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1096: goto B1096;
      1110: goto B1110;
      1114: goto B1114;
      1116: goto B1116;
      1119: goto B1119;
      1124: goto B1124;
      1132: goto B1132;
      1135: goto B1135;
      1141: goto B1141;
      1143: goto B1143;
      1149: goto B1149;
      1151: goto B1151;
      1157: goto B1157;
      1161: goto B1161;
      1163: goto B1163;
      1167: goto B1167;
      1169: goto B1169;
      1173: goto B1173;
      1175: goto B1175;
      1176: goto B1176;
      1179: goto B1179;
      1182: goto B1182;
    else D.Trap('invalid continuation') end;
  B1096:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+22;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 = 2);
    if v6=0 then begin D.Step(1114); goto B1114 end else begin D.Step(1110); goto B1110 end;
  B1110:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1116); goto B1116 end;
  B1114:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(1116); goto B1116 end;
  B1116:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1124); goto B1124 end else begin D.Step(1119); goto B1119 end;
  B1119:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1124;
    D.Invoke(D.Target(3),45);
    Exit;
  B1124:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1175); goto B1175 end else begin D.Step(1132); goto B1132 end;
  B1132:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1135:
    D.ResultWord(159);
    D.ResultWord(0);
    PC := 1141;
    D.Invoke(D.Target(3),10);
    Exit;
  B1141:
    begin D.Step(1176); goto B1176 end;
  B1143:
    D.ResultWord(159);
    D.ResultWord(0);
    PC := 1149;
    D.Invoke(D.Target(3),10);
    Exit;
  B1149:
    begin D.Step(1176); goto B1176 end;
  B1151:
    D.ResultWord(159);
    D.ResultWord(0);
    PC := 1157;
    D.Invoke(D.Target(3),10);
    Exit;
  B1157:
    D.ResultWord(0);
    PC := 1161;
    D.Invoke(D.Target(3),40);
    Exit;
  B1161:
    begin D.Step(1176); goto B1176 end;
  B1163:
    D.ResultWord(0);
    PC := 1167;
    D.Invoke(D.Target(3),40);
    Exit;
  B1167:
    begin D.Step(1176); goto B1176 end;
  B1169:
    D.ResultWord(0);
    PC := 1173;
    D.Invoke(D.Target(3),40);
    Exit;
  B1173:
    begin D.Step(1176); goto B1176 end;
  B1175:
    v1 := D.Argument();
    begin D.Step(1176); goto B1176 end;
  B1176:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1182); goto B1182 end else begin D.Step(1179); goto B1179 end;
  B1179:
    PC := 1182;
    D.Invoke(D.Target(3),46);
    Exit;
  B1182:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1183, B1199, B1202, B1214, B1231, B1248, B1263, B1278, B1293, B1297;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1183: goto B1183;
      1199: goto B1199;
      1202: goto B1202;
      1214: goto B1214;
      1231: goto B1231;
      1248: goto B1248;
      1263: goto B1263;
      1278: goto B1278;
      1293: goto B1293;
      1297: goto B1297;
    else D.Trap('invalid continuation') end;
  B1183:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+28;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=11));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(1293); goto B1293 end else begin D.Step(1199); goto B1199 end;
  B1199:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1202:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := RealBits(v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B1214:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := RealBits(v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B1231:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := RealBits(v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B1248:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B1263:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B1278:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B1293:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1297:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1298, B1324, B1326, B1331, B1336, B1342, B1344, B1351, B1355, B1360, B1369, B1372, B1379, B1386, B1393, B1396, B1402, B1409, B1412, B1416, B1423, B1430, B1431, B1433, B1439, B1446, B1449, B1453, B1457, B1464, B1465, B1467, B1473, B1480, B1483, B1487, B1491, B1495, B1498, B1503, B1508, B1514, B1518, B1520, B1524, B1526, B1532, B1536, B1538, B1541;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1298: goto B1298;
      1324: goto B1324;
      1326: goto B1326;
      1331: goto B1331;
      1336: goto B1336;
      1342: goto B1342;
      1344: goto B1344;
      1351: goto B1351;
      1355: goto B1355;
      1360: goto B1360;
      1369: goto B1369;
      1372: goto B1372;
      1379: goto B1379;
      1386: goto B1386;
      1393: goto B1393;
      1396: goto B1396;
      1402: goto B1402;
      1409: goto B1409;
      1412: goto B1412;
      1416: goto B1416;
      1423: goto B1423;
      1430: goto B1430;
      1431: goto B1431;
      1433: goto B1433;
      1439: goto B1439;
      1446: goto B1446;
      1449: goto B1449;
      1453: goto B1453;
      1457: goto B1457;
      1464: goto B1464;
      1465: goto B1465;
      1467: goto B1467;
      1473: goto B1473;
      1480: goto B1480;
      1483: goto B1483;
      1487: goto B1487;
      1491: goto B1491;
      1495: goto B1495;
      1498: goto B1498;
      1503: goto B1503;
      1508: goto B1508;
      1514: goto B1514;
      1518: goto B1518;
      1520: goto B1520;
      1524: goto B1524;
      1526: goto B1526;
      1532: goto B1532;
      1536: goto B1536;
      1538: goto B1538;
      1541: goto B1541;
    else D.Trap('invalid continuation') end;
  B1298:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+40;
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Pool()+43;
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Pool()+47;
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Pool()+51;
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(1326); goto B1326 end else begin D.Step(1324); goto B1324 end;
  B1324:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1326:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1336); goto B1336 end else begin D.Step(1331); goto B1331 end;
  B1331:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1336:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 55);
    if v2=0 then begin D.Step(1344); goto B1344 end else begin D.Step(1342); goto B1342 end;
  B1342:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1344:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1355); goto B1355 end else begin D.Step(1351); goto B1351 end;
  B1351:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1355:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1396); goto B1396 end else begin D.Step(1360); goto B1360 end;
  B1360:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=2));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1393); goto B1393 end else begin D.Step(1369); goto B1369 end;
  B1369:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1372:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(1503); goto B1503 end;
  B1379:
    D.Words[D.Check(D.Frame^+7)] := 2;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    begin D.Step(1503); goto B1503 end;
  B1386:
    D.Words[D.Check(D.Frame^+7)] := 3;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(1503); goto B1503 end;
  B1393:
    v1 := D.Argument();
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1396:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1433); goto B1433 end else begin D.Step(1402); goto B1402 end;
  B1402:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1430); goto B1430 end else begin D.Step(1409); goto B1409 end;
  B1409:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1412:
    D.Words[D.Check(D.Frame^+7)] := 7;
    begin D.Step(1503); goto B1503 end;
  B1416:
    D.Words[D.Check(D.Frame^+7)] := 4;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    begin D.Step(1503); goto B1503 end;
  B1423:
    D.Words[D.Check(D.Frame^+7)] := 5;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(1503); goto B1503 end;
  B1430:
    v1 := D.Argument();
    begin D.Step(1431); goto B1431 end;
  B1431:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1433:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1467); goto B1467 end else begin D.Step(1439); goto B1439 end;
  B1439:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1464); goto B1464 end else begin D.Step(1446); goto B1446 end;
  B1446:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1449:
    D.Words[D.Check(D.Frame^+7)] := 8;
    begin D.Step(1503); goto B1503 end;
  B1453:
    D.Words[D.Check(D.Frame^+7)] := 10;
    begin D.Step(1503); goto B1503 end;
  B1457:
    D.Words[D.Check(D.Frame^+7)] := 6;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(1503); goto B1503 end;
  B1464:
    v1 := D.Argument();
    begin D.Step(1465); goto B1465 end;
  B1465:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1467:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1498); goto B1498 end else begin D.Step(1473); goto B1473 end;
  B1473:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=2));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1495); goto B1495 end else begin D.Step(1480); goto B1480 end;
  B1480:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1483:
    D.Words[D.Check(D.Frame^+7)] := 9;
    begin D.Step(1503); goto B1503 end;
  B1487:
    D.Words[D.Check(D.Frame^+7)] := 11;
    begin D.Step(1503); goto B1503 end;
  B1491:
    D.Words[D.Check(D.Frame^+7)] := 12;
    begin D.Step(1503); goto B1503 end;
  B1495:
    v1 := D.Argument();
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1498:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1503:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 7);
    if v2=0 then begin D.Step(1526); goto B1526 end else begin D.Step(1508); goto B1508 end;
  B1508:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1520); goto B1520 end else begin D.Step(1514); goto B1514 end;
  B1514:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1518;
    D.Enter(20,D.Frame^);
    Exit;
  B1518:
    begin D.Step(1541); goto B1541 end;
  B1520:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1524;
    D.Enter(19,D.Frame^);
    Exit;
  B1524:
    begin D.Step(1541); goto B1541 end;
  B1526:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1538); goto B1538 end else begin D.Step(1532); goto B1532 end;
  B1532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1536;
    D.Enter(20,D.Frame^);
    Exit;
  B1536:
    begin D.Step(1541); goto B1541 end;
  B1538:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1541;
    D.Enter(18,D.Frame^);
    Exit;
  B1541:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1543, B1551, B1555, B1561, B1567, B1572;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1543: goto B1543;
      1551: goto B1551;
      1555: goto B1555;
      1561: goto B1561;
      1567: goto B1567;
      1572: goto B1572;
    else D.Trap('invalid continuation') end;
  B1543:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 1551;
    D.Invoke(D.Target(4),14);
    Exit;
  B1551:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1555;
    D.Invoke(D.Target(4),14);
    Exit;
  B1555:
    D.ResultWord(2);
    D.ResultWord(40);
    PC := 1561;
    D.Invoke(D.Target(3),41);
    Exit;
  B1561:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    PC := 1567;
    D.Invoke(D.Target(3),6);
    Exit;
  B1567:
    D.ResultWord(64);
    PC := 1572;
    D.Invoke(D.Target(5),9);
    Exit;
  B1572:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1573, B1581, B1585, B1591, B1597;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1573: goto B1573;
      1581: goto B1581;
      1585: goto B1585;
      1591: goto B1591;
      1597: goto B1597;
    else D.Trap('invalid continuation') end;
  B1573:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 1581;
    D.Invoke(D.Target(4),14);
    Exit;
  B1581:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1585;
    D.Invoke(D.Target(4),14);
    Exit;
  B1585:
    D.ResultWord(2);
    D.ResultWord(39);
    PC := 1591;
    D.Invoke(D.Target(3),41);
    Exit;
  B1591:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    PC := 1597;
    D.Invoke(D.Target(3),6);
    Exit;
  B1597:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1598, B1606, B1610;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1598: goto B1598;
      1606: goto B1606;
      1610: goto B1610;
    else D.Trap('invalid continuation') end;
  B1598:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(11);
    PC := 1606;
    D.Enter(20,D.Frame^);
    Exit;
  B1606:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1610;
    D.Enter(22,D.Frame^);
    Exit;
  B1610:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1611, B1620;
  var v1, v2: LongInt;
  begin
    case PC of
      1611: goto B1611;
      1620: goto B1620;
    else D.Trap('invalid continuation') end;
  B1611:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(64);
    PC := 1620;
    D.Invoke(D.Target(5),9);
    Exit;
  B1620:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1621, B1629, B1633;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1621: goto B1621;
      1629: goto B1629;
      1633: goto B1633;
    else D.Trap('invalid continuation') end;
  B1621:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(10);
    PC := 1629;
    D.Enter(20,D.Frame^);
    Exit;
  B1629:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1633;
    D.Enter(23,D.Frame^);
    Exit;
  B1633:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1634, B1642, B1646, B1652, B1658;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1634: goto B1634;
      1642: goto B1642;
      1646: goto B1646;
      1652: goto B1652;
      1658: goto B1658;
    else D.Trap('invalid continuation') end;
  B1634:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 1642;
    D.Invoke(D.Target(4),14);
    Exit;
  B1642:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1646;
    D.Invoke(D.Target(4),14);
    Exit;
  B1646:
    D.ResultWord(2);
    D.ResultWord(38);
    PC := 1652;
    D.Invoke(D.Target(3),41);
    Exit;
  B1652:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    PC := 1658;
    D.Invoke(D.Target(3),6);
    Exit;
  B1658:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1659, B1667, B1671;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1659: goto B1659;
      1667: goto B1667;
      1671: goto B1671;
    else D.Trap('invalid continuation') end;
  B1659:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(7);
    PC := 1667;
    D.Enter(20,D.Frame^);
    Exit;
  B1667:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1671;
    D.Enter(27,D.Frame^);
    Exit;
  B1671:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1672, B1680, B1684;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1672: goto B1672;
      1680: goto B1680;
      1684: goto B1684;
    else D.Trap('invalid continuation') end;
  B1672:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 1680;
    D.Enter(20,D.Frame^);
    Exit;
  B1680:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1684;
    D.Enter(23,D.Frame^);
    Exit;
  B1684:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1685, B1693, B1697;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1685: goto B1685;
      1693: goto B1693;
      1697: goto B1697;
    else D.Trap('invalid continuation') end;
  B1685:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(9);
    PC := 1693;
    D.Enter(20,D.Frame^);
    Exit;
  B1693:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1697;
    D.Enter(22,D.Frame^);
    Exit;
  B1697:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1698, B1706, B1710;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1698: goto B1698;
      1706: goto B1706;
      1710: goto B1710;
    else D.Trap('invalid continuation') end;
  B1698:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(10);
    PC := 1706;
    D.Enter(20,D.Frame^);
    Exit;
  B1706:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1710;
    D.Enter(23,D.Frame^);
    Exit;
  B1710:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B1711, B1719, B1723, B1728;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1711: goto B1711;
      1719: goto B1719;
      1723: goto B1723;
      1728: goto B1728;
    else D.Trap('invalid continuation') end;
  B1711:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(11);
    PC := 1719;
    D.Enter(20,D.Frame^);
    Exit;
  B1719:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1723;
    D.Enter(22,D.Frame^);
    Exit;
  B1723:
    D.ResultWord(64);
    PC := 1728;
    D.Invoke(D.Target(5),9);
    Exit;
  B1728:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B1729, B1744, B1748, B1750, B1755, B1764;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1729: goto B1729;
      1744: goto B1744;
      1748: goto B1748;
      1750: goto B1750;
      1755: goto B1755;
      1764: goto B1764;
    else D.Trap('invalid continuation') end;
  B1729:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(1748); goto B1748 end else begin D.Step(1744); goto B1744 end;
  B1744:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1764); goto B1764 end;
  B1748:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(1750); goto B1750 end;
  B1750:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1764); goto B1764 end else begin D.Step(1755); goto B1755 end;
  B1755:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) * (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v4)],1);
    begin D.Step(1750); goto B1750 end;
  B1764:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B1768, B1783, B1790, B1792, B1798, B1803, B1812, B1815, B1823;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1768: goto B1768;
      1783: goto B1783;
      1790: goto B1790;
      1792: goto B1792;
      1798: goto B1798;
      1803: goto B1803;
      1812: goto B1812;
      1815: goto B1815;
      1823: goto B1823;
    else D.Trap('invalid continuation') end;
  B1768:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(1790); goto B1790 end else begin D.Step(1783); goto B1783 end;
  B1783:
    D.Words[D.Check(D.Frame^+9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1792); goto B1792 end;
  B1790:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1792); goto B1792 end;
  B1792:
    D.Words[D.Check(D.Frame^+8)] := 1065353216;
    begin D.Step(1798); goto B1798 end;
  B1798:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1812); goto B1812 end else begin D.Step(1803); goto B1803 end;
  B1803:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := RealBits(RealValue(v1) * RealValue(v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v4)],1);
    begin D.Step(1798); goto B1798 end;
  B1812:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(1823); goto B1823 end else begin D.Step(1815); goto B1815 end;
  B1815:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if RealValue(v1)=0 then D.Trap('real division by zero');
    v2 := RealBits(RealValue(1065353216) / RealValue(v1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1823); goto B1823 end;
  B1823:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B1827, B1842, B1849, B1851, B1857, B1862, B1871, B1874, B1882;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1827: goto B1827;
      1842: goto B1842;
      1849: goto B1849;
      1851: goto B1851;
      1857: goto B1857;
      1862: goto B1862;
      1871: goto B1871;
      1874: goto B1874;
      1882: goto B1882;
    else D.Trap('invalid continuation') end;
  B1827:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(1849); goto B1849 end else begin D.Step(1842); goto B1842 end;
  B1842:
    D.Words[D.Check(D.Frame^+9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1851); goto B1851 end;
  B1849:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1851); goto B1851 end;
  B1851:
    D.Words[D.Check(D.Frame^+8)] := 1065353216;
    begin D.Step(1857); goto B1857 end;
  B1857:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1871); goto B1871 end else begin D.Step(1862); goto B1862 end;
  B1862:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := RealBits(RealValue(v1) * RealValue(v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v4)],1);
    begin D.Step(1857); goto B1857 end;
  B1871:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(1882); goto B1882 end else begin D.Step(1874); goto B1874 end;
  B1874:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if RealValue(v1)=0 then D.Trap('real division by zero');
    v2 := RealBits(RealValue(1065353216) / RealValue(v1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1882); goto B1882 end;
  B1882:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B1886, B1901, B1904, B1909, B1913, B1914, B1920, B1924, B1925, B1931, B1935, B1936, B1942, B1946, B1947, B1951, B1952, B1957, B1961, B1962, B1968, B1972, B1973, B1979, B1983, B1984, B1990, B1994, B1995, B1999, B2000, B2005, B2009, B2010, B2016, B2020, B2021, B2027, B2031, B2032, B2038, B2042, B2043, B2047, B2048, B2053, B2057, B2058, B2064, B2068, B2069, B2075, B2079, B2080, B2086, B2090, B2091, B2095, B2096, B2101;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1886: goto B1886;
      1901: goto B1901;
      1904: goto B1904;
      1909: goto B1909;
      1913: goto B1913;
      1914: goto B1914;
      1920: goto B1920;
      1924: goto B1924;
      1925: goto B1925;
      1931: goto B1931;
      1935: goto B1935;
      1936: goto B1936;
      1942: goto B1942;
      1946: goto B1946;
      1947: goto B1947;
      1951: goto B1951;
      1952: goto B1952;
      1957: goto B1957;
      1961: goto B1961;
      1962: goto B1962;
      1968: goto B1968;
      1972: goto B1972;
      1973: goto B1973;
      1979: goto B1979;
      1983: goto B1983;
      1984: goto B1984;
      1990: goto B1990;
      1994: goto B1994;
      1995: goto B1995;
      1999: goto B1999;
      2000: goto B2000;
      2005: goto B2005;
      2009: goto B2009;
      2010: goto B2010;
      2016: goto B2016;
      2020: goto B2020;
      2021: goto B2021;
      2027: goto B2027;
      2031: goto B2031;
      2032: goto B2032;
      2038: goto B2038;
      2042: goto B2042;
      2043: goto B2043;
      2047: goto B2047;
      2048: goto B2048;
      2053: goto B2053;
      2057: goto B2057;
      2058: goto B2058;
      2064: goto B2064;
      2068: goto B2068;
      2069: goto B2069;
      2075: goto B2075;
      2079: goto B2079;
      2080: goto B2080;
      2086: goto B2086;
      2090: goto B2090;
      2091: goto B2091;
      2095: goto B2095;
      2096: goto B2096;
      2101: goto B2101;
    else D.Trap('invalid continuation') end;
  B1886:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+54;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(2096); goto B2096 end else begin D.Step(1901); goto B1901 end;
  B1901:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1904:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1914); goto B1914 end else begin D.Step(1909); goto B1909 end;
  B1909:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1913;
    D.Enter(33,D.Frame^);
    Exit;
  B1913:
    D.ReturnFrame();
    Exit;
  B1914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1925); goto B1925 end else begin D.Step(1920); goto B1920 end;
  B1920:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1924;
    D.Enter(28,D.Frame^);
    Exit;
  B1924:
    D.ReturnFrame();
    Exit;
  B1925:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1936); goto B1936 end else begin D.Step(1931); goto B1931 end;
  B1931:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1935;
    D.Enter(29,D.Frame^);
    Exit;
  B1935:
    D.ReturnFrame();
    Exit;
  B1936:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1947); goto B1947 end else begin D.Step(1942); goto B1942 end;
  B1942:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1946;
    D.Enter(30,D.Frame^);
    Exit;
  B1946:
    D.ReturnFrame();
    Exit;
  B1947:
    D.ResultWord(13);
    PC := 1951;
    D.Invoke(D.Target(5),9);
    Exit;
  B1951:
    D.ReturnFrame();
    Exit;
  B1952:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1962); goto B1962 end else begin D.Step(1957); goto B1957 end;
  B1957:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1961;
    D.Enter(34,D.Frame^);
    Exit;
  B1961:
    D.ReturnFrame();
    Exit;
  B1962:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1973); goto B1973 end else begin D.Step(1968); goto B1968 end;
  B1968:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1972;
    D.Enter(27,D.Frame^);
    Exit;
  B1972:
    D.ReturnFrame();
    Exit;
  B1973:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1984); goto B1984 end else begin D.Step(1979); goto B1979 end;
  B1979:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1983;
    D.Enter(31,D.Frame^);
    Exit;
  B1983:
    D.ReturnFrame();
    Exit;
  B1984:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1995); goto B1995 end else begin D.Step(1990); goto B1990 end;
  B1990:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1994;
    D.Enter(32,D.Frame^);
    Exit;
  B1994:
    D.ReturnFrame();
    Exit;
  B1995:
    D.ResultWord(13);
    PC := 1999;
    D.Invoke(D.Target(5),9);
    Exit;
  B1999:
    D.ReturnFrame();
    Exit;
  B2000:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2010); goto B2010 end else begin D.Step(2005); goto B2005 end;
  B2005:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2009;
    D.Enter(35,D.Frame^);
    Exit;
  B2009:
    D.ReturnFrame();
    Exit;
  B2010:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2021); goto B2021 end else begin D.Step(2016); goto B2016 end;
  B2016:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2020;
    D.Enter(26,D.Frame^);
    Exit;
  B2020:
    D.ReturnFrame();
    Exit;
  B2021:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2032); goto B2032 end else begin D.Step(2027); goto B2027 end;
  B2027:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2031;
    D.Enter(23,D.Frame^);
    Exit;
  B2031:
    D.ReturnFrame();
    Exit;
  B2032:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2043); goto B2043 end else begin D.Step(2038); goto B2038 end;
  B2038:
    D.ResultWord(13);
    PC := 2042;
    D.Invoke(D.Target(5),9);
    Exit;
  B2042:
    D.ReturnFrame();
    Exit;
  B2043:
    D.ResultWord(13);
    PC := 2047;
    D.Invoke(D.Target(5),9);
    Exit;
  B2047:
    D.ReturnFrame();
    Exit;
  B2048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2058); goto B2058 end else begin D.Step(2053); goto B2053 end;
  B2053:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2057;
    D.Enter(25,D.Frame^);
    Exit;
  B2057:
    D.ReturnFrame();
    Exit;
  B2058:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2069); goto B2069 end else begin D.Step(2064); goto B2064 end;
  B2064:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2068;
    D.Enter(24,D.Frame^);
    Exit;
  B2068:
    D.ReturnFrame();
    Exit;
  B2069:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2080); goto B2080 end else begin D.Step(2075); goto B2075 end;
  B2075:
    D.ResultWord(13);
    PC := 2079;
    D.Invoke(D.Target(5),9);
    Exit;
  B2079:
    D.ReturnFrame();
    Exit;
  B2080:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2091); goto B2091 end else begin D.Step(2086); goto B2086 end;
  B2086:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2090;
    D.Enter(22,D.Frame^);
    Exit;
  B2090:
    D.ReturnFrame();
    Exit;
  B2091:
    D.ResultWord(13);
    PC := 2095;
    D.Invoke(D.Target(5),9);
    Exit;
  B2095:
    D.ReturnFrame();
    Exit;
  B2096:
    v1 := D.Argument();
    D.ResultWord(13);
    PC := 2101;
    D.Invoke(D.Target(5),9);
    Exit;
  B2101:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2102, B2112, B2118, B2123, B2129, B2133, B2139, B2142, B2147;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2102: goto B2102;
      2112: goto B2112;
      2118: goto B2118;
      2123: goto B2123;
      2129: goto B2129;
      2133: goto B2133;
      2139: goto B2139;
      2142: goto B2142;
      2147: goto B2147;
    else D.Trap('invalid continuation') end;
  B2102:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(2123); goto B2123 end else begin D.Step(2112); goto B2112 end;
  B2112:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2118;
    D.Invoke(D.Target(4),13);
    Exit;
  B2118:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    begin D.Step(2133); goto B2133 end;
  B2123:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2133); goto B2133 end else begin D.Step(2129); goto B2129 end;
  B2129:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2133;
    D.Invoke(D.Target(4),14);
    Exit;
  B2133:
    D.ResultWord(2);
    D.ResultWord(40);
    PC := 2139;
    D.Invoke(D.Target(3),41);
    Exit;
  B2139:
    PC := 2142;
    D.Invoke(D.Target(3),6);
    Exit;
  B2142:
    D.ResultWord(64);
    PC := 2147;
    D.Invoke(D.Target(5),9);
    Exit;
  B2147:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B2148, B2158, B2164, B2167, B2173, B2177, B2181, B2183, B2186, B2195, B2198, B2203;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2148: goto B2148;
      2158: goto B2158;
      2164: goto B2164;
      2167: goto B2167;
      2173: goto B2173;
      2177: goto B2177;
      2181: goto B2181;
      2183: goto B2183;
      2186: goto B2186;
      2195: goto B2195;
      2198: goto B2198;
      2203: goto B2203;
    else D.Trap('invalid continuation') end;
  B2148:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(2167); goto B2167 end else begin D.Step(2158); goto B2158 end;
  B2158:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2164;
    D.Invoke(D.Target(4),13);
    Exit;
  B2164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    begin D.Step(2167); goto B2167 end;
  B2167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2183); goto B2183 end else begin D.Step(2173); goto B2173 end;
  B2173:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 2177;
    D.Enter(20,D.Frame^);
    Exit;
  B2177:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2181;
    D.Invoke(D.Target(4),14);
    Exit;
  B2181:
    begin D.Step(2186); goto B2186 end;
  B2183:
    D.ResultWord(11);
    PC := 2186;
    D.Enter(18,D.Frame^);
    Exit;
  B2186:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.ResultWord(2);
    D.ResultWord(40);
    PC := 2195;
    D.Invoke(D.Target(3),41);
    Exit;
  B2195:
    PC := 2198;
    D.Invoke(D.Target(3),6);
    Exit;
  B2198:
    D.ResultWord(64);
    PC := 2203;
    D.Invoke(D.Target(5),9);
    Exit;
  B2203:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B2204, B2214, B2220, B2225, B2231, B2235, B2241, B2244, B2249;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2204: goto B2204;
      2214: goto B2214;
      2220: goto B2220;
      2225: goto B2225;
      2231: goto B2231;
      2235: goto B2235;
      2241: goto B2241;
      2244: goto B2244;
      2249: goto B2249;
    else D.Trap('invalid continuation') end;
  B2204:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(2225); goto B2225 end else begin D.Step(2214); goto B2214 end;
  B2214:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2220;
    D.Invoke(D.Target(4),13);
    Exit;
  B2220:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    begin D.Step(2235); goto B2235 end;
  B2225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2235); goto B2235 end else begin D.Step(2231); goto B2231 end;
  B2231:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2235;
    D.Invoke(D.Target(4),14);
    Exit;
  B2235:
    D.ResultWord(2);
    D.ResultWord(37);
    PC := 2241;
    D.Invoke(D.Target(3),41);
    Exit;
  B2241:
    PC := 2244;
    D.Invoke(D.Target(3),6);
    Exit;
  B2244:
    D.ResultWord(64);
    PC := 2249;
    D.Invoke(D.Target(5),9);
    Exit;
  B2249:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B2250, B2260, B2266, B2271, B2277, B2281, B2287, B2290;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2250: goto B2250;
      2260: goto B2260;
      2266: goto B2266;
      2271: goto B2271;
      2277: goto B2277;
      2281: goto B2281;
      2287: goto B2287;
      2290: goto B2290;
    else D.Trap('invalid continuation') end;
  B2250:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(2271); goto B2271 end else begin D.Step(2260); goto B2260 end;
  B2260:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2266;
    D.Invoke(D.Target(4),13);
    Exit;
  B2266:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    begin D.Step(2281); goto B2281 end;
  B2271:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2281); goto B2281 end else begin D.Step(2277); goto B2277 end;
  B2277:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2281;
    D.Invoke(D.Target(4),14);
    Exit;
  B2281:
    D.ResultWord(2);
    D.ResultWord(39);
    PC := 2287;
    D.Invoke(D.Target(3),41);
    Exit;
  B2287:
    PC := 2290;
    D.Invoke(D.Target(3),6);
    Exit;
  B2290:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B2291, B2301, B2307, B2310, B2316, B2320, B2324, B2326, B2329, B2338, B2341;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2291: goto B2291;
      2301: goto B2301;
      2307: goto B2307;
      2310: goto B2310;
      2316: goto B2316;
      2320: goto B2320;
      2324: goto B2324;
      2326: goto B2326;
      2329: goto B2329;
      2338: goto B2338;
      2341: goto B2341;
    else D.Trap('invalid continuation') end;
  B2291:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(2310); goto B2310 end else begin D.Step(2301); goto B2301 end;
  B2301:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2307;
    D.Invoke(D.Target(4),13);
    Exit;
  B2307:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    begin D.Step(2310); goto B2310 end;
  B2310:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2326); goto B2326 end else begin D.Step(2316); goto B2316 end;
  B2316:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 2320;
    D.Enter(20,D.Frame^);
    Exit;
  B2320:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2324;
    D.Invoke(D.Target(4),14);
    Exit;
  B2324:
    begin D.Step(2329); goto B2329 end;
  B2326:
    D.ResultWord(10);
    PC := 2329;
    D.Enter(18,D.Frame^);
    Exit;
  B2329:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ResultWord(2);
    D.ResultWord(39);
    PC := 2338;
    D.Invoke(D.Target(3),41);
    Exit;
  B2338:
    PC := 2341;
    D.Invoke(D.Target(3),6);
    Exit;
  B2341:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B2342, B2352, B2358, B2363, B2369, B2373, B2379, B2382;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2342: goto B2342;
      2352: goto B2352;
      2358: goto B2358;
      2363: goto B2363;
      2369: goto B2369;
      2373: goto B2373;
      2379: goto B2379;
      2382: goto B2382;
    else D.Trap('invalid continuation') end;
  B2342:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(2363); goto B2363 end else begin D.Step(2352); goto B2352 end;
  B2352:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2358;
    D.Invoke(D.Target(4),13);
    Exit;
  B2358:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    begin D.Step(2373); goto B2373 end;
  B2363:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2373); goto B2373 end else begin D.Step(2369); goto B2369 end;
  B2369:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2373;
    D.Invoke(D.Target(4),14);
    Exit;
  B2373:
    D.ResultWord(2);
    D.ResultWord(36);
    PC := 2379;
    D.Invoke(D.Target(3),41);
    Exit;
  B2379:
    PC := 2382;
    D.Invoke(D.Target(3),6);
    Exit;
  B2382:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B2383, B2393, B2397, B2403, B2408, B2414, B2417, B2421, B2423, B2427, B2436, B2439, B2444;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2383: goto B2383;
      2393: goto B2393;
      2397: goto B2397;
      2403: goto B2403;
      2408: goto B2408;
      2414: goto B2414;
      2417: goto B2417;
      2421: goto B2421;
      2423: goto B2423;
      2427: goto B2427;
      2436: goto B2436;
      2439: goto B2439;
      2444: goto B2444;
    else D.Trap('invalid continuation') end;
  B2383:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(2408); goto B2408 end else begin D.Step(2393); goto B2393 end;
  B2393:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2397;
    D.Enter(20,D.Frame^);
    Exit;
  B2397:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2403;
    D.Invoke(D.Target(4),13);
    Exit;
  B2403:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    begin D.Step(2427); goto B2427 end;
  B2408:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2423); goto B2423 end else begin D.Step(2414); goto B2414 end;
  B2414:
    D.ResultWord(11);
    PC := 2417;
    D.Enter(18,D.Frame^);
    Exit;
  B2417:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2421;
    D.Invoke(D.Target(4),14);
    Exit;
  B2421:
    begin D.Step(2427); goto B2427 end;
  B2423:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2427;
    D.Enter(19,D.Frame^);
    Exit;
  B2427:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.ResultWord(2);
    D.ResultWord(40);
    PC := 2436;
    D.Invoke(D.Target(3),41);
    Exit;
  B2436:
    PC := 2439;
    D.Invoke(D.Target(3),6);
    Exit;
  B2439:
    D.ResultWord(64);
    PC := 2444;
    D.Invoke(D.Target(5),9);
    Exit;
  B2444:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B2445, B2455, B2459, B2465, B2470, B2476, B2479, B2483, B2485, B2489, B2498, B2501;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2445: goto B2445;
      2455: goto B2455;
      2459: goto B2459;
      2465: goto B2465;
      2470: goto B2470;
      2476: goto B2476;
      2479: goto B2479;
      2483: goto B2483;
      2485: goto B2485;
      2489: goto B2489;
      2498: goto B2498;
      2501: goto B2501;
    else D.Trap('invalid continuation') end;
  B2445:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(2470); goto B2470 end else begin D.Step(2455); goto B2455 end;
  B2455:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2459;
    D.Enter(20,D.Frame^);
    Exit;
  B2459:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2465;
    D.Invoke(D.Target(4),13);
    Exit;
  B2465:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    begin D.Step(2489); goto B2489 end;
  B2470:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2485); goto B2485 end else begin D.Step(2476); goto B2476 end;
  B2476:
    D.ResultWord(10);
    PC := 2479;
    D.Enter(18,D.Frame^);
    Exit;
  B2479:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2483;
    D.Invoke(D.Target(4),14);
    Exit;
  B2483:
    begin D.Step(2489); goto B2489 end;
  B2485:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2489;
    D.Enter(19,D.Frame^);
    Exit;
  B2489:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ResultWord(2);
    D.ResultWord(39);
    PC := 2498;
    D.Invoke(D.Target(3),41);
    Exit;
  B2498:
    PC := 2501;
    D.Invoke(D.Target(3),6);
    Exit;
  B2501:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B2502, B2512, B2518, B2523, B2529, B2533, B2539, B2542;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2502: goto B2502;
      2512: goto B2512;
      2518: goto B2518;
      2523: goto B2523;
      2529: goto B2529;
      2533: goto B2533;
      2539: goto B2539;
      2542: goto B2542;
    else D.Trap('invalid continuation') end;
  B2502:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(2523); goto B2523 end else begin D.Step(2512); goto B2512 end;
  B2512:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2518;
    D.Invoke(D.Target(4),13);
    Exit;
  B2518:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    begin D.Step(2533); goto B2533 end;
  B2523:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2533); goto B2533 end else begin D.Step(2529); goto B2529 end;
  B2529:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2533;
    D.Invoke(D.Target(4),14);
    Exit;
  B2533:
    D.ResultWord(2);
    D.ResultWord(38);
    PC := 2539;
    D.Invoke(D.Target(3),41);
    Exit;
  B2539:
    PC := 2542;
    D.Invoke(D.Target(3),6);
    Exit;
  B2542:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B2543, B2557, B2563, B2572, B2575, B2576, B2583, B2591, B2594, B2599, B2602, B2612, B2613, B2616, B2621, B2626, B2629, B2630, B2633, B2637, B2642, B2647, B2650, B2653, B2658, B2663, B2666, B2669, B2670, B2676, B2679, B2684, B2688, B2693, B2696, B2701, B2704, B2708, B2713, B2716, B2721, B2722, B2725, B2730, B2735, B2740, B2745, B2748, B2749, B2752, B2756, B2761, B2766, B2769, B2772, B2777, B2782, B2787, B2792, B2795, B2798, B2799, B2805, B2808, B2813, B2817, B2820, B2825, B2830, B2835, B2840, B2843, B2847, B2852, B2855, B2860, B2861, B2864, B2868, B2871, B2876, B2881, B2886, B2889, B2894, B2899, B2904, B2907, B2910, B2911, B2917, B2920, B2925, B2930, B2935, B2939;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2543: goto B2543;
      2557: goto B2557;
      2563: goto B2563;
      2572: goto B2572;
      2575: goto B2575;
      2576: goto B2576;
      2583: goto B2583;
      2591: goto B2591;
      2594: goto B2594;
      2599: goto B2599;
      2602: goto B2602;
      2612: goto B2612;
      2613: goto B2613;
      2616: goto B2616;
      2621: goto B2621;
      2626: goto B2626;
      2629: goto B2629;
      2630: goto B2630;
      2633: goto B2633;
      2637: goto B2637;
      2642: goto B2642;
      2647: goto B2647;
      2650: goto B2650;
      2653: goto B2653;
      2658: goto B2658;
      2663: goto B2663;
      2666: goto B2666;
      2669: goto B2669;
      2670: goto B2670;
      2676: goto B2676;
      2679: goto B2679;
      2684: goto B2684;
      2688: goto B2688;
      2693: goto B2693;
      2696: goto B2696;
      2701: goto B2701;
      2704: goto B2704;
      2708: goto B2708;
      2713: goto B2713;
      2716: goto B2716;
      2721: goto B2721;
      2722: goto B2722;
      2725: goto B2725;
      2730: goto B2730;
      2735: goto B2735;
      2740: goto B2740;
      2745: goto B2745;
      2748: goto B2748;
      2749: goto B2749;
      2752: goto B2752;
      2756: goto B2756;
      2761: goto B2761;
      2766: goto B2766;
      2769: goto B2769;
      2772: goto B2772;
      2777: goto B2777;
      2782: goto B2782;
      2787: goto B2787;
      2792: goto B2792;
      2795: goto B2795;
      2798: goto B2798;
      2799: goto B2799;
      2805: goto B2805;
      2808: goto B2808;
      2813: goto B2813;
      2817: goto B2817;
      2820: goto B2820;
      2825: goto B2825;
      2830: goto B2830;
      2835: goto B2835;
      2840: goto B2840;
      2843: goto B2843;
      2847: goto B2847;
      2852: goto B2852;
      2855: goto B2855;
      2860: goto B2860;
      2861: goto B2861;
      2864: goto B2864;
      2868: goto B2868;
      2871: goto B2871;
      2876: goto B2876;
      2881: goto B2881;
      2886: goto B2886;
      2889: goto B2889;
      2894: goto B2894;
      2899: goto B2899;
      2904: goto B2904;
      2907: goto B2907;
      2910: goto B2910;
      2911: goto B2911;
      2917: goto B2917;
      2920: goto B2920;
      2925: goto B2925;
      2930: goto B2930;
      2935: goto B2935;
      2939: goto B2939;
    else D.Trap('invalid continuation') end;
  B2543:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+58;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 = 2);
    if v6=0 then begin D.Step(2576); goto B2576 end else begin D.Step(2557); goto B2557 end;
  B2557:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2563;
    D.Invoke(D.Target(4),13);
    Exit;
  B2563:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.ResultWord(2);
    D.ResultWord(35);
    PC := 2572;
    D.Invoke(D.Target(3),41);
    Exit;
  B2572:
    PC := 2575;
    D.Invoke(D.Target(3),6);
    Exit;
  B2575:
    D.ReturnFrame();
    Exit;
  B2576:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin PC := 3025; Exit end else begin D.Step(2583); goto B2583 end;
  B2583:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord((v2>=0) and (v2<=8));
    D.ResultWord(v2);
    if v3=0 then begin PC := 3010; Exit end else begin D.Step(2591); goto B2591 end;
  B2591:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2594:
    D.ResultWord(177);
    PC := 2599;
    D.Invoke(D.Target(3),9);
    Exit;
  B2599:
    PC := 2602;
    D.Invoke(D.Target(3),6);
    Exit;
  B2602:
    D.Words[D.Check(D.Frame^+6)] := 1065353216;
    D.ResultWord(1065353216);
    PC := 2612;
    D.Invoke(D.Target(3),40);
    Exit;
  B2612:
    D.ReturnFrame();
    Exit;
  B2613:
    PC := 2616;
    D.Invoke(D.Target(3),5);
    Exit;
  B2616:
    D.ResultWord(181);
    PC := 2621;
    D.Invoke(D.Target(3),9);
    Exit;
  B2621:
    D.ResultWord(154);
    PC := 2626;
    D.Invoke(D.Target(3),9);
    Exit;
  B2626:
    PC := 2629;
    D.Invoke(D.Target(3),6);
    Exit;
  B2629:
    D.ReturnFrame();
    Exit;
  B2630:
    PC := 2633;
    D.Invoke(D.Target(3),13);
    Exit;
  B2633:
    v1 := D.Argument();
    v2 := Ord(v1 < 6);
    if v2=0 then begin D.Step(2670); goto B2670 end else begin D.Step(2637); goto B2637 end;
  B2637:
    D.ResultWord(181);
    PC := 2642;
    D.Invoke(D.Target(3),9);
    Exit;
  B2642:
    D.ResultWord(181);
    PC := 2647;
    D.Invoke(D.Target(3),9);
    Exit;
  B2647:
    PC := 2650;
    D.Invoke(D.Target(3),5);
    Exit;
  B2650:
    PC := 2653;
    D.Invoke(D.Target(3),5);
    Exit;
  B2653:
    D.ResultWord(154);
    PC := 2658;
    D.Invoke(D.Target(3),9);
    Exit;
  B2658:
    D.ResultWord(154);
    PC := 2663;
    D.Invoke(D.Target(3),9);
    Exit;
  B2663:
    PC := 2666;
    D.Invoke(D.Target(3),6);
    Exit;
  B2666:
    PC := 2669;
    D.Invoke(D.Target(3),6);
    Exit;
  B2669:
    D.ReturnFrame();
    Exit;
  B2670:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2676;
    D.Invoke(D.Target(7),2);
    Exit;
  B2676:
    PC := 2679;
    D.Invoke(D.Target(3),5);
    Exit;
  B2679:
    D.ResultWord(181);
    PC := 2684;
    D.Invoke(D.Target(3),9);
    Exit;
  B2684:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2688;
    D.Invoke(D.Target(3),32);
    Exit;
  B2688:
    D.ResultWord(181);
    PC := 2693;
    D.Invoke(D.Target(3),9);
    Exit;
  B2693:
    PC := 2696;
    D.Invoke(D.Target(3),5);
    Exit;
  B2696:
    D.ResultWord(154);
    PC := 2701;
    D.Invoke(D.Target(3),9);
    Exit;
  B2701:
    PC := 2704;
    D.Invoke(D.Target(3),6);
    Exit;
  B2704:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2708;
    D.Invoke(D.Target(3),33);
    Exit;
  B2708:
    D.ResultWord(154);
    PC := 2713;
    D.Invoke(D.Target(3),9);
    Exit;
  B2713:
    PC := 2716;
    D.Invoke(D.Target(3),6);
    Exit;
  B2716:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2721;
    D.Invoke(D.Target(7),3);
    Exit;
  B2721:
    D.ReturnFrame();
    Exit;
  B2722:
    PC := 2725;
    D.Invoke(D.Target(3),5);
    Exit;
  B2725:
    D.ResultWord(181);
    PC := 2730;
    D.Invoke(D.Target(3),9);
    Exit;
  B2730:
    D.ResultWord(154);
    PC := 2735;
    D.Invoke(D.Target(3),9);
    Exit;
  B2735:
    D.ResultWord(181);
    PC := 2740;
    D.Invoke(D.Target(3),9);
    Exit;
  B2740:
    D.ResultWord(154);
    PC := 2745;
    D.Invoke(D.Target(3),9);
    Exit;
  B2745:
    PC := 2748;
    D.Invoke(D.Target(3),6);
    Exit;
  B2748:
    D.ReturnFrame();
    Exit;
  B2749:
    PC := 2752;
    D.Invoke(D.Target(3),13);
    Exit;
  B2752:
    v1 := D.Argument();
    v2 := Ord(v1 < 6);
    if v2=0 then begin D.Step(2799); goto B2799 end else begin D.Step(2756); goto B2756 end;
  B2756:
    D.ResultWord(181);
    PC := 2761;
    D.Invoke(D.Target(3),9);
    Exit;
  B2761:
    D.ResultWord(181);
    PC := 2766;
    D.Invoke(D.Target(3),9);
    Exit;
  B2766:
    PC := 2769;
    D.Invoke(D.Target(3),5);
    Exit;
  B2769:
    PC := 2772;
    D.Invoke(D.Target(3),5);
    Exit;
  B2772:
    D.ResultWord(154);
    PC := 2777;
    D.Invoke(D.Target(3),9);
    Exit;
  B2777:
    D.ResultWord(181);
    PC := 2782;
    D.Invoke(D.Target(3),9);
    Exit;
  B2782:
    D.ResultWord(154);
    PC := 2787;
    D.Invoke(D.Target(3),9);
    Exit;
  B2787:
    D.ResultWord(154);
    PC := 2792;
    D.Invoke(D.Target(3),9);
    Exit;
  B2792:
    PC := 2795;
    D.Invoke(D.Target(3),6);
    Exit;
  B2795:
    PC := 2798;
    D.Invoke(D.Target(3),6);
    Exit;
  B2798:
    D.ReturnFrame();
    Exit;
  B2799:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2805;
    D.Invoke(D.Target(7),2);
    Exit;
  B2805:
    PC := 2808;
    D.Invoke(D.Target(3),5);
    Exit;
  B2808:
    D.ResultWord(181);
    PC := 2813;
    D.Invoke(D.Target(3),9);
    Exit;
  B2813:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2817;
    D.Invoke(D.Target(3),32);
    Exit;
  B2817:
    PC := 2820;
    D.Invoke(D.Target(3),5);
    Exit;
  B2820:
    D.ResultWord(181);
    PC := 2825;
    D.Invoke(D.Target(3),9);
    Exit;
  B2825:
    D.ResultWord(154);
    PC := 2830;
    D.Invoke(D.Target(3),9);
    Exit;
  B2830:
    D.ResultWord(181);
    PC := 2835;
    D.Invoke(D.Target(3),9);
    Exit;
  B2835:
    D.ResultWord(154);
    PC := 2840;
    D.Invoke(D.Target(3),9);
    Exit;
  B2840:
    PC := 2843;
    D.Invoke(D.Target(3),6);
    Exit;
  B2843:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2847;
    D.Invoke(D.Target(3),33);
    Exit;
  B2847:
    D.ResultWord(154);
    PC := 2852;
    D.Invoke(D.Target(3),9);
    Exit;
  B2852:
    PC := 2855;
    D.Invoke(D.Target(3),6);
    Exit;
  B2855:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2860;
    D.Invoke(D.Target(7),3);
    Exit;
  B2860:
    D.ReturnFrame();
    Exit;
  B2861:
    PC := 2864;
    D.Invoke(D.Target(3),13);
    Exit;
  B2864:
    v1 := D.Argument();
    v2 := Ord(v1 < 6);
    if v2=0 then begin D.Step(2911); goto B2911 end else begin D.Step(2868); goto B2868 end;
  B2868:
    PC := 2871;
    D.Invoke(D.Target(3),5);
    Exit;
  B2871:
    D.ResultWord(181);
    PC := 2876;
    D.Invoke(D.Target(3),9);
    Exit;
  B2876:
    D.ResultWord(154);
    PC := 2881;
    D.Invoke(D.Target(3),9);
    Exit;
  B2881:
    D.ResultWord(181);
    PC := 2886;
    D.Invoke(D.Target(3),9);
    Exit;
  B2886:
    PC := 2889;
    D.Invoke(D.Target(3),5);
    Exit;
  B2889:
    D.ResultWord(181);
    PC := 2894;
    D.Invoke(D.Target(3),9);
    Exit;
  B2894:
    D.ResultWord(154);
    PC := 2899;
    D.Invoke(D.Target(3),9);
    Exit;
  B2899:
    D.ResultWord(154);
    PC := 2904;
    D.Invoke(D.Target(3),9);
    Exit;
  B2904:
    PC := 2907;
    D.Invoke(D.Target(3),6);
    Exit;
  B2907:
    PC := 2910;
    D.Invoke(D.Target(3),6);
    Exit;
  B2910:
    D.ReturnFrame();
    Exit;
  B2911:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2917;
    D.Invoke(D.Target(7),2);
    Exit;
  B2917:
    PC := 2920;
    D.Invoke(D.Target(3),5);
    Exit;
  B2920:
    D.ResultWord(181);
    PC := 2925;
    D.Invoke(D.Target(3),9);
    Exit;
  B2925:
    D.ResultWord(154);
    PC := 2930;
    D.Invoke(D.Target(3),9);
    Exit;
  B2930:
    D.ResultWord(181);
    PC := 2935;
    D.Invoke(D.Target(3),9);
    Exit;
  B2935:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2939;
    D.Invoke(D.Target(3),32);
    Exit;
  B2939:
    PC := 2942;
    D.Invoke(D.Target(3),5);
    Exit;
  end;
  procedure Routine46_1;
  label B2942, B2947, B2952, B2955, B2959, B2964, B2967, B2972, B2973, B2976, B2981, B2986, B2991, B2996, B3001, B3006, B3009, B3010, B3011, B3015, B3021, B3024, B3025, B3031, B3034;
  var v1: LongInt;
  begin
    case PC of
      2942: goto B2942;
      2947: goto B2947;
      2952: goto B2952;
      2955: goto B2955;
      2959: goto B2959;
      2964: goto B2964;
      2967: goto B2967;
      2972: goto B2972;
      2973: goto B2973;
      2976: goto B2976;
      2981: goto B2981;
      2986: goto B2986;
      2991: goto B2991;
      2996: goto B2996;
      3001: goto B3001;
      3006: goto B3006;
      3009: goto B3009;
      3010: goto B3010;
      3011: goto B3011;
      3015: goto B3015;
      3021: goto B3021;
      3024: goto B3024;
      3025: goto B3025;
      3031: goto B3031;
      3034: goto B3034;
    else D.Trap('invalid continuation') end;
  B2942:
    D.ResultWord(181);
    PC := 2947;
    D.Invoke(D.Target(3),9);
    Exit;
  B2947:
    D.ResultWord(154);
    PC := 2952;
    D.Invoke(D.Target(3),9);
    Exit;
  B2952:
    PC := 2955;
    D.Invoke(D.Target(3),6);
    Exit;
  B2955:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2959;
    D.Invoke(D.Target(3),33);
    Exit;
  B2959:
    D.ResultWord(154);
    PC := 2964;
    D.Invoke(D.Target(3),9);
    Exit;
  B2964:
    PC := 2967;
    D.Invoke(D.Target(3),6);
    Exit;
  B2967:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2972;
    D.Invoke(D.Target(7),3);
    Exit;
  B2972:
    D.ReturnFrame();
    Exit;
  B2973:
    PC := 2976;
    D.Invoke(D.Target(3),5);
    Exit;
  B2976:
    D.ResultWord(181);
    PC := 2981;
    D.Invoke(D.Target(3),9);
    Exit;
  B2981:
    D.ResultWord(154);
    PC := 2986;
    D.Invoke(D.Target(3),9);
    Exit;
  B2986:
    D.ResultWord(181);
    PC := 2991;
    D.Invoke(D.Target(3),9);
    Exit;
  B2991:
    D.ResultWord(154);
    PC := 2996;
    D.Invoke(D.Target(3),9);
    Exit;
  B2996:
    D.ResultWord(181);
    PC := 3001;
    D.Invoke(D.Target(3),9);
    Exit;
  B3001:
    D.ResultWord(154);
    PC := 3006;
    D.Invoke(D.Target(3),9);
    Exit;
  B3006:
    PC := 3009;
    D.Invoke(D.Target(3),6);
    Exit;
  B3009:
    D.ReturnFrame();
    Exit;
  B3010:
    v1 := D.Argument();
    begin D.Step(3011); goto B3011 end;
  B3011:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3015;
    D.Invoke(D.Target(4),14);
    Exit;
  B3015:
    D.ResultWord(2);
    D.ResultWord(35);
    PC := 3021;
    D.Invoke(D.Target(3),41);
    Exit;
  B3021:
    PC := 3024;
    D.Invoke(D.Target(3),6);
    Exit;
  B3024:
    D.ReturnFrame();
    Exit;
  B3025:
    D.ResultWord(2);
    D.ResultWord(35);
    PC := 3031;
    D.Invoke(D.Target(3),41);
    Exit;
  B3031:
    PC := 3034;
    D.Invoke(D.Target(3),6);
    Exit;
  B3034:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B3035, B3045, B3049, B3055, B3060, B3066, B3069, B3073, B3075, B3079, B3088, B3091, B3096;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3035: goto B3035;
      3045: goto B3045;
      3049: goto B3049;
      3055: goto B3055;
      3060: goto B3060;
      3066: goto B3066;
      3069: goto B3069;
      3073: goto B3073;
      3075: goto B3075;
      3079: goto B3079;
      3088: goto B3088;
      3091: goto B3091;
      3096: goto B3096;
    else D.Trap('invalid continuation') end;
  B3035:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(3060); goto B3060 end else begin D.Step(3045); goto B3045 end;
  B3045:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3049;
    D.Enter(20,D.Frame^);
    Exit;
  B3049:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3055;
    D.Invoke(D.Target(4),13);
    Exit;
  B3055:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    begin D.Step(3079); goto B3079 end;
  B3060:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3075); goto B3075 end else begin D.Step(3066); goto B3066 end;
  B3066:
    D.ResultWord(9);
    PC := 3069;
    D.Enter(18,D.Frame^);
    Exit;
  B3069:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3073;
    D.Invoke(D.Target(4),14);
    Exit;
  B3073:
    begin D.Step(3079); goto B3079 end;
  B3075:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3079;
    D.Enter(19,D.Frame^);
    Exit;
  B3079:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.ResultWord(2);
    D.ResultWord(40);
    PC := 3088;
    D.Invoke(D.Target(3),41);
    Exit;
  B3088:
    PC := 3091;
    D.Invoke(D.Target(3),6);
    Exit;
  B3091:
    D.ResultWord(64);
    PC := 3096;
    D.Invoke(D.Target(5),9);
    Exit;
  B3096:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B3097, B3107, B3111, B3117, B3122, B3128, B3131, B3135, B3137, B3141, B3150, B3153;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3097: goto B3097;
      3107: goto B3107;
      3111: goto B3111;
      3117: goto B3117;
      3122: goto B3122;
      3128: goto B3128;
      3131: goto B3131;
      3135: goto B3135;
      3137: goto B3137;
      3141: goto B3141;
      3150: goto B3150;
      3153: goto B3153;
    else D.Trap('invalid continuation') end;
  B3097:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(3122); goto B3122 end else begin D.Step(3107); goto B3107 end;
  B3107:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 3111;
    D.Enter(20,D.Frame^);
    Exit;
  B3111:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3117;
    D.Invoke(D.Target(4),13);
    Exit;
  B3117:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    begin D.Step(3141); goto B3141 end;
  B3122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3137); goto B3137 end else begin D.Step(3128); goto B3128 end;
  B3128:
    D.ResultWord(8);
    PC := 3131;
    D.Enter(18,D.Frame^);
    Exit;
  B3131:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3135;
    D.Invoke(D.Target(4),14);
    Exit;
  B3135:
    begin D.Step(3141); goto B3141 end;
  B3137:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 3141;
    D.Enter(19,D.Frame^);
    Exit;
  B3141:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ResultWord(2);
    D.ResultWord(39);
    PC := 3150;
    D.Invoke(D.Target(3),41);
    Exit;
  B3150:
    PC := 3153;
    D.Invoke(D.Target(3),6);
    Exit;
  B3153:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B3154, B3164, B3168, B3174, B3179, B3185, B3188, B3192, B3194, B3198, B3207, B3210;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3154: goto B3154;
      3164: goto B3164;
      3168: goto B3168;
      3174: goto B3174;
      3179: goto B3179;
      3185: goto B3185;
      3188: goto B3188;
      3192: goto B3192;
      3194: goto B3194;
      3198: goto B3198;
      3207: goto B3207;
      3210: goto B3210;
    else D.Trap('invalid continuation') end;
  B3154:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(3179); goto B3179 end else begin D.Step(3164); goto B3164 end;
  B3164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3168;
    D.Enter(20,D.Frame^);
    Exit;
  B3168:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3174;
    D.Invoke(D.Target(4),13);
    Exit;
  B3174:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    begin D.Step(3198); goto B3198 end;
  B3179:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3194); goto B3194 end else begin D.Step(3185); goto B3185 end;
  B3185:
    D.ResultWord(7);
    PC := 3188;
    D.Enter(18,D.Frame^);
    Exit;
  B3188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3192;
    D.Invoke(D.Target(4),14);
    Exit;
  B3192:
    begin D.Step(3198); goto B3198 end;
  B3194:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3198;
    D.Enter(19,D.Frame^);
    Exit;
  B3198:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ResultWord(2);
    D.ResultWord(38);
    PC := 3207;
    D.Invoke(D.Target(3),41);
    Exit;
  B3207:
    PC := 3210;
    D.Invoke(D.Target(3),6);
    Exit;
  B3210:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B3211, B3225, B3231, B3240, B3243, B3244, B3251, B3257, B3262, B3266, B3267, B3275, B3278, B3283, B3286, B3290, B3291, B3294, B3299, B3304, B3307, B3308, B3311, B3315, B3318, B3321, B3326, B3331, B3336, B3341, B3344, B3347, B3348, B3354, B3357, B3362, B3366, B3369, B3374, B3379, B3382, B3386, B3391, B3394, B3399, B3400, B3403, B3408, B3413, B3418, B3423, B3426, B3427, B3430, B3434, B3437, B3440, B3445, B3450, B3455, B3460, B3465, B3470, B3473, B3476, B3477, B3483, B3486, B3491, B3495, B3498, B3503, B3508, B3513, B3518, B3521, B3525, B3530, B3533, B3538, B3539, B3542, B3546, B3549, B3554, B3559, B3564, B3567, B3572, B3577, B3582, B3585, B3588, B3589, B3595, B3598;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3211: goto B3211;
      3225: goto B3225;
      3231: goto B3231;
      3240: goto B3240;
      3243: goto B3243;
      3244: goto B3244;
      3251: goto B3251;
      3257: goto B3257;
      3262: goto B3262;
      3266: goto B3266;
      3267: goto B3267;
      3275: goto B3275;
      3278: goto B3278;
      3283: goto B3283;
      3286: goto B3286;
      3290: goto B3290;
      3291: goto B3291;
      3294: goto B3294;
      3299: goto B3299;
      3304: goto B3304;
      3307: goto B3307;
      3308: goto B3308;
      3311: goto B3311;
      3315: goto B3315;
      3318: goto B3318;
      3321: goto B3321;
      3326: goto B3326;
      3331: goto B3331;
      3336: goto B3336;
      3341: goto B3341;
      3344: goto B3344;
      3347: goto B3347;
      3348: goto B3348;
      3354: goto B3354;
      3357: goto B3357;
      3362: goto B3362;
      3366: goto B3366;
      3369: goto B3369;
      3374: goto B3374;
      3379: goto B3379;
      3382: goto B3382;
      3386: goto B3386;
      3391: goto B3391;
      3394: goto B3394;
      3399: goto B3399;
      3400: goto B3400;
      3403: goto B3403;
      3408: goto B3408;
      3413: goto B3413;
      3418: goto B3418;
      3423: goto B3423;
      3426: goto B3426;
      3427: goto B3427;
      3430: goto B3430;
      3434: goto B3434;
      3437: goto B3437;
      3440: goto B3440;
      3445: goto B3445;
      3450: goto B3450;
      3455: goto B3455;
      3460: goto B3460;
      3465: goto B3465;
      3470: goto B3470;
      3473: goto B3473;
      3476: goto B3476;
      3477: goto B3477;
      3483: goto B3483;
      3486: goto B3486;
      3491: goto B3491;
      3495: goto B3495;
      3498: goto B3498;
      3503: goto B3503;
      3508: goto B3508;
      3513: goto B3513;
      3518: goto B3518;
      3521: goto B3521;
      3525: goto B3525;
      3530: goto B3530;
      3533: goto B3533;
      3538: goto B3538;
      3539: goto B3539;
      3542: goto B3542;
      3546: goto B3546;
      3549: goto B3549;
      3554: goto B3554;
      3559: goto B3559;
      3564: goto B3564;
      3567: goto B3567;
      3572: goto B3572;
      3577: goto B3577;
      3582: goto B3582;
      3585: goto B3585;
      3588: goto B3588;
      3589: goto B3589;
      3595: goto B3595;
      3598: goto B3598;
    else D.Trap('invalid continuation') end;
  B3211:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+67;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 = 2);
    if v6=0 then begin D.Step(3244); goto B3244 end else begin D.Step(3225); goto B3225 end;
  B3225:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3231;
    D.Invoke(D.Target(4),13);
    Exit;
  B3231:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.ResultWord(2);
    D.ResultWord(34);
    PC := 3240;
    D.Invoke(D.Target(3),41);
    Exit;
  B3240:
    PC := 3243;
    D.Invoke(D.Target(3),6);
    Exit;
  B3243:
    D.ReturnFrame();
    Exit;
  B3244:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin PC := 3703; Exit end else begin D.Step(3251); goto B3251 end;
  B3251:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(3267); goto B3267 end else begin D.Step(3257); goto B3257 end;
  B3257:
    D.ResultWord(177);
    PC := 3262;
    D.Invoke(D.Target(3),9);
    Exit;
  B3262:
    D.ResultWord(0);
    PC := 3266;
    D.Invoke(D.Target(3),40);
    Exit;
  B3266:
    D.ReturnFrame();
    Exit;
  B3267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord((v2>=0) and (v2<=8));
    D.ResultWord(v2);
    if v3=0 then begin PC := 3688; Exit end else begin D.Step(3275); goto B3275 end;
  B3275:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3278:
    D.ResultWord(177);
    PC := 3283;
    D.Invoke(D.Target(3),9);
    Exit;
  B3283:
    PC := 3286;
    D.Invoke(D.Target(3),6);
    Exit;
  B3286:
    D.ResultWord(1);
    PC := 3290;
    D.Invoke(D.Target(3),40);
    Exit;
  B3290:
    D.ReturnFrame();
    Exit;
  B3291:
    PC := 3294;
    D.Invoke(D.Target(3),5);
    Exit;
  B3294:
    D.ResultWord(181);
    PC := 3299;
    D.Invoke(D.Target(3),9);
    Exit;
  B3299:
    D.ResultWord(138);
    PC := 3304;
    D.Invoke(D.Target(3),9);
    Exit;
  B3304:
    PC := 3307;
    D.Invoke(D.Target(3),6);
    Exit;
  B3307:
    D.ReturnFrame();
    Exit;
  B3308:
    PC := 3311;
    D.Invoke(D.Target(3),13);
    Exit;
  B3311:
    v1 := D.Argument();
    v2 := Ord(v1 < 6);
    if v2=0 then begin D.Step(3348); goto B3348 end else begin D.Step(3315); goto B3315 end;
  B3315:
    PC := 3318;
    D.Invoke(D.Target(3),5);
    Exit;
  B3318:
    PC := 3321;
    D.Invoke(D.Target(3),5);
    Exit;
  B3321:
    D.ResultWord(181);
    PC := 3326;
    D.Invoke(D.Target(3),9);
    Exit;
  B3326:
    D.ResultWord(181);
    PC := 3331;
    D.Invoke(D.Target(3),9);
    Exit;
  B3331:
    D.ResultWord(138);
    PC := 3336;
    D.Invoke(D.Target(3),9);
    Exit;
  B3336:
    D.ResultWord(138);
    PC := 3341;
    D.Invoke(D.Target(3),9);
    Exit;
  B3341:
    PC := 3344;
    D.Invoke(D.Target(3),6);
    Exit;
  B3344:
    PC := 3347;
    D.Invoke(D.Target(3),6);
    Exit;
  B3347:
    D.ReturnFrame();
    Exit;
  B3348:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3354;
    D.Invoke(D.Target(7),2);
    Exit;
  B3354:
    PC := 3357;
    D.Invoke(D.Target(3),5);
    Exit;
  B3357:
    D.ResultWord(181);
    PC := 3362;
    D.Invoke(D.Target(3),9);
    Exit;
  B3362:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3366;
    D.Invoke(D.Target(3),32);
    Exit;
  B3366:
    PC := 3369;
    D.Invoke(D.Target(3),5);
    Exit;
  B3369:
    D.ResultWord(181);
    PC := 3374;
    D.Invoke(D.Target(3),9);
    Exit;
  B3374:
    D.ResultWord(138);
    PC := 3379;
    D.Invoke(D.Target(3),9);
    Exit;
  B3379:
    PC := 3382;
    D.Invoke(D.Target(3),6);
    Exit;
  B3382:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3386;
    D.Invoke(D.Target(3),33);
    Exit;
  B3386:
    D.ResultWord(138);
    PC := 3391;
    D.Invoke(D.Target(3),9);
    Exit;
  B3391:
    PC := 3394;
    D.Invoke(D.Target(3),6);
    Exit;
  B3394:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3399;
    D.Invoke(D.Target(7),3);
    Exit;
  B3399:
    D.ReturnFrame();
    Exit;
  B3400:
    PC := 3403;
    D.Invoke(D.Target(3),5);
    Exit;
  B3403:
    D.ResultWord(181);
    PC := 3408;
    D.Invoke(D.Target(3),9);
    Exit;
  B3408:
    D.ResultWord(138);
    PC := 3413;
    D.Invoke(D.Target(3),9);
    Exit;
  B3413:
    D.ResultWord(181);
    PC := 3418;
    D.Invoke(D.Target(3),9);
    Exit;
  B3418:
    D.ResultWord(138);
    PC := 3423;
    D.Invoke(D.Target(3),9);
    Exit;
  B3423:
    PC := 3426;
    D.Invoke(D.Target(3),6);
    Exit;
  B3426:
    D.ReturnFrame();
    Exit;
  B3427:
    PC := 3430;
    D.Invoke(D.Target(3),13);
    Exit;
  B3430:
    v1 := D.Argument();
    v2 := Ord(v1 < 6);
    if v2=0 then begin D.Step(3477); goto B3477 end else begin D.Step(3434); goto B3434 end;
  B3434:
    PC := 3437;
    D.Invoke(D.Target(3),5);
    Exit;
  B3437:
    PC := 3440;
    D.Invoke(D.Target(3),5);
    Exit;
  B3440:
    D.ResultWord(181);
    PC := 3445;
    D.Invoke(D.Target(3),9);
    Exit;
  B3445:
    D.ResultWord(181);
    PC := 3450;
    D.Invoke(D.Target(3),9);
    Exit;
  B3450:
    D.ResultWord(138);
    PC := 3455;
    D.Invoke(D.Target(3),9);
    Exit;
  B3455:
    D.ResultWord(181);
    PC := 3460;
    D.Invoke(D.Target(3),9);
    Exit;
  B3460:
    D.ResultWord(138);
    PC := 3465;
    D.Invoke(D.Target(3),9);
    Exit;
  B3465:
    D.ResultWord(138);
    PC := 3470;
    D.Invoke(D.Target(3),9);
    Exit;
  B3470:
    PC := 3473;
    D.Invoke(D.Target(3),6);
    Exit;
  B3473:
    PC := 3476;
    D.Invoke(D.Target(3),6);
    Exit;
  B3476:
    D.ReturnFrame();
    Exit;
  B3477:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3483;
    D.Invoke(D.Target(7),2);
    Exit;
  B3483:
    PC := 3486;
    D.Invoke(D.Target(3),5);
    Exit;
  B3486:
    D.ResultWord(181);
    PC := 3491;
    D.Invoke(D.Target(3),9);
    Exit;
  B3491:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3495;
    D.Invoke(D.Target(3),32);
    Exit;
  B3495:
    PC := 3498;
    D.Invoke(D.Target(3),5);
    Exit;
  B3498:
    D.ResultWord(181);
    PC := 3503;
    D.Invoke(D.Target(3),9);
    Exit;
  B3503:
    D.ResultWord(138);
    PC := 3508;
    D.Invoke(D.Target(3),9);
    Exit;
  B3508:
    D.ResultWord(181);
    PC := 3513;
    D.Invoke(D.Target(3),9);
    Exit;
  B3513:
    D.ResultWord(138);
    PC := 3518;
    D.Invoke(D.Target(3),9);
    Exit;
  B3518:
    PC := 3521;
    D.Invoke(D.Target(3),6);
    Exit;
  B3521:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3525;
    D.Invoke(D.Target(3),33);
    Exit;
  B3525:
    D.ResultWord(138);
    PC := 3530;
    D.Invoke(D.Target(3),9);
    Exit;
  B3530:
    PC := 3533;
    D.Invoke(D.Target(3),6);
    Exit;
  B3533:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3538;
    D.Invoke(D.Target(7),3);
    Exit;
  B3538:
    D.ReturnFrame();
    Exit;
  B3539:
    PC := 3542;
    D.Invoke(D.Target(3),13);
    Exit;
  B3542:
    v1 := D.Argument();
    v2 := Ord(v1 < 6);
    if v2=0 then begin D.Step(3589); goto B3589 end else begin D.Step(3546); goto B3546 end;
  B3546:
    PC := 3549;
    D.Invoke(D.Target(3),5);
    Exit;
  B3549:
    D.ResultWord(181);
    PC := 3554;
    D.Invoke(D.Target(3),9);
    Exit;
  B3554:
    D.ResultWord(138);
    PC := 3559;
    D.Invoke(D.Target(3),9);
    Exit;
  B3559:
    D.ResultWord(181);
    PC := 3564;
    D.Invoke(D.Target(3),9);
    Exit;
  B3564:
    PC := 3567;
    D.Invoke(D.Target(3),5);
    Exit;
  B3567:
    D.ResultWord(181);
    PC := 3572;
    D.Invoke(D.Target(3),9);
    Exit;
  B3572:
    D.ResultWord(138);
    PC := 3577;
    D.Invoke(D.Target(3),9);
    Exit;
  B3577:
    D.ResultWord(138);
    PC := 3582;
    D.Invoke(D.Target(3),9);
    Exit;
  B3582:
    PC := 3585;
    D.Invoke(D.Target(3),6);
    Exit;
  B3585:
    PC := 3588;
    D.Invoke(D.Target(3),6);
    Exit;
  B3588:
    D.ReturnFrame();
    Exit;
  B3589:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3595;
    D.Invoke(D.Target(7),2);
    Exit;
  B3595:
    PC := 3598;
    D.Invoke(D.Target(3),5);
    Exit;
  B3598:
    D.ResultWord(181);
    PC := 3603;
    D.Invoke(D.Target(3),9);
    Exit;
  end;
  procedure Routine50_1;
  label B3603, B3608, B3613, B3617, B3620, B3625, B3630, B3633, B3637, B3642, B3645, B3650, B3651, B3654, B3659, B3664, B3669, B3674, B3679, B3684, B3687, B3688, B3689, B3693, B3699, B3702, B3703, B3709, B3712;
  var v1: LongInt;
  begin
    case PC of
      3603: goto B3603;
      3608: goto B3608;
      3613: goto B3613;
      3617: goto B3617;
      3620: goto B3620;
      3625: goto B3625;
      3630: goto B3630;
      3633: goto B3633;
      3637: goto B3637;
      3642: goto B3642;
      3645: goto B3645;
      3650: goto B3650;
      3651: goto B3651;
      3654: goto B3654;
      3659: goto B3659;
      3664: goto B3664;
      3669: goto B3669;
      3674: goto B3674;
      3679: goto B3679;
      3684: goto B3684;
      3687: goto B3687;
      3688: goto B3688;
      3689: goto B3689;
      3693: goto B3693;
      3699: goto B3699;
      3702: goto B3702;
      3703: goto B3703;
      3709: goto B3709;
      3712: goto B3712;
    else D.Trap('invalid continuation') end;
  B3603:
    D.ResultWord(138);
    PC := 3608;
    D.Invoke(D.Target(3),9);
    Exit;
  B3608:
    D.ResultWord(181);
    PC := 3613;
    D.Invoke(D.Target(3),9);
    Exit;
  B3613:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3617;
    D.Invoke(D.Target(3),32);
    Exit;
  B3617:
    PC := 3620;
    D.Invoke(D.Target(3),5);
    Exit;
  B3620:
    D.ResultWord(181);
    PC := 3625;
    D.Invoke(D.Target(3),9);
    Exit;
  B3625:
    D.ResultWord(138);
    PC := 3630;
    D.Invoke(D.Target(3),9);
    Exit;
  B3630:
    PC := 3633;
    D.Invoke(D.Target(3),6);
    Exit;
  B3633:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3637;
    D.Invoke(D.Target(3),33);
    Exit;
  B3637:
    D.ResultWord(138);
    PC := 3642;
    D.Invoke(D.Target(3),9);
    Exit;
  B3642:
    PC := 3645;
    D.Invoke(D.Target(3),6);
    Exit;
  B3645:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3650;
    D.Invoke(D.Target(7),3);
    Exit;
  B3650:
    D.ReturnFrame();
    Exit;
  B3651:
    PC := 3654;
    D.Invoke(D.Target(3),5);
    Exit;
  B3654:
    D.ResultWord(181);
    PC := 3659;
    D.Invoke(D.Target(3),9);
    Exit;
  B3659:
    D.ResultWord(138);
    PC := 3664;
    D.Invoke(D.Target(3),9);
    Exit;
  B3664:
    D.ResultWord(181);
    PC := 3669;
    D.Invoke(D.Target(3),9);
    Exit;
  B3669:
    D.ResultWord(138);
    PC := 3674;
    D.Invoke(D.Target(3),9);
    Exit;
  B3674:
    D.ResultWord(181);
    PC := 3679;
    D.Invoke(D.Target(3),9);
    Exit;
  B3679:
    D.ResultWord(138);
    PC := 3684;
    D.Invoke(D.Target(3),9);
    Exit;
  B3684:
    PC := 3687;
    D.Invoke(D.Target(3),6);
    Exit;
  B3687:
    D.ReturnFrame();
    Exit;
  B3688:
    v1 := D.Argument();
    begin D.Step(3689); goto B3689 end;
  B3689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3693;
    D.Invoke(D.Target(4),14);
    Exit;
  B3693:
    D.ResultWord(2);
    D.ResultWord(34);
    PC := 3699;
    D.Invoke(D.Target(3),41);
    Exit;
  B3699:
    PC := 3702;
    D.Invoke(D.Target(3),6);
    Exit;
  B3702:
    D.ReturnFrame();
    Exit;
  B3703:
    D.ResultWord(2);
    D.ResultWord(34);
    PC := 3709;
    D.Invoke(D.Target(3),41);
    Exit;
  B3709:
    PC := 3712;
    D.Invoke(D.Target(3),6);
    Exit;
  B3712:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B3713, B3728, B3731, B3736, B3740, B3741, B3747, B3751, B3752, B3758, B3762, B3763, B3769, B3773, B3774, B3778, B3779, B3784, B3788, B3789, B3795, B3799, B3800, B3806, B3810, B3811, B3817, B3821, B3822, B3826, B3827, B3832, B3836, B3837, B3843, B3847, B3848, B3854, B3858, B3859, B3865, B3869, B3870, B3874, B3875, B3880, B3884, B3885, B3891, B3895, B3896, B3902, B3906, B3907, B3913, B3917, B3918, B3922, B3923, B3928;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3713: goto B3713;
      3728: goto B3728;
      3731: goto B3731;
      3736: goto B3736;
      3740: goto B3740;
      3741: goto B3741;
      3747: goto B3747;
      3751: goto B3751;
      3752: goto B3752;
      3758: goto B3758;
      3762: goto B3762;
      3763: goto B3763;
      3769: goto B3769;
      3773: goto B3773;
      3774: goto B3774;
      3778: goto B3778;
      3779: goto B3779;
      3784: goto B3784;
      3788: goto B3788;
      3789: goto B3789;
      3795: goto B3795;
      3799: goto B3799;
      3800: goto B3800;
      3806: goto B3806;
      3810: goto B3810;
      3811: goto B3811;
      3817: goto B3817;
      3821: goto B3821;
      3822: goto B3822;
      3826: goto B3826;
      3827: goto B3827;
      3832: goto B3832;
      3836: goto B3836;
      3837: goto B3837;
      3843: goto B3843;
      3847: goto B3847;
      3848: goto B3848;
      3854: goto B3854;
      3858: goto B3858;
      3859: goto B3859;
      3865: goto B3865;
      3869: goto B3869;
      3870: goto B3870;
      3874: goto B3874;
      3875: goto B3875;
      3880: goto B3880;
      3884: goto B3884;
      3885: goto B3885;
      3891: goto B3891;
      3895: goto B3895;
      3896: goto B3896;
      3902: goto B3902;
      3906: goto B3906;
      3907: goto B3907;
      3913: goto B3913;
      3917: goto B3917;
      3918: goto B3918;
      3922: goto B3922;
      3923: goto B3923;
      3928: goto B3928;
    else D.Trap('invalid continuation') end;
  B3713:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+76;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(3923); goto B3923 end else begin D.Step(3728); goto B3728 end;
  B3728:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3731:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3741); goto B3741 end else begin D.Step(3736); goto B3736 end;
  B3736:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3740;
    D.Enter(50,D.Frame^);
    Exit;
  B3740:
    D.ReturnFrame();
    Exit;
  B3741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3752); goto B3752 end else begin D.Step(3747); goto B3747 end;
  B3747:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3751;
    D.Enter(49,D.Frame^);
    Exit;
  B3751:
    D.ReturnFrame();
    Exit;
  B3752:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3763); goto B3763 end else begin D.Step(3758); goto B3758 end;
  B3758:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3762;
    D.Enter(48,D.Frame^);
    Exit;
  B3762:
    D.ReturnFrame();
    Exit;
  B3763:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(3774); goto B3774 end else begin D.Step(3769); goto B3769 end;
  B3769:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3773;
    D.Enter(47,D.Frame^);
    Exit;
  B3773:
    D.ReturnFrame();
    Exit;
  B3774:
    D.ResultWord(13);
    PC := 3778;
    D.Invoke(D.Target(5),9);
    Exit;
  B3778:
    D.ReturnFrame();
    Exit;
  B3779:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3789); goto B3789 end else begin D.Step(3784); goto B3784 end;
  B3784:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3788;
    D.Enter(46,D.Frame^);
    Exit;
  B3788:
    D.ReturnFrame();
    Exit;
  B3789:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3800); goto B3800 end else begin D.Step(3795); goto B3795 end;
  B3795:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3799;
    D.Enter(45,D.Frame^);
    Exit;
  B3799:
    D.ReturnFrame();
    Exit;
  B3800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3811); goto B3811 end else begin D.Step(3806); goto B3806 end;
  B3806:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3810;
    D.Enter(44,D.Frame^);
    Exit;
  B3810:
    D.ReturnFrame();
    Exit;
  B3811:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(3822); goto B3822 end else begin D.Step(3817); goto B3817 end;
  B3817:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3821;
    D.Enter(43,D.Frame^);
    Exit;
  B3821:
    D.ReturnFrame();
    Exit;
  B3822:
    D.ResultWord(13);
    PC := 3826;
    D.Invoke(D.Target(5),9);
    Exit;
  B3826:
    D.ReturnFrame();
    Exit;
  B3827:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3837); goto B3837 end else begin D.Step(3832); goto B3832 end;
  B3832:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3836;
    D.Enter(42,D.Frame^);
    Exit;
  B3836:
    D.ReturnFrame();
    Exit;
  B3837:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3848); goto B3848 end else begin D.Step(3843); goto B3843 end;
  B3843:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3847;
    D.Enter(41,D.Frame^);
    Exit;
  B3847:
    D.ReturnFrame();
    Exit;
  B3848:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3859); goto B3859 end else begin D.Step(3854); goto B3854 end;
  B3854:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3858;
    D.Enter(40,D.Frame^);
    Exit;
  B3858:
    D.ReturnFrame();
    Exit;
  B3859:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(3870); goto B3870 end else begin D.Step(3865); goto B3865 end;
  B3865:
    D.ResultWord(13);
    PC := 3869;
    D.Invoke(D.Target(5),9);
    Exit;
  B3869:
    D.ReturnFrame();
    Exit;
  B3870:
    D.ResultWord(13);
    PC := 3874;
    D.Invoke(D.Target(5),9);
    Exit;
  B3874:
    D.ReturnFrame();
    Exit;
  B3875:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3885); goto B3885 end else begin D.Step(3880); goto B3880 end;
  B3880:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3884;
    D.Enter(39,D.Frame^);
    Exit;
  B3884:
    D.ReturnFrame();
    Exit;
  B3885:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3896); goto B3896 end else begin D.Step(3891); goto B3891 end;
  B3891:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3895;
    D.Enter(38,D.Frame^);
    Exit;
  B3895:
    D.ReturnFrame();
    Exit;
  B3896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3907); goto B3907 end else begin D.Step(3902); goto B3902 end;
  B3902:
    D.ResultWord(13);
    PC := 3906;
    D.Invoke(D.Target(5),9);
    Exit;
  B3906:
    D.ReturnFrame();
    Exit;
  B3907:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(3918); goto B3918 end else begin D.Step(3913); goto B3913 end;
  B3913:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3917;
    D.Enter(37,D.Frame^);
    Exit;
  B3917:
    D.ReturnFrame();
    Exit;
  B3918:
    D.ResultWord(13);
    PC := 3922;
    D.Invoke(D.Target(5),9);
    Exit;
  B3922:
    D.ReturnFrame();
    Exit;
  B3923:
    v1 := D.Argument();
    D.ResultWord(13);
    PC := 3928;
    D.Invoke(D.Target(5),9);
    Exit;
  B3928:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B3929, B3969, B3978, B3982, B3990, B3998, B4006, B4014, B4025, B4036, B4047, B4058, B4069, B4080, B4085, B4089, B4095, B4110, B4114, B4122, B4130, B4138, B4146, B4158, B4170, B4182, B4194, B4206, B4218, B4223, B4227, B4233, B4248, B4252, B4260, B4268, B4276, B4284, B4296, B4308, B4320, B4332, B4344, B4356, B4361, B4365, B4371, B4392, B4396, B4431, B4454, B4469, B4484, B4490, B4494, B4502, B4508, B4512, B4520, B4521, B4525, B4529, B4535, B4550, B4554, B4557, B4560, B4564, B4568, B4571, B4572, B4574, B4578, B4582, B4585, B4588, B4592, B4596, B4599, B4603, B4607, B4610, B4613, B4617, B4621, B4624, B4628, B4632, B4637, B4641, B4647, B4653, B4658, B4659, B4666, B4676;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      3929: goto B3929;
      3969: goto B3969;
      3978: goto B3978;
      3982: goto B3982;
      3990: goto B3990;
      3998: goto B3998;
      4006: goto B4006;
      4014: goto B4014;
      4025: goto B4025;
      4036: goto B4036;
      4047: goto B4047;
      4058: goto B4058;
      4069: goto B4069;
      4080: goto B4080;
      4085: goto B4085;
      4089: goto B4089;
      4095: goto B4095;
      4110: goto B4110;
      4114: goto B4114;
      4122: goto B4122;
      4130: goto B4130;
      4138: goto B4138;
      4146: goto B4146;
      4158: goto B4158;
      4170: goto B4170;
      4182: goto B4182;
      4194: goto B4194;
      4206: goto B4206;
      4218: goto B4218;
      4223: goto B4223;
      4227: goto B4227;
      4233: goto B4233;
      4248: goto B4248;
      4252: goto B4252;
      4260: goto B4260;
      4268: goto B4268;
      4276: goto B4276;
      4284: goto B4284;
      4296: goto B4296;
      4308: goto B4308;
      4320: goto B4320;
      4332: goto B4332;
      4344: goto B4344;
      4356: goto B4356;
      4361: goto B4361;
      4365: goto B4365;
      4371: goto B4371;
      4392: goto B4392;
      4396: goto B4396;
      4431: goto B4431;
      4454: goto B4454;
      4469: goto B4469;
      4484: goto B4484;
      4490: goto B4490;
      4494: goto B4494;
      4502: goto B4502;
      4508: goto B4508;
      4512: goto B4512;
      4520: goto B4520;
      4521: goto B4521;
      4525: goto B4525;
      4529: goto B4529;
      4535: goto B4535;
      4550: goto B4550;
      4554: goto B4554;
      4557: goto B4557;
      4560: goto B4560;
      4564: goto B4564;
      4568: goto B4568;
      4571: goto B4571;
      4572: goto B4572;
      4574: goto B4574;
      4578: goto B4578;
      4582: goto B4582;
      4585: goto B4585;
      4588: goto B4588;
      4592: goto B4592;
      4596: goto B4596;
      4599: goto B4599;
      4603: goto B4603;
      4607: goto B4607;
      4610: goto B4610;
      4613: goto B4613;
      4617: goto B4617;
      4621: goto B4621;
      4624: goto B4624;
      4628: goto B4628;
      4632: goto B4632;
      4637: goto B4637;
      4641: goto B4641;
      4647: goto B4647;
      4653: goto B4653;
      4658: goto B4658;
      4659: goto B4659;
      4666: goto B4666;
      4676: goto B4676;
    else D.Trap('invalid continuation') end;
  B3929:
    D.Reserve(18);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+80;
    D.Words[D.Check(D.Frame^+21)] := v4;
    v5 := D.Pool()+86;
    D.Words[D.Check(D.Frame^+20)] := v5;
    v6 := D.Pool()+90;
    D.Words[D.Check(D.Frame^+19)] := v6;
    v7 := D.Pool()+98;
    D.Words[D.Check(D.Frame^+18)] := v7;
    v8 := D.Pool()+108;
    D.Words[D.Check(D.Frame^+17)] := v8;
    v9 := D.Pool()+118;
    D.Words[D.Check(D.Frame^+16)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(4089); goto B4089 end else begin D.Step(3969); goto B3969 end;
  B3969:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (57));
    v3 := Ord((v2>=0) and (v2<=9));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(4080); goto B4080 end else begin D.Step(3978); goto B3978 end;
  B3978:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3982:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v2,v4,kdDiv);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    D.ReturnFrame();
    Exit;
  B3990:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) * (v4));
    D.Words[D.Check(Int64(v1)+3)] := v5;
    D.ReturnFrame();
    Exit;
  B3998:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+3)] := v5;
    D.ReturnFrame();
    Exit;
  B4006:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+3)] := v5;
    D.ReturnFrame();
    Exit;
  B4014:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 < v4);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4025:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 <= v4);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4036:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4047:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 <> v4);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4058:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4069:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4080:
    v1 := D.Argument();
    D.ResultWord(12);
    PC := 4085;
    D.Invoke(D.Target(5),9);
    Exit;
  B4085:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B4089:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4227); goto B4227 end else begin D.Step(4095); goto B4095 end;
  B4095:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) - (57));
    v7 := Ord((v6>=0) and (v6<=9));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(4218); goto B4218 end else begin D.Step(4110); goto B4110 end;
  B4110:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4114:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if RealValue(v2)=0 then D.Trap('real division by zero');
    v3 := RealBits(RealValue(v1) / RealValue(v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    D.ReturnFrame();
    Exit;
  B4122:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := RealBits(RealValue(v1) * RealValue(v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    D.ReturnFrame();
    Exit;
  B4130:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := RealBits(RealValue(v1) + RealValue(v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    D.ReturnFrame();
    Exit;
  B4138:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := RealBits(RealValue(v1) - RealValue(v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    D.ReturnFrame();
    Exit;
  B4146:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 < v4);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4158:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 <= v4);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4170:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 = v4);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4182:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 <> v4);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4194:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 >= v4);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4206:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 > v4);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4218:
    v1 := D.Argument();
    D.ResultWord(12);
    PC := 4223;
    D.Invoke(D.Target(5),9);
    Exit;
  B4223:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B4227:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4365); goto B4365 end else begin D.Step(4233); goto B4233 end;
  B4233:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) - (57));
    v7 := Ord((v6>=0) and (v6<=9));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(4356); goto B4356 end else begin D.Step(4248); goto B4248 end;
  B4248:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4252:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if RealValue(v2)=0 then D.Trap('real division by zero');
    v3 := RealBits(RealValue(v1) / RealValue(v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    D.ReturnFrame();
    Exit;
  B4260:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := RealBits(RealValue(v1) * RealValue(v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    D.ReturnFrame();
    Exit;
  B4268:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := RealBits(RealValue(v1) + RealValue(v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    D.ReturnFrame();
    Exit;
  B4276:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := RealBits(RealValue(v1) - RealValue(v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    D.ReturnFrame();
    Exit;
  B4284:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 < v4);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4296:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 <= v4);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4308:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 = v4);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4320:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 <> v4);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4332:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 >= v4);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4344:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 > v4);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4356:
    v1 := D.Argument();
    D.ResultWord(12);
    PC := 4361;
    D.Invoke(D.Target(5),9);
    Exit;
  B4361:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B4365:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(4529); goto B4529 end else begin D.Step(4371); goto B4371 end;
  B4371:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) - (57));
    v11 := Ord((v10>=0) and (v10<=7));
    D.ResultWord(v10);
    if v11=0 then begin D.Step(4520); goto B4520 end else begin D.Step(4392); goto B4392 end;
  B4392:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4396:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := RealBits(RealValue(v1) * RealValue(v1));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := RealBits(RealValue(v3) * RealValue(v3));
    v5 := RealBits(RealValue(v2) + RealValue(v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := RealBits(RealValue(v6) * RealValue(v7));
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := RealBits(RealValue(v9) * RealValue(v10));
    v12 := RealBits(RealValue(v8) + RealValue(v11));
    v13 := D.Words[D.Check(D.Frame^+9)];
    if RealValue(v13)=0 then D.Trap('real division by zero');
    v14 := RealBits(RealValue(v12) / RealValue(v13));
    D.Words[D.Check(D.Frame^+12)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v15)+3)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := RealBits(RealValue(v17) * RealValue(v18));
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(D.Frame^+11)];
    v22 := RealBits(RealValue(v20) * RealValue(v21));
    v23 := RealBits(RealValue(v19) - RealValue(v22));
    v24 := D.Words[D.Check(D.Frame^+9)];
    if RealValue(v24)=0 then D.Trap('real division by zero');
    v25 := RealBits(RealValue(v23) / RealValue(v24));
    D.Words[D.Check(D.Frame^+12)] := v25;
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v26)+4)] := v27;
    D.ReturnFrame();
    Exit;
  B4431:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := RealBits(RealValue(v1) * RealValue(v2));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := RealBits(RealValue(v4) * RealValue(v5));
    v7 := RealBits(RealValue(v3) - RealValue(v6));
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v8)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := RealBits(RealValue(v10) * RealValue(v11));
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := RealBits(RealValue(v13) * RealValue(v14));
    v16 := RealBits(RealValue(v12) + RealValue(v15));
    D.Words[D.Check(D.Frame^+12)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v17)+4)] := v18;
    D.ReturnFrame();
    Exit;
  B4454:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := RealBits(RealValue(v1) + RealValue(v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := RealBits(RealValue(v6) + RealValue(v7));
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    D.ReturnFrame();
    Exit;
  B4469:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := RealBits(RealValue(v1) - RealValue(v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := RealBits(RealValue(v6) - RealValue(v7));
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    D.ReturnFrame();
    Exit;
  B4484:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(4494); goto B4494 end end else begin D.Step(4490); goto B4490 end;
  B4490:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(4494); goto B4494 end;
  B4494:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4502:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(4512); goto B4512 end end else begin D.Step(4508); goto B4508 end;
  B4508:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(4512); goto B4512 end;
  B4512:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4520:
    v1 := D.Argument();
    begin D.Step(4521); goto B4521 end;
  B4521:
    D.ResultWord(12);
    PC := 4525;
    D.Invoke(D.Target(5),9);
    Exit;
  B4525:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B4529:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(4641); goto B4641 end else begin D.Step(4535); goto B4535 end;
  B4535:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) - (67));
    v7 := Ord((v6>=0) and (v6<=3));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(4632); goto B4632 end else begin D.Step(4550); goto B4550 end;
  B4550:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4554:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(4564); goto B4564 end else begin D.Step(4557); goto B4557 end;
  B4557:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(4564); goto B4564 end else begin D.Step(4560); goto B4560 end;
  B4560:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := 1;
    D.ReturnFrame();
    Exit;
  B4564:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.ReturnFrame();
    Exit;
  B4568:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4572); goto B4572 end end else begin D.Step(4571); goto B4571 end;
  B4571:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    begin D.Step(4572); goto B4572 end;
  B4572:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4578); goto B4578 end else begin D.Step(4574); goto B4574 end;
  B4574:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := 1;
    D.ReturnFrame();
    Exit;
  B4578:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.ReturnFrame();
    Exit;
  B4582:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(4596); goto B4596 end else begin D.Step(4585); goto B4585 end;
  B4585:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(4592); goto B4592 end else begin D.Step(4588); goto B4588 end;
  B4588:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := 1;
    D.ReturnFrame();
    Exit;
  B4592:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.ReturnFrame();
    Exit;
  B4596:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(4603); goto B4603 end else begin D.Step(4599); goto B4599 end;
  B4599:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.ReturnFrame();
    Exit;
  B4603:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := 1;
    D.ReturnFrame();
    Exit;
  B4607:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(4621); goto B4621 end else begin D.Step(4610); goto B4610 end;
  B4610:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(4617); goto B4617 end else begin D.Step(4613); goto B4613 end;
  B4613:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.ReturnFrame();
    Exit;
  B4617:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := 1;
    D.ReturnFrame();
    Exit;
  B4621:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(4628); goto B4628 end else begin D.Step(4624); goto B4624 end;
  B4624:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := 1;
    D.ReturnFrame();
    Exit;
  B4628:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.ReturnFrame();
    Exit;
  B4632:
    v1 := D.Argument();
    D.ResultWord(12);
    PC := 4637;
    D.Invoke(D.Target(5),9);
    Exit;
  B4637:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B4641:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin PC := 4754; Exit end else begin D.Step(4647); goto B4647 end;
  B4647:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 56);
    if v2=0 then begin D.Step(4659); goto B4659 end else begin D.Step(4653); goto B4653 end;
  B4653:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4658;
    D.Invoke(D.Target(4),16);
    Exit;
  B4658:
    D.ReturnFrame();
    Exit;
  B4659:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4666;
    D.Invoke(D.Target(4),15);
    Exit;
  B4666:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (61));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin PC := 4745; Exit end else begin D.Step(4676); goto B4676 end;
  B4676:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  end;
  procedure Routine52_1;
  label B4680, B4691, B4702, B4712, B4723, B4734, B4745, B4750, B4754, B4758;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4680: goto B4680;
      4691: goto B4691;
      4702: goto B4702;
      4712: goto B4712;
      4723: goto B4723;
      4734: goto B4734;
      4745: goto B4745;
      4750: goto B4750;
      4754: goto B4754;
      4758: goto B4758;
    else D.Trap('invalid continuation') end;
  B4680:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 < 0);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4691:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 <= 0);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4702:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1=0);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4712:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 <> 0);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4723:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 >= 0);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4734:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 > 0);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4745:
    v1 := D.Argument();
    D.ResultWord(12);
    PC := 4750;
    D.Invoke(D.Target(5),9);
    Exit;
  B4750:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B4754:
    D.ResultWord(13);
    PC := 4758;
    D.Invoke(D.Target(5),9);
    Exit;
  B4758:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B4762, B4772, B4778, B4782, B4783, B4787;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4762: goto B4762;
      4772: goto B4772;
      4778: goto B4778;
      4782: goto B4782;
      4783: goto B4783;
      4787: goto B4787;
    else D.Trap('invalid continuation') end;
  B4762:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(4783); goto B4783 end else begin D.Step(4772); goto B4772 end;
  B4772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4783); goto B4783 end else begin D.Step(4778); goto B4778 end;
  B4778:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4782;
    D.Enter(36,D.Frame^);
    Exit;
  B4782:
    D.ReturnFrame();
    Exit;
  B4783:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4787;
    D.Enter(51,D.Frame^);
    Exit;
  B4787:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B4788, B4794, B4798;
  var v1: LongInt;
  begin
    case PC of
      4788: goto B4788;
      4794: goto B4794;
      4798: goto B4798;
    else D.Trap('invalid continuation') end;
  B4788:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(156);
    PC := 4794;
    D.Invoke(D.Target(3),9);
    Exit;
  B4794:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4798;
    D.Invoke(D.Target(3),9);
    Exit;
  B4798:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B4799, B4803;
  var v1, v2: LongInt;
  begin
    case PC of
      4799: goto B4799;
      4803: goto B4803;
    else D.Trap('invalid continuation') end;
  B4799:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 4803;
    D.Enter(54,D.Frame^);
    Exit;
  B4803:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B4804, B4808, B4813, B4814, B4819;
  var v1, v2: LongInt;
  begin
    case PC of
      4804: goto B4804;
      4808: goto B4808;
      4813: goto B4813;
      4814: goto B4814;
      4819: goto B4819;
    else D.Trap('invalid continuation') end;
  B4804:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(4814); goto B4814 end else begin D.Step(4808); goto B4808 end;
  B4808:
    D.ResultWord(152);
    PC := 4813;
    D.Invoke(D.Target(3),9);
    Exit;
  B4813:
    D.ReturnFrame();
    Exit;
  B4814:
    D.ResultWord(153);
    PC := 4819;
    D.Invoke(D.Target(3),9);
    Exit;
  B4819:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B4820, B4824, B4829, B4830, B4835;
  var v1, v2: LongInt;
  begin
    case PC of
      4820: goto B4820;
      4824: goto B4824;
      4829: goto B4829;
      4830: goto B4830;
      4835: goto B4835;
    else D.Trap('invalid continuation') end;
  B4820:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(4830); goto B4830 end else begin D.Step(4824); goto B4824 end;
  B4824:
    D.ResultWord(154);
    PC := 4829;
    D.Invoke(D.Target(3),9);
    Exit;
  B4829:
    D.ReturnFrame();
    Exit;
  B4830:
    D.ResultWord(155);
    PC := 4835;
    D.Invoke(D.Target(3),9);
    Exit;
  B4835:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B4836, B4871, B4875, B4876, B4881, B4883, B4884, B4890, B4896, B4901, B4902, B4908, B4910, B4916, B4920, B4928, B4937, B4940, B4945, B4947, B4952, B4954, B4959, B4961, B4966, B4968, B4973, B4978, B4983, B4988, B4993, B4998, B5003, B5008, B5013, B5018, B5023, B5028, B5033, B5036, B5037, B5043, B5052, B5055, B5060, B5062, B5067, B5069, B5074, B5076, B5081, B5083, B5087, B5092, B5096, B5101, B5105, B5110, B5114, B5119, B5123, B5128, B5132, B5137, B5142, B5145, B5146, B5152, B5161, B5164, B5167, B5169, B5172, B5174, B5177, B5179, B5182, B5184, B5188, B5193, B5197, B5202, B5206, B5211, B5215, B5220, B5224, B5229, B5233, B5238, B5243, B5246, B5247, B5253, B5262, B5265;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4836: goto B4836;
      4871: goto B4871;
      4875: goto B4875;
      4876: goto B4876;
      4881: goto B4881;
      4883: goto B4883;
      4884: goto B4884;
      4890: goto B4890;
      4896: goto B4896;
      4901: goto B4901;
      4902: goto B4902;
      4908: goto B4908;
      4910: goto B4910;
      4916: goto B4916;
      4920: goto B4920;
      4928: goto B4928;
      4937: goto B4937;
      4940: goto B4940;
      4945: goto B4945;
      4947: goto B4947;
      4952: goto B4952;
      4954: goto B4954;
      4959: goto B4959;
      4961: goto B4961;
      4966: goto B4966;
      4968: goto B4968;
      4973: goto B4973;
      4978: goto B4978;
      4983: goto B4983;
      4988: goto B4988;
      4993: goto B4993;
      4998: goto B4998;
      5003: goto B5003;
      5008: goto B5008;
      5013: goto B5013;
      5018: goto B5018;
      5023: goto B5023;
      5028: goto B5028;
      5033: goto B5033;
      5036: goto B5036;
      5037: goto B5037;
      5043: goto B5043;
      5052: goto B5052;
      5055: goto B5055;
      5060: goto B5060;
      5062: goto B5062;
      5067: goto B5067;
      5069: goto B5069;
      5074: goto B5074;
      5076: goto B5076;
      5081: goto B5081;
      5083: goto B5083;
      5087: goto B5087;
      5092: goto B5092;
      5096: goto B5096;
      5101: goto B5101;
      5105: goto B5105;
      5110: goto B5110;
      5114: goto B5114;
      5119: goto B5119;
      5123: goto B5123;
      5128: goto B5128;
      5132: goto B5132;
      5137: goto B5137;
      5142: goto B5142;
      5145: goto B5145;
      5146: goto B5146;
      5152: goto B5152;
      5161: goto B5161;
      5164: goto B5164;
      5167: goto B5167;
      5169: goto B5169;
      5172: goto B5172;
      5174: goto B5174;
      5177: goto B5177;
      5179: goto B5179;
      5182: goto B5182;
      5184: goto B5184;
      5188: goto B5188;
      5193: goto B5193;
      5197: goto B5197;
      5202: goto B5202;
      5206: goto B5206;
      5211: goto B5211;
      5215: goto B5215;
      5220: goto B5220;
      5224: goto B5224;
      5229: goto B5229;
      5233: goto B5233;
      5238: goto B5238;
      5243: goto B5243;
      5246: goto B5246;
      5247: goto B5247;
      5253: goto B5253;
      5262: goto B5262;
      5265: goto B5265;
    else D.Trap('invalid continuation') end;
  B4836:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+128;
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Pool()+134;
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Pool()+138;
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Pool()+146;
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Pool()+156;
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Pool()+166;
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := Ord(v10 = 55);
    if v11=0 then begin D.Step(4876); goto B4876 end else begin D.Step(4871); goto B4871 end;
  B4871:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4875;
    D.Enter(53,D.Frame^);
    Exit;
  B4875:
    D.ReturnFrame();
    Exit;
  B4876:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4881;
    D.Enter(21,D.Frame^);
    Exit;
  B4881:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4884); goto B4884 end else begin D.Step(4883); goto B4883 end;
  B4883:
    D.ReturnFrame();
    Exit;
  B4884:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4910); goto B4910 end else begin D.Step(4890); goto B4890 end;
  B4890:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4902); goto B4902 end else begin D.Step(4896); goto B4896 end;
  B4896:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4901;
    D.Enter(52,D.Frame^);
    Exit;
  B4901:
    D.ReturnFrame();
    Exit;
  B4902:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4908;
    D.Invoke(D.Target(4),13);
    Exit;
  B4908:
    begin D.Step(4920); goto B4920 end;
  B4910:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4920); goto B4920 end else begin D.Step(4916); goto B4916 end;
  B4916:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4920;
    D.Invoke(D.Target(4),14);
    Exit;
  B4920:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5037); goto B5037 end else begin D.Step(4928); goto B4928 end;
  B4928:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (57));
    v3 := Ord((v2>=0) and (v2<=9));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5028); goto B5028 end else begin D.Step(4937); goto B4937 end;
  B4937:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4940:
    D.ResultWord(139);
    PC := 4945;
    D.Invoke(D.Target(3),9);
    Exit;
  B4945:
    begin D.Step(5033); goto B5033 end;
  B4947:
    D.ResultWord(138);
    PC := 4952;
    D.Invoke(D.Target(3),9);
    Exit;
  B4952:
    begin D.Step(5033); goto B5033 end;
  B4954:
    D.ResultWord(136);
    PC := 4959;
    D.Invoke(D.Target(3),9);
    Exit;
  B4959:
    begin D.Step(5033); goto B5033 end;
  B4961:
    D.ResultWord(137);
    PC := 4966;
    D.Invoke(D.Target(3),9);
    Exit;
  B4966:
    begin D.Step(5033); goto B5033 end;
  B4968:
    D.ResultWord(160);
    PC := 4973;
    D.Invoke(D.Target(3),9);
    Exit;
  B4973:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5033); goto B5033 end;
  B4978:
    D.ResultWord(161);
    PC := 4983;
    D.Invoke(D.Target(3),9);
    Exit;
  B4983:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5033); goto B5033 end;
  B4988:
    D.ResultWord(164);
    PC := 4993;
    D.Invoke(D.Target(3),9);
    Exit;
  B4993:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5033); goto B5033 end;
  B4998:
    D.ResultWord(165);
    PC := 5003;
    D.Invoke(D.Target(3),9);
    Exit;
  B5003:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5033); goto B5033 end;
  B5008:
    D.ResultWord(163);
    PC := 5013;
    D.Invoke(D.Target(3),9);
    Exit;
  B5013:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5033); goto B5033 end;
  B5018:
    D.ResultWord(162);
    PC := 5023;
    D.Invoke(D.Target(3),9);
    Exit;
  B5023:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5033); goto B5033 end;
  B5028:
    v1 := D.Argument();
    D.ResultWord(12);
    PC := 5033;
    D.Invoke(D.Target(5),9);
    Exit;
  B5033:
    PC := 5036;
    D.Invoke(D.Target(3),6);
    Exit;
  B5036:
    D.ReturnFrame();
    Exit;
  B5037:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(5146); goto B5146 end else begin D.Step(5043); goto B5043 end;
  B5043:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (57));
    v3 := Ord((v2>=0) and (v2<=9));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5137); goto B5137 end else begin D.Step(5052); goto B5052 end;
  B5052:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5055:
    D.ResultWord(155);
    PC := 5060;
    D.Invoke(D.Target(3),9);
    Exit;
  B5060:
    begin D.Step(5142); goto B5142 end;
  B5062:
    D.ResultWord(154);
    PC := 5067;
    D.Invoke(D.Target(3),9);
    Exit;
  B5067:
    begin D.Step(5142); goto B5142 end;
  B5069:
    D.ResultWord(152);
    PC := 5074;
    D.Invoke(D.Target(3),9);
    Exit;
  B5074:
    begin D.Step(5142); goto B5142 end;
  B5076:
    D.ResultWord(153);
    PC := 5081;
    D.Invoke(D.Target(3),9);
    Exit;
  B5081:
    begin D.Step(5142); goto B5142 end;
  B5083:
    D.ResultWord(160);
    PC := 5087;
    D.Enter(54,D.Frame^);
    Exit;
  B5087:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5142); goto B5142 end;
  B5092:
    D.ResultWord(161);
    PC := 5096;
    D.Enter(54,D.Frame^);
    Exit;
  B5096:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5142); goto B5142 end;
  B5101:
    D.ResultWord(164);
    PC := 5105;
    D.Enter(54,D.Frame^);
    Exit;
  B5105:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5142); goto B5142 end;
  B5110:
    D.ResultWord(165);
    PC := 5114;
    D.Enter(54,D.Frame^);
    Exit;
  B5114:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5142); goto B5142 end;
  B5119:
    D.ResultWord(163);
    PC := 5123;
    D.Enter(54,D.Frame^);
    Exit;
  B5123:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5142); goto B5142 end;
  B5128:
    D.ResultWord(162);
    PC := 5132;
    D.Enter(54,D.Frame^);
    Exit;
  B5132:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5142); goto B5142 end;
  B5137:
    v1 := D.Argument();
    D.ResultWord(12);
    PC := 5142;
    D.Invoke(D.Target(5),9);
    Exit;
  B5142:
    PC := 5145;
    D.Invoke(D.Target(3),6);
    Exit;
  B5145:
    D.ReturnFrame();
    Exit;
  B5146:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(5247); goto B5247 end else begin D.Step(5152); goto B5152 end;
  B5152:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (57));
    v3 := Ord((v2>=0) and (v2<=9));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5238); goto B5238 end else begin D.Step(5161); goto B5161 end;
  B5161:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5164:
    D.ResultWord(0);
    PC := 5167;
    D.Enter(57,D.Frame^);
    Exit;
  B5167:
    begin D.Step(5243); goto B5243 end;
  B5169:
    D.ResultWord(1);
    PC := 5172;
    D.Enter(57,D.Frame^);
    Exit;
  B5172:
    begin D.Step(5243); goto B5243 end;
  B5174:
    D.ResultWord(1);
    PC := 5177;
    D.Enter(56,D.Frame^);
    Exit;
  B5177:
    begin D.Step(5243); goto B5243 end;
  B5179:
    D.ResultWord(0);
    PC := 5182;
    D.Enter(56,D.Frame^);
    Exit;
  B5182:
    begin D.Step(5243); goto B5243 end;
  B5184:
    D.ResultWord(160);
    PC := 5188;
    D.Enter(55,D.Frame^);
    Exit;
  B5188:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5243); goto B5243 end;
  B5193:
    D.ResultWord(161);
    PC := 5197;
    D.Enter(55,D.Frame^);
    Exit;
  B5197:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5243); goto B5243 end;
  B5202:
    D.ResultWord(164);
    PC := 5206;
    D.Enter(55,D.Frame^);
    Exit;
  B5206:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5243); goto B5243 end;
  B5211:
    D.ResultWord(165);
    PC := 5215;
    D.Enter(55,D.Frame^);
    Exit;
  B5215:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5243); goto B5243 end;
  B5220:
    D.ResultWord(163);
    PC := 5224;
    D.Enter(55,D.Frame^);
    Exit;
  B5224:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5243); goto B5243 end;
  B5229:
    D.ResultWord(162);
    PC := 5233;
    D.Enter(55,D.Frame^);
    Exit;
  B5233:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5243); goto B5243 end;
  B5238:
    v1 := D.Argument();
    D.ResultWord(12);
    PC := 5243;
    D.Invoke(D.Target(5),9);
    Exit;
  B5243:
    PC := 5246;
    D.Invoke(D.Target(3),6);
    Exit;
  B5246:
    D.ReturnFrame();
    Exit;
  B5247:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin PC := 5310; Exit end else begin D.Step(5253); goto B5253 end;
  B5253:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (57));
    v3 := Ord((v2>=0) and (v2<=7));
    D.ResultWord(v2);
    if v3=0 then begin PC := 5301; Exit end else begin D.Step(5262); goto B5262 end;
  B5262:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5265:
    D.ResultWord(0);
    PC := 5269;
    D.Invoke(D.Target(4),19);
    Exit;
  end;
  procedure Routine58_1;
  label B5269, B5270, B5274, B5275, B5279, B5280, B5284, B5285, B5292, B5293, B5300, B5301, B5302, B5306, B5310, B5316, B5325, B5328, B5331, B5332, B5337, B5340, B5343, B5344, B5349, B5352, B5355, B5356, B5361, B5365, B5371, B5373, B5379, B5386, B5391, B5393, B5399, B5406, B5411, B5416, B5421, B5430, B5433, B5438, B5443, B5448, B5453, B5458, B5463, B5468, B5473, B5478, B5483, B5488, B5493, B5498, B5501, B5504, B5505, B5509;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5269: goto B5269;
      5270: goto B5270;
      5274: goto B5274;
      5275: goto B5275;
      5279: goto B5279;
      5280: goto B5280;
      5284: goto B5284;
      5285: goto B5285;
      5292: goto B5292;
      5293: goto B5293;
      5300: goto B5300;
      5301: goto B5301;
      5302: goto B5302;
      5306: goto B5306;
      5310: goto B5310;
      5316: goto B5316;
      5325: goto B5325;
      5328: goto B5328;
      5331: goto B5331;
      5332: goto B5332;
      5337: goto B5337;
      5340: goto B5340;
      5343: goto B5343;
      5344: goto B5344;
      5349: goto B5349;
      5352: goto B5352;
      5355: goto B5355;
      5356: goto B5356;
      5361: goto B5361;
      5365: goto B5365;
      5371: goto B5371;
      5373: goto B5373;
      5379: goto B5379;
      5386: goto B5386;
      5391: goto B5391;
      5393: goto B5393;
      5399: goto B5399;
      5406: goto B5406;
      5411: goto B5411;
      5416: goto B5416;
      5421: goto B5421;
      5430: goto B5430;
      5433: goto B5433;
      5438: goto B5438;
      5443: goto B5443;
      5448: goto B5448;
      5453: goto B5453;
      5458: goto B5458;
      5463: goto B5463;
      5468: goto B5468;
      5473: goto B5473;
      5478: goto B5478;
      5483: goto B5483;
      5488: goto B5488;
      5493: goto B5493;
      5498: goto B5498;
      5501: goto B5501;
      5504: goto B5504;
      5505: goto B5505;
      5509: goto B5509;
    else D.Trap('invalid continuation') end;
  B5269:
    D.ReturnFrame();
    Exit;
  B5270:
    D.ResultWord(1);
    PC := 5274;
    D.Invoke(D.Target(4),19);
    Exit;
  B5274:
    D.ReturnFrame();
    Exit;
  B5275:
    D.ResultWord(1);
    PC := 5279;
    D.Invoke(D.Target(4),18);
    Exit;
  B5279:
    D.ReturnFrame();
    Exit;
  B5280:
    D.ResultWord(0);
    PC := 5284;
    D.Invoke(D.Target(4),18);
    Exit;
  B5284:
    D.ReturnFrame();
    Exit;
  B5285:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ResultWord(1);
    PC := 5292;
    D.Invoke(D.Target(4),17);
    Exit;
  B5292:
    D.ReturnFrame();
    Exit;
  B5293:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ResultWord(0);
    PC := 5300;
    D.Invoke(D.Target(4),17);
    Exit;
  B5300:
    D.ReturnFrame();
    Exit;
  B5301:
    v1 := D.Argument();
    begin D.Step(5302); goto B5302 end;
  B5302:
    D.ResultWord(12);
    PC := 5306;
    D.Invoke(D.Target(5),9);
    Exit;
  B5306:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B5310:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(5365); goto B5365 end else begin D.Step(5316); goto B5316 end;
  B5316:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (67));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5356); goto B5356 end else begin D.Step(5325); goto B5325 end;
  B5325:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5328:
    PC := 5331;
    D.Invoke(D.Target(3),49);
    Exit;
  B5331:
    D.ReturnFrame();
    Exit;
  B5332:
    D.ResultWord(164);
    PC := 5337;
    D.Invoke(D.Target(3),9);
    Exit;
  B5337:
    PC := 5340;
    D.Invoke(D.Target(3),6);
    Exit;
  B5340:
    PC := 5343;
    D.Invoke(D.Target(3),6);
    Exit;
  B5343:
    D.ReturnFrame();
    Exit;
  B5344:
    D.ResultWord(165);
    PC := 5349;
    D.Invoke(D.Target(3),9);
    Exit;
  B5349:
    PC := 5352;
    D.Invoke(D.Target(3),6);
    Exit;
  B5352:
    PC := 5355;
    D.Invoke(D.Target(3),6);
    Exit;
  B5355:
    D.ReturnFrame();
    Exit;
  B5356:
    v1 := D.Argument();
    D.ResultWord(12);
    PC := 5361;
    D.Invoke(D.Target(5),9);
    Exit;
  B5361:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B5365:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(5505); goto B5505 end else begin D.Step(5371); goto B5371 end;
  B5371:
    PC := 5373;
    D.Enter(17,D.Frame^);
    Exit;
  B5373:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(5393); goto B5393 end else begin D.Step(5379); goto B5379 end;
  B5379:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 5386;
    D.Invoke(D.Target(3),33);
    Exit;
  B5386:
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 5391;
    D.Invoke(D.Target(3),39);
    Exit;
  B5391:
    begin D.Step(5411); goto B5411 end;
  B5393:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(5411); goto B5411 end else begin D.Step(5399); goto B5399 end;
  B5399:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 5406;
    D.Invoke(D.Target(3),33);
    Exit;
  B5406:
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 5411;
    D.Invoke(D.Target(3),39);
    Exit;
  B5411:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5416;
    D.Invoke(D.Target(7),5);
    Exit;
  B5416:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5421;
    D.Invoke(D.Target(7),5);
    Exit;
  B5421:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (61));
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5493); goto B5493 end else begin D.Step(5430); goto B5430 end;
  B5430:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5433:
    D.ResultWord(160);
    PC := 5438;
    D.Invoke(D.Target(3),9);
    Exit;
  B5438:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5501); goto B5501 end;
  B5443:
    D.ResultWord(161);
    PC := 5448;
    D.Invoke(D.Target(3),9);
    Exit;
  B5448:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5501); goto B5501 end;
  B5453:
    D.ResultWord(164);
    PC := 5458;
    D.Invoke(D.Target(3),9);
    Exit;
  B5458:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5501); goto B5501 end;
  B5463:
    D.ResultWord(165);
    PC := 5468;
    D.Invoke(D.Target(3),9);
    Exit;
  B5468:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5501); goto B5501 end;
  B5473:
    D.ResultWord(163);
    PC := 5478;
    D.Invoke(D.Target(3),9);
    Exit;
  B5478:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5501); goto B5501 end;
  B5483:
    D.ResultWord(162);
    PC := 5488;
    D.Invoke(D.Target(3),9);
    Exit;
  B5488:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(5501); goto B5501 end;
  B5493:
    v1 := D.Argument();
    D.ResultWord(12);
    PC := 5498;
    D.Invoke(D.Target(5),9);
    Exit;
  B5498:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    begin D.Step(5501); goto B5501 end;
  B5501:
    PC := 5504;
    D.Invoke(D.Target(3),6);
    Exit;
  B5504:
    D.ReturnFrame();
    Exit;
  B5505:
    D.ResultWord(13);
    PC := 5509;
    D.Invoke(D.Target(5),9);
    Exit;
  B5509:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B5513, B5528, B5539, B5547, B5553, B5558, B5559, B5563, B5564, B5570, B5574, B5583, B5588, B5594, B5599, B5600, B5605;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5513: goto B5513;
      5528: goto B5528;
      5539: goto B5539;
      5547: goto B5547;
      5553: goto B5553;
      5558: goto B5558;
      5559: goto B5559;
      5563: goto B5563;
      5564: goto B5564;
      5570: goto B5570;
      5574: goto B5574;
      5583: goto B5583;
      5588: goto B5588;
      5594: goto B5594;
      5599: goto B5599;
      5600: goto B5600;
      5605: goto B5605;
    else D.Trap('invalid continuation') end;
  B5513:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 5528;
    D.Invoke(D.Target(1),5);
    Exit;
  B5528:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 7;
    PC := 5539;
    D.Invoke(D.Target(5),1);
    Exit;
  B5539:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 50);
    if v2=0 then begin D.Step(5564); goto B5564 end else begin D.Step(5547); goto B5547 end;
  B5547:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(5559); goto B5559 end else begin D.Step(5553); goto B5553 end;
  B5553:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5558;
    D.Invoke(D.Target(4),1);
    Exit;
  B5558:
    D.ReturnFrame();
    Exit;
  B5559:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5563;
    D.Invoke(D.Target(4),8);
    Exit;
  B5563:
    D.ReturnFrame();
    Exit;
  B5564:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(5574); goto B5574 end else begin D.Step(5570); goto B5570 end;
  B5570:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5574;
    D.Invoke(D.Target(4),8);
    Exit;
  B5574:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 5583;
    D.Invoke(D.Target(4),2);
    Exit;
  B5583:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    PC := 5588;
    D.Invoke(D.Target(5),1);
    Exit;
  B5588:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(5600); goto B5600 end else begin D.Step(5594); goto B5594 end;
  B5594:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5599;
    D.Invoke(D.Target(4),1);
    Exit;
  B5599:
    D.ReturnFrame();
    Exit;
  B5600:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5605;
    D.Invoke(D.Target(4),4);
    Exit;
  B5605:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B5606, B5615, B5623, B5627, B5628;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5606: goto B5606;
      5615: goto B5615;
      5623: goto B5623;
      5627: goto B5627;
      5628: goto B5628;
    else D.Trap('invalid continuation') end;
  B5606:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v2)+3)] := v3;
    PC := 5615;
    D.Invoke(D.Target(5),1);
    Exit;
  B5615:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(5628); goto B5628 end else begin D.Step(5623); goto B5623 end;
  B5623:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5627;
    D.Invoke(D.Target(8),2);
    Exit;
  B5627:
    D.ReturnFrame();
    Exit;
  B5628:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B5632, B5647, B5661;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5632: goto B5632;
      5647: goto B5647;
      5661: goto B5661;
    else D.Trap('invalid continuation') end;
  B5632:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 5647;
    D.Invoke(D.Target(1),5);
    Exit;
  B5647:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Check(Int64(v5)+4)] := v7;
    PC := 5661;
    D.Invoke(D.Target(5),1);
    Exit;
  B5661:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B5662, B5680, B5683, B5690, B5697, B5709, B5721, B5736, B5740, B5744, B5747;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5662: goto B5662;
      5680: goto B5680;
      5683: goto B5683;
      5690: goto B5690;
      5697: goto B5697;
      5709: goto B5709;
      5721: goto B5721;
      5736: goto B5736;
      5740: goto B5740;
      5744: goto B5744;
      5747: goto B5747;
    else D.Trap('invalid continuation') end;
  B5662:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+176;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 2;
    v4 := D.ExternalWord(D.Target(5),2);
    v5 := Ord((v4>=0) and (v4<=6));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(5740); goto B5740 end else begin D.Step(5680); goto B5680 end;
  B5680:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5683:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(5744); goto B5744 end;
  B5690:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(5744); goto B5744 end;
  B5697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Check(Int64(v3)+4)] := v4;
    begin D.Step(5744); goto B5744 end;
  B5709:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Check(Int64(v3)+4)] := v4;
    begin D.Step(5744); goto B5744 end;
  B5721:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.ExternalWord(D.Target(5),6);
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 5736;
    D.Invoke(D.Target(3),17);
    Exit;
  B5736:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    begin D.Step(5744); goto B5744 end;
  B5740:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B5744:
    PC := 5747;
    D.Invoke(D.Target(5),1);
    Exit;
  B5747:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B5748, B5763, B5774, B5780, B5785, B5786, B5790;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5748: goto B5748;
      5763: goto B5763;
      5774: goto B5774;
      5780: goto B5780;
      5785: goto B5785;
      5786: goto B5786;
      5790: goto B5790;
    else D.Trap('invalid continuation') end;
  B5748:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 5763;
    D.Invoke(D.Target(1),5);
    Exit;
  B5763:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 3;
    PC := 5774;
    D.Invoke(D.Target(5),1);
    Exit;
  B5774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(5786); goto B5786 end else begin D.Step(5780); goto B5780 end;
  B5780:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5785;
    D.Invoke(D.Target(4),1);
    Exit;
  B5785:
    D.ReturnFrame();
    Exit;
  B5786:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5790;
    D.Invoke(D.Target(4),7);
    Exit;
  B5790:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B5791, B5806, B5817, B5823, B5828, B5829;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5791: goto B5791;
      5806: goto B5806;
      5817: goto B5817;
      5823: goto B5823;
      5828: goto B5828;
      5829: goto B5829;
    else D.Trap('invalid continuation') end;
  B5791:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 5806;
    D.Invoke(D.Target(1),5);
    Exit;
  B5806:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 3;
    PC := 5817;
    D.Invoke(D.Target(5),1);
    Exit;
  B5817:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(5829); goto B5829 end else begin D.Step(5823); goto B5823 end;
  B5823:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5828;
    D.Invoke(D.Target(4),1);
    Exit;
  B5828:
    D.ReturnFrame();
    Exit;
  B5829:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B5830;
  var v1, v2: LongInt;
  begin
    case PC of
      5830: goto B5830;
    else D.Trap('invalid continuation') end;
  B5830:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B5834, B5851, B5855, B5859, B5866, B5872, B5876, B5879, B5882, B5885, B5898, B5902, B5905, B5906, B5912, B5916, B5921, B5923, B5927, B5930, B5931, B5936, B5942, B5946, B5953, B5955, B5959, B5961, B5965, B5968;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5834: goto B5834;
      5851: goto B5851;
      5855: goto B5855;
      5859: goto B5859;
      5866: goto B5866;
      5872: goto B5872;
      5876: goto B5876;
      5879: goto B5879;
      5882: goto B5882;
      5885: goto B5885;
      5898: goto B5898;
      5902: goto B5902;
      5905: goto B5905;
      5906: goto B5906;
      5912: goto B5912;
      5916: goto B5916;
      5921: goto B5921;
      5923: goto B5923;
      5927: goto B5927;
      5930: goto B5930;
      5931: goto B5931;
      5936: goto B5936;
      5942: goto B5942;
      5946: goto B5946;
      5953: goto B5953;
      5955: goto B5955;
      5959: goto B5959;
      5961: goto B5961;
      5965: goto B5965;
      5968: goto B5968;
    else D.Trap('invalid continuation') end;
  B5834:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 = 5);
    if v6=0 then begin D.Step(5872); goto B5872 end else begin D.Step(5851); goto B5851 end;
  B5851:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5855;
    D.Invoke(D.Target(1),7);
    Exit;
  B5855:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5859;
    D.Invoke(D.Target(1),4);
    Exit;
  B5859:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 5866;
    D.Invoke(D.Target(1),10);
    Exit;
  B5866:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    begin D.Step(5876); goto B5876 end;
  B5872:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5876;
    D.Invoke(D.Target(1),5);
    Exit;
  B5876:
    PC := 5879;
    D.Invoke(D.Target(5),4);
    Exit;
  B5879:
    PC := 5882;
    D.Invoke(D.Target(5),1);
    Exit;
  B5882:
    PC := 5885;
    D.Invoke(D.Target(5),6);
    Exit;
  B5885:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.ExternalAddress(D.Target(1),3)] := v2;
    v3 := D.ExternalWord(D.Target(5),8);
    v4 := Ord(v3 <> 50);
    if v4=0 then begin D.Step(5906); goto B5906 end else begin D.Step(5898); goto B5898 end;
  B5898:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5902;
    D.Invoke(D.Target(6),2);
    Exit;
  B5902:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5905;
    D.Enter(63,D.Frame^);
    Exit;
  B5905:
    D.ReturnFrame();
    Exit;
  B5906:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    PC := 5912;
    D.Invoke(D.Target(1),10);
    Exit;
  B5912:
    v1 := D.Argument();
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(5931); goto B5931 end else begin D.Step(5916); goto B5916 end;
  B5916:
    D.ResultWord(58);
    PC := 5921;
    D.Invoke(D.Target(5),16);
    Exit;
  B5921:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5931); goto B5931 end else begin D.Step(5923); goto B5923 end;
  B5923:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5927;
    D.Invoke(D.Target(6),2);
    Exit;
  B5927:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5930;
    D.Enter(63,D.Frame^);
    Exit;
  B5930:
    D.ReturnFrame();
    Exit;
  B5931:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(5961); goto B5961 end else begin D.Step(5936); goto B5936 end;
  B5936:
    v1 := D.ExternalWord(D.Target(1),4);
    D.ResultWord(v1);
    PC := 5942;
    D.Invoke(D.Target(8),3);
    Exit;
  B5942:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(5955); goto B5955 end else begin D.Step(5946); goto B5946 end;
  B5946:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 5953;
    D.Invoke(D.Target(6),4);
    Exit;
  B5953:
    begin D.Step(5965); goto B5965 end;
  B5955:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5959;
    D.Invoke(D.Target(6),3);
    Exit;
  B5959:
    begin D.Step(5965); goto B5965 end;
  B5961:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5965;
    D.Invoke(D.Target(6),3);
    Exit;
  B5965:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5968;
    D.Enter(60,D.Frame^);
    Exit;
  B5968:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B5969, B5991, B5994, B5997, B5999, B6009, B6010, B6013, B6015, B6023, B6028, B6031, B6032, B6040, B6050, B6055, B6058, B6061, B6062, B6066, B6067, B6070, B6071, B6074, B6075, B6078, B6079, B6083, B6084, B6087, B6088, B6092, B6093, B6103, B6104, B6105, B6109;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5969: goto B5969;
      5991: goto B5991;
      5994: goto B5994;
      5997: goto B5997;
      5999: goto B5999;
      6009: goto B6009;
      6010: goto B6010;
      6013: goto B6013;
      6015: goto B6015;
      6023: goto B6023;
      6028: goto B6028;
      6031: goto B6031;
      6032: goto B6032;
      6040: goto B6040;
      6050: goto B6050;
      6055: goto B6055;
      6058: goto B6058;
      6061: goto B6061;
      6062: goto B6062;
      6066: goto B6066;
      6067: goto B6067;
      6070: goto B6070;
      6071: goto B6071;
      6074: goto B6074;
      6075: goto B6075;
      6078: goto B6078;
      6079: goto B6079;
      6083: goto B6083;
      6084: goto B6084;
      6087: goto B6087;
      6088: goto B6088;
      6092: goto B6092;
      6093: goto B6093;
      6103: goto B6103;
      6104: goto B6104;
      6105: goto B6105;
      6109: goto B6109;
    else D.Trap('invalid continuation') end;
  B5969:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+183;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+188;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.ExternalWord(D.Target(5),8);
    v5 := LongInt(Int64(v4) - (50));
    v6 := Ord((v5>=0) and (v5<=4));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(6104); goto B6104 end else begin D.Step(5991); goto B5991 end;
  B5991:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5994:
    PC := 5997;
    D.Invoke(D.Target(5),21);
    Exit;
  B5997:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6010); goto B6010 end else begin D.Step(5999); goto B5999 end;
  B5999:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),2);
    if (v2<0) or (v2>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 6009;
    D.Enter(62,D.Frame^);
    Exit;
  B6009:
    D.ReturnFrame();
    Exit;
  B6010:
    PC := 6013;
    D.Invoke(D.Target(5),1);
    Exit;
  B6013:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6015;
    D.Enter(1,D.Frame^);
    Exit;
  B6015:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(6028); goto B6028 end else begin D.Step(6023); goto B6023 end;
  B6023:
    D.ResultWord(51);
    PC := 6028;
    D.Invoke(D.Target(5),10);
    Exit;
  B6028:
    PC := 6031;
    D.Invoke(D.Target(5),1);
    Exit;
  B6031:
    D.ReturnFrame();
    Exit;
  B6032:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v2);
    PC := 6040;
    D.Invoke(D.Target(1),10);
    Exit;
  B6040:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v4);
    PC := 6050;
    D.Invoke(D.Target(1),3);
    Exit;
  B6050:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(6088); goto B6088 end else begin D.Step(6055); goto B6055 end;
  B6055:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6058:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6061;
    D.Enter(60,D.Frame^);
    Exit;
  B6061:
    D.ReturnFrame();
    Exit;
  B6062:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 6066;
    D.Enter(65,D.Frame^);
    Exit;
  B6066:
    D.ReturnFrame();
    Exit;
  B6067:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6070;
    D.Enter(63,D.Frame^);
    Exit;
  B6070:
    D.ReturnFrame();
    Exit;
  B6071:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6074;
    D.Enter(61,D.Frame^);
    Exit;
  B6074:
    D.ReturnFrame();
    Exit;
  B6075:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6078;
    D.Enter(59,D.Frame^);
    Exit;
  B6078:
    D.ReturnFrame();
    Exit;
  B6079:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 6083;
    D.Enter(65,D.Frame^);
    Exit;
  B6083:
    D.ReturnFrame();
    Exit;
  B6084:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6087;
    D.Enter(64,D.Frame^);
    Exit;
  B6087:
    D.ReturnFrame();
    Exit;
  B6088:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B6092:
    D.ReturnFrame();
    Exit;
  B6093:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),2);
    if (v2<0) or (v2>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 6103;
    D.Enter(62,D.Frame^);
    Exit;
  B6103:
    D.ReturnFrame();
    Exit;
  B6104:
    v1 := D.Argument();
    begin D.Step(6105); goto B6105 end;
  B6105:
    D.ResultWord(14);
    PC := 6109;
    D.Invoke(D.Target(5),9);
    Exit;
  B6109:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B6110, B6119, B6127, B6142, B6145, B6150, B6152;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6110: goto B6110;
      6119: goto B6119;
      6127: goto B6127;
      6142: goto B6142;
      6145: goto B6145;
      6150: goto B6150;
      6152: goto B6152;
    else D.Trap('invalid continuation') end;
  B6110:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 6119;
    D.Enter(66,D.Frame^);
    Exit;
  B6119:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 55);
    if v2=0 then begin D.Step(6152); goto B6152 end else begin D.Step(6127); goto B6127 end;
  B6127:
    v1 := D.ExternalWord(D.Target(5),8);
    if (v1<0) or (v1>72) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    PC := 6142;
    D.Invoke(D.Target(5),1);
    Exit;
  B6142:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6145;
    D.Enter(67,D.Frame^);
    Exit;
  B6145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6150;
    D.Enter(58,D.Frame^);
    Exit;
  B6150:
    begin D.Step(6119); goto B6119 end;
  B6152:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B6153, B6162, B6170, B6176, B6178, B6193, B6196, B6201, B6203;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6153: goto B6153;
      6162: goto B6162;
      6170: goto B6170;
      6176: goto B6176;
      6178: goto B6178;
      6193: goto B6193;
      6196: goto B6196;
      6201: goto B6201;
      6203: goto B6203;
    else D.Trap('invalid continuation') end;
  B6153:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 6162;
    D.Enter(67,D.Frame^);
    Exit;
  B6162:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 57);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6176); goto B6176 end end else begin D.Step(6170); goto B6170 end;
  B6170:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 58);
    D.ResultWord(v2);
    begin D.Step(6176); goto B6176 end;
  B6176:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6203); goto B6203 end else begin D.Step(6178); goto B6178 end;
  B6178:
    v1 := D.ExternalWord(D.Target(5),8);
    if (v1<0) or (v1>72) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    PC := 6193;
    D.Invoke(D.Target(5),1);
    Exit;
  B6193:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6196;
    D.Enter(67,D.Frame^);
    Exit;
  B6196:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6201;
    D.Enter(58,D.Frame^);
    Exit;
  B6201:
    begin D.Step(6162); goto B6162 end;
  B6203:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B6204, B6226, B6236, B6238, B6246, B6256, B6258, B6261, B6264, B6270, B6276, B6283, B6286, B6293, B6300, B6307, B6319, B6324, B6329, B6335, B6339, B6341, B6351, B6354, B6359, B6361, B6366, B6368, B6373, B6375, B6380, B6385, B6390, B6395, B6397, B6402, B6405, B6413, B6419, B6421, B6436, B6439, B6444, B6446;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6204: goto B6204;
      6226: goto B6226;
      6236: goto B6236;
      6238: goto B6238;
      6246: goto B6246;
      6256: goto B6256;
      6258: goto B6258;
      6261: goto B6261;
      6264: goto B6264;
      6270: goto B6270;
      6276: goto B6276;
      6283: goto B6283;
      6286: goto B6286;
      6293: goto B6293;
      6300: goto B6300;
      6307: goto B6307;
      6319: goto B6319;
      6324: goto B6324;
      6329: goto B6329;
      6335: goto B6335;
      6339: goto B6339;
      6341: goto B6341;
      6351: goto B6351;
      6354: goto B6354;
      6359: goto B6359;
      6361: goto B6361;
      6366: goto B6366;
      6368: goto B6368;
      6373: goto B6373;
      6375: goto B6375;
      6380: goto B6380;
      6385: goto B6385;
      6390: goto B6390;
      6395: goto B6395;
      6397: goto B6397;
      6402: goto B6402;
      6405: goto B6405;
      6413: goto B6413;
      6419: goto B6419;
      6421: goto B6421;
      6436: goto B6436;
      6439: goto B6439;
      6444: goto B6444;
      6446: goto B6446;
    else D.Trap('invalid continuation') end;
  B6204:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+195;
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Pool()+199;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.ExternalWord(D.Target(5),8);
    v6 := Ord(v5 = 60);
    if v6=0 then begin D.Step(6238); goto B6238 end else begin D.Step(6226); goto B6226 end;
  B6226:
    v1 := D.ExternalWord(D.Target(5),8);
    if (v1<0) or (v1>72) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 6236;
    D.Invoke(D.Target(5),1);
    Exit;
  B6236:
    begin D.Step(6261); goto B6261 end;
  B6238:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 59);
    if v2=0 then begin D.Step(6258); goto B6258 end else begin D.Step(6246); goto B6246 end;
  B6246:
    v1 := D.ExternalWord(D.Target(5),8);
    if (v1<0) or (v1>72) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 6256;
    D.Invoke(D.Target(5),1);
    Exit;
  B6256:
    begin D.Step(6261); goto B6261 end;
  B6258:
    D.Words[D.Check(D.Frame^+6)] := 59;
    begin D.Step(6261); goto B6261 end;
  B6261:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6264;
    D.Enter(68,D.Frame^);
    Exit;
  B6264:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 60);
    if v2=0 then begin D.Step(6405); goto B6405 end else begin D.Step(6270); goto B6270 end;
  B6270:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(6329); goto B6329 end else begin D.Step(6276); goto B6276 end;
  B6276:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(6319); goto B6319 end else begin D.Step(6283); goto B6283 end;
  B6283:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6286:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(6405); goto B6405 end;
  B6293:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := RealBits(-RealValue(v2));
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(6405); goto B6405 end;
  B6300:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := RealBits(-RealValue(v2));
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(6405); goto B6405 end;
  B6307:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := RealBits(-RealValue(v2));
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := RealBits(-RealValue(v5));
    D.Words[D.Check(Int64(v4)+4)] := v6;
    begin D.Step(6405); goto B6405 end;
  B6319:
    v1 := D.Argument();
    D.ResultWord(12);
    PC := 6324;
    D.Invoke(D.Target(5),9);
    Exit;
  B6324:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    begin D.Step(6405); goto B6405 end;
  B6329:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 7);
    if v3=0 then begin D.Step(6341); goto B6341 end else begin D.Step(6335); goto B6335 end;
  B6335:
    D.ResultWord(15);
    PC := 6339;
    D.Invoke(D.Target(5),9);
    Exit;
  B6339:
    begin D.Step(6405); goto B6405 end;
  B6341:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((v3>=0) and (v3<=3));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(6397); goto B6397 end else begin D.Step(6351); goto B6351 end;
  B6351:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6354:
    D.ResultWord(167);
    PC := 6359;
    D.Invoke(D.Target(3),9);
    Exit;
  B6359:
    begin D.Step(6405); goto B6405 end;
  B6361:
    D.ResultWord(158);
    PC := 6366;
    D.Invoke(D.Target(3),9);
    Exit;
  B6366:
    begin D.Step(6405); goto B6405 end;
  B6368:
    D.ResultWord(158);
    PC := 6373;
    D.Invoke(D.Target(3),9);
    Exit;
  B6373:
    begin D.Step(6405); goto B6405 end;
  B6375:
    D.ResultWord(158);
    PC := 6380;
    D.Invoke(D.Target(3),9);
    Exit;
  B6380:
    D.ResultWord(240);
    PC := 6385;
    D.Invoke(D.Target(3),9);
    Exit;
  B6385:
    D.ResultWord(158);
    PC := 6390;
    D.Invoke(D.Target(3),9);
    Exit;
  B6390:
    D.ResultWord(240);
    PC := 6395;
    D.Invoke(D.Target(3),9);
    Exit;
  B6395:
    begin D.Step(6405); goto B6405 end;
  B6397:
    v1 := D.Argument();
    D.ResultWord(12);
    PC := 6402;
    D.Invoke(D.Target(5),9);
    Exit;
  B6402:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    begin D.Step(6405); goto B6405 end;
  B6405:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 59);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6419); goto B6419 end end else begin D.Step(6413); goto B6413 end;
  B6413:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 60);
    D.ResultWord(v2);
    begin D.Step(6419); goto B6419 end;
  B6419:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6446); goto B6446 end else begin D.Step(6421); goto B6421 end;
  B6421:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.ExternalWord(D.Target(5),8);
    if (v3<0) or (v3>72) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v3;
    PC := 6436;
    D.Invoke(D.Target(5),1);
    Exit;
  B6436:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6439;
    D.Enter(68,D.Frame^);
    Exit;
  B6439:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6444;
    D.Enter(58,D.Frame^);
    Exit;
  B6444:
    begin D.Step(6405); goto B6405 end;
  B6446:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B6447, B6456, B6464, B6470, B6474, B6476, B6482, B6486, B6489, B6491, B6497, B6500, B6503, B6511, B6519, B6522, B6528, B6532, B6534, B6540, B6544, B6547, B6549, B6555, B6558, B6567, B6573, B6578, B6581, B6587, B6594, B6599, B6602, B6604;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6447: goto B6447;
      6456: goto B6456;
      6464: goto B6464;
      6470: goto B6470;
      6474: goto B6474;
      6476: goto B6476;
      6482: goto B6482;
      6486: goto B6486;
      6489: goto B6489;
      6491: goto B6491;
      6497: goto B6497;
      6500: goto B6500;
      6503: goto B6503;
      6511: goto B6511;
      6519: goto B6519;
      6522: goto B6522;
      6528: goto B6528;
      6532: goto B6532;
      6534: goto B6534;
      6540: goto B6540;
      6544: goto B6544;
      6547: goto B6547;
      6549: goto B6549;
      6555: goto B6555;
      6558: goto B6558;
      6567: goto B6567;
      6573: goto B6573;
      6578: goto B6578;
      6581: goto B6581;
      6587: goto B6587;
      6594: goto B6594;
      6599: goto B6599;
      6602: goto B6602;
      6604: goto B6604;
    else D.Trap('invalid continuation') end;
  B6447:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 6456;
    D.Enter(69,D.Frame^);
    Exit;
  B6456:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 56);
    if v2=0 then begin D.Step(6604); goto B6604 end else begin D.Step(6464); goto B6464 end;
  B6464:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(6476); goto B6476 end else begin D.Step(6470); goto B6470 end;
  B6470:
    D.ResultWord(13);
    PC := 6474;
    D.Invoke(D.Target(5),9);
    Exit;
  B6474:
    begin D.Step(6503); goto B6503 end;
  B6476:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(6491); goto B6491 end else begin D.Step(6482); goto B6482 end;
  B6482:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6486;
    D.Invoke(D.Target(4),14);
    Exit;
  B6486:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6489;
    D.Enter(16,D.Frame^);
    Exit;
  B6489:
    begin D.Step(6500); goto B6500 end;
  B6491:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(6500); goto B6500 end else begin D.Step(6497); goto B6497 end;
  B6497:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6500;
    D.Enter(16,D.Frame^);
    Exit;
  B6500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(6503); goto B6503 end;
  B6503:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 56);
    if v2=0 then begin D.Step(6604); goto B6604 end else begin D.Step(6511); goto B6511 end;
  B6511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    PC := 6519;
    D.Invoke(D.Target(5),1);
    Exit;
  B6519:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6522;
    D.Enter(69,D.Frame^);
    Exit;
  B6522:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(6534); goto B6534 end else begin D.Step(6528); goto B6528 end;
  B6528:
    D.ResultWord(13);
    PC := 6532;
    D.Invoke(D.Target(5),9);
    Exit;
  B6532:
    begin D.Step(6503); goto B6503 end;
  B6534:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(6549); goto B6549 end else begin D.Step(6540); goto B6540 end;
  B6540:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6544;
    D.Invoke(D.Target(4),14);
    Exit;
  B6544:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6547;
    D.Enter(16,D.Frame^);
    Exit;
  B6547:
    begin D.Step(6558); goto B6558 end;
  B6549:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(6558); goto B6558 end else begin D.Step(6555); goto B6555 end;
  B6555:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6558;
    D.Enter(16,D.Frame^);
    Exit;
  B6558:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v4);
    PC := 6567;
    D.Invoke(D.Target(3),33);
    Exit;
  B6567:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 6573;
    D.Invoke(D.Target(3),33);
    Exit;
  B6573:
    D.ResultWord(136);
    PC := 6578;
    D.Invoke(D.Target(3),9);
    Exit;
  B6578:
    PC := 6581;
    D.Invoke(D.Target(3),6);
    Exit;
  B6581:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 6587;
    D.Invoke(D.Target(3),32);
    Exit;
  B6587:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    PC := 6594;
    D.Invoke(D.Target(7),5);
    Exit;
  B6594:
    D.ResultWord(177);
    PC := 6599;
    D.Invoke(D.Target(3),9);
    Exit;
  B6599:
    PC := 6602;
    D.Invoke(D.Target(3),6);
    Exit;
  B6602:
    begin D.Step(6503); goto B6503 end;
  B6604:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B6605, B6614, B6622, B6630, B6640, B6648, B6653;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6605: goto B6605;
      6614: goto B6614;
      6622: goto B6622;
      6630: goto B6630;
      6640: goto B6640;
      6648: goto B6648;
      6653: goto B6653;
    else D.Trap('invalid continuation') end;
  B6605:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 6614;
    D.Enter(70,D.Frame^);
    Exit;
  B6614:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 < 67);
    if v2=0 then begin D.Step(6653); goto B6653 end else begin D.Step(6622); goto B6622 end;
  B6622:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 > 60);
    if v2=0 then begin D.Step(6653); goto B6653 end else begin D.Step(6630); goto B6630 end;
  B6630:
    v1 := D.ExternalWord(D.Target(5),8);
    if (v1<0) or (v1>72) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 6640;
    D.Invoke(D.Target(5),1);
    Exit;
  B6640:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 6648;
    D.Enter(70,D.Frame^);
    Exit;
  B6648:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6653;
    D.Enter(58,D.Frame^);
    Exit;
  B6653:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B6654, B6668, B6671, B6674, B6680, B6684, B6687, B6693, B6697, B6701, B6705, B6710, B6711, B6714;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6654: goto B6654;
      6668: goto B6668;
      6671: goto B6671;
      6674: goto B6674;
      6680: goto B6680;
      6684: goto B6684;
      6687: goto B6687;
      6693: goto B6693;
      6697: goto B6697;
      6701: goto B6701;
      6705: goto B6705;
      6710: goto B6710;
      6711: goto B6711;
      6714: goto B6714;
    else D.Trap('invalid continuation') end;
  B6654:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(5),8);
    v4 := Ord(v3 = 71);
    if v4=0 then begin D.Step(6711); goto B6711 end else begin D.Step(6668); goto B6668 end;
  B6668:
    PC := 6671;
    D.Invoke(D.Target(5),1);
    Exit;
  B6671:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6674;
    D.Enter(71,D.Frame^);
    Exit;
  B6674:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(6687); goto B6687 end else begin D.Step(6680); goto B6680 end;
  B6680:
    D.ResultWord(13);
    PC := 6684;
    D.Invoke(D.Target(5),9);
    Exit;
  B6684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    begin D.Step(6687); goto B6687 end;
  B6687:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(6705); goto B6705 end else begin D.Step(6693); goto B6693 end;
  B6693:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(6701); goto B6701 end else begin D.Step(6697); goto B6697 end;
  B6697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.ReturnFrame();
    Exit;
  B6701:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 1;
    D.ReturnFrame();
    Exit;
  B6705:
    D.ResultWord(174);
    PC := 6710;
    D.Invoke(D.Target(3),9);
    Exit;
  B6710:
    D.ReturnFrame();
    Exit;
  B6711:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6714;
    D.Enter(71,D.Frame^);
    Exit;
  B6714:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B6715, B6724, B6732, B6735, B6750, B6753, B6758, B6760;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6715: goto B6715;
      6724: goto B6724;
      6732: goto B6732;
      6735: goto B6735;
      6750: goto B6750;
      6753: goto B6753;
      6758: goto B6758;
      6760: goto B6760;
    else D.Trap('invalid continuation') end;
  B6715:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 6724;
    D.Enter(72,D.Frame^);
    Exit;
  B6724:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 67);
    if v2=0 then begin D.Step(6760); goto B6760 end else begin D.Step(6732); goto B6732 end;
  B6732:
    PC := 6735;
    D.Invoke(D.Target(3),48);
    Exit;
  B6735:
    v1 := D.ExternalWord(D.Target(5),8);
    if (v1<0) or (v1>72) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    PC := 6750;
    D.Invoke(D.Target(5),1);
    Exit;
  B6750:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6753;
    D.Enter(72,D.Frame^);
    Exit;
  B6753:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6758;
    D.Enter(58,D.Frame^);
    Exit;
  B6758:
    begin D.Step(6724); goto B6724 end;
  B6760:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B6761, B6770, B6778, B6781, B6796, B6799, B6804, B6806;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6761: goto B6761;
      6770: goto B6770;
      6778: goto B6778;
      6781: goto B6781;
      6796: goto B6796;
      6799: goto B6799;
      6804: goto B6804;
      6806: goto B6806;
    else D.Trap('invalid continuation') end;
  B6761:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 6770;
    D.Enter(73,D.Frame^);
    Exit;
  B6770:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 68);
    if v2=0 then begin D.Step(6806); goto B6806 end else begin D.Step(6778); goto B6778 end;
  B6778:
    PC := 6781;
    D.Invoke(D.Target(3),47);
    Exit;
  B6781:
    v1 := D.ExternalWord(D.Target(5),8);
    if (v1<0) or (v1>72) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    PC := 6796;
    D.Invoke(D.Target(5),1);
    Exit;
  B6796:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6799;
    D.Enter(73,D.Frame^);
    Exit;
  B6799:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6804;
    D.Enter(58,D.Frame^);
    Exit;
  B6804:
    begin D.Step(6770); goto B6770 end;
  B6806:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B6807, B6816, B6824, B6830, B6832, B6847, B6850, B6855, B6857;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6807: goto B6807;
      6816: goto B6816;
      6824: goto B6824;
      6830: goto B6830;
      6832: goto B6832;
      6847: goto B6847;
      6850: goto B6850;
      6855: goto B6855;
      6857: goto B6857;
    else D.Trap('invalid continuation') end;
  B6807:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 6816;
    D.Enter(74,D.Frame^);
    Exit;
  B6816:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 69);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6830); goto B6830 end end else begin D.Step(6824); goto B6824 end;
  B6824:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 70);
    D.ResultWord(v2);
    begin D.Step(6830); goto B6830 end;
  B6830:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6857); goto B6857 end else begin D.Step(6832); goto B6832 end;
  B6832:
    v1 := D.ExternalWord(D.Target(5),8);
    if (v1<0) or (v1>72) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    PC := 6847;
    D.Invoke(D.Target(5),1);
    Exit;
  B6847:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6850;
    D.Enter(74,D.Frame^);
    Exit;
  B6850:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6855;
    D.Enter(58,D.Frame^);
    Exit;
  B6855:
    begin D.Step(6816); goto B6816 end;
  B6857:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B6858, B6866, B6872, B6876;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6858: goto B6858;
      6866: goto B6866;
      6872: goto B6872;
      6876: goto B6876;
    else D.Trap('invalid continuation') end;
  B6858:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 6866;
    D.Enter(1,D.Frame^);
    Exit;
  B6866:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 7);
    if v3=0 then begin D.Step(6876); goto B6876 end else begin D.Step(6872); goto B6872 end;
  B6872:
    D.ResultWord(15);
    PC := 6876;
    D.Invoke(D.Target(5),9);
    Exit;
  B6876:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B6877, B6885, B6891, B6895, B6896, B6902, B6906;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6877: goto B6877;
      6885: goto B6885;
      6891: goto B6891;
      6895: goto B6895;
      6896: goto B6896;
      6902: goto B6902;
      6906: goto B6906;
    else D.Trap('invalid continuation') end;
  B6877:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 6885;
    D.Enter(1,D.Frame^);
    Exit;
  B6885:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(6896); goto B6896 end else begin D.Step(6891); goto B6891 end;
  B6891:
    D.ResultWord(7);
    PC := 6895;
    D.Invoke(D.Target(5),9);
    Exit;
  B6895:
    D.ReturnFrame();
    Exit;
  B6896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 7);
    if v3=0 then begin D.Step(6906); goto B6906 end else begin D.Step(6902); goto B6902 end;
  B6902:
    D.ResultWord(15);
    PC := 6906;
    D.Invoke(D.Target(5),9);
    Exit;
  B6906:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B6907, B6915, B6921, B6926, B6927, B6933, B6937;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6907: goto B6907;
      6915: goto B6915;
      6921: goto B6921;
      6926: goto B6926;
      6927: goto B6927;
      6933: goto B6933;
      6937: goto B6937;
    else D.Trap('invalid continuation') end;
  B6907:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 6915;
    D.Enter(1,D.Frame^);
    Exit;
  B6915:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(6927); goto B6927 end else begin D.Step(6921); goto B6921 end;
  B6921:
    D.ResultWord(30);
    PC := 6926;
    D.Invoke(D.Target(5),9);
    Exit;
  B6926:
    D.ReturnFrame();
    Exit;
  B6927:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 7);
    if v3=0 then begin D.Step(6937); goto B6937 end else begin D.Step(6933); goto B6933 end;
  B6933:
    D.ResultWord(15);
    PC := 6937;
    D.Invoke(D.Target(5),9);
    Exit;
  B6937:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B6938, B6946, B6952, B6957, B6958, B6964, B6968;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6938: goto B6938;
      6946: goto B6946;
      6952: goto B6952;
      6957: goto B6957;
      6958: goto B6958;
      6964: goto B6964;
      6968: goto B6968;
    else D.Trap('invalid continuation') end;
  B6938:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 6946;
    D.Enter(1,D.Frame^);
    Exit;
  B6946:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 4);
    if v3=0 then begin D.Step(6958); goto B6958 end else begin D.Step(6952); goto B6952 end;
  B6952:
    D.ResultWord(31);
    PC := 6957;
    D.Invoke(D.Target(5),9);
    Exit;
  B6957:
    D.ReturnFrame();
    Exit;
  B6958:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 7);
    if v3=0 then begin D.Step(6968); goto B6968 end else begin D.Step(6964); goto B6964 end;
  B6964:
    D.ResultWord(15);
    PC := 6968;
    D.Invoke(D.Target(5),9);
    Exit;
  B6968:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B6969, B6977, B6983, B6988;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6969: goto B6969;
      6977: goto B6977;
      6983: goto B6983;
      6988: goto B6988;
    else D.Trap('invalid continuation') end;
  B6969:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 6977;
    D.Enter(1,D.Frame^);
    Exit;
  B6977:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(6988); goto B6988 end else begin D.Step(6983); goto B6983 end;
  B6983:
    D.ResultWord(24);
    PC := 6988;
    D.Invoke(D.Target(5),9);
    Exit;
  B6988:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B6989, B6997, B7003, B7008, B7009, B7013, B7018;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6989: goto B6989;
      6997: goto B6997;
      7003: goto B7003;
      7008: goto B7008;
      7009: goto B7009;
      7013: goto B7013;
      7018: goto B7018;
    else D.Trap('invalid continuation') end;
  B6989:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 6997;
    D.Enter(1,D.Frame^);
    Exit;
  B6997:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(7009); goto B7009 end else begin D.Step(7003); goto B7003 end;
  B7003:
    D.ResultWord(24);
    PC := 7008;
    D.Invoke(D.Target(5),9);
    Exit;
  B7008:
    D.ReturnFrame();
    Exit;
  B7009:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(7018); goto B7018 end else begin D.Step(7013); goto B7013 end;
  B7013:
    D.ResultWord(27);
    PC := 7018;
    D.Invoke(D.Target(5),9);
    Exit;
  B7018:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B7019, B7027, B7031, B7036, B7037, B7043, B7047;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7019: goto B7019;
      7027: goto B7027;
      7031: goto B7031;
      7036: goto B7036;
      7037: goto B7037;
      7043: goto B7043;
      7047: goto B7047;
    else D.Trap('invalid continuation') end;
  B7019:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 7027;
    D.Enter(1,D.Frame^);
    Exit;
  B7027:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(7037); goto B7037 end else begin D.Step(7031); goto B7031 end;
  B7031:
    D.ResultWord(27);
    PC := 7036;
    D.Invoke(D.Target(5),9);
    Exit;
  B7036:
    D.ReturnFrame();
    Exit;
  B7037:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 7);
    if v3=0 then begin D.Step(7047); goto B7047 end else begin D.Step(7043); goto B7043 end;
  B7043:
    D.ResultWord(15);
    PC := 7047;
    D.Invoke(D.Target(5),9);
    Exit;
  B7047:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B7048;
  begin
    case PC of
      7048: goto B7048;
    else D.Trap('invalid continuation') end;
  B7048:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    300..547: Routine11;
    548..819: Routine13;
    820..861: Routine14;
    862..987: Routine12;
    988..1026: Routine15;
    1028..1034: Routine16;
    1035..1040: Routine17;
    1041..1095: Routine18;
    1096..1182: Routine19;
    1183..1297: Routine20;
    1298..1541: Routine21;
    1543..1572: Routine22;
    1573..1597: Routine23;
    1598..1610: Routine24;
    1611..1620: Routine25;
    1621..1633: Routine26;
    1634..1658: Routine27;
    1659..1671: Routine28;
    1672..1684: Routine29;
    1685..1697: Routine30;
    1698..1710: Routine31;
    1711..1728: Routine32;
    1729..1764: Routine33;
    1768..1823: Routine34;
    1827..1882: Routine35;
    1886..2101: Routine36;
    2102..2147: Routine37;
    2148..2203: Routine38;
    2204..2249: Routine39;
    2250..2290: Routine40;
    2291..2341: Routine41;
    2342..2382: Routine42;
    2383..2444: Routine43;
    2445..2501: Routine44;
    2502..2542: Routine45;
    2543..2939: Routine46;
    2942..3034: Routine46_1;
    3035..3096: Routine47;
    3097..3153: Routine48;
    3154..3210: Routine49;
    3211..3598: Routine50;
    3603..3712: Routine50_1;
    3713..3928: Routine51;
    3929..4676: Routine52;
    4680..4758: Routine52_1;
    4762..4787: Routine53;
    4788..4798: Routine54;
    4799..4803: Routine55;
    4804..4819: Routine56;
    4820..4835: Routine57;
    4836..5265: Routine58;
    5269..5509: Routine58_1;
    5513..5605: Routine59;
    5606..5628: Routine60;
    5632..5661: Routine61;
    5662..5747: Routine62;
    5748..5790: Routine63;
    5791..5829: Routine64;
    5830..5830: Routine10;
    5834..5968: Routine65;
    5969..6109: Routine66;
    6110..6152: Routine67;
    6153..6203: Routine68;
    6204..6446: Routine69;
    6447..6604: Routine70;
    6605..6653: Routine71;
    6654..6714: Routine72;
    6715..6760: Routine73;
    6761..6806: Routine74;
    6807..6857: Routine1;
    6858..6876: Routine2;
    6877..6906: Routine3;
    6907..6937: Routine4;
    6938..6968: Routine5;
    6969..6988: Routine6;
    6989..7018: Routine7;
    7019..7047: Routine8;
    7048..7048: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
