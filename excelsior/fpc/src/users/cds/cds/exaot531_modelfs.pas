unit ExAot531_ModelFS;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/ModelFS.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init531(var Image: TCodeModule);
procedure Run531(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init531(var Image: TCodeModule);
  const DataBytes: array[0..95] of Byte = (
    77,111,100,101,108,70,83,0,37,115,46,109,100,108,0,0,114,0,0,0,37,115,46,109,100,108,0,0,114,119,0,0,
    59,3,0,0,79,0,0,0,179,0,0,0,45,1,0,0,223,1,0,0,214,2,0,0,218,2,0,0,220,2,0,0,
    40,0,0,0,58,0,0,0,6,0,0,0,100,0,0,0,4,0,0,0,21,0,0,0,3,0,0,0,21,0,0,0);

  begin with Image do begin
    Name := 'ModelFS'; Path := Name+'.pas';
    Pool := 8; Procs := 10; Code := Procs;
    Multi := 3; Extra := 142;
    Globals := 18; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 544;
    Imports[1].Target := 36;
    Imports[2].Target := 542;
    Imports[3].Target := 55;
    Imports[4].Target := 34;
  end end;

procedure Run531(var PC: Integer; const D: TDirectContext);
  procedure Routine8;
  label B40;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      40: goto B40;
    else D.Trap('invalid continuation') end;
  B40:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (31);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := SarLongInt(v7,5 and 31);
    v9 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v6)+(v8))];
    v11 := Ord((Cardinal(v5)<32) and Odd(Cardinal(v10) shr (v5 and 31)));
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B58;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      58: goto B58;
    else D.Trap('invalid continuation') end;
  B58:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := SarLongInt(v5,5 and 31);
    v7 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Int64(v4) + (v6));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := v9 and (31);
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := D.Check(v8);
    if Cardinal(v10)>31 then D.Trap('set element');
    D.Words[v11] := D.Words[v11] or (1 shl v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B79, B112, B126, B133, B141, B145, B169, B173;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      79: goto B79;
      112: goto B112;
      126: goto B126;
      133: goto B133;
      141: goto B141;
      145: goto B145;
      169: goto B169;
      173: goto B173;
    else D.Trap('invalid continuation') end;
  B79:
    D.Reserve(4);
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
    v7 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Reserve(2);
    v9 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v8)+1)] := v9;
    D.Words[D.Check(Int64(v8)+0)] := 80;
    v10 := D.Pool()+2;
    D.ResultWord(v10);
    D.ResultWord(6);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.RestoreValues(v11);
    D.ResultWord(0);
    PC := 112;
    D.Invoke(D.Target(1),4);
    Exit;
  B112:
    D.Release(3);
    v1 := D.Global(5);
    v2 := D.Words[D.Global(3)];
    v3 := D.Pool()+4;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(80);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 126;
    D.Invoke(D.Target(3),1);
    Exit;
  B126:
    D.Words[D.Global(7)] := 0;
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(141); goto B141 end else begin D.Step(133); goto B133 end;
  B133:
    v1 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(4100);
    PC := 141;
    D.Invoke(D.Target(5),1);
    Exit;
  B141:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(145); goto B145 end;
  B145:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*1025);
    v4 := LongInt(Int64(v3) + (1024));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(145); goto B145 end else begin D.Step(169); goto B169 end;
  B169:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 173;
    D.Invoke(D.Target(3),8);
    Exit;
  B173:
    v1 := D.Argument();
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Global(2)] := v2;
    D.Words[D.Global(8)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B179, B212, B230, B237, B245, B249, B273, B284, B300;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      179: goto B179;
      212: goto B212;
      230: goto B230;
      237: goto B237;
      245: goto B245;
      249: goto B249;
      273: goto B273;
      284: goto B284;
      300: goto B300;
    else D.Trap('invalid continuation') end;
  B179:
    D.Reserve(4);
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
    v7 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Reserve(2);
    v9 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v8)+1)] := v9;
    D.Words[D.Check(Int64(v8)+0)] := 80;
    v10 := D.Pool()+5;
    D.ResultWord(v10);
    D.ResultWord(6);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.RestoreValues(v11);
    D.ResultWord(0);
    PC := 212;
    D.Invoke(D.Target(1),4);
    Exit;
  B212:
    D.Release(3);
    v1 := D.Global(5);
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Pool()+7;
    D.ResultWord(v2);
    D.ResultWord(80);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(50000);
    PC := 230;
    D.Invoke(D.Target(3),2);
    Exit;
  B230:
    D.Release(1);
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(245); goto B245 end else begin D.Step(237); goto B237 end;
  B237:
    v1 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(4100);
    PC := 245;
    D.Invoke(D.Target(5),1);
    Exit;
  B245:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(249); goto B249 end;
  B249:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*1025);
    v4 := LongInt(Int64(v3) + (1024));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(249); goto B249 end else begin D.Step(273); goto B273 end;
  B273:
    D.Words[D.Global(7)] := 1;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 99;
    begin D.Step(284); goto B284 end;
  B284:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(284); goto B284 end else begin D.Step(300); goto B300 end;
  B300:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B301, B305, B311, B316, B332, B337, B342, B372, B376, B388, B392, B405, B420, B457;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      301: goto B301;
      305: goto B305;
      311: goto B311;
      316: goto B316;
      332: goto B332;
      337: goto B337;
      342: goto B342;
      372: goto B372;
      376: goto B376;
      388: goto B388;
      392: goto B392;
      405: goto B405;
      420: goto B420;
      457: goto B457;
    else D.Trap('invalid continuation') end;
  B301:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(305); goto B305 end;
  B305:
    v1 := D.Words[D.Global(8)];
    v2 := SarLongInt(v1,10 and 31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(311); goto B311 end;
  B311:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 3);
    if v2=0 then begin D.Step(337); goto B337 end else begin D.Step(316); goto B316 end;
  B316:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*1025);
    v4 := D.Words[D.Check(Int64(v3)+(1024))];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(337); goto B337 end else begin D.Step(332); goto B332 end;
  B332:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(311); goto B311 end;
  B337:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 3);
    if v2=0 then begin D.Step(405); goto B405 end else begin D.Step(342); goto B342 end;
  B342:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (3);
    D.Words[D.Global(11)] := v3;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*1025);
    v7 := LongInt(Int64(v6) + (1024));
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Global(5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Cardinal(v10) shl (12 and 31));
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(0);
    PC := 372;
    D.Invoke(D.Target(3),9);
    Exit;
  B372:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 376;
    D.Invoke(D.Target(3),8);
    Exit;
  B376:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Cardinal(v1) shl (12 and 31));
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v4 > 4096);
    if v5=0 then begin D.Step(392); goto B392 end else begin D.Step(388); goto B388 end;
  B388:
    D.Words[D.Check(D.Frame^+6)] := 4096;
    begin D.Step(392); goto B392 end;
  B392:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*1025);
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 405;
    D.Invoke(D.Target(3),10);
    Exit;
  B405:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (1023);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 > 1024);
    if v5=0 then begin D.Step(457); goto B457 end else begin D.Step(420); goto B420 end;
  B420:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(1024) - (v1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*1025);
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>1023) then D.Trap('range');
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v3,v8,v9);
    v10 := D.Global(8);
    v11 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v10)],v11);
    v12 := D.Check(D.Frame^+5);
    v13 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v12)],v13);
    v14 := D.Check(D.Frame^+4);
    v15 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v14)],v15);
    begin D.Step(305); goto B305 end;
  B457:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*1025);
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>1023) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v6,v7);
    v8 := D.Global(8);
    v9 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v8)],v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B479, B487, B490, B496, B501, B517, B522, B527, B551, B570, B585, B601, B620, B622, B630, B645, B660, B697, B723, B725;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      479: goto B479;
      487: goto B487;
      490: goto B490;
      496: goto B496;
      501: goto B501;
      517: goto B517;
      522: goto B522;
      527: goto B527;
      551: goto B551;
      570: goto B570;
      585: goto B585;
      601: goto B601;
      620: goto B620;
      622: goto B622;
      630: goto B630;
      645: goto B645;
      660: goto B660;
      697: goto B697;
      723: goto B723;
      725: goto B725;
    else D.Trap('invalid continuation') end;
  B479:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(490); goto B490 end else begin D.Step(487); goto B487 end;
  B487:
    D.Trap('TRAP 72');
    Exit;
  B490:
    v1 := D.Words[D.Global(8)];
    v2 := SarLongInt(v1,10 and 31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(496); goto B496 end;
  B496:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 3);
    if v2=0 then begin D.Step(522); goto B522 end else begin D.Step(501); goto B501 end;
  B501:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*1025);
    v4 := D.Words[D.Check(Int64(v3)+(1024))];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(522); goto B522 end else begin D.Step(517); goto B517 end;
  B517:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(496); goto B496 end;
  B522:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 3);
    if v2=0 then begin D.Step(645); goto B645 end else begin D.Step(527); goto B527 end;
  B527:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (3);
    D.Words[D.Global(11)] := v3;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*1025);
    v7 := D.Words[D.Check(Int64(v6)+(1024))];
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(601); goto B601 end else begin D.Step(551); goto B551 end;
  B551:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*1025);
    v5 := D.Words[D.Check(Int64(v4)+(1024))];
    v6 := LongInt(Cardinal(v5) shl (12 and 31));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 570;
    D.Invoke(D.Target(3),9);
    Exit;
  B570:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*1025);
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(4096);
    PC := 585;
    D.Invoke(D.Target(3),11);
    Exit;
  B585:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*1025);
    v5 := D.Words[D.Check(Int64(v4)+(1024))];
    D.ResultWord(v1);
    D.ResultWord(99);
    D.ResultWord(v5);
    PC := 601;
    D.Enter(9,D.Frame^);
    Exit;
  B601:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*1025);
    v4 := LongInt(Int64(v3) + (1024));
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Global(6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(99);
    D.ResultWord(v7);
    PC := 620;
    D.Enter(8,D.Frame^);
    Exit;
  B620:
    v1 := D.Argument();
    if v1=0 then begin D.Step(645); goto B645 end else begin D.Step(622); goto B622 end;
  B622:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Cardinal(v2) shl (12 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 630;
    D.Invoke(D.Target(3),9);
    Exit;
  B630:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*1025);
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(4096);
    PC := 645;
    D.Invoke(D.Target(3),10);
    Exit;
  B645:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (1023);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 > 1024);
    if v5=0 then begin D.Step(697); goto B697 end else begin D.Step(660); goto B660 end;
  B660:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(1024) - (v1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*1025);
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>1023) then D.Trap('range');
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v7,v8,v9);
    v10 := D.Global(8);
    v11 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v10)],v11);
    v12 := D.Check(D.Frame^+5);
    v13 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v12)],v13);
    v14 := D.Check(D.Frame^+4);
    v15 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v14)],v15);
    begin D.Step(490); goto B490 end;
  B697:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*1025);
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>1023) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v5,v6,v7);
    v8 := D.Global(8);
    v9 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v8)],v9);
    v10 := D.Words[D.Global(8)];
    v11 := D.Words[D.Global(2)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(725); goto B725 end else begin D.Step(723); goto B723 end;
  B723:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Global(2)] := v1;
    begin D.Step(725); goto B725 end;
  B725:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B726;
  var v1, v2: LongInt;
  begin
    case PC of
      726: goto B726;
    else D.Trap('invalid continuation') end;
  B726:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(8)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B730;
  var v1: LongInt;
  begin
    case PC of
      730: goto B730;
    else D.Trap('invalid continuation') end;
  B730:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B732, B739, B740, B743, B747, B763, B782, B797, B806, B813, B818, B826;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      732: goto B732;
      739: goto B739;
      740: goto B740;
      743: goto B743;
      747: goto B747;
      763: goto B763;
      782: goto B782;
      797: goto B797;
      806: goto B806;
      813: goto B813;
      818: goto B818;
      826: goto B826;
    else D.Trap('invalid continuation') end;
  B732:
    D.Reserve(2);
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(740); goto B740 end else begin D.Step(739); goto B739 end;
  B739:
    D.ReturnFrame();
    Exit;
  B740:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(813); goto B813 end else begin D.Step(743); goto B743 end;
  B743:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 3;
    begin D.Step(747); goto B747 end;
  B747:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*1025);
    v4 := D.Words[D.Check(Int64(v3)+(1024))];
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(797); goto B797 end else begin D.Step(763); goto B763 end;
  B763:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*1025);
    v5 := D.Words[D.Check(Int64(v4)+(1024))];
    v6 := LongInt(Cardinal(v5) shl (12 and 31));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 782;
    D.Invoke(D.Target(3),9);
    Exit;
  B782:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*1025);
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(4096);
    PC := 797;
    D.Invoke(D.Target(3),11);
    Exit;
  B797:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(747); goto B747 end else begin D.Step(806); goto B806 end;
  B806:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 813;
    D.Invoke(D.Target(3),6);
    Exit;
  B813:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 818;
    D.Invoke(D.Target(3),3);
    Exit;
  B818:
    v1 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(4100);
    PC := 826;
    D.Invoke(D.Target(5),2);
    Exit;
  B826:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B827;
  begin
    case PC of
      827: goto B827;
    else D.Trap('invalid continuation') end;
  B827:
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(10)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    40..40: Routine8;
    58..58: Routine9;
    79..173: Routine1;
    179..300: Routine2;
    301..457: Routine3;
    479..725: Routine4;
    726..726: Routine5;
    730..730: Routine6;
    732..826: Routine7;
    827..827: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
