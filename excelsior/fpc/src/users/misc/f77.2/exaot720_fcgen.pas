unit ExAot720_fcGen;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from f77.2/fcGen.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init720(var Image: TCodeModule);
procedure Run720(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init720(var Image: TCodeModule);
  const DataBytes: array[0..451] of Byte = (
    102,99,71,101,110,0,0,0,67,2,0,0,157,2,0,0,170,2,0,0,197,2,0,0,224,2,0,0,237,2,0,0,
    242,2,0,0,247,2,0,0,252,2,0,0,90,3,0,0,4,3,0,0,32,102,114,101,101,61,32,37,100,32,99,112,
    48,61,37,100,32,108,99,112,48,61,37,100,32,92,110,0,32,102,114,101,101,61,32,37,100,32,99,112,61,37,100,32,
    102,99,112,48,61,37,100,32,92,110,0,0,69,109,112,116,121,32,115,116,97,99,107,59,99,111,109,112,105,108,101,114,
    0,0,0,0,234,10,0,0,23,8,0,0,45,8,0,0,34,8,0,0,56,8,0,0,244,5,0,0,17,6,0,0,
    93,4,0,0,51,5,0,0,101,5,0,0,108,5,0,0,117,5,0,0,210,5,0,0,241,8,0,0,244,8,0,0,
    252,8,0,0,18,9,0,0,72,8,0,0,144,8,0,0,225,8,0,0,136,3,0,0,25,10,0,0,12,10,0,0,
    151,9,0,0,165,9,0,0,167,10,0,0,105,10,0,0,89,4,0,0,85,4,0,0,122,9,0,0,175,6,0,0,
    242,6,0,0,142,6,0,0,20,7,0,0,168,7,0,0,208,6,0,0,54,7,0,0,212,7,0,0,127,7,0,0,
    86,7,0,0,35,6,0,0,94,9,0,0,129,5,0,0,102,3,0,0,119,3,0,0,210,3,0,0,81,4,0,0,
    232,5,0,0,236,5,0,0,240,5,0,0,202,5,0,0,192,9,0,0,213,9,0,0,242,9,0,0,252,9,0,0,
    4,10,0,0,167,5,0,0,24,1,0,0,57,1,0,0,110,1,0,0,169,1,0,0,232,1,0,0,5,2,0,0,
    184,3,0,0,67,5,0,0,190,7,0,0,238,7,0,0,67,8,0,0,62,9,0,0,130,9,0,0,26,0,0,0,
    92,0,0,0,11,0,0,0,0,1,0,0,7,0,0,0,4,0,0,0,5,0,0,0,0,2,0,0,3,0,0,0,
    76,29,0,0);

  begin with Image do begin
    Name := 'fcGen'; Path := Name+'.pas';
    Pool := 33; Procs := 70; Code := Procs;
    Multi := 5; Extra := 8364;
    Globals := 35; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 721;
    Imports[1].Target := 868;
    Imports[2].Target := 849;
    Imports[3].Target := 495;
    Imports[4].Target := 718;
    Imports[5].Target := 498;
  end end;

procedure Run720(var PC: Integer; const D: TDirectContext);
  procedure Routine57;
  label B280, B307, B312;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      280: goto B280;
      307: goto B307;
      312: goto B312;
    else D.Trap('invalid continuation') end;
  B280:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    D.ForwardWords(v3,v4,v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Global(7)];
    D.ResultWord(v8);
    D.ResultWord(255);
    D.ResultWord(v9);
    D.ResultWord(15);
    PC := 307;
    D.Invoke(D.Target(5),2);
    Exit;
  B307:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 312;
    D.Invoke(D.Target(5),3);
    Exit;
  B312:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B313, B326, B331, B335, B346, B356, B365;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      313: goto B313;
      326: goto B326;
      331: goto B331;
      335: goto B335;
      346: goto B346;
      356: goto B356;
      365: goto B365;
    else D.Trap('invalid continuation') end;
  B313:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(365); goto B365 end else begin D.Step(326); goto B326 end;
  B326:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 331;
    D.Invoke(D.Target(6),4);
    Exit;
  B331:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 335;
    D.Invoke(D.Target(6),8);
    Exit;
  B335:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(365); goto B365 end else begin D.Step(346); goto B346 end;
  B346:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>29999) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 356;
    D.Invoke(D.Target(6),4);
    Exit;
  B356:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(346); goto B346 end else begin D.Step(365); goto B365 end;
  B365:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B366;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      366: goto B366;
    else D.Trap('invalid continuation') end;
  B366:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>29999) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v6)];
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v10) + (1));
    if (v11<0) or (v11>29999) then D.Trap('range');
    v12 := D.Bytes[D.ByteIndex(v8,v11)];
    v13 := LongInt(RolDWord(Cardinal(v12),8 and 31));
    v14 := v7 or (v13);
    v15 := D.Words[D.Global(3)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := LongInt(Int64(v17) + (2));
    if (v18<0) or (v18>29999) then D.Trap('range');
    v19 := D.Bytes[D.ByteIndex(v15,v18)];
    v20 := LongInt(RolDWord(Cardinal(v19),16 and 31));
    v21 := v14 or (v20);
    v22 := D.Words[D.Global(3)];
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := D.Words[D.Check(Int64(v23)+0)];
    v25 := LongInt(Int64(v24) + (3));
    if (v25<0) or (v25>29999) then D.Trap('range');
    v26 := D.Bytes[D.ByteIndex(v22,v25)];
    v27 := LongInt(RolDWord(Cardinal(v26),24 and 31));
    v28 := v21 or (v27);
    D.Words[D.Check(Int64(v3)+0)] := v28;
    v29 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v29)],4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B425, B431, B445, B450, B464, B467, B474;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      425: goto B425;
      431: goto B431;
      445: goto B445;
      450: goto B450;
      464: goto B464;
      467: goto B467;
      474: goto B474;
    else D.Trap('invalid continuation') end;
  B425:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(431); goto B431 end;
  B431:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    if (v4<0) or (v4>91) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v4))];
    v6 := Ord(v5 = 8);
    if v6=0 then begin D.Step(450); goto B450 end else begin D.Step(445); goto B445 end;
  B445:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(467); goto B467 end;
  B450:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    if (v4<0) or (v4>91) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v4))];
    v6 := Ord(v5 = 9);
    if v6=0 then begin D.Step(467); goto B467 end else begin D.Step(464); goto B464 end;
  B464:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(467); goto B467 end;
  B467:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(431); goto B431 end else begin D.Step(474); goto B474 end;
  B474:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Dec(D.Words[D.Check(v1)],2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(26)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if (v5<0) or (v5>91) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    D.Words[D.Check(Int64(v2)+0)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B488, B489, B505, B513;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      488: goto B488;
      489: goto B489;
      505: goto B505;
      513: goto B513;
    else D.Trap('invalid continuation') end;
  B488:
    D.SaveValues();
    begin D.Step(489); goto B489 end;
  B489:
    v1 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],2);
    v2 := D.Words[D.Global(26)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>91) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v5 = v7);
    if v8=0 then begin D.Step(489); goto B489 end else begin D.Step(505); goto B505 end;
  B505:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 513;
    D.Enter(60,D.Frame^);
    Exit;
  B513:
    v1 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B517, B528, B534, B546, B564, B575, B579, B591, B595, B621, B667, B669, B675, B680, B682, B688, B707, B709, B715, B734, B736, B742, B747, B749, B752, B754, B757, B759, B762, B764, B770, B772, B784, B788, B814, B832, B834, B837, B852, B858, B865, B869;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      517: goto B517;
      528: goto B528;
      534: goto B534;
      546: goto B546;
      564: goto B564;
      575: goto B575;
      579: goto B579;
      591: goto B591;
      595: goto B595;
      621: goto B621;
      667: goto B667;
      669: goto B669;
      675: goto B675;
      680: goto B680;
      682: goto B682;
      688: goto B688;
      707: goto B707;
      709: goto B709;
      715: goto B715;
      734: goto B734;
      736: goto B736;
      742: goto B742;
      747: goto B747;
      749: goto B749;
      752: goto B752;
      754: goto B754;
      757: goto B757;
      759: goto B759;
      762: goto B762;
      764: goto B764;
      770: goto B770;
      772: goto B772;
      784: goto B784;
      788: goto B788;
      814: goto B814;
      832: goto B832;
      834: goto B834;
      837: goto B837;
      852: goto B852;
      858: goto B858;
      865: goto B865;
      869: goto B869;
    else D.Trap('invalid continuation') end;
  B517:
    D.SaveValues();
    D.Reserve(13);
    v1 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+21)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+15)] := v2;
    begin D.Step(528); goto B528 end;
  B528:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(865); goto B865 end else begin D.Step(534); goto B534 end;
  B534:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>91) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 546;
    D.Enter(58,D.Frame^);
    Exit;
  B546:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>91) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(837); goto B837 end else begin D.Step(564); goto B564 end;
  B564:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if (v1<0) or (v1>10) then D.Trap('range');
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := Ord((v1>=0) and (v1<=10));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(834); goto B834 end else begin D.Step(575); goto B575 end;
  B575:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B579:
    D.Words[D.Check(D.Frame^+18)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>29999) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+16)] := v3;
    begin D.Step(591); goto B591 end;
  B591:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.Step(621); goto B621 end else begin D.Step(595); goto B595 end;
  B595:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+18);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    if (v7<0) or (v7>29999) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    D.Words[D.Check(D.Frame^+16)] := v8;
    begin D.Step(591); goto B591 end;
  B621:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>29999) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Words[D.Check(D.Frame^+18)] := v7;
    v8 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Global(3)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if (v10<0) or (v10>29999) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v9,v10)];
    D.Words[D.Check(D.Frame^+19)] := v11;
    v12 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v12)],1);
    v13 := D.Words[D.Check(D.Frame^+15)];
    v14 := D.Words[D.Check(D.Frame^+18)];
    v15 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v13);
    D.ResultWord(31);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 667;
    D.Invoke(D.Target(6),23);
    Exit;
  B667:
    begin D.Step(858); goto B858 end;
  B669:
    v1 := D.Check(D.Frame^+17);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 675;
    D.Enter(59,D.Frame^);
    Exit;
  B675:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 680;
    D.Invoke(D.Target(6),34);
    Exit;
  B680:
    begin D.Step(858); goto B858 end;
  B682:
    v1 := D.Check(D.Frame^+17);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 688;
    D.Enter(59,D.Frame^);
    Exit;
  B688:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>29999) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+20)] := v3;
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 707;
    D.Invoke(D.Target(6),39);
    Exit;
  B707:
    begin D.Step(858); goto B858 end;
  B709:
    v1 := D.Check(D.Frame^+17);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 715;
    D.Enter(59,D.Frame^);
    Exit;
  B715:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>29999) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+20)] := v3;
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 734;
    D.Invoke(D.Target(6),40);
    Exit;
  B734:
    begin D.Step(858); goto B858 end;
  B736:
    v1 := D.Check(D.Frame^+17);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 742;
    D.Enter(59,D.Frame^);
    Exit;
  B742:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 747;
    D.Invoke(D.Target(6),41);
    Exit;
  B747:
    begin D.Step(858); goto B858 end;
  B749:
    PC := 752;
    D.Invoke(D.Target(6),36);
    Exit;
  B752:
    begin D.Step(858); goto B858 end;
  B754:
    PC := 757;
    D.Invoke(D.Target(6),37);
    Exit;
  B757:
    begin D.Step(858); goto B858 end;
  B759:
    PC := 762;
    D.Invoke(D.Target(6),38);
    Exit;
  B762:
    begin D.Step(858); goto B858 end;
  B764:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 770;
    D.Enter(60,D.Frame^);
    Exit;
  B770:
    begin D.Step(858); goto B858 end;
  B772:
    D.Words[D.Check(D.Frame^+18)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>29999) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+16)] := v3;
    begin D.Step(784); goto B784 end;
  B784:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.Step(814); goto B814 end else begin D.Step(788); goto B788 end;
  B788:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+18);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    if (v7<0) or (v7>29999) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    D.Words[D.Check(D.Frame^+16)] := v8;
    begin D.Step(784); goto B784 end;
  B814:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v5);
    D.ResultWord(31);
    PC := 832;
    D.Invoke(D.Target(6),25);
    Exit;
  B832:
    begin D.Step(858); goto B858 end;
  B834:
    v1 := D.Argument();
    begin D.Step(858); goto B858 end;
  B837:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := -(v2);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+11);
    v6 := D.Check(D.Frame^+12);
    v7 := D.Check(D.Frame^+13);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 852;
    D.Enter(61,D.Frame^);
    Exit;
  B852:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 858;
    D.Enter(62,D.Frame^);
    Exit;
  B858:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(528); goto B528 end;
  B865:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 869;
    D.Enter(58,D.Frame^);
    Exit;
  B869:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B870, B881;
  var v1, v2: LongInt;
  begin
    case PC of
      870: goto B870;
      881: goto B881;
    else D.Trap('invalid continuation') end;
  B870:
    D.Words[D.Global(25)] := 37;
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 881;
    D.Enter(62,D.Frame^);
    Exit;
  B881:
    D.Words[D.Global(27)] := 0;
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B887, B898;
  var v1, v2: LongInt;
  begin
    case PC of
      887: goto B887;
      898: goto B898;
    else D.Trap('invalid continuation') end;
  B887:
    D.Words[D.Global(25)] := 36;
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 898;
    D.Enter(62,D.Frame^);
    Exit;
  B898:
    D.Words[D.Global(27)] := 0;
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B904, B911, B919, B932, B942, B951;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      904: goto B904;
      911: goto B911;
      919: goto B919;
      932: goto B932;
      942: goto B942;
      951: goto B951;
    else D.Trap('invalid continuation') end;
  B904:
    D.Reserve(3);
    D.ResultWord(254);
    PC := 911;
    D.Invoke(D.Target(6),4);
    Exit;
  B911:
    v1 := D.Words[D.Global(6)];
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.ResultWord(v2);
    PC := 919;
    D.Invoke(D.Target(6),8);
    Exit;
  B919:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(951); goto B951 end else begin D.Step(932); goto B932 end;
  B932:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>2047) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 942;
    D.Invoke(D.Target(6),4);
    Exit;
  B942:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(932); goto B932 end else begin D.Step(951); goto B951 end;
  B951:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B952;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      952: goto B952;
    else D.Trap('invalid continuation') end;
  B952:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(26)];
    v3 := D.Words[D.Global(27)];
    if (v3<0) or (v3>91) then D.Trap('range');
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Global(27);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(26)];
    v7 := D.Words[D.Global(27)];
    if (v7<0) or (v7>91) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+(v7))] := v8;
    v9 := D.Global(27);
    Inc(D.Words[D.Check(v9)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B978, B985, B991, B994, B1005, B1009, B1015, B1018, B1041, B1053, B1078, B1097, B1104;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      978: goto B978;
      985: goto B985;
      991: goto B991;
      994: goto B994;
      1005: goto B1005;
      1009: goto B1009;
      1015: goto B1015;
      1018: goto B1018;
      1041: goto B1041;
      1053: goto B1053;
      1078: goto B1078;
      1097: goto B1097;
      1104: goto B1104;
    else D.Trap('invalid continuation') end;
  B978:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(985); goto B985 end;
  B985:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(27)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1015); goto B1015 end else begin D.Step(991); goto B991 end;
  B991:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1015); goto B1015 end else begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>91) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(1009); goto B1009 end else begin D.Step(1005); goto B1005 end;
  B1005:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(985); goto B985 end;
  B1009:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(985); goto B985 end;
  B1015:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1041); goto B1041 end else begin D.Step(1018); goto B1018 end;
  B1018:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Global(27)];
    if (v2<0) or (v2>91) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Global(26)];
    v5 := D.Words[D.Global(27)];
    v6 := LongInt(Int64(v5) + (1));
    if (v6<0) or (v6>91) then D.Trap('range');
    v7 := D.Words[D.Global(2)];
    v8 := -(v7);
    D.Words[D.Check(Int64(v4)+(v6))] := v8;
    begin D.Step(1097); goto B1097 end;
  B1041:
    v1 := D.Words[D.Global(27)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1078); goto B1078 end else begin D.Step(1053); goto B1053 end;
  B1053:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (2));
    if (v3<0) or (v3>91) then D.Trap('range');
    v4 := D.Words[D.Global(26)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>91) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v1)+(v3))] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := Ord(v8 < v9);
    if v10=0 then begin D.Step(1053); goto B1053 end else begin D.Step(1078); goto B1078 end;
  B1078:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>91) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Global(26)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (1));
    if (v6<0) or (v6>91) then D.Trap('range');
    v7 := D.Words[D.Global(2)];
    v8 := -(v7);
    D.Words[D.Check(Int64(v4)+(v6))] := v8;
    begin D.Step(1097); goto B1097 end;
  B1097:
    v1 := D.Global(27);
    Inc(D.Words[D.Check(v1)],2);
    D.ResultWord(8);
    PC := 1104;
    D.Enter(63,D.Frame^);
    Exit;
  B1104:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B1105, B1108;
  begin
    case PC of
      1105: goto B1105;
      1108: goto B1108;
    else D.Trap('invalid continuation') end;
  B1105:
    D.ResultWord(9);
    PC := 1108;
    D.Enter(63,D.Frame^);
    Exit;
  B1108:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1109;
  begin
    case PC of
      1109: goto B1109;
    else D.Trap('invalid continuation') end;
  B1109:
    D.Words[D.Global(23)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1113;
  begin
    case PC of
      1113: goto B1113;
    else D.Trap('invalid continuation') end;
  B1113:
    D.Words[D.Global(23)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1117, B1125, B1129, B1132, B1135, B1139, B1151, B1161, B1179, B1185, B1205, B1210, B1235, B1248, B1257, B1274, B1280, B1300, B1305, B1330;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1117: goto B1117;
      1125: goto B1125;
      1129: goto B1129;
      1132: goto B1132;
      1135: goto B1135;
      1139: goto B1139;
      1151: goto B1151;
      1161: goto B1161;
      1179: goto B1179;
      1185: goto B1185;
      1205: goto B1205;
      1210: goto B1210;
      1235: goto B1235;
      1248: goto B1248;
      1257: goto B1257;
      1274: goto B1274;
      1280: goto B1280;
      1300: goto B1300;
      1305: goto B1305;
      1330: goto B1330;
    else D.Trap('invalid continuation') end;
  B1117:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1129); goto B1129 end end else begin D.Step(1125); goto B1125 end;
  B1125:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(1129); goto B1129 end;
  B1129:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1135); goto B1135 end else begin D.Step(1132); goto B1132 end;
  B1132:
    D.Trap('TRAP 72');
    Exit;
  B1135:
    v1 := D.Words[D.Global(23)];
    if v1=0 then begin D.Step(1235); goto B1235 end else begin D.Step(1139); goto B1139 end;
  B1139:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Global(2);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Global(14)];
    v7 := Ord(v5 >= v6);
    if v7=0 then begin D.Step(1330); goto B1330 end else begin D.Step(1151); goto B1151 end;
  B1151:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(15)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 < 8);
    if v4=0 then begin D.Step(1185); goto B1185 end else begin D.Step(1161); goto B1161 end;
  B1161:
    v1 := D.Pool()+13;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Global(15)];
    D.Store(v4);
    v5 := D.Words[D.Global(16)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1179;
    D.Invoke(D.Target(4),12);
    Exit;
  B1179:
    D.Release(3);
    D.ResultWord(0);
    PC := 1185;
    D.Invoke(D.Target(2),8);
    Exit;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Global(14)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Global(14)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Global(14)] := v8;
    v9 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Global(15)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Global(15)] := v12;
    D.Words[D.Check(D.Frame^+7)] := v12;
    begin D.Step(1205); goto B1205 end;
  B1205:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1330); goto B1330 end else begin D.Step(1210); goto B1210 end;
  B1210:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>29999) then D.Trap('range');
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if (v7<0) or (v7>29999) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(v8);
    begin D.Step(1205); goto B1205 end;
  B1235:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Global(15);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(15)];
    v6 := D.Words[D.Global(16)];
    v7 := Ord(v5 >= v6);
    if v7=0 then begin D.Step(1330); goto B1330 end else begin D.Step(1248); goto B1248 end;
  B1248:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 < 8);
    if v4=0 then begin D.Step(1280); goto B1280 end else begin D.Step(1257); goto B1257 end;
  B1257:
    v1 := D.Pool()+20;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Global(2)];
    D.Store(v4);
    v5 := D.Words[D.Global(14)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1274;
    D.Invoke(D.Target(4),12);
    Exit;
  B1274:
    D.Release(3);
    D.ResultWord(0);
    PC := 1280;
    D.Invoke(D.Target(2),8);
    Exit;
  B1280:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Global(14)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Global(14)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Global(15)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Global(15)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(14)] := v13;
    begin D.Step(1300); goto B1300 end;
  B1300:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1330); goto B1330 end else begin D.Step(1305); goto B1305 end;
  B1305:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>29999) then D.Trap('range');
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>29999) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v8)],1);
    begin D.Step(1300); goto B1300 end;
  B1330:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1331, B1337, B1346;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1331: goto B1331;
      1337: goto B1337;
      1346: goto B1346;
    else D.Trap('invalid continuation') end;
  B1331:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (255);
    D.ResultWord(v3);
    PC := 1337;
    D.Enter(7,D.Frame^);
    Exit;
  B1337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := v2 and (255);
    D.ResultWord(v3);
    PC := 1346;
    D.Enter(7,D.Frame^);
    Exit;
  B1346:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B1347, B1353, B1362, B1371, B1380;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1347: goto B1347;
      1353: goto B1353;
      1362: goto B1362;
      1371: goto B1371;
      1380: goto B1380;
    else D.Trap('invalid continuation') end;
  B1347:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (255);
    D.ResultWord(v3);
    PC := 1353;
    D.Enter(7,D.Frame^);
    Exit;
  B1353:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := v2 and (255);
    D.ResultWord(v3);
    PC := 1362;
    D.Enter(7,D.Frame^);
    Exit;
  B1362:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := v2 and (255);
    D.ResultWord(v3);
    PC := 1371;
    D.Enter(7,D.Frame^);
    Exit;
  B1371:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := v2 and (255);
    D.ResultWord(v3);
    PC := 1380;
    D.Enter(7,D.Frame^);
    Exit;
  B1380:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1381, B1387;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1381: goto B1381;
      1387: goto B1387;
    else D.Trap('invalid continuation') end;
  B1381:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(24)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 1387;
    D.Enter(7,D.Frame^);
    Exit;
  B1387:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1388, B1394, B1396;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1388: goto B1388;
      1394: goto B1394;
      1396: goto B1396;
    else D.Trap('invalid continuation') end;
  B1388:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 1394;
    D.Enter(9,D.Frame^);
    Exit;
  B1394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1396;
    D.Enter(7,D.Frame^);
    Exit;
  B1396:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1397, B1404, B1406, B1408;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1397: goto B1397;
      1404: goto B1404;
      1406: goto B1406;
      1408: goto B1408;
    else D.Trap('invalid continuation') end;
  B1397:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 1404;
    D.Enter(9,D.Frame^);
    Exit;
  B1404:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1406;
    D.Enter(7,D.Frame^);
    Exit;
  B1406:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1408;
    D.Enter(7,D.Frame^);
    Exit;
  B1408:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B1409, B1415, B1417, B1425, B1432, B1435, B1437, B1440, B1442, B1444, B1446;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1409: goto B1409;
      1415: goto B1415;
      1417: goto B1417;
      1425: goto B1425;
      1432: goto B1432;
      1435: goto B1435;
      1437: goto B1437;
      1440: goto B1440;
      1442: goto B1442;
      1444: goto B1444;
      1446: goto B1446;
    else D.Trap('invalid continuation') end;
  B1409:
    D.SaveValues();
    D.Reserve(1);
    D.ResultWord(0);
    PC := 1415;
    D.Enter(63,D.Frame^);
    Exit;
  B1415:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1417); goto B1417 end;
  B1417:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    D.ResultWord(v4);
    PC := 1425;
    D.Enter(7,D.Frame^);
    Exit;
  B1425:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1435); goto B1435 end end else begin D.Step(1432); goto B1432 end;
  B1432:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(1435); goto B1435 end;
  B1435:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1417); goto B1417 end else begin D.Step(1437); goto B1437 end;
  B1437:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(1442); goto B1442 end else begin D.Step(1440); goto B1440 end;
  B1440:
    D.ResultWord(0);
    PC := 1442;
    D.Enter(7,D.Frame^);
    Exit;
  B1442:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1444;
    D.Enter(7,D.Frame^);
    Exit;
  B1444:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1446;
    D.Enter(7,D.Frame^);
    Exit;
  B1446:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B1447, B1454, B1456, B1464, B1471, B1474, B1476, B1479, B1481;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1447: goto B1447;
      1454: goto B1454;
      1456: goto B1456;
      1464: goto B1464;
      1471: goto B1471;
      1474: goto B1474;
      1476: goto B1476;
      1479: goto B1479;
      1481: goto B1481;
    else D.Trap('invalid continuation') end;
  B1447:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(10);
    PC := 1454;
    D.Enter(63,D.Frame^);
    Exit;
  B1454:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1456); goto B1456 end;
  B1456:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.ResultWord(v4);
    PC := 1464;
    D.Enter(7,D.Frame^);
    Exit;
  B1464:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1474); goto B1474 end end else begin D.Step(1471); goto B1471 end;
  B1471:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(1474); goto B1474 end;
  B1474:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1456); goto B1456 end else begin D.Step(1476); goto B1476 end;
  B1476:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1481); goto B1481 end else begin D.Step(1479); goto B1479 end;
  B1479:
    D.ResultWord(0);
    PC := 1481;
    D.Enter(7,D.Frame^);
    Exit;
  B1481:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B1482, B1486, B1489;
  var v1: LongInt;
  begin
    case PC of
      1482: goto B1482;
      1486: goto B1486;
      1489: goto B1489;
    else D.Trap('invalid continuation') end;
  B1482:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(1);
    PC := 1486;
    D.Enter(63,D.Frame^);
    Exit;
  B1486:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1489;
    D.Enter(64,D.Frame^);
    Exit;
  B1489:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1490, B1498, B1501, B1503, B1506, B1509, B1511;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1490: goto B1490;
      1498: goto B1498;
      1501: goto B1501;
      1503: goto B1503;
      1506: goto B1506;
      1509: goto B1509;
      1511: goto B1511;
    else D.Trap('invalid continuation') end;
  B1490:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=0 then begin D.Step(1503); goto B1503 end else begin D.Step(1498); goto B1498 end;
  B1498:
    D.ResultWord(3);
    PC := 1501;
    D.Enter(63,D.Frame^);
    Exit;
  B1501:
    begin D.Step(1506); goto B1506 end;
  B1503:
    D.ResultWord(2);
    PC := 1506;
    D.Enter(63,D.Frame^);
    Exit;
  B1506:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1509;
    D.Enter(64,D.Frame^);
    Exit;
  B1509:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1511;
    D.Enter(7,D.Frame^);
    Exit;
  B1511:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B1512, B1515;
  begin
    case PC of
      1512: goto B1512;
      1515: goto B1515;
    else D.Trap('invalid continuation') end;
  B1512:
    D.ResultWord(5);
    PC := 1515;
    D.Enter(63,D.Frame^);
    Exit;
  B1515:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B1516, B1519;
  begin
    case PC of
      1516: goto B1516;
      1519: goto B1519;
    else D.Trap('invalid continuation') end;
  B1516:
    D.ResultWord(6);
    PC := 1519;
    D.Enter(63,D.Frame^);
    Exit;
  B1519:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B1520, B1523;
  begin
    case PC of
      1520: goto B1520;
      1523: goto B1523;
    else D.Trap('invalid continuation') end;
  B1520:
    D.ResultWord(7);
    PC := 1523;
    D.Enter(63,D.Frame^);
    Exit;
  B1523:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1524, B1534, B1538, B1544, B1552;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1524: goto B1524;
      1534: goto B1534;
      1538: goto B1538;
      1544: goto B1544;
      1552: goto B1552;
    else D.Trap('invalid continuation') end;
  B1524:
    v1 := D.Global(17);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Global(18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1538); goto B1538 end else begin D.Step(1534); goto B1534 end;
  B1534:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Global(18)] := v1;
    begin D.Step(1538); goto B1538 end;
  B1538:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 > 7);
    if v2=0 then begin D.Step(1552); goto B1552 end else begin D.Step(1544); goto B1544 end;
  B1544:
    D.Words[D.Global(17)] := 0;
    D.ResultWord(42);
    PC := 1552;
    D.Invoke(D.Target(2),9);
    Exit;
  B1552:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1553, B1562, B1570;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1553: goto B1553;
      1562: goto B1562;
      1570: goto B1570;
    else D.Trap('invalid continuation') end;
  B1553:
    v1 := D.Global(17);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(17)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1570); goto B1570 end else begin D.Step(1562); goto B1562 end;
  B1562:
    v1 := D.Pool()+27;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 1570;
    D.Invoke(D.Target(4),16);
    Exit;
  B1570:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B1571, B1577, B1580, B1582, B1587, B1594, B1596, B1599, B1602, B1604, B1612, B1615, B1618, B1620, B1624, B1627, B1628, B1633, B1637, B1639, B1645, B1649, B1651, B1658, B1668, B1670, B1673, B1676, B1677;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1571: goto B1571;
      1577: goto B1577;
      1580: goto B1580;
      1582: goto B1582;
      1587: goto B1587;
      1594: goto B1594;
      1596: goto B1596;
      1599: goto B1599;
      1602: goto B1602;
      1604: goto B1604;
      1612: goto B1612;
      1615: goto B1615;
      1618: goto B1618;
      1620: goto B1620;
      1624: goto B1624;
      1627: goto B1627;
      1628: goto B1628;
      1633: goto B1633;
      1637: goto B1637;
      1639: goto B1639;
      1645: goto B1645;
      1649: goto B1649;
      1651: goto B1651;
      1658: goto B1658;
      1668: goto B1668;
      1670: goto B1670;
      1673: goto B1673;
      1676: goto B1676;
      1677: goto B1677;
    else D.Trap('invalid continuation') end;
  B1571:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1582); goto B1582 end else begin D.Step(1577); goto B1577 end;
  B1577:
    D.ResultWord(19);
    PC := 1580;
    D.Enter(9,D.Frame^);
    Exit;
  B1580:
    begin D.Step(1676); goto B1676 end;
  B1582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1628); goto B1628 end else begin D.Step(1587); goto B1587 end;
  B1587:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1604); goto B1604 end else begin D.Step(1594); goto B1594 end;
  B1594:
    D.ResultWord(1);
    PC := 1596;
    D.Enter(9,D.Frame^);
    Exit;
  B1596:
    D.ResultWord(181);
    PC := 1599;
    D.Enter(9,D.Frame^);
    Exit;
  B1599:
    D.ResultWord(143);
    PC := 1602;
    D.Enter(9,D.Frame^);
    Exit;
  B1602:
    begin D.Step(1676); goto B1676 end;
  B1604:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    v3 := Ord(v2 > 65535);
    if v3=0 then begin D.Step(1620); goto B1620 end else begin D.Step(1612); goto B1612 end;
  B1612:
    D.ResultWord(18);
    PC := 1615;
    D.Enter(9,D.Frame^);
    Exit;
  B1615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1618;
    D.Enter(64,D.Frame^);
    Exit;
  B1618:
    begin D.Step(1676); goto B1676 end;
  B1620:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 1624;
    D.Enter(40,D.Frame^);
    Exit;
  B1624:
    D.ResultWord(167);
    PC := 1627;
    D.Enter(9,D.Frame^);
    Exit;
  B1627:
    D.ReturnFrame();
    Exit;
  B1628:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 15);
    if v2=0 then begin D.Step(1639); goto B1639 end else begin D.Step(1633); goto B1633 end;
  B1633:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(0) + (v1));
    D.ResultWord(v2);
    PC := 1637;
    D.Enter(9,D.Frame^);
    Exit;
  B1637:
    begin D.Step(1676); goto B1676 end;
  B1639:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1651); goto B1651 end else begin D.Step(1645); goto B1645 end;
  B1645:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(16);
    D.ResultWord(v1);
    PC := 1649;
    D.Enter(10,D.Frame^);
    Exit;
  B1649:
    begin D.Step(1676); goto B1676 end;
  B1651:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 65535);
    if v2=0 then begin D.Step(1670); goto B1670 end else begin D.Step(1658); goto B1658 end;
  B1658:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (255);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,8 and 31);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1668;
    D.Enter(11,D.Frame^);
    Exit;
  B1668:
    begin D.Step(1676); goto B1676 end;
  B1670:
    D.ResultWord(18);
    PC := 1673;
    D.Enter(9,D.Frame^);
    Exit;
  B1673:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1676;
    D.Enter(64,D.Frame^);
    Exit;
  B1676:
    PC := 1677;
    D.Enter(5,D.Frame^);
    Exit;
  B1677:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B1678, B1684, B1688, B1691, B1694, B1695, B1700, B1705, B1706, B1710;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1678: goto B1678;
      1684: goto B1684;
      1688: goto B1688;
      1691: goto B1691;
      1694: goto B1694;
      1695: goto B1695;
      1700: goto B1700;
      1705: goto B1705;
      1706: goto B1706;
      1710: goto B1710;
    else D.Trap('invalid continuation') end;
  B1678:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 4);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1688); goto B1688 end end else begin D.Step(1684); goto B1684 end;
  B1684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(1688); goto B1688 end;
  B1688:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1694); goto B1694 end else begin D.Step(1691); goto B1691 end;
  B1691:
    D.Trap('TRAP 72');
    Exit;
  B1694:
    PC := 1695;
    D.Enter(6,D.Frame^);
    Exit;
  B1695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 15);
    if v2=0 then begin D.Step(1706); goto B1706 end else begin D.Step(1700); goto B1700 end;
  B1700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(48) + (v1));
    D.ResultWord(v2);
    PC := 1705;
    D.Enter(9,D.Frame^);
    Exit;
  B1705:
    D.ReturnFrame();
    Exit;
  B1706:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(48);
    D.ResultWord(v1);
    PC := 1710;
    D.Enter(10,D.Frame^);
    Exit;
  B1710:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1711, B1717, B1721, B1724, B1727, B1728, B1733, B1738, B1739, B1743;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1711: goto B1711;
      1717: goto B1717;
      1721: goto B1721;
      1724: goto B1724;
      1727: goto B1727;
      1728: goto B1728;
      1733: goto B1733;
      1738: goto B1738;
      1739: goto B1739;
      1743: goto B1743;
    else D.Trap('invalid continuation') end;
  B1711:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1721); goto B1721 end end else begin D.Step(1717); goto B1717 end;
  B1717:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(1721); goto B1721 end;
  B1721:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1727); goto B1727 end else begin D.Step(1724); goto B1724 end;
  B1724:
    D.Trap('TRAP 72');
    Exit;
  B1727:
    PC := 1728;
    D.Enter(6,D.Frame^);
    Exit;
  B1728:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 15);
    if v2=0 then begin D.Step(1739); goto B1739 end else begin D.Step(1733); goto B1733 end;
  B1733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(80) + (v1));
    D.ResultWord(v2);
    PC := 1738;
    D.Enter(9,D.Frame^);
    Exit;
  B1738:
    D.ReturnFrame();
    Exit;
  B1739:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(49);
    D.ResultWord(v1);
    PC := 1743;
    D.Enter(10,D.Frame^);
    Exit;
  B1743:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B1744, B1750, B1754, B1757, B1760, B1761, B1762, B1767, B1772, B1773, B1777;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1744: goto B1744;
      1750: goto B1750;
      1754: goto B1754;
      1757: goto B1757;
      1760: goto B1760;
      1761: goto B1761;
      1762: goto B1762;
      1767: goto B1767;
      1772: goto B1772;
      1773: goto B1773;
      1777: goto B1777;
    else D.Trap('invalid continuation') end;
  B1744:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1754); goto B1754 end end else begin D.Step(1750); goto B1750 end;
  B1750:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(1754); goto B1754 end;
  B1754:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1760); goto B1760 end else begin D.Step(1757); goto B1757 end;
  B1757:
    D.Trap('TRAP 72');
    Exit;
  B1760:
    PC := 1761;
    D.Enter(6,D.Frame^);
    Exit;
  B1761:
    PC := 1762;
    D.Enter(6,D.Frame^);
    Exit;
  B1762:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 15);
    if v2=0 then begin D.Step(1773); goto B1773 end else begin D.Step(1767); goto B1767 end;
  B1767:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(112) + (v1));
    D.ResultWord(v2);
    PC := 1772;
    D.Enter(9,D.Frame^);
    Exit;
  B1772:
    D.ReturnFrame();
    Exit;
  B1773:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(51);
    D.ResultWord(v1);
    PC := 1777;
    D.Enter(10,D.Frame^);
    Exit;
  B1777:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1778, B1784, B1788, B1791, B1794, B1799, B1804, B1806, B1810, B1811;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1778: goto B1778;
      1784: goto B1784;
      1788: goto B1788;
      1791: goto B1791;
      1794: goto B1794;
      1799: goto B1799;
      1804: goto B1804;
      1806: goto B1806;
      1810: goto B1810;
      1811: goto B1811;
    else D.Trap('invalid continuation') end;
  B1778:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1788); goto B1788 end end else begin D.Step(1784); goto B1784 end;
  B1784:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(1788); goto B1788 end;
  B1788:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1794); goto B1794 end else begin D.Step(1791); goto B1791 end;
  B1791:
    D.Trap('TRAP 72');
    Exit;
  B1794:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 15);
    if v2=0 then begin D.Step(1806); goto B1806 end else begin D.Step(1799); goto B1799 end;
  B1799:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(64) + (v1));
    D.ResultWord(v2);
    PC := 1804;
    D.Enter(9,D.Frame^);
    Exit;
  B1804:
    begin D.Step(1810); goto B1810 end;
  B1806:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(33);
    D.ResultWord(v1);
    PC := 1810;
    D.Enter(10,D.Frame^);
    Exit;
  B1810:
    PC := 1811;
    D.Enter(5,D.Frame^);
    Exit;
  B1811:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B1812, B1818, B1822, B1825, B1828, B1833, B1838, B1840, B1844, B1845;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1812: goto B1812;
      1818: goto B1818;
      1822: goto B1822;
      1825: goto B1825;
      1828: goto B1828;
      1833: goto B1833;
      1838: goto B1838;
      1840: goto B1840;
      1844: goto B1844;
      1845: goto B1845;
    else D.Trap('invalid continuation') end;
  B1812:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 4);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1822); goto B1822 end end else begin D.Step(1818); goto B1818 end;
  B1818:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(1822); goto B1822 end;
  B1822:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1828); goto B1828 end else begin D.Step(1825); goto B1825 end;
  B1825:
    D.Trap('TRAP 72');
    Exit;
  B1828:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 15);
    if v2=0 then begin D.Step(1840); goto B1840 end else begin D.Step(1833); goto B1833 end;
  B1833:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(32) + (v1));
    D.ResultWord(v2);
    PC := 1838;
    D.Enter(9,D.Frame^);
    Exit;
  B1838:
    begin D.Step(1844); goto B1844 end;
  B1840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(32);
    D.ResultWord(v1);
    PC := 1844;
    D.Enter(10,D.Frame^);
    Exit;
  B1844:
    PC := 1845;
    D.Enter(5,D.Frame^);
    Exit;
  B1845:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B1846, B1852, B1856, B1859, B1862, B1867, B1872, B1873, B1877;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1846: goto B1846;
      1852: goto B1852;
      1856: goto B1856;
      1859: goto B1859;
      1862: goto B1862;
      1867: goto B1867;
      1872: goto B1872;
      1873: goto B1873;
      1877: goto B1877;
    else D.Trap('invalid continuation') end;
  B1846:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1856); goto B1856 end end else begin D.Step(1852); goto B1852 end;
  B1852:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(1856); goto B1856 end;
  B1856:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1862); goto B1862 end else begin D.Step(1859); goto B1859 end;
  B1859:
    D.Trap('TRAP 72');
    Exit;
  B1862:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 15);
    if v2=0 then begin D.Step(1873); goto B1873 end else begin D.Step(1867); goto B1867 end;
  B1867:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(96) + (v1));
    D.ResultWord(v2);
    PC := 1872;
    D.Enter(9,D.Frame^);
    Exit;
  B1872:
    D.ReturnFrame();
    Exit;
  B1873:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(35);
    D.ResultWord(v1);
    PC := 1877;
    D.Enter(10,D.Frame^);
    Exit;
  B1877:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B1878, B1887, B1891, B1894, B1897, B1902, B1906, B1909, B1912, B1917, B1918;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1878: goto B1878;
      1887: goto B1887;
      1891: goto B1891;
      1894: goto B1894;
      1897: goto B1897;
      1902: goto B1902;
      1906: goto B1906;
      1909: goto B1909;
      1912: goto B1912;
      1917: goto B1917;
      1918: goto B1918;
    else D.Trap('invalid continuation') end;
  B1878:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1891); goto B1891 end end else begin D.Step(1887); goto B1887 end;
  B1887:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(1891); goto B1891 end;
  B1891:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1897); goto B1897 end else begin D.Step(1894); goto B1894 end;
  B1894:
    D.Trap('TRAP 72');
    Exit;
  B1897:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1906); goto B1906 end end else begin D.Step(1902); goto B1902 end;
  B1902:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(1906); goto B1906 end;
  B1906:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1912); goto B1912 end else begin D.Step(1909); goto B1909 end;
  B1909:
    D.Trap('TRAP 72');
    Exit;
  B1912:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(50);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1917;
    D.Enter(11,D.Frame^);
    Exit;
  B1917:
    PC := 1918;
    D.Enter(6,D.Frame^);
    Exit;
  B1918:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B1919, B1928, B1932, B1935, B1938, B1943, B1947, B1950, B1953, B1958, B1959;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1919: goto B1919;
      1928: goto B1928;
      1932: goto B1932;
      1935: goto B1935;
      1938: goto B1938;
      1943: goto B1943;
      1947: goto B1947;
      1950: goto B1950;
      1953: goto B1953;
      1958: goto B1958;
      1959: goto B1959;
    else D.Trap('invalid continuation') end;
  B1919:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1932); goto B1932 end end else begin D.Step(1928); goto B1928 end;
  B1928:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(1932); goto B1932 end;
  B1932:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1938); goto B1938 end else begin D.Step(1935); goto B1935 end;
  B1935:
    D.Trap('TRAP 72');
    Exit;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1947); goto B1947 end end else begin D.Step(1943); goto B1943 end;
  B1943:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(1947); goto B1947 end;
  B1947:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1953); goto B1953 end else begin D.Step(1950); goto B1950 end;
  B1950:
    D.Trap('TRAP 72');
    Exit;
  B1953:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(34);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1958;
    D.Enter(11,D.Frame^);
    Exit;
  B1958:
    PC := 1959;
    D.Enter(5,D.Frame^);
    Exit;
  B1959:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B1960, B1966, B1970, B1973, B1976, B1980, B1981;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1960: goto B1960;
      1966: goto B1966;
      1970: goto B1970;
      1973: goto B1973;
      1976: goto B1976;
      1980: goto B1980;
      1981: goto B1981;
    else D.Trap('invalid continuation') end;
  B1960:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1970); goto B1970 end end else begin D.Step(1966); goto B1966 end;
  B1966:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(1970); goto B1970 end;
  B1970:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1976); goto B1976 end else begin D.Step(1973); goto B1973 end;
  B1973:
    D.Trap('TRAP 72');
    Exit;
  B1976:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(20);
    D.ResultWord(v1);
    PC := 1980;
    D.Enter(10,D.Frame^);
    Exit;
  B1980:
    PC := 1981;
    D.Enter(5,D.Frame^);
    Exit;
  B1981:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B1982, B1988, B1992, B1995, B1998, B2002, B2003;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1982: goto B1982;
      1988: goto B1988;
      1992: goto B1992;
      1995: goto B1995;
      1998: goto B1998;
      2002: goto B2002;
      2003: goto B2003;
    else D.Trap('invalid continuation') end;
  B1982:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1992); goto B1992 end end else begin D.Step(1988); goto B1988 end;
  B1988:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(1992); goto B1992 end;
  B1992:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1998); goto B1998 end else begin D.Step(1995); goto B1995 end;
  B1995:
    D.Trap('TRAP 72');
    Exit;
  B1998:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(21);
    D.ResultWord(v1);
    PC := 2002;
    D.Enter(10,D.Frame^);
    Exit;
  B2002:
    PC := 2003;
    D.Enter(5,D.Frame^);
    Exit;
  B2003:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2004, B2010, B2014, B2017, B2020, B2025, B2029;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2004: goto B2004;
      2010: goto B2010;
      2014: goto B2014;
      2017: goto B2017;
      2020: goto B2020;
      2025: goto B2025;
      2029: goto B2029;
    else D.Trap('invalid continuation') end;
  B2004:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2014); goto B2014 end end else begin D.Step(2010); goto B2010 end;
  B2010:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(2014); goto B2014 end;
  B2014:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2020); goto B2020 end else begin D.Step(2017); goto B2017 end;
  B2017:
    D.Trap('TRAP 72');
    Exit;
  B2020:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2029); goto B2029 end else begin D.Step(2025); goto B2025 end;
  B2025:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(22);
    D.ResultWord(v1);
    PC := 2029;
    D.Enter(10,D.Frame^);
    Exit;
  B2029:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B2030, B2039, B2043, B2046, B2049, B2054, B2058, B2061, B2064, B2069, B2070;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2030: goto B2030;
      2039: goto B2039;
      2043: goto B2043;
      2046: goto B2046;
      2049: goto B2049;
      2054: goto B2054;
      2058: goto B2058;
      2061: goto B2061;
      2064: goto B2064;
      2069: goto B2069;
      2070: goto B2070;
    else D.Trap('invalid continuation') end;
  B2030:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.ResultWord(0); begin D.Step(2043); goto B2043 end end else begin D.Step(2039); goto B2039 end;
  B2039:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(2043); goto B2043 end;
  B2043:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2049); goto B2049 end else begin D.Step(2046); goto B2046 end;
  B2046:
    D.Trap('TRAP 72');
    Exit;
  B2049:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2058); goto B2058 end end else begin D.Step(2054); goto B2054 end;
  B2054:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(2058); goto B2058 end;
  B2058:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2064); goto B2064 end else begin D.Step(2061); goto B2061 end;
  B2061:
    D.Trap('TRAP 72');
    Exit;
  B2064:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(23);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2069;
    D.Enter(11,D.Frame^);
    Exit;
  B2069:
    PC := 2070;
    D.Enter(5,D.Frame^);
    Exit;
  B2070:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B2071;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2071: goto B2071;
    else D.Trap('invalid continuation') end;
  B2071:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Global(12)] := v1;
    v2 := D.Words[D.Global(17)];
    D.Words[D.Global(19)] := v2;
    v3 := D.Words[D.Global(18)];
    D.Words[D.Global(20)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B2082;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2082: goto B2082;
    else D.Trap('invalid continuation') end;
  B2082:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Global(19)];
    D.Words[D.Global(17)] := v2;
    v3 := D.Words[D.Global(20)];
    D.Words[D.Global(18)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B2093;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2093: goto B2093;
    else D.Trap('invalid continuation') end;
  B2093:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Global(13)] := v1;
    v2 := D.Words[D.Global(17)];
    D.Words[D.Global(21)] := v2;
    v3 := D.Words[D.Global(18)];
    D.Words[D.Global(22)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B2104;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2104: goto B2104;
    else D.Trap('invalid continuation') end;
  B2104:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Global(21)];
    D.Words[D.Global(17)] := v2;
    v3 := D.Words[D.Global(22)];
    D.Words[D.Global(18)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B2115, B2119;
  begin
    case PC of
      2115: goto B2115;
      2119: goto B2119;
    else D.Trap('invalid continuation') end;
  B2115:
    D.ResultWord(12);
    PC := 2119;
    D.Invoke(D.Target(2),8);
    Exit;
  B2119:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2120, B2130, B2135, B2142, B2167, B2171, B2173, B2190;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2120: goto B2120;
      2130: goto B2130;
      2135: goto B2135;
      2142: goto B2142;
      2167: goto B2167;
      2171: goto B2171;
      2173: goto B2173;
      2190: goto B2190;
    else D.Trap('invalid continuation') end;
  B2120:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := SarLongInt(v3,2 and 31);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(2130); goto B2130 end;
  B2130:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2173); goto B2173 end else begin D.Step(2135); goto B2135 end;
  B2135:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(2173); goto B2173 end else begin D.Step(2142); goto B2142 end;
  B2142:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>2047) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Global(6);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Global(6)];
    v10 := Ord(v9 = 2047);
    if v10=0 then begin D.Step(2130); goto B2130 end else begin D.Step(2167); goto B2167 end;
  B2167:
    D.ResultWord(13);
    PC := 2171;
    D.Invoke(D.Target(2),8);
    Exit;
  B2171:
    begin D.Step(2130); goto B2130 end;
  B2173:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>2047) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Global(6);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Global(6)];
    v5 := v4 and (3);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2173); goto B2173 end else begin D.Step(2190); goto B2190 end;
  B2190:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2192, B2215, B2219;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      2192: goto B2192;
      2215: goto B2215;
      2219: goto B2219;
    else D.Trap('invalid continuation') end;
  B2192:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Global(6)];
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Check(D.Frame^+6);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Global(6)];
    v7 := LongInt(Int64(v6) + (4));
    v8 := Ord(v7 > 2047);
    if v8=0 then begin D.Step(2219); goto B2219 end else begin D.Step(2215); goto B2215 end;
  B2215:
    D.ResultWord(13);
    PC := 2219;
    D.Invoke(D.Target(2),8);
    Exit;
  B2219:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>2047) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Global(6);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Global(6)];
    if (v7<0) or (v7>2047) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Bytes[D.ByteIndex(v8,1)];
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(v9);
    v10 := D.Global(6);
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Global(5)];
    v12 := D.Words[D.Global(6)];
    if (v12<0) or (v12>2047) then D.Trap('range');
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Bytes[D.ByteIndex(v13,2)];
    D.Bytes[D.ByteIndex(v11,v12)] := Byte(v14);
    v15 := D.Global(6);
    Inc(D.Words[D.Check(v15)],1);
    v16 := D.Words[D.Global(5)];
    v17 := D.Words[D.Global(6)];
    if (v17<0) or (v17>2047) then D.Trap('range');
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Bytes[D.ByteIndex(v18,3)];
    D.Bytes[D.ByteIndex(v16,v17)] := Byte(v19);
    v20 := D.Global(6);
    Inc(D.Words[D.Check(v20)],1);
    v21 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v21);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2273, B2283, B2287;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2273: goto B2273;
      2283: goto B2283;
      2287: goto B2287;
    else D.Trap('invalid continuation') end;
  B2273:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2283;
    D.Enter(57,D.Frame^);
    Exit;
  B2283:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 2287;
    D.Enter(17,D.Frame^);
    Exit;
  B2287:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2289;
  var v1: LongInt;
  begin
    case PC of
      2289: goto B2289;
    else D.Trap('invalid continuation') end;
  B2289:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2292;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2292: goto B2292;
    else D.Trap('invalid continuation') end;
  B2292:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(18)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B2300, B2315;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2300: goto B2300;
      2315: goto B2315;
    else D.Trap('invalid continuation') end;
  B2300:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.ResultWord(179);
    PC := 2315;
    D.Enter(9,D.Frame^);
    Exit;
  B2315:
    D.Words[D.Global(17)] := 0;
    D.Words[D.Global(18)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2322, B2332, B2335, B2346, B2349, B2352, B2365;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2322: goto B2322;
      2332: goto B2332;
      2335: goto B2335;
      2346: goto B2346;
      2349: goto B2349;
      2352: goto B2352;
      2365: goto B2365;
    else D.Trap('invalid continuation') end;
  B2322:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(2346); goto B2346 end else begin D.Step(2332); goto B2332 end;
  B2332:
    D.ResultWord(178);
    PC := 2335;
    D.Enter(9,D.Frame^);
    Exit;
  B2335:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(18)] := v4;
    D.ReturnFrame();
    Exit;
  B2346:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2349;
    D.Enter(32,D.Frame^);
    Exit;
  B2349:
    D.ResultWord(178);
    PC := 2352;
    D.Enter(9,D.Frame^);
    Exit;
  B2352:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(18)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    PC := 2365;
    D.Enter(33,D.Frame^);
    Exit;
  B2365:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B2366, B2372, B2376, B2379, B2382, B2387, B2392, B2393, B2397;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2366: goto B2366;
      2372: goto B2372;
      2376: goto B2376;
      2379: goto B2379;
      2382: goto B2382;
      2387: goto B2387;
      2392: goto B2392;
      2393: goto B2393;
      2397: goto B2397;
    else D.Trap('invalid continuation') end;
  B2366:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2376); goto B2376 end end else begin D.Step(2372); goto B2372 end;
  B2372:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(2376); goto B2376 end;
  B2376:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2382); goto B2382 end else begin D.Step(2379); goto B2379 end;
  B2379:
    D.Trap('TRAP 72');
    Exit;
  B2382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 15);
    if v2=0 then begin D.Step(2393); goto B2393 end else begin D.Step(2387); goto B2387 end;
  B2387:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(208) + (v1));
    D.ResultWord(v2);
    PC := 2392;
    D.Enter(9,D.Frame^);
    Exit;
  B2392:
    D.ReturnFrame();
    Exit;
  B2393:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(207);
    D.ResultWord(v1);
    PC := 2397;
    D.Enter(10,D.Frame^);
    Exit;
  B2397:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B2398, B2407, B2410, B2414, B2417, B2418, B2421, B2423, B2425;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2398: goto B2398;
      2407: goto B2407;
      2410: goto B2410;
      2414: goto B2414;
      2417: goto B2417;
      2418: goto B2418;
      2421: goto B2421;
      2423: goto B2423;
      2425: goto B2425;
    else D.Trap('invalid continuation') end;
  B2398:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(2410); goto B2410 end else begin D.Step(2407); goto B2407 end;
  B2407:
    D.Trap('TRAP 72');
    Exit;
  B2410:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2418); goto B2418 end else begin D.Step(2414); goto B2414 end;
  B2414:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2417;
    D.Enter(68,D.Frame^);
    Exit;
  B2417:
    D.ReturnFrame();
    Exit;
  B2418:
    D.ResultWord(204);
    PC := 2421;
    D.Enter(9,D.Frame^);
    Exit;
  B2421:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2423;
    D.Enter(7,D.Frame^);
    Exit;
  B2423:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2425;
    D.Enter(7,D.Frame^);
    Exit;
  B2425:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2426, B2430, B2433;
  var v1, v2: LongInt;
  begin
    case PC of
      2426: goto B2426;
      2430: goto B2430;
      2433: goto B2433;
    else D.Trap('invalid continuation') end;
  B2426:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 2430;
    D.Enter(40,D.Frame^);
    Exit;
  B2430:
    D.ResultWord(200);
    PC := 2433;
    D.Enter(9,D.Frame^);
    Exit;
  B2433:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B2434, B2441, B2444, B2446, B2447, B2450, B2453, B2454;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2434: goto B2434;
      2441: goto B2441;
      2444: goto B2444;
      2446: goto B2446;
      2447: goto B2447;
      2450: goto B2450;
      2453: goto B2453;
      2454: goto B2454;
    else D.Trap('invalid continuation') end;
  B2434:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <= 255);
    if v3=0 then begin D.Step(2447); goto B2447 end else begin D.Step(2441); goto B2441 end;
  B2441:
    D.ResultWord(201);
    PC := 2444;
    D.Enter(9,D.Frame^);
    Exit;
  B2444:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2446;
    D.Enter(7,D.Frame^);
    Exit;
  B2446:
    D.ReturnFrame();
    Exit;
  B2447:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2450;
    D.Enter(29,D.Frame^);
    Exit;
  B2450:
    D.ResultWord(177);
    PC := 2453;
    D.Enter(9,D.Frame^);
    Exit;
  B2453:
    PC := 2454;
    D.Enter(6,D.Frame^);
    Exit;
  B2454:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2455, B2458, B2461, B2465, B2468;
  var v1, v2: LongInt;
  begin
    case PC of
      2455: goto B2455;
      2458: goto B2458;
      2461: goto B2461;
      2465: goto B2465;
      2468: goto B2468;
    else D.Trap('invalid continuation') end;
  B2455:
    D.SaveValues();
    PC := 2458;
    D.Enter(27,D.Frame^);
    Exit;
  B2458:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2461;
    D.Enter(31,D.Frame^);
    Exit;
  B2461:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2465;
    D.Enter(38,D.Frame^);
    Exit;
  B2465:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2468;
    D.Enter(35,D.Frame^);
    Exit;
  B2468:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2469, B2472, B2475, B2478, B2481, B2486, B2489, B2492, B2495;
  var v1, v2: LongInt;
  begin
    case PC of
      2469: goto B2469;
      2472: goto B2472;
      2475: goto B2475;
      2478: goto B2478;
      2481: goto B2481;
      2486: goto B2486;
      2489: goto B2489;
      2492: goto B2492;
      2495: goto B2495;
    else D.Trap('invalid continuation') end;
  B2469:
    D.SaveValues();
    PC := 2472;
    D.Enter(27,D.Frame^);
    Exit;
  B2472:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2475;
    D.Enter(31,D.Frame^);
    Exit;
  B2475:
    D.ResultWord(181);
    PC := 2478;
    D.Enter(9,D.Frame^);
    Exit;
  B2478:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2481;
    D.Enter(36,D.Frame^);
    Exit;
  B2481:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2492); goto B2492 end else begin D.Step(2486); goto B2486 end;
  B2486:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2489;
    D.Enter(40,D.Frame^);
    Exit;
  B2489:
    D.ResultWord(136);
    PC := 2492;
    D.Enter(9,D.Frame^);
    Exit;
  B2492:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2495;
    D.Enter(35,D.Frame^);
    Exit;
  B2495:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B2496, B2499, B2502;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2496: goto B2496;
      2499: goto B2499;
      2502: goto B2502;
    else D.Trap('invalid continuation') end;
  B2496:
    v1 := D.Argument();
    D.Store(v1);
    PC := 2499;
    D.Enter(28,D.Frame^);
    Exit;
  B2499:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2502;
    D.Enter(10,D.Frame^);
    Exit;
  B2502:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Global(27)];
    if (v2<0) or (v2>91) then D.Trap('range');
    v3 := D.Words[D.Global(2)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Global(27);
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B2517;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2517: goto B2517;
    else D.Trap('invalid continuation') end;
  B2517:
    D.Reserve(2);
    v1 := D.Global(27);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(26)];
    v3 := D.Words[D.Global(27)];
    if (v3<0) or (v3>91) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Global(3)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if (v10<0) or (v10>29999) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v9,v10)] := Byte(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B2546, B2549, B2552, B2554, B2555;
  var v1: LongInt;
  begin
    case PC of
      2546: goto B2546;
      2549: goto B2549;
      2552: goto B2552;
      2554: goto B2554;
      2555: goto B2555;
    else D.Trap('invalid continuation') end;
  B2546:
    v1 := D.Argument();
    D.Store(v1);
    PC := 2549;
    D.Enter(28,D.Frame^);
    Exit;
  B2549:
    D.ResultWord(194);
    PC := 2552;
    D.Enter(9,D.Frame^);
    Exit;
  B2552:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2554;
    D.Enter(8,D.Frame^);
    Exit;
  B2554:
    PC := 2555;
    D.Enter(5,D.Frame^);
    Exit;
  B2555:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B2556, B2560, B2562, B2563;
  var v1: LongInt;
  begin
    case PC of
      2556: goto B2556;
      2560: goto B2560;
      2562: goto B2562;
      2563: goto B2563;
    else D.Trap('invalid continuation') end;
  B2556:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(194);
    PC := 2560;
    D.Enter(9,D.Frame^);
    Exit;
  B2560:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2562;
    D.Enter(8,D.Frame^);
    Exit;
  B2562:
    PC := 2563;
    D.Enter(5,D.Frame^);
    Exit;
  B2563:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B2564, B2568, B2571;
  var v1: LongInt;
  begin
    case PC of
      2564: goto B2564;
      2568: goto B2568;
      2571: goto B2571;
    else D.Trap('invalid continuation') end;
  B2564:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(4);
    PC := 2568;
    D.Enter(63,D.Frame^);
    Exit;
  B2568:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2571;
    D.Enter(64,D.Frame^);
    Exit;
  B2571:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2572, B2574, B2581, B2584;
  var v1, v2: LongInt;
  begin
    case PC of
      2572: goto B2572;
      2574: goto B2574;
      2581: goto B2581;
      2584: goto B2584;
    else D.Trap('invalid continuation') end;
  B2572:
    PC := 2574;
    D.Enter(28,D.Frame^);
    Exit;
  B2574:
    v1 := D.Words[D.Global(24)];
    v2 := Ord(v1 <> 202);
    if v2=0 then begin D.Step(2584); goto B2584 end else begin D.Step(2581); goto B2581 end;
  B2581:
    D.ResultWord(202);
    PC := 2584;
    D.Enter(9,D.Frame^);
    Exit;
  B2584:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2585, B2588, B2603, B2606, B2608, B2613, B2617, B2620, B2623, B2626, B2629, B2634, B2637, B2639, B2642, B2645, B2648, B2651, B2654, B2664;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2585: goto B2585;
      2588: goto B2588;
      2603: goto B2603;
      2606: goto B2606;
      2608: goto B2608;
      2613: goto B2613;
      2617: goto B2617;
      2620: goto B2620;
      2623: goto B2623;
      2626: goto B2626;
      2629: goto B2629;
      2634: goto B2634;
      2637: goto B2637;
      2639: goto B2639;
      2642: goto B2642;
      2645: goto B2645;
      2648: goto B2648;
      2651: goto B2651;
      2654: goto B2654;
      2664: goto B2664;
    else D.Trap('invalid continuation') end;
  B2585:
    D.SaveValues();
    PC := 2588;
    D.Enter(28,D.Frame^);
    Exit;
  B2588:
    D.Words[D.Global(17)] := 0;
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(2608); goto B2608 end else begin D.Step(2603); goto B2603 end;
  B2603:
    D.ResultWord(179);
    PC := 2606;
    D.Enter(9,D.Frame^);
    Exit;
  B2606:
    begin D.Step(2617); goto B2617 end;
  B2608:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2617); goto B2617 end else begin D.Step(2613); goto B2613 end;
  B2613:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 2617;
    D.Enter(69,D.Frame^);
    Exit;
  B2617:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2620;
    D.Enter(29,D.Frame^);
    Exit;
  B2620:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2623;
    D.Enter(31,D.Frame^);
    Exit;
  B2623:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2626;
    D.Enter(40,D.Frame^);
    Exit;
  B2626:
    D.ResultWord(192);
    PC := 2629;
    D.Enter(9,D.Frame^);
    Exit;
  B2629:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2637); goto B2637 end else begin D.Step(2634); goto B2634 end;
  B2634:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2637;
    D.Enter(69,D.Frame^);
    Exit;
  B2637:
    PC := 2639;
    D.Enter(27,D.Frame^);
    Exit;
  B2639:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2642;
    D.Enter(29,D.Frame^);
    Exit;
  B2642:
    D.ResultWord(181);
    PC := 2645;
    D.Enter(9,D.Frame^);
    Exit;
  B2645:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2648;
    D.Enter(30,D.Frame^);
    Exit;
  B2648:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2651;
    D.Enter(29,D.Frame^);
    Exit;
  B2651:
    D.ResultWord(0);
    PC := 2654;
    D.Enter(35,D.Frame^);
    Exit;
  B2654:
    v1 := D.Global(4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Global(4);
    v4 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v3)],v4);
    PC := 2664;
    D.Enter(28,D.Frame^);
    Exit;
  B2664:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2665, B2674, B2679, B2704, B2706, B2709, B2712, B2717, B2720, B2726;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2665: goto B2665;
      2674: goto B2674;
      2679: goto B2679;
      2704: goto B2704;
      2706: goto B2706;
      2709: goto B2709;
      2712: goto B2712;
      2717: goto B2717;
      2720: goto B2720;
      2726: goto B2726;
    else D.Trap('invalid continuation') end;
  B2665:
    D.Reserve(1);
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Global(14)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(2674); goto B2674 end;
  B2674:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2704); goto B2704 end else begin D.Step(2679); goto B2679 end;
  B2679:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(2)];
    if (v2<0) or (v2>29999) then D.Trap('range');
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(14)];
    if (v4<0) or (v4>29999) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Global(2);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Global(14);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v8)],1);
    begin D.Step(2674); goto B2674 end;
  B2704:
    PC := 2706;
    D.Enter(28,D.Frame^);
    Exit;
  B2706:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 2709;
    D.Enter(40,D.Frame^);
    Exit;
  B2709:
    D.ResultWord(202);
    PC := 2712;
    D.Enter(9,D.Frame^);
    Exit;
  B2712:
    v1 := D.Words[D.Global(2)];
    v2 := v1 and (3);
    if v2=0 then begin D.Step(2726); goto B2726 end else begin D.Step(2717); goto B2717 end;
  B2717:
    D.ResultWord(203);
    PC := 2720;
    D.Enter(9,D.Frame^);
    Exit;
  B2720:
    v1 := D.Words[D.Global(2)];
    v2 := v1 and (3);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2717); goto B2717 end else begin D.Step(2726); goto B2726 end;
  B2726:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2727, B2735, B2740, B2756, B2786;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2727: goto B2727;
      2735: goto B2735;
      2740: goto B2740;
      2756: goto B2756;
      2786: goto B2786;
    else D.Trap('invalid continuation') end;
  B2727:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2735;
    D.Enter(19,D.Frame^);
    Exit;
  B2735:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 255;
    begin D.Step(2740); goto B2740 end;
  B2740:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2740); goto B2740 end else begin D.Step(2756); goto B2756 end;
  B2756:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(14)] := 27000;
    D.Words[D.Global(15)] := 27000;
    D.Words[D.Global(16)] := 29999;
    D.Words[D.Global(4)] := 4;
    D.Words[D.Global(17)] := 0;
    D.Words[D.Global(18)] := 0;
    D.Words[D.Global(27)] := 0;
    D.Words[D.Global(23)] := 0;
    D.ResultWord(7);
    PC := 2786;
    D.Enter(69,D.Frame^);
    Exit;
  B2786:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],7);
    D.Words[D.Global(23)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2794;
  begin
    case PC of
      2794: goto B2794;
    else D.Trap('invalid continuation') end;
  B2794:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    280..312: Routine57;
    313..365: Routine58;
    366..366: Routine59;
    425..474: Routine60;
    488..513: Routine61;
    517..869: Routine62;
    870..881: Routine43;
    887..898: Routine44;
    904..951: Routine20;
    952..952: Routine63;
    978..1104: Routine45;
    1105..1108: Routine46;
    1109..1109: Routine28;
    1113..1113: Routine27;
    1117..1330: Routine7;
    1331..1346: Routine8;
    1347..1380: Routine64;
    1381..1387: Routine9;
    1388..1396: Routine10;
    1397..1408: Routine11;
    1409..1446: Routine42;
    1447..1481: Routine56;
    1482..1489: Routine50;
    1490..1511: Routine12;
    1512..1515: Routine47;
    1516..1519: Routine48;
    1520..1523: Routine49;
    1524..1552: Routine5;
    1553..1570: Routine6;
    1571..1677: Routine40;
    1678..1710: Routine32;
    1711..1743: Routine30;
    1744..1777: Routine35;
    1778..1811: Routine31;
    1812..1845: Routine33;
    1846..1877: Routine36;
    1878..1918: Routine39;
    1919..1959: Routine38;
    1960..1981: Routine34;
    1982..2003: Routine65;
    2004..2029: Routine37;
    2030..2070: Routine66;
    2071..2071: Routine1;
    2082..2082: Routine3;
    2093..2093: Routine2;
    2104..2104: Routine4;
    2115..2119: Routine67;
    2120..2190: Routine17;
    2192..2219: Routine18;
    2273..2287: Routine19;
    2289..2289: Routine13;
    2292..2292: Routine14;
    2300..2315: Routine15;
    2322..2365: Routine16;
    2366..2397: Routine68;
    2398..2425: Routine41;
    2426..2433: Routine29;
    2434..2454: Routine69;
    2455..2468: Routine23;
    2469..2495: Routine24;
    2496..2502: Routine51;
    2517..2517: Routine52;
    2546..2555: Routine53;
    2556..2563: Routine54;
    2564..2571: Routine55;
    2572..2584: Routine22;
    2585..2664: Routine21;
    2665..2726: Routine26;
    2727..2786: Routine25;
    2794..2794: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
